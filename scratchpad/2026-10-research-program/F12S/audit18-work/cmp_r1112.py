# R11/ R12/ in the package vs the round audits' lists (audit16-work/p2, audit17-work/p2) and vs r11-work/src, r12-work/src.
import hashlib, pathlib, sys
F = pathlib.Path(sys.argv[1]); pkg = F/"conj12s"
sh = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
def lst(p):
    d = {}
    for l in (F/p).read_text().split("\n"):
        if l.strip() and not l.startswith("#"):
            h, f = l.split(None, 1); d[pathlib.Path(f.lstrip("*")).name] = h
    return d
for rnd, lp, src in [("R11", "audit16-work/p2/ivory-src.sha256", "r11-work/src"), ("R12", "audit17-work/p2/ivory-src.sha256", "r12-work/src")]:
    L = lst(lp); pk = sorted((pkg/rnd).glob("*.lean"))
    same_l = same_s = 0
    for p in pk:
        h = sh(p)
        if L.get(p.name) == h: same_l += 1
        else: print(rnd, "NOT = audited list:", p.name, h[:16], L.get(p.name, "absent")[:16])
        s = F/src/p.name
        if s.exists() and sh(s) == h: same_s += 1
        else: print(rnd, "NOT = src:", p.name)
    print(f"{rnd}: package {len(pk)} files; = audited list {same_l}; = {src} {same_s}; list entries {len(L)}; list entries not in package: {sorted(set(L) - {p.name for p in pk})}")
    # package SHA256SUMS
    S = lst(f"conj12s/{rnd}/SHA256SUMS"); print(f"{rnd}/SHA256SUMS entries {len(S)}, all = files: {all(sh(pkg/rnd/n) == h for n, h in S.items() if n.endswith('.lean'))}")
print("extra list R12:", (F/"audit17-work/p2/extra-src.sha256").read_text()[:600])
