# every file of the package vs the INT11-audited snapshot RECORDER-SCRATCH/conj12s-int11/
import hashlib, pathlib, sys
A = pathlib.Path(sys.argv[1]); B = pathlib.Path(sys.argv[2])
fa = {str(p.relative_to(A)) for p in A.rglob("*") if p.is_file() and "__pycache__" not in p.parts}
fb = {str(p.relative_to(B)) for p in B.rglob("*") if p.is_file() and "__pycache__" not in p.parts}
sh = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
same = [f for f in fa & fb if sh(A/f) == sh(B/f)]
chg = sorted(f for f in fa & fb if sh(A/f) != sh(B/f))
new = sorted(fb - fa); gone = sorted(fa - fb)
print(f"snapshot files {len(fa)}, package files {len(fb)}: identical {len(same)}, changed {len(chg)}, new {len(new)}, gone {len(gone)}")
print("identical .lean:", sum(f.endswith(".lean") for f in same))
print("CHANGED:"); [print("  ", f) for f in chg]
print("GONE:"); [print("  ", f) for f in gone]
import collections
c = collections.Counter(f.split("/")[0] if "/" in f else "(root)" for f in new)
print("NEW by top dir:", dict(c))
for f in new:
    if not (f.startswith("R11/") or f.startswith("R12/")): print("  new:", f)
