"""Referee B, PR 88: longest end per structured family over all outputs given (m >= M0 only)."""
import sys, math
M0 = int(sys.argv[1]); files = sys.argv[2:]
fam = {}; tot = 0; mods = set(); allbest = (0, None)
def note(k, e, m, x, J, K):
    if k not in fam or e / m > fam[k][0]: fam[k] = (e / m, e / math.sqrt(m), m, x, J, K)
for fn in files:
    for line in open(fn):
        if line.startswith("#"): continue
        m, x, J, K = map(int, line.split())
        if m < M0: continue
        tot += 1; mods.add(m); e = max(J, K)
        if e / m > allbest[0]: allbest = (e / m, (m, x, J, K, e / math.sqrt(m)))
        tags = []
        for Z in (1, -1, 2, -2, 3, -3):
            H = m // math.gcd(m, (x - Z) % m)
            if H <= 64: tags.append("x=%+d mod m/H, H<=64" % Z)
        X = pow(x, 3, m)
        for Q in (1, 2, 3, 4):
            t = Q * X % m; t = t if t <= m // 2 else t - m
            if abs(t) <= 64: tags.append("Qx^3=tau, Q<=4,|tau|<=64"); break
        s = x * x % m
        for h in range(1, 25):
            if m % h: continue
            mh = m // h
            if any((L * s - c) % mh == 0 for L in (1, 2) for c in list(range(1, 10)) + list(range(-9, 0))):
                tags.append("Lx^2=c mod m/h (ten directions), h<=24"); break
        for t in set(tags) or {"other (random)"}: note(t, e, m, x, J, K)
print("digits", tot, "moduli", len(mods), "range", min(mods), max(mods))
print("longest end overall: %.7f m" % allbest[0], allbest[1])
for k, v in sorted(fam.items()):
    print("%-42s max end %.7f m = %.2f sqrt(m)  at m=%d x=%d J=%d K=%d" % ((k,) + v))
