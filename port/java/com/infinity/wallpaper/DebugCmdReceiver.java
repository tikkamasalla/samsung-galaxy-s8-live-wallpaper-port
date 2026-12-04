package com.infinity.wallpaper;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.util.Log;

/**
 * Debug entry: adb shell am broadcast -a com.infinity.wallpaper.CMD --es cmd WAKE_LOCK
 * (cmd is one of SLEEP_LOCK AOD_START WAKE_AOD WAKE_LOCK ACTION_UNLOCK). Registered while an engine is alive.
 */
final class DebugCmdReceiver extends BroadcastReceiver {
    static final String ACTION = "com.infinity.wallpaper.CMD";
    private final CommandDriver mDriver;

    DebugCmdReceiver(CommandDriver driver) {
        mDriver = driver;
    }

    void register(Context c) {
        Compat.registerExportedReceiver(c, this, new IntentFilter(ACTION));
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        String cmd = intent.getStringExtra("cmd");
        Log.d("InfinityDebug", "CMD broadcast cmd=" + cmd);
        if (cmd == null) return;
        mDriver.send(cmd);
    }
}
