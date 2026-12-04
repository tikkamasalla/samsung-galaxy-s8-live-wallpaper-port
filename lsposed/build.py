"""python lsposed/build.py  ->  build/infinity-hooks.apk
No Gradle: javac (compile-only against the Xposed API 82 stub jar) + d8 + aapt2 + zipalign + apksigner. Debug keystore reused."""
import os, sys, shutil, subprocess, pathlib, zipfile

HERE = pathlib.Path(__file__).resolve().parent
BUILD = HERE.parent / "build"
WORK = BUILD / "hooks"
JDK = pathlib.Path(r"E:\tools\jdk17")
BT = pathlib.Path(r"E:\android-sdk\build-tools\35.0.0")
ANDROID_JAR = pathlib.Path(r"E:\android-sdk\platforms\android-34\android.jar")
# api-82.jar could not be downloaded (jcenter/maven mirrors 404/502); this is a hand-written compile-only stub of the same signatures
XPOSED_API = HERE.parent / "tools" / "xposed-api-82-stub.jar"
KEYSTORE = BUILD / "debug.keystore"
OUT = BUILD / "infinity-hooks.apk"
BELOW_NORMAL = 0x00004000
ENV = dict(os.environ, JAVA_HOME=str(JDK))
ENV["PATH"] = str(JDK / "bin") + os.pathsep + ENV["PATH"]


def run(cmd):
    cmd = [str(c) for c in cmd]
    print("+", " ".join(cmd)[:180])
    r = subprocess.run(cmd, env=ENV, creationflags=BELOW_NORMAL, capture_output=True, text=True)
    if r.stdout.strip():
        print(r.stdout.strip()[-2000:])
    if r.returncode:
        print(r.stderr.strip()[-3000:])
        sys.exit(f"FAILED {cmd[0]}")


def main():
    if WORK.exists():
        shutil.rmtree(str(WORK))
    (WORK / "classes").mkdir(parents=True)
    srcs = [str(p) for p in (HERE / "src").rglob("*.java")]
    run([JDK / "bin" / "javac.exe", "-source", "8", "-target", "8", "-Xlint:-options",
         "-bootclasspath", ANDROID_JAR, "-classpath", XPOSED_API, "-d", WORK / "classes"] + srcs)
    jar = WORK / "hooks.jar"
    run([JDK / "bin" / "jar.exe", "cf", jar, "-C", WORK / "classes", "."])
    (WORK / "dex").mkdir()
    run([BT / "d8.bat", "--min-api", "26", "--lib", ANDROID_JAR, "--output", WORK / "dex", jar])
    flat = WORK / "res.zip"
    run([BT / "aapt2.exe", "compile", "--dir", HERE / "res", "-o", flat])
    base = WORK / "base.apk"
    run([BT / "aapt2.exe", "link", "-o", base, "-I", ANDROID_JAR, "--manifest", HERE / "AndroidManifest.xml",
         "--min-sdk-version", "26", "--target-sdk-version", "34", "--version-code", "1", "--version-name", "1.0", flat])
    unsigned = WORK / "unsigned.apk"
    with zipfile.ZipFile(base) as zin, zipfile.ZipFile(unsigned, "w") as zout:
        for info in zin.infolist():
            zout.writestr(info, zin.read(info.filename), compress_type=info.compress_type)
        zout.write(WORK / "dex" / "classes.dex", "classes.dex", zipfile.ZIP_DEFLATED)
        zout.write(HERE / "assets" / "xposed_init", "assets/xposed_init", zipfile.ZIP_DEFLATED)
    aligned = WORK / "aligned.apk"
    run([BT / "zipalign.exe", "-f", "-p", "4", unsigned, aligned])
    if OUT.exists():
        OUT.unlink()
    run([BT / "apksigner.bat", "sign", "--ks", KEYSTORE, "--ks-pass", "pass:android", "--key-pass", "pass:android",
         "--ks-key-alias", "androiddebugkey", "--min-sdk-version", "26", "--out", OUT, aligned])
    run([BT / "apksigner.bat", "verify", "--print-certs", OUT])
    print("OK", OUT, OUT.stat().st_size, "bytes")


if __name__ == "__main__":
    main()
