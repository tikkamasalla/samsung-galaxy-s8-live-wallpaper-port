"""One-time import of the original smali into port/smali (kept for provenance; build.py does not run it).
Copies com.android.systemui.infinity (minus preview/, Brown, Purple) and com.altamirasoft.glanimationutil
from decomp/, then repairs the odex-quickened leftovers baksmali could not emit."""
import re, shutil, pathlib
SRC = pathlib.Path(__file__).resolve().parent.parent / "decomp"
DST = pathlib.Path(__file__).resolve().parent / "smali"
if DST.exists():
    shutil.rmtree(DST)
inf_src = SRC / "smali/com/android/systemui/infinity"
inf_dst = DST / "com/android/systemui/infinity"
def ignore(d, names):
    out = []
    for n in names:
        if n == "preview" or n.startswith("InfinityWallpaperBrown") or n.startswith("InfinityWallpaperPurple"):
            out.append(n)
    return out
shutil.copytree(inf_src, inf_dst, ignore=ignore)
shutil.copytree(SRC / "smali2/com/altamirasoft/glanimationutil", DST / "com/altamirasoft/glanimationutil")
n_ret = n_quick = 0
for f in DST.rglob("*.smali"):
    t = f.read_text(encoding="utf-8")
    o = t
    t, a = re.subn(r"    #disallowed odex opcode\n    #return-void-no-barrier\n    nop\n", "    return-void\n", t)
    t, b = re.subn(r"    #disallowed odex opcode\n    #invoke-virtual-quick \{(v\d+)\}, vtable@15\n    nop\n",
                   r"    invoke-virtual {\1}, Lcom/android/systemui/infinity/GalaxyWallpaperService$Mode;->ordinal()I\n", t)
    if t != o:
        f.write_text(t, encoding="utf-8", newline="\n")
    n_ret += a; n_quick += b
print("return-void fixed", n_ret, "ordinal() fixed", n_quick)
left = [str(f) for f in DST.rglob("*.smali") if "disallowed odex" in f.read_text(encoding="utf-8")]
print("leftover odex markers:", left)
