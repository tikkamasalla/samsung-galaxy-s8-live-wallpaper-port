package com.infinity.wallpaper;

import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.Display;

/**
 * THE one class that decides when each of the five engine commands is sent. Samsung's SystemUI
 * (KeyguardViewMediator / AODUiController) sent them through the hidden
 * WallpaperManager.sendWallpaperCommand(String, Bundle); here they are derived from public signals.
 * To use system-level senders on the S23 Ultra, replace this class (or only the Sink) -- nothing else
 * in the app knows about the mapping.
 *
 * Primary source = the three stock commands the S23 system already delivers to Engine.onCommand
 * (Compat.onSystemCommand); the public broadcasts are fallbacks. Every transition is delivered ONCE, in order:
 * a tiny state machine (NONE / ASLEEP / LOCK / HOME) drops a command whose state is already current, so the
 * same event arriving from two sources (goingtosleep + ACTION_SCREEN_OFF) produces one engine command.
 *
 *   android.wallpaper.goingtosleep  | ACTION_SCREEN_OFF | display OFF      -> SLEEP_LOCK
 *   display STATE_DOZE / DOZE_SUSPEND (AOD up)                              -> SLEEP_LOCK (if not yet sent), then AOD_START
 *   ACTION_TIME_TICK while in AOD                                           -> WAKE_AOD   (Samsung: AOD minute tick)
 *   android.wallpaper.wakingup | ACTION_SCREEN_ON                           -> WAKE_LOCK if KeyguardManager.isKeyguardLocked() else ACTION_UNLOCK
 *   android.wallpaper.keyguardgoingaway | ACTION_USER_PRESENT               -> ACTION_UNLOCK
 *   Engine.onAmbientModeChanged(true / false)                               -> as screen-off+AOD / as screen-on
 */
public final class CommandDriver {
    private static final String TAG = "InfinityDriver";

    public static final String SLEEP_LOCK = "SLEEP_LOCK";
    public static final String AOD_START = "AOD_START";
    public static final String WAKE_AOD = "WAKE_AOD";
    public static final String WAKE_LOCK = "WAKE_LOCK";
    public static final String ACTION_UNLOCK = "ACTION_UNLOCK";

    /** Where the commands go. Default sink is Engine.onCommand(...) of the running engine. */
    public interface Sink {
        void send(String command);

        /** AOD entered (true) or left because the display went OFF (false): keep / release the GL thread (Android reports visible=false in doze). */
        default void aodVisible(boolean on) {}

        /** Draw the current state once more (display just entered STATE_DOZE: the panel listens now). */
        default void redraw() {}
    }

    /** Sent by the SystemUI module (com.infinity.hooks) when Samsung's AOD begins; the display listener stays as fallback. */
    static final String ACTION_AOD_BEGIN = "com.infinity.wallpaper.AOD_BEGIN";

    private final Context mContext;
    private final Sink mSink;
    private final Handler mMain = new Handler(Looper.getMainLooper());
    private static final int ST_NONE = 0, ST_ASLEEP = 1, ST_LOCK = 2, ST_HOME = 3;
    private int mState = ST_NONE;
    private volatile boolean mAod;
    private long mAodBeginAt;
    private boolean mStarted;
    private int mDispState = Display.STATE_UNKNOWN;
    private long mAodMinute = -1; // wall-clock minute of the last AOD_START / WAKE_AOD: one WAKE_AOD per minute

    /**
     * "Glow hold" (2026-12-03). On the S23 Ultra the panel's low-power AOD mode shows the dark glow band as a hard-edged
     * block, while the normal panel mode (the first ~4 s after the power key) shows it right. So while the glow is visible
     * the SystemUI module keeps the display in STATE_ON during doze, and drops to the low-power state once the glow has
     * faded (Samsung's AOD_OFF_DELAY alarm, battery only) or AOD ends. This class is the source of truth for "glow visible":
     * it tells the module with ACTION_HOLD on=true at AOD_START and at every minute tick (keep-alive: the module's hold
     * expires 150 s after the last one), and on=false when the glow fades or AOD ends.
     */
    static final String ACTION_HOLD = "com.infinity.hooks.HOLD";
    static final String ACTION_BG_OFF = "com.android.systemui.infinity.ACTION_AOD_BG_OFF";
    private boolean mGlow;
    private boolean mPlugged;

    public CommandDriver(Context context, Sink sink) {
        mContext = context;
        mSink = sink;
    }

    private final BroadcastReceiver mReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent intent) {
            String a = intent.getAction();
            if (a == null) return;
            switch (a) {
                case Intent.ACTION_SCREEN_OFF:
                    sleep();
                    syncDisplay();
                    break;
                case Intent.ACTION_SCREEN_ON:
                    wake();
                    break;
                case Intent.ACTION_USER_PRESENT:
                    unlock();
                    break;
                case Intent.ACTION_TIME_TICK:
                    onTick();
                    break;

                default:
                    break;
            }
        }
    };

    /** Separate receiver: it is registered exported (the sender is SystemUI), the system-broadcast one is not. */
    private final BroadcastReceiver mAodBegin = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent intent) {
            // DozeService.startAlwaysOnDisplay ran. Only meaningful right after screen off; startAod() drops a duplicate.
            if (mAod) return;
            if (mState == ST_ASLEEP) {
                Log.d(TAG, "AOD_BEGIN from SystemUI");
                startAod();
            } else {
                // the sleep broadcast is still in the queue (it can arrive after this one): remember, sleep() starts AOD
                mAodBeginAt = android.os.SystemClock.uptimeMillis();
                Log.d(TAG, "AOD_BEGIN before sleep, pending");
            }
        }
    };

    /** Mirrors GalaxyWallpaperService's own receiver: the glow fades when the alarm fires in AOD and the phone is not charging. */
    private final BroadcastReceiver mGlowRx = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent intent) {
            String a = intent.getAction();
            if (Intent.ACTION_BATTERY_CHANGED.equals(a)) {
                mPlugged = intent.getIntExtra("plugged", 0) != 0;
            } else if (ACTION_BG_OFF.equals(a)) {
                if (mAod && !mPlugged && mGlow) {
                    mGlow = false;
                    Log.d(TAG, "glow off (alarm): release hold after the fade");
                    mMain.postDelayed(new Runnable() {
                        @Override public void run() {
                            if (!mGlow) notifyHold(false);
                        }
                    }, 900); // the fade itself takes 617 ms and must still be drawn in the normal panel mode
                }
            }
        }
    };

    private void notifyHold(boolean on) {
        try {
            mContext.sendBroadcast(new Intent(ACTION_HOLD).setPackage("com.android.systemui").putExtra("on", on));
        } catch (Exception e) {
            Log.w(TAG, "notifyHold failed: " + e);
        }
    }

    private final DisplayManager.DisplayListener mDisplayListener = new DisplayManager.DisplayListener() {
        @Override public void onDisplayAdded(int displayId) {}
        @Override public void onDisplayRemoved(int displayId) {}
        @Override public void onDisplayChanged(int displayId) {
            if (displayId == Display.DEFAULT_DISPLAY) syncDisplay();
        }
    };

    public void start() {
        if (mStarted) return;
        mStarted = true;
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_SCREEN_OFF);
        f.addAction(Intent.ACTION_SCREEN_ON);
        f.addAction(Intent.ACTION_USER_PRESENT);
        f.addAction(Intent.ACTION_TIME_TICK);
        Compat.registerReceiver(mContext, mReceiver, f);
        Compat.registerExportedReceiver(mContext, mAodBegin, new IntentFilter(ACTION_AOD_BEGIN));
        IntentFilter g = new IntentFilter(ACTION_BG_OFF);
        g.addAction(Intent.ACTION_BATTERY_CHANGED);
        Intent sticky = Compat.registerReceiver(mContext, mGlowRx, g);
        if (sticky != null && Intent.ACTION_BATTERY_CHANGED.equals(sticky.getAction())) mPlugged = sticky.getIntExtra("plugged", 0) != 0;
        DisplayManager dm = (DisplayManager) mContext.getSystemService(Context.DISPLAY_SERVICE);
        if (dm != null) dm.registerDisplayListener(mDisplayListener, mMain);
    }

    public void stop() {
        if (!mStarted) return;
        mStarted = false;
        try { mContext.unregisterReceiver(mReceiver); } catch (Exception ignored) {}
        try { mContext.unregisterReceiver(mAodBegin); } catch (Exception ignored) {}
        try { mContext.unregisterReceiver(mGlowRx); } catch (Exception ignored) {}
        DisplayManager dm = (DisplayManager) mContext.getSystemService(Context.DISPLAY_SERVICE);
        if (dm != null) dm.unregisterDisplayListener(mDisplayListener);
    }

    /** WallpaperService.Engine.onAmbientModeChanged: only fires if the system grants ambient mode. */
    public void onAmbientModeChanged(boolean ambient) {
        if (ambient) {
            sleep();
            startAod();
        } else {
            wake();
        }
    }

    /**
     * Stock commands delivered to Engine.onCommand on One UI 6.1 (called from the patched engine onCommand).
     * Returns true when the action was one of them (the engine then skips its own switch).
     */
    public boolean onSystemCommand(String action) {
        if ("android.wallpaper.goingtosleep".equals(action)) {
            Log.d(TAG, "system " + action);
            sleep();
            return true;
        } else if ("android.wallpaper.wakingup".equals(action)) {
            Log.d(TAG, "system " + action);
            wake();
            return true;
        } else if ("android.wallpaper.keyguardgoingaway".equals(action)) {
            Log.d(TAG, "system " + action);
            unlock();
            return true;
        }
        return false;
    }

    // ---- mapping ----

    public boolean isAod() {
        return mAod;
    }

    private int displayState() {
        DisplayManager dm = (DisplayManager) mContext.getSystemService(Context.DISPLAY_SERVICE);
        Display d = dm == null ? null : dm.getDisplay(Display.DEFAULT_DISPLAY);
        return d == null ? Display.STATE_UNKNOWN : d.getState();
    }

    /**
     * AOD minute tick. Samsung holds the panel in STATE_DOZE only for ~0.5-3 s around each tick, otherwise DOZE_SUSPEND where
     * nothing reaches the panel, and ACTION_TIME_TICK can be delivered late (measured up to 6 s) or not before the next wake.
     * So WAKE_AOD is played whenever the panel is in DOZE and the wall-clock minute is new, whichever of the tick broadcast and
     * the display's DOZE entry (syncDisplay) is seen first.
     */
    private void onTick() {
        if (!mAod) return;
        int ds = displayState();
        // STATE_ON while in AOD = the module is holding the normal panel mode for the glow: the tick is played as on the S8+
        if (ds == Display.STATE_DOZE || ds == Display.STATE_ON) wakeAodIfNewMinute();
        if (mGlow) notifyHold(true); // keep-alive
    }

    private boolean wakeAodIfNewMinute() {
        long m = System.currentTimeMillis() / 60000L;
        if (m == mAodMinute) return false;
        mAodMinute = m;
        send(WAKE_AOD);
        return true;
    }

    private void syncDisplay() {
        int s = displayState();
        if (s == Display.STATE_UNKNOWN) return;
        int prev = mDispState;
        mDispState = s;
        if (prev != s) Log.d(TAG, "display state " + prev + " -> " + s + " aod=" + mAod);
        if (s == Display.STATE_DOZE || s == Display.STATE_DOZE_SUSPEND) {
            sleep();
            boolean wasAod = mAod;
            startAod();
            if (wasAod && s == Display.STATE_DOZE && prev != Display.STATE_DOZE) {
                // the panel is listening again: land a frame now (the new minute's WAKE_AOD, else a plain redraw)
                if (!wakeAodIfNewMinute()) {
                    Log.d(TAG, "display -> DOZE, redraw");
                    mSink.redraw();
                }
            }
        } else if (s == Display.STATE_OFF) {
            if (mAod) endAod();
            sleep();
        }
        // STATE_ON is deliberately ignored: ACTION_SCREEN_OFF is delivered while the display still reads ON, and
        // treating that as a wake produced SLEEP_LOCK + WAKE_LOCK 2-3 ms apart. Wake comes from wakingup / SCREEN_ON.
    }

    private void sleep() {
        if (mState == ST_ASLEEP) return;
        mState = ST_ASLEEP;
        send(SLEEP_LOCK);
        if (android.os.SystemClock.uptimeMillis() - mAodBeginAt < 3000) {
            mAodBeginAt = 0;
            Log.d(TAG, "pending AOD_BEGIN, start AOD");
            startAod();
        }
    }

    private void startAod() {
        if (mAod) return;
        mAod = true;
        mAodMinute = System.currentTimeMillis() / 60000L;
        AodKeepAlive.setAod(true);
        mSink.aodVisible(true);
        send(AOD_START);
        mGlow = true; // AOD_START always shows the glow (renderer.onScreenOff -> showSmoke)
        notifyHold(true);
    }

    /** AOD over because the display went OFF (a wake / unlock gets its visible=true from the framework). */
    private void endAod() {
        mAod = false;
        if (mGlow) { mGlow = false; notifyHold(false); }
        AodKeepAlive.setAod(false);
        mSink.aodVisible(false);
    }

    private void wake() {
        if (mState == ST_LOCK || mState == ST_HOME) return; // already awake: second source of the same event
        leaveAod();
        KeyguardManager km = (KeyguardManager) mContext.getSystemService(Context.KEYGUARD_SERVICE);
        boolean locked = km != null && km.isKeyguardLocked();
        mState = locked ? ST_LOCK : ST_HOME;
        send(locked ? WAKE_LOCK : ACTION_UNLOCK);
    }

    private void unlock() {
        if (mState == ST_HOME || mState == ST_ASLEEP) return; // already home, or screen off (wake decides)
        leaveAod();
        mState = ST_HOME;
        send(ACTION_UNLOCK);
    }

    private void leaveAod() {
        if (mGlow) { mGlow = false; notifyHold(false); }
        mAod = false;
        AodKeepAlive.setAod(false);
    }

    /** Delivers a command verbatim to the engine (also used by the debug receiver). */
    public void send(String command) {
        Log.d(TAG, "send " + command);
        mSink.send(command);
    }
}
