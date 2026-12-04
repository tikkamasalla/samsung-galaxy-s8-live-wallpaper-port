"""Test helper (not part of the product): builds a throwaway APK that re-applies the Moto's backed-up static wallpaper PNG
to home + lock via WallpaperManager.setStream, installs it, runs it, uninstalls it.
Usage: python restore_wallpaper.py <serial> <png>"""
import os, sys, subprocess, shutil, zipfile, pathlib

SER, PNG = sys.argv[1], pathlib.Path(sys.argv[2])
W = pathlib.Path(r"E:\infinity-wp\build\restore")
if W.exists():
    shutil.rmtree(str(W))
(W / "src").mkdir(parents=True)
(W / "res" / "raw").mkdir(parents=True)
shutil.copyfile(PNG, W / "res" / "raw" / "wp.png")
(W / "src" / "RestoreActivity.java").write_text("""package com.infinity.wprestore;
import android.app.Activity;
import android.app.WallpaperManager;
import android.os.Bundle;
import android.util.Log;
import java.io.InputStream;
public class RestoreActivity extends Activity {
    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            int id = getResources().getIdentifier("wp", "raw", getPackageName());
            InputStream in = getResources().openRawResource(id);
            int r = WallpaperManager.getInstance(this).setStream(in, null, true,
                    WallpaperManager.FLAG_SYSTEM | WallpaperManager.FLAG_LOCK);
            Log.d("WPRestore", "setStream id=" + r);
        } catch (Exception e) { Log.e("WPRestore", "failed", e); }
        finish();
    }
}
""", encoding="utf-8")
(W / "AndroidManifest.xml").write_text("""<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.infinity.wprestore">
    <uses-sdk android:minSdkVersion="26" android:targetSdkVersion="34" />
    <uses-permission android:name="android.permission.SET_WALLPAPER" />
    <application android:label="wprestore">
        <activity android:name="RestoreActivity" android:exported="true" android:theme="@android:style/Theme.NoDisplay">
            <intent-filter><action android:name="android.intent.action.MAIN" /><category android:name="android.intent.category.LAUNCHER" /></intent-filter>
        </activity>
    </application>
</manifest>
""", encoding="utf-8")
JDK = pathlib.Path(r"E:\tools\jdk17")
BT = pathlib.Path(r"E:\android-sdk\build-tools\35.0.0")
AJ = pathlib.Path(r"E:\android-sdk\platforms\android-34\android.jar")
ADB = r"E:\tools\scrcpy\adb.exe"
env = dict(os.environ, JAVA_HOME=str(JDK), PATH=str(JDK / "bin") + os.pathsep + os.environ["PATH"])


def run(*c):
    r = subprocess.run([str(x) for x in c], env=env, capture_output=True, text=True, creationflags=0x4000)
    print(r.stdout.strip()[-400:], r.stderr.strip()[-400:])
    if r.returncode:
        sys.exit("failed: " + str(c[0]))


(W / "cls").mkdir()
run(JDK / "bin" / "javac.exe", "-source", "8", "-target", "8", "-Xlint:-options", "-bootclasspath", AJ, "-d", W / "cls", W / "src" / "RestoreActivity.java")
run(JDK / "bin" / "jar.exe", "cf", W / "c.jar", "-C", W / "cls", ".")
(W / "dex").mkdir()
run(BT / "d8.bat", "--min-api", "26", "--lib", AJ, "--output", W / "dex", W / "c.jar")
run(BT / "aapt2.exe", "compile", "--dir", W / "res", "-o", W / "res.zip")
run(BT / "aapt2.exe", "link", "-o", W / "base.apk", "-I", AJ, "--manifest", W / "AndroidManifest.xml", "--min-sdk-version", "26",
    "--target-sdk-version", "34", W / "res.zip")
with zipfile.ZipFile(W / "base.apk") as zi, zipfile.ZipFile(W / "u.apk", "w") as zo:
    for i in zi.infolist():
        zo.writestr(i, zi.read(i.filename), compress_type=i.compress_type)
    zo.write(W / "dex" / "classes.dex", "classes.dex", zipfile.ZIP_DEFLATED)
run(BT / "zipalign.exe", "-f", "-p", "4", W / "u.apk", W / "a.apk")
run(BT / "apksigner.bat", "sign", "--ks", r"E:\infinity-wp\build\debug.keystore", "--ks-pass", "pass:android", "--key-pass", "pass:android",
    "--out", W / "restore.apk", W / "a.apk")
run(ADB, "-s", SER, "install", "-r", W / "restore.apk")
run(ADB, "-s", SER, "shell", "am", "start", "-n", "com.infinity.wprestore/.RestoreActivity")
