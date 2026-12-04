"""One-command rebuild:  python port/build.py
smali (original engine, patched) + small Java + resources -> build/infinity-wallpaper.apk
No Gradle. Tools: jdk17 javac/keytool, apktool jar (embedded smali assembler), SDK build-tools 35 (d8, aapt2, zipalign, apksigner).
Heavy steps run at BELOW_NORMAL priority."""
import os, sys, shutil, subprocess, pathlib, zipfile, json, re

PORT = pathlib.Path(__file__).resolve().parent
BUILD = PORT.parent / "build"
ASSETS = PORT.parent / "assets"
# videos of the custom/ wallpapers, shipped uncompressed in res/raw (MediaPlayer reads them via openRawResourceFd): res name -> source
RAW_VIDEOS = {}
JDK = pathlib.Path(r"E:\tools\jdk17")
SDK = pathlib.Path(r"E:\android-sdk")
BT = SDK / "build-tools" / "35.0.0"
ANDROID_JAR = SDK / "platforms" / "android-34" / "android.jar"
APKTOOL = pathlib.Path(r"E:\tools\apktool\apktool_3.0.3.jar")
KEYSTORE = BUILD / "debug.keystore"
OUT_APK = BUILD / "infinity-wallpaper.apk"
BELOW_NORMAL = 0x00004000

ENV = dict(os.environ)
ENV["JAVA_HOME"] = str(JDK)
ENV["PATH"] = str(JDK / "bin") + os.pathsep + ENV["PATH"]


def run(cmd, **kw):
    cmd = [str(c) for c in cmd]
    print("+", " ".join(cmd)[:200])
    r = subprocess.run(cmd, env=ENV, creationflags=BELOW_NORMAL, capture_output=True, text=True, **kw)
    if r.stdout.strip():
        print(r.stdout.strip()[-3000:])
    if r.returncode != 0:
        print(r.stderr.strip()[-4000:])
        sys.exit(f"FAILED ({r.returncode}): {cmd[0]}")
    return r


def rmtree(p):
    p = pathlib.Path(p)
    if p.exists():
        shutil.rmtree(str(p))


def package(ambient, dexdir, smali_dex, out_apk):
    # 4. resources: stage original shaders / ASTC (byte-identical) / thumbnails + our xml
    stage = BUILD / "res"
    rmtree(stage)
    for d in ("raw", "drawable-nodpi", "drawable-xxxhdpi", "xml", "values"):
        (stage / d).mkdir(parents=True)
    ids = []
    raw_ids = {"color_fragment_shader": 0x7f110001, "color_vertex_shader": 0x7f110002, "particle_fragment_shader": 0x7f110007,
               "particle_vertex_shader": 0x7f110008, "simple_texture_fragment_shader": 0x7f110009,
               "simple_texture_vertex_shader": 0x7f11000a, "texture_fragment_shader": 0x7f11000b,
               "texture_vertext_shader": 0x7f11000c}
    for name, rid in raw_ids.items():
        src = (ASSETS / "shaders" / f"{name}.glsl").read_bytes()
        if name == "simple_texture_fragment_shader":
            # Samsung's bitmap path delivered premultiplied texels; the tangram blend is (ONE, ONE_MINUS_SRC_ALPHA).
            # Raw ASTC is straight alpha, so premultiply here (the only shader change).
            s = src.decode("latin-1")
            old = "gl_FragColor =maskColor*u_OverallAlpha;"
            assert old in s
            s = s.replace(old, "maskColor.rgb *= maskColor.a;\n    " + old)
            src = s.encode("latin-1")
        (stage / "raw" / f"{name}.glsl").write_bytes(src)
        ids.append(f"com.infinity.wallpaper:raw/{name} = 0x{rid:08x}")
    tex_ids = {"infinity_lockscreen_background": 0x7f080358, "infinity_lockscreen_background_blue": 0x7f080359,
               "infinity_lockscreen_background_gold": 0x7f08035a, "infinity_lockscreen_background_orchid": 0x7f08035b,
               "infinity_lockscreen_background_pink": 0x7f08035c, "infinity_lockscreen_background_silver": 0x7f08035d,
               "infinity_lockscreen_effect": 0x7f08035e, "infinity_lockscreen_effect_blue": 0x7f08035f,
               "infinity_lockscreen_effect_gold": 0x7f080360, "infinity_lockscreen_effect_orchid": 0x7f080361,
               "infinity_lockscreen_effect_pink": 0x7f080362, "infinity_lockscreen_effect_silver": 0x7f080363}
    for name, rid in tex_ids.items():
        shutil.copyfile(ASSETS / "textures_astc" / f"{name}.astc", stage / "drawable-nodpi" / f"{name}.astc")
        ids.append(f"com.infinity.wallpaper:drawable/{name} = 0x{rid:08x}")
    for name, src in RAW_VIDEOS.items():
        shutil.copyfile(src, stage / "raw" / f"{name}.mp4")
    for jpg in (PORT / "res" / "drawable-nodpi").glob("*.jpg"):
        shutil.copyfile(jpg, stage / "drawable-nodpi" / jpg.name)
    for jpg in (ASSETS / "thumbnails").glob("keyguard_default_wallpaper_thumbnail*.jpg"):
        shutil.copyfile(jpg, stage / "drawable-xxxhdpi" / jpg.name)
    for x in (PORT / "res" / "xml").glob("*.xml"):
        xml = x.read_text(encoding="utf-8")
        if not ambient:
            # AMBIENT_WALLPAPER is signature|preinstalled: WallpaperManagerService refuses to set any wallpaper
            # whose XML says supportsAmbientMode=true unless the package is preinstalled/privileged.
            xml = "".join(l for l in xml.splitlines(True) if "supportsAmbientMode" not in l)
            pass
        (stage / "xml" / x.name).write_text(xml, encoding="utf-8", newline="\n")
    shutil.copyfile(PORT / "res" / "values" / "strings.xml", stage / "values" / "strings.xml")
    stable = BUILD / "stable-ids.txt"
    stable.write_text("\n".join(ids) + "\n")

    flat = BUILD / "res.zip"
    if flat.exists():
        flat.unlink()
    run([BT / "aapt2.exe", "compile", "--dir", stage, "-o", flat])
    base = BUILD / "base.apk"
    run([BT / "aapt2.exe", "link", "-o", base, "-I", ANDROID_JAR, "--manifest", PORT / "AndroidManifest.xml",
         "--stable-ids", stable, "--min-sdk-version", "26", "--target-sdk-version", "34",
         "--version-code", "1", "--version-name", "1.0", "-0", ".astc", "-0", ".mp4", "--output-text-symbols", BUILD / "R.txt", flat])

    # 5. add dex files (keep per-entry compression: resources.arsc must stay stored), align, sign
    unsigned = BUILD / "unsigned.apk"
    with zipfile.ZipFile(base) as zin, zipfile.ZipFile(unsigned, "w") as zout:
        for info in zin.infolist():
            zout.writestr(info, zin.read(info.filename), compress_type=info.compress_type)
        zout.write(dexdir / "classes.dex", "classes.dex", zipfile.ZIP_DEFLATED)
        zout.write(smali_dex, "classes2.dex", zipfile.ZIP_DEFLATED)
    aligned = BUILD / "aligned.apk"
    if aligned.exists():
        aligned.unlink()
    run([BT / "zipalign.exe", "-f", "-p", "4", unsigned, aligned])
    if not KEYSTORE.exists():
        run([JDK / "bin" / "keytool.exe", "-genkeypair", "-keystore", KEYSTORE, "-storepass", "android", "-keypass", "android",
             "-alias", "androiddebugkey", "-keyalg", "RSA", "-keysize", "2048", "-validity", "10000",
             "-dname", "CN=Android Debug,O=Android,C=US"])
    if out_apk.exists():
        out_apk.unlink()
    run([BT / "apksigner.bat", "sign", "--ks", KEYSTORE, "--ks-pass", "pass:android", "--key-pass", "pass:android",
         "--ks-key-alias", "androiddebugkey", "--min-sdk-version", "26", "--out", out_apk, aligned])
    run([BT / "apksigner.bat", "verify", "--print-certs", out_apk])

    print("OK", out_apk, out_apk.stat().st_size, "bytes", "(ambient)" if ambient else "")


def main():
    BUILD.mkdir(exist_ok=True)
    # 1. smali: fresh import of the original + patches
    # port/smali in this repository is already patched; the two steps only run when a fresh decode is present
    if (PORT.parent / "decomp").exists():
        run([sys.executable, PORT / "prepare_smali.py"])
        run([sys.executable, PORT / "patch_smali.py"])

    # 2. assemble smali -> classes2.dex
    tools_out = BUILD / "tools"
    tools_out.mkdir(exist_ok=True)
    run([JDK / "bin" / "javac.exe", "-cp", APKTOOL, "-d", tools_out, PORT / "tools" / "Assemble.java"])
    smali_dex = BUILD / "smali.dex"
    run([JDK / "bin" / "java.exe", "-cp", f"{APKTOOL};{tools_out}", "Assemble", PORT / "smali", smali_dex, "26"])

    # 3. Java -> classes.dex
    cls = BUILD / "javaclasses"
    rmtree(cls)
    cls.mkdir()
    srcs = [str(p) for p in (PORT / "java").rglob("*.java")]
    run([JDK / "bin" / "javac.exe", "-source", "8", "-target", "8", "-Xlint:-options", "-bootclasspath", ANDROID_JAR,
         "-d", cls] + srcs)
    jar = BUILD / "java.jar"
    run([JDK / "bin" / "jar.exe", "cf", jar, "-C", cls, "."])
    dexdir = BUILD / "javadex"
    rmtree(dexdir)
    dexdir.mkdir()
    run([BT / "d8.bat", "--min-api", "26", "--lib", ANDROID_JAR, "--output", dexdir, jar])

    package(False, dexdir, smali_dex, BUILD / "infinity-wallpaper.apk")
    package(True, dexdir, smali_dex, BUILD / "infinity-wallpaper-ambient.apk")


if __name__ == "__main__":
    main()
