package com.infinity.wallpaper;

import android.service.wallpaper.WallpaperService;
import android.util.Log;

import java.util.IdentityHashMap;
import java.util.Map;

/**
 * Always On Display visibility for every engine of this app (theme-agnostic: nothing here knows a service, colour or theme).
 *
 * Why: Android 14 reports Engine visible=false in every display state but ON, and GLEngine.onVisibilityChanged(false)
 * pauses the GLSurfaceView and the GLAnimatorManager, so AOD_START / WAKE_AOD would never draw. While the command driver is in
 * AOD (after AOD_START, until wake / unlock / display OFF) the engine is told "visible" instead; each AOD burst then draws
 * (render-on-demand; the engine's own animations end by themselves) and goes idle. Outside AOD nothing changes.
 * Active only while the SystemUI module's kill switch (system property persist.infinity.hooks) is 1, because without the
 * module the wallpaper window is not on screen in doze.
 *
 * HOW A NEW WALLPAPER ENGINE OPTS IN: nothing, if it derives from GalaxyWallpaperService / GLWallpaperService and uses the
 * five-command state machine: Compat.attach(engine) creates the CommandDriver, which calls aodVisible()/redraw() here, and the
 * engine's onVisibilityChanged is patched once (patch_smali.py) to pass its argument through Compat.effectiveVisible(). A
 * separate engine class must do the same two things: call Compat.attach in onCreate and route onVisibilityChanged through
 * Compat.effectiveVisible. The kill switch and the module key on the package com.infinity.wallpaper, not on a theme.
 */
final class AodKeepAlive {
    private static final String TAG = "InfinityAod";

    /** Per-engine bookkeeping. */
    static final class State {
        final CommandDriver driver;
        boolean realVisible;   // what the framework last reported
        boolean effective;     // what the engine was last told
        boolean synthetic;     // inside a driver-made onVisibilityChanged call

        State(CommandDriver driver) {
            this.driver = driver;
        }
    }

    private static final Map<WallpaperService.Engine, State> STATES = new IdentityHashMap<>();
    private static volatile boolean sAod;
    private static volatile boolean sKeep;
    private static int sAodFrames;
    private static java.lang.reflect.Method sGetGl;

    private AodKeepAlive() {}

    static void register(WallpaperService.Engine engine, CommandDriver driver) {
        synchronized (STATES) {
            STATES.put(engine, new State(driver));
        }
    }

    static void unregister(WallpaperService.Engine engine) {
        synchronized (STATES) {
            STATES.remove(engine);
        }
    }

    private static State state(WallpaperService.Engine engine) {
        synchronized (STATES) {
            return STATES.get(engine);
        }
    }

    /** Driver entered / left AOD. The kill switch is read at each entry. */
    static void setAod(boolean on) {
        sAod = on;
        if (on) {
            sAodFrames = 0;
            sKeep = hooksOn();
        }
        Log.d(TAG, "aod=" + on + " keepAlive=" + (on && sKeep));
    }

    /** Per drawn frame (called from Compat.checkGl): one log line per frame for the first 600 of an AOD session, then every 100th. */
    static void onFrame() {
        if (!sAod) return;
        sAodFrames++;
        if (sAodFrames <= 600 || sAodFrames % 100 == 0) Log.d(TAG, "frame " + sAodFrames);
    }

    private static boolean hooksOn() {
        try {
            Class<?> c = Class.forName("android.os.SystemProperties");
            return "1".equals(c.getMethod("get", String.class, String.class).invoke(null, "persist.infinity.hooks", "0"));
        } catch (Throwable t) {
            Log.w(TAG, "hooksOn: " + t);
            return false;
        }
    }

    /** Value the engine should see for onVisibilityChanged(visible). */
    static boolean effectiveVisible(WallpaperService.Engine engine, boolean visible) {
        State a = state(engine);
        if (a == null) return visible;
        if (!a.synthetic) a.realVisible = visible;
        boolean eff = visible || (a.driver.isAod() && sKeep);
        if (eff != visible) Log.d(TAG, "visible=false kept as true (AOD)");
        a.effective = eff;
        return eff;
    }

    /** Driver entered AOD (on) or AOD ended with the display going OFF (off): bring the engine's visibility in line. */
    static void aodVisible(WallpaperService.Engine engine, boolean on) {
        State a = state(engine);
        if (a == null) return;
        if (a.realVisible) return;                     // framework says visible: nothing to override
        if (on && !sKeep) return;                      // module off: stock behaviour
        if (on == a.effective) return;
        a.synthetic = true;
        try {
            Log.d(TAG, "synthetic onVisibilityChanged(" + on + ")");
            engine.onVisibilityChanged(on);            // goes through effectiveVisible: the AOD flag decides the value
        } finally {
            a.synthetic = false;
        }
    }

    /** GLEngine.getGlSurfaceView().requestRender() (smali class, reached by reflection). */
    static void requestRender(WallpaperService.Engine engine) {
        try {
            if (sGetGl == null) sGetGl = engine.getClass().getMethod("getGlSurfaceView");
            Object v = sGetGl.invoke(engine);
            if (v instanceof android.opengl.GLSurfaceView) ((android.opengl.GLSurfaceView) v).requestRender();
        } catch (Exception e) {
            Log.w(TAG, "requestRender failed", e);
        }
    }
}
