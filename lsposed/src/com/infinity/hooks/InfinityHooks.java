package com.infinity.hooks;

import android.app.Application;
import android.app.WallpaperInfo;
import android.app.WallpaperManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.ContentObserver;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;

import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Set;

import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import de.robv.android.xposed.callbacks.XC_LoadPackage;

/**
 * Infinity wallpaper under Samsung AOD. Scope: com.android.systemui only.
 * Every hook is a no-op unless system property persist.infinity.hooks == "1" AND the current wallpaper
 * is com.infinity.wallpaper. Every hook body is wrapped in try/catch(Throwable); a failure is logged once.
 *   H1 ScrimState$9.getMaxLightRevealScrimAlpha  -> 0 (AOD light-reveal scrim stops being opaque black)
 *   H2 NotificationShadeWindowControllerImpl.applyWindowLayoutParams (before) -> FLAG_SHOW_WALLPAPER while dozing
 *   H3 View.setBackgroundColor (only on AODOverlayContainer) -> transparent; AODOverlayContainer.setVisibility (after) -> clear black bg
 *   H4 DozeService.startAlwaysOnDisplay (after) -> broadcast com.infinity.wallpaper.AOD_BEGIN to the app, re-check wallpaper, optional view-tree dump (persist.infinity.hooks.dump=1)
 *   G  guard thread: keeps Settings.System lockscreen_wallpaper at 0 while our wallpaper is current
 */
public class InfinityHooks implements IXposedHookLoadPackage {
    static final String TAG = "InfinityHooks";
    static final String PKG_WP = "com.infinity.wallpaper";
    static final String PROP = "persist.infinity.hooks";
    static final String PROP_DUMP = "persist.infinity.hooks.dump";
    static final int FLAG_SHOW_WALLPAPER = 0x00100000;
    static final String AOD_CONTAINER = "com.android.systemui.doze.AODOverlayContainer";

    static volatile boolean ours;
    static volatile Handler guard;
    static WeakReference<View> shadeView;
    static Method sysPropGet;
    static final Set<String> logged = new HashSet<>();

    // ---------------------------------------------------------------- helpers
    static void logOnce(String key, Throwable t) {
        try {
            synchronized (logged) {
                if (!logged.add(key)) return;
            }
            Log.w(TAG, key + " failed: " + t);
            XposedBridge.log(TAG + " " + key + " failed: " + Log.getStackTraceString(t));
        } catch (Throwable ignored) { }
    }

    static String prop(String name) {
        try {
            if (sysPropGet == null) {
                sysPropGet = Class.forName("android.os.SystemProperties").getMethod("get", String.class, String.class);
            }
            return (String) sysPropGet.invoke(null, name, "");
        } catch (Throwable t) {
            logOnce("prop", t);
            return "";
        }
    }

    /** kill switch + current wallpaper is ours */
    static boolean on() {
        return ours && "1".equals(prop(PROP));
    }

    static void i(String m) {
        Log.i(TAG, m);
    }

    // ---------------------------------------------------------------- entry
    @Override
    public void handleLoadPackage(XC_LoadPackage.LoadPackageParam lp) {
        try {
            if (!"com.android.systemui".equals(lp.packageName) || !lp.packageName.equals(lp.processName)) return;
            final ClassLoader cl = lp.classLoader;
            hookApp();
            hookScrim(cl);
            hookWindow(cl);
            hookAodContainer(cl);
            hookDoze(cl);
            hookPartialHlpm(cl);
            hookDozeBrightness(cl);
            hookDozeState();
            hookStatusBarStrip(cl);
            i("loaded into " + lp.processName + " pid=" + android.os.Process.myPid());
        } catch (Throwable t) {
            logOnce("handleLoadPackage", t);
        }
    }

    static void hookApp() {
        try {
            XposedHelpers.findAndHookMethod("android.app.Instrumentation", null, "callApplicationOnCreate",
                    Application.class, new XC_MethodHook() {
                        @Override
                        protected void afterHookedMethod(MethodHookParam p) {
                            try {
                                Application app = (Application) p.args[0];
                                if (app != null && "com.android.systemui".equals(app.getPackageName())) startGuard(app);
                            } catch (Throwable t) {
                                logOnce("startGuard", t);
                            }
                        }
                    });
        } catch (Throwable t) {
            logOnce("hookApp", t);
        }
    }

    // ---------------------------------------------------------------- H1
    static void hookScrim(ClassLoader cl) {
        try {
            XposedHelpers.findAndHookMethod("com.android.systemui.statusbar.phone.ScrimState$9", cl,
                    "getMaxLightRevealScrimAlpha", new XC_MethodHook() {
                        @Override
                        protected void afterHookedMethod(MethodHookParam p) {
                            try {
                                if (on()) p.setResult(0.0f);
                            } catch (Throwable t) {
                                logOnce("H1", t);
                            }
                        }
                    });
        } catch (Throwable t) {
            logOnce("hookScrim", t);
        }
    }

    // ---------------------------------------------------------------- H2
    // ---------------------------------------------------------------- H9: lock-screen touches reach the wallpaper
    static volatile boolean lockTouch, touchHooked;
    static long lastMove;

    static void hookShadeTouch(final View shade) {
        touchHooked = true;
        try {
            Class<?> k = shade.getClass();
            Method m = null;
            while (k != null && m == null) {
                try {
                    m = k.getDeclaredMethod("dispatchTouchEvent", android.view.MotionEvent.class);
                } catch (NoSuchMethodException e) {
                    k = k.getSuperclass();
                }
            }
            final String owner = k.getName();
            XposedHelpers.findAndHookMethod(k, "dispatchTouchEvent", android.view.MotionEvent.class, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        if (!lockTouch || !on()) return;
                        View v = shadeView == null ? null : shadeView.get();
                        if (v == null || p.thisObject != v) return;
                        android.view.MotionEvent e = (android.view.MotionEvent) p.args[0];
                        int act = e.getActionMasked();
                        if (act > 3) return;
                        long now = android.os.SystemClock.uptimeMillis();
                        if (act == 2) {
                            if (now - lastMove < 16) return;
                            lastMove = now;
                        }
                        android.app.WallpaperManager.getInstance(v.getContext()).sendWallpaperCommand(v.getWindowToken(),
                                "infinity.touch:" + act + ":" + e.getX() + ":" + e.getY(), 0, 0, 0, null);
                    } catch (Throwable t) {
                        logOnce("H9", t);
                    }
                }
            });
            Log.i(TAG, "H9 hooked " + owner + ".dispatchTouchEvent");
        } catch (Throwable t) {
            logOnce("hookShadeTouch", t);
        }
    }

    static void hookWindow(ClassLoader cl) {
        try {
            XposedHelpers.findAndHookMethod("com.android.systemui.shade.NotificationShadeWindowControllerImpl", cl,
                    "applyWindowLayoutParams", new XC_MethodHook() {
                        @Override
                        protected void beforeHookedMethod(MethodHookParam p) {
                            try {
                                Object view = XposedHelpers.getObjectField(p.thisObject, "mNotificationShadeView");
                                if (view instanceof View) shadeView = new WeakReference<>((View) view);
                                try {
                                    Object st0 = XposedHelpers.getObjectField(p.thisObject, "mCurrentState");
                                    if (st0 != null) {
                                        lockTouch = XposedHelpers.getBooleanField(st0, "keyguardShowing")
                                                && !XposedHelpers.getBooleanField(st0, "bouncerShowing")
                                                && !XposedHelpers.getBooleanField(st0, "keyguardOccluded")
                                                && !XposedHelpers.getBooleanField(st0, "dozing");
                                    }
                                } catch (Throwable t) {
                                    logOnce("H9 state", t);
                                }
                                if (view instanceof View && !touchHooked) hookShadeTouch((View) view);
                                if (!on()) return;
                                Object st = XposedHelpers.getObjectField(p.thisObject, "mCurrentState");
                                if (st == null || !XposedHelpers.getBooleanField(st, "dozing")) return;
                                WindowManager.LayoutParams lp =
                                        (WindowManager.LayoutParams) XposedHelpers.getObjectField(p.thisObject, "mLpChanged");
                                if (lp != null) lp.flags |= FLAG_SHOW_WALLPAPER;
                            } catch (Throwable t) {
                                logOnce("H2", t);
                            }
                        }
                    });
        } catch (Throwable t) {
            logOnce("hookWindow", t);
        }
    }

    // ---------------------------------------------------------------- H3
    static void hookAodContainer(ClassLoader cl) {
        try {
            XposedHelpers.findAndHookMethod(View.class, "setBackgroundColor", int.class, new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        if (p.thisObject != null && AOD_CONTAINER.equals(p.thisObject.getClass().getName()) && on()) {
                            p.args[0] = 0;
                        }
                    } catch (Throwable t) {
                        logOnce("H3a", t);
                    }
                }
            });
        } catch (Throwable t) {
            logOnce("hookBgColor", t);
        }
        try {
            XposedHelpers.findAndHookMethod(AOD_CONTAINER, cl, "setVisibility", int.class, new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        if (!on()) return;
                        View v = (View) p.thisObject;
                        Drawable d = v.getBackground();
                        if (d instanceof ColorDrawable && (((ColorDrawable) d).getColor() >>> 24) != 0) v.setBackground(null);
                    } catch (Throwable t) {
                        logOnce("H3b", t);
                    }
                }
            });
        } catch (Throwable t) {
            logOnce("hookSetVisibility", t);
        }
    }

    // ---------------------------------------------------------------- H4
    static void hookDoze(ClassLoader cl) {
        try {
            XposedHelpers.findAndHookMethod("com.android.systemui.doze.DozeService", cl, "startAlwaysOnDisplay",
                    new XC_MethodHook() {
                        @Override
                        protected void afterHookedMethod(MethodHookParam p) {
                            try {
                                Handler g = guard;
                                if (g != null) g.post(CHECK);
                                if (on()) {
                                    dreamRef = new WeakReference<>(p.thisObject);
                                    setHold(true, 20000, "AOD start");
                                }
                                if (on() && p.thisObject instanceof Context) {
                                    // AOD is starting NOW (about 30 ms after goingtosleep): tell the wallpaper app so AOD_START does not wait
                                    // for the display to reach STATE_DOZE (4 s later on the power-key path). The app drops it as a duplicate.
                                    ((Context) p.thisObject).sendBroadcast(new Intent("com.infinity.wallpaper.AOD_BEGIN").setPackage(PKG_WP));
                                }
                                if ("1".equals(prop(PROP)) && "1".equals(prop(PROP_DUMP))) {
                                    new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                                        public void run() {
                                            dumpShade("aod+2.5s");
                                        }
                                    }, 2500);
                                }
                            } catch (Throwable t) {
                                logOnce("H4", t);
                            }
                        }
                    });
        } catch (Throwable t) {
            logOnce("hookDoze", t);
        }
    }

    // ---------------------------------------------------------------- H5: no "partial HLPM" while our wallpaper is under AOD
    // About 0.5 s after each AOD tick Samsung's AOD plugin tells the panel to treat only the clock band and the
    // charging-info band as AOD areas (log: "AODUtils: runPartialHLPM aodRect ... chargingInfoRect ..."), through the
    // framework call AODManager.setLiveClockCommand(display, 8, 9, {en, mode_sel, 0, area2, area3, area4, 0, 0, 3039}).
    // On the panel that cuts a full-screen wallpaper into a hard-edged block (owner photo 2026-11-30). Samsung itself
    // sends en=0 in several states (tap-to-show, landscape, "off reasons"), so en=0 is a supported panel state.
    // We rewrite en=1 into Samsung's own "off" payload. Hooked on the framework class, so plugin obfuscation does not matter.
    static void hookPartialHlpm(ClassLoader cl) {
        try {
            XposedHelpers.findAndHookMethod("com.samsung.android.aod.AODManager", cl, "setLiveClockCommand",
                    int.class, int.class, int.class, int[].class, new XC_MethodHook() {
                        @Override
                        protected void beforeHookedMethod(MethodHookParam p) {
                            try {
                                if (!on()) return;
                                if (((Integer) p.args[1]).intValue() != 8) return;
                                int[] a = (int[]) p.args[3];
                                if (a == null || a.length < 6 || a[0] != 1) return;
                                int[] off = a.clone();
                                off[0] = 0;
                                off[1] = 0;
                                off[3] = 0;
                                off[4] = 0;
                                off[5] = 0;
                                p.args[3] = off;
                                i("partial HLPM on(" + a[3] + "," + a[4] + "," + a[5] + ") rewritten to off");
                            } catch (Throwable t) {
                                logOnce("H5", t);
                            }
                        }
                    });
        } catch (Throwable t) {
            logOnce("hookPartialHlpm", t);
        }
    }

    // ---------------------------------------------------------------- H6: S8+-like AOD brightness while our wallpaper is under AOD
    // Measured 2026-11-30 in the same room: S8+ AOD runs at [HLPM]_60NIT (doze brightness 97/255); the S23 Ultra picks
    // 30NIT (29/255) or 10NIT (12/255) from its four levels (framework array config_aodBrightnessValues = 0,12,29,49).
    // The S8+ has two levels only: dim in the dark, 60 nit otherwise. The wallpaper's dark glow was designed for 60 nit.
    // Rule: any request at or above the second level becomes the top level; the darkest level (dark room) is left alone.
    // Samsung does not use DreamService.setDozeScreenBrightness here. Its AOD plugin calls SystemUI's
    // com.android.systemui.doze.AODScreenBrightness.updateDozeBrightness(dozeMode, levelIndex, brightness), which looks
    // the level up in mBrightnessValues and calls DozeService.semSetDozeScreenBrightness(dozeMode, brightness).
    static void hookDozeBrightness(ClassLoader cl) {
        try {
            XposedHelpers.findAndHookMethod("com.android.systemui.doze.AODScreenBrightness", cl, "updateDozeBrightness",
                    int.class, int.class, int.class, new XC_MethodHook() {
                        @Override
                        protected void beforeHookedMethod(MethodHookParam p) {
                            try {
                                if (!on()) return;
                                int[] vals = (int[]) XposedHelpers.getObjectField(p.thisObject, "mBrightnessValues");
                                if (vals == null || vals.length < 3) return;
                                int top = vals.length - 1;
                                int idx = ((Integer) p.args[1]).intValue();
                                int br = ((Integer) p.args[2]).intValue();
                                if (br == -1 && idx >= 1 && idx < top) {
                                    p.args[1] = top;
                                    i("AOD level index " + idx + " -> " + top + " (" + vals[idx] + " -> " + vals[top] + ")");
                                } else if (br >= vals[1] && br < vals[top]) {
                                    p.args[2] = vals[top];
                                    i("AOD brightness " + br + " -> " + vals[top]);
                                }
                            } catch (Throwable t) {
                                logOnce("H6", t);
                            }
                        }
                    });
            i("H6 hooked AODScreenBrightness.updateDozeBrightness");
        } catch (Throwable t) {
            logOnce("hookDozeBrightness", t);
        }
    }

    // ---------------------------------------------------------------- H7: normal panel mode while the glow shows
    // Owner, four times: "fine for the first second or two, then refreshes to the square". Measured: after the power key the
    // display stays in STATE_ON for ~4 s (Samsung's AOD transition), then DozeScreenState asks for DOZE_SUSPEND and the panel
    // enters its low-power mode (sysfs alpm=2, HLPM). What SurfaceFlinger composes is identical before and after (and equal
    // to the S8+'s own AOD picture), so the "square" is how this panel's low-power mode shows the dark glow band.
    // Fix: while the wallpaper app says the glow is visible, the doze screen state the system really gets is STATE_ON instead
    // of DOZE / DOZE_SUSPEND, i.e. the state the owner calls "fine". SystemUI itself still believes it asked for the doze
    // state (touch panel goes to its AOD mode etc.). Cost: PowerGroup.needSuspendBlockerLocked keeps the CPU awake while
    // policy=DOZE and dozeScreenState=ON, so the hold only lasts while the glow shows (5 min on battery), then the real
    // low-power state is applied. The app drives it: ACTION_HOLD on=true at AOD_START and every minute tick, on=false when
    // the glow has faded or AOD ended. A hold expires by itself 150 s after the last on=true (20 s after AOD start if the app
    // never confirms), so a dead app cannot keep the panel on.
    static final String ACTION_HOLD = "com.infinity.hooks.HOLD";
    static final int ST_ON = 2, ST_DOZE = 3, ST_DOZE_SUSPEND = 4;
    static volatile boolean holdOn;
    static volatile long holdUntil;                       // SystemClock.elapsedRealtime()
    static volatile WeakReference<Object> dreamRef;       // the live DozeService
    static java.lang.reflect.Field fDozeState;
    static Method mUpdateDoze;
    static final ThreadLocal<Integer> swapped = new ThreadLocal<>();
    static volatile int lastSent = -1;
    static Handler mainH;

    static Handler mainH() {
        if (mainH == null) mainH = new Handler(Looper.getMainLooper());
        return mainH;
    }

    static boolean holdActive() {
        return holdOn && android.os.SystemClock.elapsedRealtime() < holdUntil;
    }

    static final Runnable HOLD_EXPIRE = new Runnable() {
        public void run() {
            try {
                if (holdOn && !holdActive()) {
                    holdOn = false;
                    i("hold expired (no keep-alive from the wallpaper app)");
                }
                applyHold();
            } catch (Throwable t) {
                logOnce("holdExpire", t);
            }
        }
    };

    static final Runnable HOLD_APPLY = new Runnable() {
        public void run() {
            applyHold();
        }
    };

    static void setHold(boolean want, long ms, String why) {
        try {
            boolean was = holdActive();
            holdOn = want;
            if (want) holdUntil = android.os.SystemClock.elapsedRealtime() + ms;
            Handler h = mainH();
            h.removeCallbacks(HOLD_EXPIRE);
            if (want) h.postDelayed(HOLD_EXPIRE, ms + 200);
            if (was != holdActive()) i("hold " + (want ? "ON" : "OFF") + " (" + why + ")");
            h.post(HOLD_APPLY);
        } catch (Throwable t) {
            logOnce("setHold", t);
        }
    }

    /** Re-send the doze screen state through DreamService.updateDoze(); the hook below decides what the system gets. Main thread. */
    static void applyHold() {
        try {
            WeakReference<Object> r = dreamRef;
            Object svc = r == null ? null : r.get();
            if (svc == null || mUpdateDoze == null) return;
            mUpdateDoze.invoke(svc);
        } catch (Throwable t) {
            logOnce("applyHold", t);
        }
    }

    static void hookDozeState() {
        try {
            Class<?> ds = Class.forName("android.service.dreams.DreamService");
            fDozeState = ds.getDeclaredField("mDozeScreenState");
            fDozeState.setAccessible(true);
            mUpdateDoze = ds.getDeclaredMethod("updateDoze");
            mUpdateDoze.setAccessible(true);
            XposedHelpers.findAndHookMethod(ds, "updateDoze", new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        swapped.remove();
                        Object svc = p.thisObject;
                        if (svc == null || !"com.android.systemui.doze.DozeService".equals(svc.getClass().getName())) return;
                        WeakReference<Object> r = dreamRef;
                        if (r == null || r.get() != svc) dreamRef = new WeakReference<>(svc);
                        int st = fDozeState.getInt(svc);
                        int eff = st;
                        if ((st == ST_DOZE || st == ST_DOZE_SUSPEND) && on() && holdActive()) {
                            eff = ST_ON;
                            fDozeState.setInt(svc, ST_ON);
                            swapped.set(Integer.valueOf(st));
                        }
                        if (eff != lastSent) {
                            lastSent = eff;
                            if (on()) i("doze screen state asked=" + st + " sent=" + eff);
                        }
                    } catch (Throwable t) {
                        logOnce("H7b", t);
                    }
                }

                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        Integer st = swapped.get();
                        if (st != null) {
                            swapped.remove();
                            fDozeState.setInt(p.thisObject, st.intValue());
                        }
                    } catch (Throwable t) {
                        logOnce("H7a", t);
                    }
                }
            });
            i("H7 hooked DreamService.updateDoze");
        } catch (Throwable t) {
            logOnce("hookDozeState", t);
        }
    }

    // ---------------------------------------------------------------- H8: no status bar strip over the wallpaper in AOD
    // With the scrim transparent, the status bar window (old clock, icons) showed at the top of the AOD (owner photo
    // 2026-11-30 10:54). Samsung's own wallpaper-under-AOD code hides that window while asleep
    // (AODAmbientWallpaperHelper -> StatusBarWindowController.State.mIsAODAmbientWallpaperWakingUp=false -> height 1 px)
    // but only when the helper reports "ambient wallpaper mode". Report it while our wallpaper is under AOD.
    static void hookStatusBarStrip(ClassLoader cl) {
        try {
            XposedHelpers.findAndHookMethod("com.android.systemui.aod.AODAmbientWallpaperHelper", cl, "isAODAmbientWallpaperMode",
                    new XC_MethodHook() {
                        @Override
                        protected void afterHookedMethod(MethodHookParam p) {
                            try {
                                if (on() && !Boolean.TRUE.equals(p.getResult())) p.setResult(Boolean.TRUE);
                            } catch (Throwable t) {
                                logOnce("H8", t);
                            }
                        }
                    });
            i("H8 hooked AODAmbientWallpaperHelper.isAODAmbientWallpaperMode");
        } catch (Throwable t) {
            logOnce("hookStatusBarStrip", t);
        }
    }

    // ---------------------------------------------------------------- G: lockscreen_wallpaper guard
    static Context gctx;

    static final Runnable CHECK = new Runnable() {
        public void run() {
            try {
                Context c = gctx;
                if (c == null) return;
                if (!"1".equals(prop(PROP))) return;
                WallpaperInfo wi = WallpaperManager.getInstance(c).getWallpaperInfo();
                boolean o = wi != null && PKG_WP.equals(wi.getPackageName());
                if (o != ours) i("current wallpaper ours=" + o);
                ours = o;
                if (o && Settings.System.getInt(c.getContentResolver(), "lockscreen_wallpaper", 1) != 0) {
                    Settings.System.putInt(c.getContentResolver(), "lockscreen_wallpaper", 0);
                    i("lockscreen_wallpaper reset to 0");
                }
            } catch (Throwable t) {
                logOnce("guard", t);
            }
        }
    };

    static void startGuard(Context c) {
        gctx = c;
        HandlerThread ht = new HandlerThread("infinity-hooks");
        ht.start();
        final Handler h = new Handler(ht.getLooper());
        guard = h;
        c.getContentResolver().registerContentObserver(Settings.System.getUriFor("lockscreen_wallpaper"), false,
                new ContentObserver(h) {
                    @Override
                    public void onChange(boolean selfChange) {
                        h.post(CHECK);
                    }
                });
        c.registerReceiver(new BroadcastReceiver() {
            @Override
            public void onReceive(Context ctx, Intent intent) {
                h.post(CHECK);
            }
        }, new IntentFilter(Intent.ACTION_WALLPAPER_CHANGED), null, h);
        try {
            // Android 14: a receiver for a non-system action must state exported or not (0x2 = Context.RECEIVER_EXPORTED;
            // the sender is the wallpaper app, a different uid).
            c.registerReceiver(new BroadcastReceiver() {
                @Override
                public void onReceive(Context ctx, Intent intent) {
                    try {
                        if (intent.getBooleanExtra("on", false)) {
                            if (on()) setHold(true, 150000, "wallpaper app");
                        } else {
                            setHold(false, 0, "wallpaper app");
                        }
                    } catch (Throwable t) {
                        logOnce("holdRx", t);
                    }
                }
            }, new IntentFilter(ACTION_HOLD), null, h, 0x2);
        } catch (Throwable t) {
            logOnce("holdRxRegister", t);
        }
        h.post(CHECK);
        h.postDelayed(new Runnable() {
            public void run() {
                CHECK.run();
                h.postDelayed(this, 60000);
            }
        }, 60000);
    }

    // ---------------------------------------------------------------- debug view-tree dump (only with dump prop)
    static void dumpShade(String why) {
        try {
            View root = shadeView == null ? null : shadeView.get();
            if (root == null) return;
            int[] n = {0};
            i("DUMP " + why + " shade=" + root.getClass().getSimpleName() + " " + root.getWidth() + "x" + root.getHeight());
            walk(root, 0, n);
        } catch (Throwable t) {
            logOnce("dump", t);
        }
    }

    static void walk(View v, int depth, int[] n) {
        if (n[0] > 200 || depth > 9) return;
        String cn = v.getClass().getSimpleName();
        Drawable bg = v.getBackground();
        boolean vis = v.getVisibility() == View.VISIBLE;
        boolean interesting = bg != null || v.getAlpha() < 1f
                || cn.matches(".*(Scrim|Reveal|AOD|Wallpaper|Backdrop|Dim|Black).*");
        if (vis && interesting) {
            n[0]++;
            String c = bg instanceof ColorDrawable ? String.format("#%08x", ((ColorDrawable) bg).getColor())
                    : bg == null ? "-" : bg.getClass().getSimpleName();
            i("  ".substring(0, 0) + depth + " " + cn + " alpha=" + v.getAlpha() + " bg=" + c + " " + v.getWidth() + "x" + v.getHeight());
        }
        if (v instanceof ViewGroup && vis) {
            ViewGroup g = (ViewGroup) v;
            for (int k = 0; k < g.getChildCount(); k++) walk(g.getChildAt(k), depth + 1, n);
        }
    }
}
