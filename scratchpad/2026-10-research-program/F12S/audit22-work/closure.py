# import closures (in-package) of chosen modules, by the sources' import lines (same module table as build11.py)
import re, pathlib, sys
pkg = pathlib.Path(sys.argv[1])
src = {}
for f in list(pkg.glob("F12S/**/*.lean")) + list(pkg.glob("*.lean")) + [p for d in ["Lumen","probe-tools","Generated","R6","R7","R8S","R8N","R9","R10","R11","R12","R13","R14","R15"] for p in pkg.glob(d + "/*.lean")] + list(pkg.glob("WeylTop/**/*.lean")) + list(pkg.glob("F12/**/*.lean")):
    r = f.relative_to(pkg); flat = r.parts[0] in ("Lumen","probe-tools","Generated","R6","R7","R8S","R8N","R9","R10","R11","R12","R13","R14","R15") or len(r.parts) == 1
    src[r.stem if flat else ".".join(r.with_suffix("").parts)] = f
imps = {n: [i for i in re.findall(r"^import\s+(\S+)", f.read_text(), re.M) if i in src] for n, f in src.items()}
def clo(n, s=None):
    s = set() if s is None else s
    for i in imps[n]:
        if i not in s: s.add(i); clo(i, s)
    return s
for m in ["R14Glue_23", "R14Glue_24", "R13Glue_23", "R13Glue_24", "R15F9Field", "F12S.Remaining19"]:
    c = clo(m); print(m, "closure", len(c), "R13 modules:", sum(x.startswith("R13") for x in c), "R14 modules:", sum(x.startswith("R14") for x in c))
both = [n for n in src if any(x.startswith("R13Run6_2") for x in clo(n)) and any(x.startswith("R14Run6_2") for x in clo(n))]
print("modules whose closure has both R13Run6_2x and R14Run6_2x:", len(both), sorted(both)[:12])
for name in ["R6Check69SoundC", "R6Check69SoundN4a"]: pass
b2 = [n for n in src if {"R6Check69SoundC", "R6Check69SoundN4a"} <= (clo(n) | {n})]
print("modules with both R6Check69SoundC and R6Check69SoundN4a in closure (incl. self):", len(b2))
print("CheckAll closure", len(clo("CheckAll")), "; Remaining20 closure", len(clo("F12S.Remaining20")),
      "; both lenN modules in Remaining20 closure:", {"R6Check69SoundC", "R6Check69SoundN4a"} <= clo("F12S.Remaining20"))
