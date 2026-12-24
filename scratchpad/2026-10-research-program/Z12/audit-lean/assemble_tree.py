# R3 audit (ours): build the compile tree on eventeo. Copies, without change, the archive's .lean modules, the 39
# regenerated modules, the author's two corollary files and our two audit files to their module paths, makes them
# read-only, and writes tree-sha256.txt (sha256 of every file in the tree) for comparison on ivory.
import sys, os, shutil, hashlib
R = sys.argv[1]
orig, gen, cor, aud, tree = (os.path.join(R, d) for d in ("orig/Niceness-1-Lean-494", "gen", "orig/corollaries", "audit-src", "tree"))
order = [l.strip() for l in open(os.path.join(R, "audit-src/order494.txt")) if l.strip()]
os.makedirs(tree, exist_ok=False)
n = {"archive": 0, "gen": 0}
for m in order:
    rel = m.replace(".", "/") + ".lean"
    a, g = os.path.join(orig, rel), os.path.join(gen, rel)
    assert os.path.isfile(a) != os.path.isfile(g), m   # exactly one origin
    src = a if os.path.isfile(a) else g
    n["archive" if src == a else "gen"] += 1
    dst = os.path.join(tree, rel)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    shutil.copyfile(src, dst)
for d, names in ((cor, ("SievePos.lean", "Corollaries.lean")), (aud, ("AuditR3.lean", "AuditR3Cor.lean"))):
    for f in names:
        assert not os.path.exists(os.path.join(tree, f)), f
        shutil.copyfile(os.path.join(d, f), os.path.join(tree, f))
out = []
for d, _, fs in os.walk(tree):
    for f in fs:
        p = os.path.join(d, f)
        out.append((os.path.relpath(p, tree), hashlib.sha256(open(p, "rb").read()).hexdigest()))
        os.chmod(p, 0o444)
out.sort()
open(os.path.join(R, "tree-sha256.txt"), "w").write("".join(f"{h}  {r}\n" for r, h in out))
with open(os.path.join(R, "order.txt"), "w") as f:
    for m in order + ["SievePos", "Corollaries", "AuditR3", "AuditR3Cor"]: f.write(m + "\n")
print("tree files:", len(out), n, "non-lean files:", sum(1 for r, _ in out if not r.endswith(".lean")))
