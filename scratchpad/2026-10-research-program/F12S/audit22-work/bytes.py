# (a) package vs INT12-audited snapshot; (b) R13/R14/R15 vs the round audits' lists; (c) the 18 round-14 files vs
# the audited originals and int-tools/ns14-pristine/. Usage: python3 -I bytes.py <program dir>
import hashlib, pathlib, sys, collections
P = pathlib.Path(sys.argv[1]); F = P/"F12S"; pkg = F/"conj12s"; S = P/"RECORDER-SCRATCH/conj12s-int12"
sh = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
def files(root): return {str(p.relative_to(root)) for p in root.rglob("*") if p.is_file() and "__pycache__" not in p.parts}
fa, fb = files(S), files(pkg)
same = [f for f in fa & fb if sh(S/f) == sh(pkg/f)]; chg = sorted(f for f in fa & fb if sh(S/f) != sh(pkg/f))
new = sorted(fb - fa); gone = sorted(fa - fb)
print(f"(a) snapshot {len(fa)} files, package {len(fb)}: identical {len(same)} ({sum(f.endswith('.lean') for f in same)} .lean), changed {len(chg)}, new {len(new)}, gone {len(gone)}")
for f in chg: print("   CHANGED", f)
for f in gone: print("   GONE", f)
c = collections.Counter(f.split("/")[0] if "/" in f else "(root)" for f in new); print("   NEW by top:", dict(c))
for f in new:
    if f.split("/")[0] not in ("R13", "R14", "R15"): print("   NEW", f)
def lst(p):
    d = {}
    for l in (F/p).read_text().split("\n"):
        if l.strip() and not l.startswith("#"):
            h, f = l.split(None, 1); d.setdefault(pathlib.Path(f.strip().lstrip("*")).name, set()).add(h)
    return d
r13 = {}
for x in ["audit19-work/p2/ivory-src.sha256", "audit19-work/p2/gen.sha256", "audit19-work/p2/runs-sources.sha256", "audit19-work/p2/extra-src.sha256"]:
    for k, v in lst(x).items(): r13.setdefault(k, set()).update(v)
r14 = lst("audit20-work/p2/integration-src.sha256"); r15 = lst("audit21-work/p2/integration-src.sha256")
for rnd, L, nlist in [("R13", r13, None), ("R14", r14, 114), ("R15", r15, 36)]:
    fs = sorted(p for p in (pkg/rnd).rglob("*") if p.is_file() and p.name != "SHA256SUMS")
    eq = [p for p in fs if sh(p) in L.get(p.name, set())]; ne = [p for p in fs if p not in eq]
    print(f"(b) {rnd}: {len(fs)} files (excl. SHA256SUMS), equal to the audited list {len(eq)}, not equal {len(ne)}; list names {len(L)}, list names absent from package: {sorted(set(L) - {p.name for p in fs})}")
    for p in ne: print("    differs/unlisted:", p.relative_to(pkg), "listed" if p.name in L else "NOT LISTED")
pr = pkg/"int-tools/ns14-pristine"
for p in sorted(pr.glob("*.lean")):
    a = F/"r14-work/src"/p.name
    print(f"(c) {p.name}: pristine == r14-work/src: {sh(p) == sh(a)}; == audited list: {sh(p) in r14.get(p.name, set())}")
