package com.infinity.wallpaper;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.service.wallpaper.WallpaperService;
import android.util.Log;
import android.view.Display;
import android.view.SurfaceHolder;

import java.util.ArrayList;
import java.util.List;

/**
 * Test wallpaper for measuring what the PANEL really shows (a screen capture cannot: it shows what was composed).
 *
 * 1. Chart (default): 28 rows grey / red / green / blue x 16 levels, for a camera photo.
 * 2. Solid colour:   adb shell am broadcast -a com.infinity.wallpaper.CALIB -p com.infinity.wallpaper --ei solid 0x202020
 * 3. Photometer sweep, no camera and no person needed: the phone's own light sensor sits UNDER the display, so it sees the
 *    light of the pixels above it. The sweep shows full-screen patches (black, level, black, level ...) and logs the mean
 *    sensor readings per patch as "PHOTO ..." lines. Running the same sweep with the panel in its normal mode and in its
 *    Always On Display low-power mode gives the low-power mode's tone curve relative to the normal one.
 *      am broadcast -a com.infinity.wallpaper.CALIB -p com.infinity.wallpaper --es sweep NAME [--ez hold true]
 *    hold=true keeps the SystemUI module's "glow hold" alive (display STATE_ON while dozing) for the whole sweep.
 *    Back to the chart: --es chart 1
 */
public class CalibrationWallpaper extends WallpaperService {
    static final String TAG = "InfinityCalib";
    static final String ACTION = "com.infinity.wallpaper.CALIB";
    static final int[] LEVELS = {0, 4, 8, 12, 16, 24, 32, 40, 48, 64, 80, 96, 128, 160, 208, 255};
    static final int[] SWEEP = {8, 16, 24, 32, 48, 64, 96, 128, 160, 192, 224, 255};
    static final String[] CH = {"K", "R", "G", "B"};
    static final int ROWS = 28;
    static final int[] SENSOR_TYPES = {Sensor.TYPE_LIGHT, 65587 /* Samsung light_cct */, 65578 /* Samsung light_ir */};

    @Override
    public Engine onCreateEngine() {
        return new ChartEngine();
    }

    class ChartEngine extends Engine implements SensorEventListener {
        final Handler h = new Handler(Looper.getMainLooper());
        int solid = -1;                 // -1 = chart, else 0xRRGGBB
        PowerManager.WakeLock cpu, drawLock;
        // sweep state
        final List<int[]> steps = new ArrayList<>();   // {channel, level}; channel -1 = black reference
        int stepIdx = -1;
        String sweepName = "";
        boolean sweepHold;
        boolean collecting;
        final double[][] sum = new double[SENSOR_TYPES.length][8];
        final int[] cnt = new int[SENSOR_TYPES.length];
        boolean rxOn;

        final BroadcastReceiver rx = new BroadcastReceiver() {
            @Override
            public void onReceive(Context c, Intent i) {
                try {
                    if (i.hasExtra("solid")) {
                        stopSweep();
                        solid = i.getIntExtra("solid", 0) & 0xffffff;
                        redraw();
                    } else if (i.hasExtra("chart")) {
                        stopSweep();
                        solid = -1;
                        redraw();
                    } else if (i.hasExtra("sweep")) {
                        startSweep(i.getStringExtra("sweep"), i.getBooleanExtra("hold", false));
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "rx failed: " + t);
                }
            }
        };

        @Override
        public void onCreate(SurfaceHolder sh) {
            super.onCreate(sh);
            if (isPreview()) return;
            try {
                PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
                cpu = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "InfinityCalib:cpu");
                drawLock = pm.newWakeLock(0x80, "InfinityCalib:draw"); // DRAW_WAKE_LOCK: display DOZE instead of DOZE_SUSPEND
                Compat.registerExportedReceiver(CalibrationWallpaper.this, rx, new IntentFilter(ACTION));
                rxOn = true;
            } catch (Throwable t) {
                Log.w(TAG, "init failed: " + t);
            }
        }

        @Override
        public void onDestroy() {
            stopSweep();
            if (rxOn) {
                try {
                    unregisterReceiver(rx);
                } catch (Throwable ignored) { }
            }
            super.onDestroy();
        }

        @Override
        public void onSurfaceChanged(SurfaceHolder sh, int format, int w, int hh) {
            draw(sh);
        }

        @Override
        public void onSurfaceRedrawNeeded(SurfaceHolder sh) {
            draw(sh);
        }

        @Override
        public void onVisibilityChanged(boolean visible) {
            if (visible) draw(getSurfaceHolder());
        }

        void redraw() {
            draw(getSurfaceHolder());
        }

        // ---------------------------------------------------------------- sweep
        void startSweep(String name, boolean hold) {
            stopSweep();
            sweepName = name == null ? "" : name;
            sweepHold = hold;
            steps.clear();
            for (int ch = 0; ch < 4; ch++) {
                for (int lv : SWEEP) {
                    steps.add(new int[]{-1, 0});
                    steps.add(new int[]{ch, lv});
                }
            }
            steps.add(new int[]{-1, 0});
            long total = steps.size() * 1500L + 5000L;
            if (cpu != null) cpu.acquire(total);
            if (drawLock != null) drawLock.acquire(total);
            SensorManager sm = (SensorManager) getSystemService(Context.SENSOR_SERVICE);
            StringBuilder found = new StringBuilder();
            for (int t : SENSOR_TYPES) {
                Sensor s = sm.getDefaultSensor(t);
                if (s == null) {
                    for (Sensor x : sm.getSensorList(Sensor.TYPE_ALL)) if (x.getType() == t) s = x;
                }
                if (s != null) {
                    sm.registerListener(this, s, SensorManager.SENSOR_DELAY_FASTEST, h);
                    found.append(t).append(':').append(s.getName()).append("; ");
                }
            }
            Log.i(TAG, "PHOTO start name=" + sweepName + " steps=" + steps.size() + " hold=" + hold + " display=" + displayState()
                    + " sensors=" + found);
            stepIdx = -1;
            next.run();
        }

        void stopSweep() {
            h.removeCallbacks(next);
            h.removeCallbacks(collect);
            h.removeCallbacks(finish);
            if (stepIdx >= 0 || collecting) {
                try {
                    ((SensorManager) getSystemService(Context.SENSOR_SERVICE)).unregisterListener(this);
                } catch (Throwable ignored) { }
            }
            stepIdx = -1;
            collecting = false;
            try {
                if (cpu != null && cpu.isHeld()) cpu.release();
                if (drawLock != null && drawLock.isHeld()) drawLock.release();
            } catch (Throwable ignored) { }
        }

        int displayState() {
            try {
                return ((DisplayManager) getSystemService(Context.DISPLAY_SERVICE)).getDisplay(Display.DEFAULT_DISPLAY).getState();
            } catch (Throwable t) {
                return -1;
            }
        }

        /** Show the next patch, let panel and sensor settle, then collect. */
        final Runnable next = new Runnable() {
            @Override
            public void run() {
                stepIdx++;
                if (stepIdx >= steps.size()) {
                    Log.i(TAG, "PHOTO done name=" + sweepName);
                    solid = -1;
                    redraw();
                    stopSweep();
                    return;
                }
                int[] s = steps.get(stepIdx);
                int v = s[1];
                solid = s[0] < 0 ? 0 : s[0] == 0 ? (v << 16 | v << 8 | v) : s[0] == 1 ? v << 16 : s[0] == 2 ? v << 8 : v;
                redraw();
                if (sweepHold && stepIdx % 20 == 0) {
                    try {
                        sendBroadcast(new Intent(CommandDriver.ACTION_HOLD).setPackage("com.android.systemui").putExtra("on", true));
                    } catch (Throwable ignored) { }
                }
                h.postDelayed(collect, 600);
            }
        };

        final Runnable collect = new Runnable() {
            @Override
            public void run() {
                for (int a = 0; a < sum.length; a++) {
                    cnt[a] = 0;
                    for (int b = 0; b < 8; b++) sum[a][b] = 0;
                }
                collecting = true;
                h.postDelayed(finish, 900);
            }
        };

        final Runnable finish = new Runnable() {
            @Override
            public void run() {
                collecting = false;
                int[] s = steps.get(stepIdx);
                StringBuilder sb = new StringBuilder("PHOTO name=" + sweepName + " i=" + stepIdx + " ch=" + (s[0] < 0 ? "ref" : CH[s[0]])
                        + " lv=" + s[1] + " ds=" + displayState());
                for (int a = 0; a < sum.length; a++) {
                    sb.append(" | t").append(SENSOR_TYPES[a]).append(" n=").append(cnt[a]);
                    if (cnt[a] > 0) {
                        for (int b = 0; b < 8; b++) sb.append(' ').append(String.format(java.util.Locale.US, "%.3f", sum[a][b] / cnt[a]));
                    }
                }
                Log.i(TAG, sb.toString());
                next.run();
            }
        };

        @Override
        public void onSensorChanged(SensorEvent e) {
            if (!collecting) return;
            int t = e.sensor.getType();
            for (int a = 0; a < SENSOR_TYPES.length; a++) {
                if (SENSOR_TYPES[a] == t) {
                    cnt[a]++;
                    for (int b = 0; b < 8 && b < e.values.length; b++) sum[a][b] += e.values[b];
                }
            }
        }

        @Override
        public void onAccuracyChanged(Sensor sensor, int accuracy) { }

        // ---------------------------------------------------------------- drawing
        void draw(SurfaceHolder sh) {
            Canvas c = null;
            try {
                c = sh.lockCanvas();
                if (c == null) return;
                if (solid >= 0) {
                    c.drawColor(0xff000000 | solid);
                    return;
                }
                int w = c.getWidth(), hgt = c.getHeight();
                c.drawColor(0xff000000);
                Paint p = new Paint();
                Paint line = new Paint();
                line.setColor(0xffffffff);
                Paint txt = new Paint(Paint.ANTI_ALIAS_FLAG);
                txt.setColor(0xffffffff);
                float rowH = hgt / (float) ROWS;
                float colW = w / (float) LEVELS.length;
                txt.setTextSize(rowH * 0.5f);
                for (int r = 0; r < ROWS; r++) {
                    int ch = r % 4;
                    float top = r * rowH;
                    for (int i = 0; i < LEVELS.length; i++) {
                        int v = LEVELS[i];
                        int col = ch == 0 ? (0xff000000 | v << 16 | v << 8 | v)
                                : ch == 1 ? (0xff000000 | v << 16)
                                : ch == 2 ? (0xff000000 | v << 8)
                                : (0xff000000 | v);
                        p.setColor(col);
                        c.drawRect(i * colW, top, (i + 1) * colW, top + rowH, p);
                    }
                    c.drawRect(0, top, w, top + 2, line);
                    c.drawText(CH[ch] + (r / 4 + 1), 8, top + rowH * 0.7f, txt);
                }
                for (int i = 1; i < LEVELS.length; i++) c.drawRect(i * colW - 1, 0, i * colW + 1, hgt, line);
            } catch (Throwable t) {
                Log.w(TAG, "draw failed: " + t);
            } finally {
                if (c != null) {
                    try {
                        sh.unlockCanvasAndPost(c);
                    } catch (Throwable ignored) { }
                }
            }
        }
    }
}
