package com.infinity.wallpaper;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.hardware.Sensor;
import android.hardware.SensorManager;
import android.opengl.GLES20;
import android.os.Build;
import android.service.wallpaper.WallpaperService;
import android.util.Log;
import android.view.SurfaceHolder;

import java.util.IdentityHashMap;
import java.util.Map;

/** Stand-ins for the hidden / privileged calls the SystemUI engine made. Called from patched smali. */
public final class Compat {
    private static final String TAG = "InfinityCompat";
    private static final int SAMSUNG_GYRO_INTERRUPT = 0x1002b; // 65579

    private Compat() {}

    // Settings.System.put*ForUser needs WRITE_SETTINGS-level signature access: no-op.
    // Both writes only fed Samsung's AOD host (support_aod_infinity) and Edge Lighting colour.
    public static boolean putIntForUser(ContentResolver cr, String name, int value, int userHandle) {
        Log.d(TAG, "skip Settings.System.putIntForUser " + name + "=" + value);
        return false;
    }

    public static boolean putStringForUser(ContentResolver cr, String name, String value, int userHandle) {
        Log.d(TAG, "skip Settings.System.putStringForUser " + name + "=" + value);
        return false;
    }

    // LockPatternUtils.isLockScreenDisabled(KeyguardUpdateMonitor.getCurrentUser()): no public equivalent.
    // Engine init() already requires KeyguardManager.isKeyguardLocked(), so assume the lock screen exists.
    public static boolean isLockScreenDisabled() {
        return false;
    }

    // libcore.io.IoUtils.closeQuietly is non-SDK.
    public static void closeQuietly(AutoCloseable c) {
        if (c != null) {
            try {
                c.close();
            } catch (RuntimeException e) {
                throw e;
            } catch (Exception ignored) {
            }
        }
    }

    // Receivers / pending intents / alarms need explicit flags on targetSdk 34.
    public static Intent registerReceiver(Context c, BroadcastReceiver r, IntentFilter f) {
        if (Build.VERSION.SDK_INT >= 33) return c.registerReceiver(r, f, Context.RECEIVER_NOT_EXPORTED);
        return c.registerReceiver(r, f);
    }

    static Intent registerExportedReceiver(Context c, BroadcastReceiver r, IntentFilter f) {
        if (Build.VERSION.SDK_INT >= 33) return c.registerReceiver(r, f, Context.RECEIVER_EXPORTED);
        return c.registerReceiver(r, f);
    }

    public static PendingIntent getBroadcast(Context c, int req, Intent i, int flags) {
        i.setPackage(c.getPackageName());
        return PendingIntent.getBroadcast(c, req, i, flags | PendingIntent.FLAG_IMMUTABLE);
    }

    /** AlarmManager.setExact needs SCHEDULE_EXACT_ALARM on 12+; fall back to an inexact alarm. */
    public static void setExact(AlarmManager am, int type, long when, PendingIntent pi) {
        try {
            if (Build.VERSION.SDK_INT >= 31 && !am.canScheduleExactAlarms()) {
                am.set(type, when, pi);
            } else {
                am.setExact(type, when, pi);
            }
        } catch (SecurityException e) {
            Log.w(TAG, "exact alarm denied, using inexact", e);
            am.set(type, when, pi);
        }
    }

    // Gyro: Samsung interrupt gyro first, standard gyroscope otherwise.
    public static Sensor getGyroSensor(SensorManager sm) {
        Sensor s = sm.getDefaultSensor(SAMSUNG_GYRO_INTERRUPT);
        if (s == null) s = sm.getDefaultSensor(Sensor.TYPE_GYROSCOPE);
        Log.d(TAG, "gyro sensor = " + s);
        return s;
    }

    /**
     * The engine integrates tilt per EVENT (gyroData += value/10), so the delivery rate is part of its feel. The S8+ sensor
     * (type 65579) ignored the requested 200000/66667 us and delivered one event per ~20 ms; the S23 Ultra honours it and
     * batches (bursts of 3 every ~58 ms). Ask for 20 ms with no batching: ~50 Hz, each event delivered as sampled.
     */
    public static boolean registerGyro(SensorManager sm, android.hardware.SensorEventListener l, Sensor s) {
        boolean ok = sm.registerListener(l, s, 20000, 0);
        Log.d(TAG, "registerGyro 20000us latency 0 -> " + ok);
        return ok;
    }

    public static boolean isGyroType(int type) {
        return type == SAMSUNG_GYRO_INTERRUPT || type == Sensor.TYPE_GYROSCOPE;
    }

    // GL error sampling for verification (the original engine never calls glGetError).
    private static int sFrame;
    private static int sErrors;

    public static void checkGl() {
        AodKeepAlive.onFrame();
        sFrame++;
        if (sFrame > 120 && sFrame % 30 != 0) return;
        int e;
        int guard = 0;
        while ((e = GLES20.glGetError()) != GLES20.GL_NO_ERROR && guard++ < 8) {
            sErrors++;
            if (sErrors <= 20) Log.e("InfinityGL", "GL error 0x" + Integer.toHexString(e) + " at frame " + sFrame);
        }
        if (sFrame % 300 == 0 || sFrame == 1) Log.d("InfinityGL", "frames=" + sFrame + " glErrors=" + sErrors);
    }

    // Preview engines (the system picker instantiates the service a second time) only paint the thumbnail; see patch_smali.py.
    private static final Map<String, Bitmap> THUMBS = new java.util.HashMap<>();

    public static void drawPreview(WallpaperService.Engine e, Context c) {
        if (!e.isPreview()) {
            SurfaceHolder rh = e.getSurfaceHolder();
            if (rh != null) Log.d(TAG, "engine surface frame = " + rh.getSurfaceFrame().width() + "x" + rh.getSurfaceFrame().height());
            return;
        }
        SurfaceHolder h = e.getSurfaceHolder();
        if (h == null || h.getSurface() == null || !h.getSurface().isValid()) return;
        Canvas cv = null;
        try {
            cv = h.lockCanvas();
            if (cv == null) return;
            Bitmap b = thumbnail(c);
            cv.drawColor(0xff000000);
            if (b != null) {
                float s = Math.max(cv.getWidth() / (float) b.getWidth(), cv.getHeight() / (float) b.getHeight());
                Matrix m = new Matrix();
                m.postScale(s, s);
                m.postTranslate((cv.getWidth() - b.getWidth() * s) / 2f, (cv.getHeight() - b.getHeight() * s) / 2f);
                cv.drawBitmap(b, m, null);
            }
        } catch (Exception ex) {
            Log.w(TAG, "preview draw failed", ex);
        } finally {
            if (cv != null) {
                try { h.unlockCanvasAndPost(cv); } catch (Exception ignored) {}
            }
        }
    }

    private static synchronized Bitmap thumbnail(Context c) {
        String cls = c.getClass().getSimpleName(); // InfinityWallpaperOrchid
        Bitmap b = THUMBS.get(cls);
        if (b == null) {
            String colour = cls.replace("InfinityWallpaper", "").toLowerCase();
            String res = "keyguard_default_wallpaper_thumbnail" + (colour.equals("black") || colour.isEmpty() ? "" : "_" + colour);
            int id = c.getResources().getIdentifier(res, "drawable", c.getPackageName());
            if (id != 0) {
                BitmapFactory.Options o = new BitmapFactory.Options();
                o.inSampleSize = 2;
                b = BitmapFactory.decodeResource(c.getResources(), id, o);
                if (b != null) THUMBS.put(cls, b);
            }
        }
        return b;
    }

    // Engine <-> command driver.
    private static final class Attached {
        CommandDriver driver;
        DebugCmdReceiver debug;
        Context context;
    }

    private static final Map<WallpaperService.Engine, Attached> DRIVERS = new IdentityHashMap<>();

    public static void attach(final WallpaperService.Engine engine, Context context) {
        if (engine.isPreview()) return;
        final Attached a = new Attached();
        CommandDriver d = new CommandDriver(context, new CommandDriver.Sink() {
            @Override
            public void send(String command) {
                engine.onCommand(command, 0, 0, 0, null, false);
            }

            @Override
            public void aodVisible(boolean on) {
                AodKeepAlive.aodVisible(engine, on);
            }

            @Override
            public void redraw() {
                AodKeepAlive.requestRender(engine);
            }
        });
        d.start();
        a.driver = d;
        a.context = context;
        a.debug = new DebugCmdReceiver(d);
        a.debug.register(context);
        synchronized (DRIVERS) {
            DRIVERS.put(engine, a);
        }
        AodKeepAlive.register(engine, d);
        Log.d(TAG, "driver attached");
    }

    public static void detach(WallpaperService.Engine engine) {
        Attached a;
        synchronized (DRIVERS) {
            a = DRIVERS.remove(engine);
        }
        AodKeepAlive.unregister(engine);
        if (a != null) {
            a.driver.stop();
            try {
                a.context.unregisterReceiver(a.debug);
            } catch (Exception ignored) {
            }
        }
    }

    /** Patched Engine.onCommand: the stock android.wallpaper.* commands become driver transitions. true = consumed. */
    public static boolean onSystemCommand(WallpaperService.Engine engine, String action) {
        if (action != null && action.startsWith("infinity.touch:")) {
            // lock-screen touches, forwarded by the SystemUI module (Android gives a wallpaper no touches while the keyguard shows)
            try {
                String[] f = action.split(":");
                long now = android.os.SystemClock.uptimeMillis();
                android.view.MotionEvent ev = android.view.MotionEvent.obtain(now, now, Integer.parseInt(f[1]),
                        Float.parseFloat(f[2]), Float.parseFloat(f[3]), 0);
                engine.onTouchEvent(ev);
                ev.recycle();
            } catch (Throwable t) {
                android.util.Log.w("InfinityCompat", "touch command failed: " + t);
            }
            return true;
        }
        if (action == null || !action.startsWith("android.wallpaper.")) return false;
        Attached a;
        synchronized (DRIVERS) {
            a = DRIVERS.get(engine);
        }
        return a != null && a.driver.onSystemCommand(action);
    }

    /**
     * Design canvas is 1440x2960 (aspect 0.48648). The engine sized the background/smoke quads and the particle cloud by
     * mRatio / 0.48648, i.e. it kept the image at its design pixel height; on a taller screen (S23: 1440x3088, ratio 0.9586)
     * that leaves bands. Clamping the ratio at 1 scales the image to cover (centre crop in x, never stretched).
     */
    public static float cover(float ratioOverDesign) {
        return Math.max(ratioOverDesign, 1.0f);
    }

    /** Patched GalaxyWallpaperEngine.onVisibilityChanged (real engine): see AodKeepAlive. */
    public static boolean effectiveVisible(WallpaperService.Engine engine, boolean visible) {
        return AodKeepAlive.effectiveVisible(engine, visible);
    }

    public static void onAmbientModeChanged(WallpaperService.Engine engine, boolean ambient) {
        Attached a;
        synchronized (DRIVERS) {
            a = DRIVERS.get(engine);
        }
        Log.d(TAG, "onAmbientModeChanged " + ambient + " driver=" + (a != null));
        if (a != null) a.driver.onAmbientModeChanged(ambient);
    }
}
