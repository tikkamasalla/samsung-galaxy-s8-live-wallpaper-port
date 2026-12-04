"""Applies the port patches to port/smali (run right after prepare_smali.py; build.py runs both).
Every replacement asserts it matched exactly the expected number of times, so a drift fails loudly.
PATCHES (file, what, why) is also read by build.py to write patches.json."""
import pathlib, re, json, sys

ROOT = pathlib.Path(__file__).resolve().parent / "smali" / "com" / "android" / "systemui" / "infinity"
C = "Lcom/infinity/wallpaper/Compat;"
PATCHES = []


def rd(rel):
    return (ROOT / rel).read_text(encoding="utf-8")


def wr(rel, text):
    (ROOT / rel).write_text(text, encoding="utf-8", newline="\n")


def rep(rel, old, new, what, why, count=1):
    t = rd(rel)
    n = t.count(old)
    assert n == count, f"{rel}: expected {count} of {old[:70]!r}, found {n}"
    wr(rel, t.replace(old, new))
    PATCHES.append({"file": "smali/com/android/systemui/infinity/" + rel.replace("\\", "/"), "what": what, "why": why})


def rep_re(rel, pattern, new, what, why, flags=re.S):
    t = rd(rel)
    t2, n = re.subn(pattern, new, t, count=1, flags=flags)
    assert n == 1, f"{rel}: pattern not found {pattern[:70]!r}"
    wr(rel, t2)
    PATCHES.append({"file": "smali/com/android/systemui/infinity/" + rel.replace("\\", "/"), "what": what, "why": why})


SVC = "GalaxyWallpaperService.smali"
ENG = "GalaxyWallpaperService$GalaxyWallpaperEngine.smali"
LPU = "Lcom/android/internal/widget/LockPatternUtils;"

# ---- GalaxyWallpaperService ----
rep_re(SVC,
       r"    \.line 91\n    new-instance v0, " + re.escape(LPU) + r".*?mLockPatternUtils:" + re.escape(LPU) + r"\n\n",
       "",
       "removed `new LockPatternUtils(context)` in onCreate",
       "internal class, not in the SDK; its only use (isLockScreenDisabled) is stubbed in Compat")
t = rd(SVC)
assert LPU in t
wr(SVC, t.replace(LPU, "Ljava/lang/Object;"))
PATCHES.append({"file": "smali/com/android/systemui/infinity/" + SVC,
                "what": "field mLockPatternUtils and access$500 retyped LockPatternUtils -> Object",
                "why": "keep the class free of any reference to the internal type (field is now always null)"})
# 2026-11-30: keep Samsung's original newWakeLock(DRAW_WAKE_LOCK=0x80). It needs only the
# WAKE_LOCK permission (DEVICE_POWER is for DOZE_WAKE_LOCK 0x40). While held in doze it makes
# PowerManagerService use display state DOZE instead of DOZE_SUSPEND, so the AOD frames
# (AOD_START 2100 ms, WAKE_AOD / glow-off 620 ms, SLEEP_LOCK 500 ms) actually reach the panel.
# The earlier swap to PARTIAL_WAKE_LOCK left a stale / half-updated glow on the panel.

# Owner decision 2026-11-30: on battery the AOD glow fades after 5 minutes instead of Samsung's 60 seconds
# (plugged in it still never fades, as in the original).
rep(SVC, "    const-wide/32 v0, 0xea60\n\n    sput-wide v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->AOD_OFF_DELAY:J",
    "    const-wide/32 v0, 0x493e0\n\n    sput-wide v0, Lcom/android/systemui/infinity/GalaxyWallpaperService;->AOD_OFF_DELAY:J",
    "AOD_OFF_DELAY 60000 ms -> 300000 ms",
    "owner wants the AOD glow to stay 5 minutes on battery before fading")
rep(SVC, "invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;",
    "invoke-static {v1, v2, v0}, " + C + "->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;",
    "registerReceiver -> Compat.registerReceiver (RECEIVER_NOT_EXPORTED)",
    "targetSdk 34 throws SecurityException for unflagged registerReceiver of non-system actions")
rep(SVC, "invoke-static {v0, v2, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;",
    "invoke-static {v0, v2, v1, v3}, " + C + "->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;",
    "PendingIntent.getBroadcast -> Compat.getBroadcast (adds FLAG_IMMUTABLE + setPackage)",
    "targetSdk 31+ requires an explicit mutability flag")
rep(SVC, "invoke-virtual {v0, v1, v2, v3, v4}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V",
    "invoke-static {v0, v1, v2, v3, v4}, " + C + "->setExact(Landroid/app/AlarmManager;IJLandroid/app/PendingIntent;)V",
    "AlarmManager.setExact -> Compat.setExact (falls back to set() without SCHEDULE_EXACT_ALARM)",
    "exact alarms are permission-gated on Android 12+")
rep(SVC, "invoke-static {v0, v1, p1, v2}, Landroid/provider/Settings$System;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z",
    "invoke-static {v0, v1, p1, v2}, " + C + "->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z",
    "Settings.System.putStringForUser(edge_lighting_wallpaper_color) -> Compat no-op",
    "hidden API + WRITE_SETTINGS signature access; only feeds Samsung Edge Lighting")

# ---- engine ----
rep_re(ENG,
       r"    iget-object v0, p0, [^\n]*this\$0:[^\n]*\n\n    # getter for: Lcom/android/systemui/infinity/GalaxyWallpaperService;->mLockPatternUtils.*?"
       r"invoke-virtual \{v0, v1\}, " + re.escape(LPU) + r"->isLockScreenDisabled\(I\)Z\n\n    move-result v0\n",
       "    invoke-static {}, " + C + "->isLockScreenDisabled()Z\n\n    move-result v0\n",
       "init(): LockPatternUtils.isLockScreenDisabled(KeyguardUpdateMonitor.getCurrentUser()) -> Compat.isLockScreenDisabled() (false)",
       "internal classes; no public equivalent")
rep(ENG, "    .line 141\n    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->init()V\n",
    "    iget-object v0, p0, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;\n\n"
    "    invoke-static {p0, v0}, " + C + "->attach(Landroid/service/wallpaper/WallpaperService$Engine;Landroid/content/Context;)V\n\n"
    "    .line 141\n    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;->init()V\n",
    "engine onCreate: attach the public-signal command driver + debug receiver (Compat.attach)",
    "new command delivery paths; original onCommand untouched")
t = rd(ENG)
assert "onAmbientModeChanged" not in t
t = t.rstrip("\n") + """


.method public onDestroy()V
    .registers 2

    invoke-static {p0}, """ + C + """->detach(Landroid/service/wallpaper/WallpaperService$Engine;)V

    invoke-super {p0}, Lcom/android/systemui/infinity/OpenGLES2WallpaperService$OpenGLES2Engine;->onDestroy()V

    return-void
.end method

.method public onAmbientModeChanged(ZJ)V
    .registers 4

    invoke-static {p0, p1}, """ + C + """->onAmbientModeChanged(Landroid/service/wallpaper/WallpaperService$Engine;Z)V

    return-void
.end method
"""
wr(ENG, t)
PATCHES.append({"file": "smali/com/android/systemui/infinity/" + ENG,
                "what": "added onDestroy (detach driver) and onAmbientModeChanged(ZJ) override forwarding to CommandDriver",
                "why": "requirement 6 (ambient mode) and receiver cleanup"})

# ---- GLWallpaperService ----
rep("GLWallpaperService.smali",
    "invoke-static {v0, v1, v2, v3}, Landroid/provider/Settings$System;->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z",
    "invoke-static {v0, v1, v2, v3}, " + C + "->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z",
    "Settings.System.putIntForUser(support_aod_infinity) -> Compat no-op",
    "hidden API + WRITE_SETTINGS signature access; only told Samsung's AOD host the wallpaper supports AOD")

# ---- TextResourceReader ----
rep("common/TextResourceReader.smali",
    "Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V", C + "->closeQuietly(Ljava/lang/AutoCloseable;)V",
    "libcore IoUtils.closeQuietly -> Compat.closeQuietly", "libcore is non-SDK (hidden API)", count=6)

# ---- TextureHelper: ASTC through plain GL ----
rep_re("common/TextureHelper.smali",
       r"\.method public static loadTexture\(Landroid/content/Context;I\)I.*?\.end method",
       ".method public static loadTexture(Landroid/content/Context;I)I\n    .registers 3\n\n"
       "    invoke-static {p0, p1}, Lcom/infinity/wallpaper/AstcTexture;->load(Landroid/content/Context;I)I\n\n"
       "    move-result v0\n\n    return v0\n.end method",
       "loadTexture body replaced by AstcTexture.load (glCompressedTexImage2D with ASTC block format read from the file header)",
       "requirement 2: Samsung's BitmapFactory ASTC decode does not exist on stock Android")

# ---- gyro ----
G = "GalaxyGyroRenderer.smali"
rep(G, "    const v1, 0x1002b\n\n    if-ne v0, v1, :cond_100\n",
    "    invoke-static {v0}, " + C + "->isGyroType(I)Z\n\n    move-result v0\n\n    if-eqz v0, :cond_100\n",
    "onSensorChanged: accept sensor type 65579 OR TYPE_GYROSCOPE (Compat.isGyroType)",
    "requirement 4; maths after the check is unchanged")
rep(G, "    const v1, 0x1002b\n\n    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;\n",
    "    invoke-static {v0}, " + C + "->getGyroSensor(Landroid/hardware/SensorManager;)Landroid/hardware/Sensor;\n",
    "onSurfaceCreated: sensor lookup 65579, else TYPE_GYROSCOPE (Compat.getGyroSensor)",
    "requirement 4")

rep(G, "    invoke-virtual {v1, p0, v2, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z\n",
    "    invoke-static {v1, p0, v2}, " + C + "->registerGyro(Landroid/hardware/SensorManager;Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)Z\n",
    "beginSensing (LOCK: SENSOR_DELAY_UI, HOME: SENSOR_DELAY_NORMAL): registerListener -> Compat.registerGyro (20000 us, maxReportLatency 0)",
    "S23 sensor honours the 66667/200000 us request and batches in bursts of 3; the engine integrates per event, so deliver every ~20 ms like the S8+", count=2)

# ---- keyboard cover ----
rep("GalaxyRenderer.smali",
    "    iget v1, v0, Landroid/content/res/Configuration;->semMobileKeyboardCovered:I\n",
    "    const/4 v1, 0x0\n",
    "Configuration.semMobileKeyboardCovered read replaced by constant 0",
    "Samsung-only Configuration field (keyboard-cover accessory); 0 = not covered = the common case")

# ---- GL error sampling (the original never calls glGetError) ----
rep("GalaxyRenderer.smali",
    "    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyRenderer;->drawParticles()V\n\n    .line 180\n    return-void\n",
    "    invoke-direct {p0}, Lcom/android/systemui/infinity/GalaxyRenderer;->drawParticles()V\n\n    invoke-static {}, " + C + "->checkGl()V\n\n    .line 180\n    return-void\n",
    "onDrawFrame: call Compat.checkGl() at the end of every frame (samples glGetError every 30th frame, logs tag InfinityGL)",
    "evidence only: the original engine never checks GL errors")

# ---- preview engines (picker) must not touch the single-engine state ----
# The original engine keeps renderer / mode / GLAnimatorManager in service- and process-wide singletons: it assumes exactly
# one engine (Samsung's picker never instantiated the wallpaper service for preview). Android's picker creates a second,
# preview engine of the same service; that replaced mRenderer and starved the real engine (measured: commands delivered,
# frame never changed). Preview engines now only paint the thumbnail (Compat.drawPreview).
ENGBASE = "Landroid/service/wallpaper/WallpaperService$Engine;"
ENGCLS = "Lcom/android/systemui/infinity/GalaxyWallpaperService$GalaxyWallpaperEngine;"
ISPREV = ("    invoke-virtual {p0}, " + ENGBASE + "->isPreview()Z\n\n    move-result v0\n\n"
          "    if-eqz v0, :infinity_real\n\n")
REAL = "\n    :infinity_real\n"
DRAW = ("    iget-object v0, p0, " + ENGCLS + "->this$0:Lcom/android/systemui/infinity/GalaxyWallpaperService;\n\n"
        "    invoke-static {p0, v0}, " + C + "->drawPreview(Landroid/service/wallpaper/WallpaperService$Engine;Landroid/content/Context;)V\n\n")
WHY = "same-service preview engine from the Android picker must not replace the real engine's renderer / GL state"


def guard(sig, preview_code):
    t = rd(ENG)
    pat = r"(\.method public " + re.escape(sig) + r"\n    \.registers \d+\n(?:    \.param[^\n]*\n)*\n)"
    m = re.search(pat, t)
    assert m, sig
    wr(ENG, t[:m.end()] + ISPREV + preview_code + REAL + "\n" + t[m.end():])
    PATCHES.append({"file": "smali/com/android/systemui/infinity/" + ENG, "what": "preview guard at the top of " + sig, "why": WHY})


guard("onCreate(Landroid/view/SurfaceHolder;)V",
      "    invoke-super {p0, p1}, " + ENGBASE + "->onCreate(Landroid/view/SurfaceHolder;)V\n\n    return-void\n")
guard("onVisibilityChanged(Z)V",
      "    invoke-super {p0, p1}, " + ENGBASE + "->onVisibilityChanged(Z)V\n\n" + DRAW + "    return-void\n")
guard("onOffsetsChanged(FFFFII)V", "    return-void\n")
guard("onTouchEvent(Landroid/view/MotionEvent;)V", "    return-void\n")
guard("onCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;", "    const/4 v0, 0x0\n\n    return-object v0\n")
guard("onDestroy()V", "    invoke-super {p0}, " + ENGBASE + "->onDestroy()V\n\n    return-void\n")
t = rd(ENG)
t = t.rstrip("\n") + """

.method public onSurfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 6

""" + DRAW + """    return-void
.end method

.method public onSurfaceRedrawNeeded(Landroid/view/SurfaceHolder;)V
    .registers 4

""" + DRAW + """    return-void
.end method
"""
wr(ENG, t)
PATCHES.append({"file": "smali/com/android/systemui/infinity/" + ENG,
                "what": "added onSurfaceChanged / onSurfaceRedrawNeeded forwarding to Compat.drawPreview (no-op for the real engine)",
                "why": "paint the thumbnail on preview engines"})

# ---- S23 app fixes (2026-11-30): stock command mapping + full-screen cover ----
rep(ENG, "    :infinity_real\n\n    .line 213\n",
    "    :infinity_real\n\n"
    "    invoke-static {p0, p1}, " + C + "->onSystemCommand(Landroid/service/wallpaper/WallpaperService$Engine;Ljava/lang/String;)Z\n\n"
    "    move-result v0\n\n    if-eqz v0, :infinity_notsys\n\n    const/4 v0, 0x0\n\n    return-object v0\n\n    :infinity_notsys\n\n"
    "    .line 213\n",
    "onCommand: after the preview guard, Compat.onSystemCommand consumes android.wallpaper.goingtosleep / wakingup / keyguardgoingaway and feeds CommandDriver",
    "S23 delivers only these three stock commands; the five-command switch below is untouched")
COVER = "    invoke-static {v6}, " + C + "->cover(F)F\n\n    move-result v6\n"
rep("GalaxyRenderer.smali", "    div-float v6, v2, v5\n", "    div-float v6, v2, v5\n\n" + COVER,
    "drawBackground and drawSmoke: multiple = Compat.cover(mRatio/0.48648) (clamped to >= 1)",
    "taller-than-design screens (S23 1440x3088) left ~50 px bands because the quad kept the 2960 px design height; cover scales it up, centre-cropped", count=2)
rep("GalaxyRenderer.smali",
    "    div-float/2addr v0, v2\n\n    const/high16 v2, 0x3f800000    # 1.0f\n\n    sub-float/2addr v0, v2\n",
    "    div-float/2addr v0, v2\n\n    invoke-static {v0}, " + C + "->cover(F)F\n\n    move-result v0\n\n    const/high16 v2, 0x3f800000    # 1.0f\n\n    sub-float/2addr v0, v2\n",
    "drawParticles: landScale ratio clamped with Compat.cover",
    "keeps the particle cloud the same size relative to the tangram as on the design screen")

# ---- S23 AOD frames (2026-11-30): keep GL alive while the driver is in AOD ----
rep(ENG, "    :infinity_real\n\n    .line 199\n",
    "    :infinity_real\n\n"
    "    invoke-static {p0, p1}, " + C + "->effectiveVisible(Landroid/service/wallpaper/WallpaperService$Engine;Z)Z\n\n"
    "    move-result p1\n\n"
    "    .line 199\n",
    "onVisibilityChanged (real engine): visible = Compat.effectiveVisible(engine, visible), true while the driver is in AOD",
    "Android 14 reports visible=false in every non-ON display state; GLEngine.onVisibilityChanged(false) then pauses the GLSurfaceView and the GLAnimatorManager so AOD_START / WAKE_AOD never draw. Outside AOD the value is unchanged")

if __name__ == "__main__":
    (ROOT.parents[5] / "build").mkdir(exist_ok=True)
    (ROOT.parents[5] / "build" / "patches_smali.json").write_text(json.dumps(PATCHES, indent=1), encoding="utf-8")
    print(len(PATCHES), "smali patches applied")
