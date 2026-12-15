# Referee C: Lemma 7.3 sanity: exact sum_{xi != 0} |G^(xi)| for random pieces vs T(iota)
import sys, cmath, math, random
random.seed(int(sys.argv[2]) if len(sys.argv) > 2 else 1)
p = int(sys.argv[1]); R = p//5
tab = [cmath.exp(-2j*math.pi*t/p) for t in range(p)]
lam = 2/p*sum(1/math.sin(math.pi*a/p) for a in range(1, (p-1)//2+1))
def endfun(kind, y0, P):
    # returns (lo(y), hi(y)) inside [0,R-1], one end fixed, other affine slope +-1 or +-1/2, no clamping
    c = random.randint(0, R-1)
    slope = random.choice([1, -1, 0.5, -0.5])
    ys = sorted(P); ymid = ys[0]
    def other(y): return int(c + slope*(y-ymid)) if slope in (1, -1) else c + int((y-ymid)//2)*(1 if slope > 0 else -1)
    fixed_lo = random.random() < 0.5
    out = {}
    for y in P:
        o = other(y)
        if fixed_lo: lo, hi = 0, max(-1, min(R-1, o))
        else: lo, hi = max(0, min(R, o)), R-1
        out[y] = (lo, hi)
    return out
worst = 0
for trial in range(6):
    ell = random.randint(1, p//10); y0 = random.randint(0, p-1)
    step = random.choice([1, 2])
    P = [(y0 + step*t) % p for t in range(ell)]
    ra, sb = endfun(0, y0, P), endfun(1, y0, P)
    iota = len(P)/p
    tot = 0.0
    for al in range(p):
        g = {y: sum(tab[al*r % p] for r in range(ra[y][0], ra[y][1]+1)) for y in P}
        for be in range(p):
            f = {y: g[y]*sum(tab[be*s % p] for s in range(sb[y][0], sb[y][1]+1)) for y in P}
            for ga in range(p):
                if al == be == ga == 0: continue
                tot += abs(sum(f[y]*tab[ga*y % p] for y in P))/p**3
    Tb = lam*lam*(lam+iota) + 0.4*lam*(lam+iota) + (lam+iota)**2/25
    worst = max(worst, tot/Tb)
    print(p, "piece", trial, "|P|", len(P), "step", step, "sum", round(tot, 3), "T", round(Tb, 3), "ratio", round(tot/Tb, 3))
print("worst ratio", worst)
