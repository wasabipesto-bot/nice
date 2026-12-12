"""t7: advisor turn-2 Test A: the lift grid (25)-(27), bound (29), symmetry (30), the table's unit claims,
and agreement of (27) with the prime-case distribution (2)."""
from fractions import Fraction as F
from math import gcd
for b in (7, 9, 10, 13, 16, 19, 21, 25, 31, 32, 37, 64, 65, 100, 101):
    p = b - 1; d = p if p % 2 else 2 * p
    out = []
    for kk in (1, 2):
        fr = F(3 * kk * p * p, d * d); a, s = fr.numerator, fr.denominator
        g = gcd(a, p); U = s * p * p // g; Q = U // p
        assert U % p == 0
        unit = gcd(a // g, p) == 1; qdiv = (4 * p) % Q == 0; cop = gcd(a // g, Q) == 1
        # lift uniformity: delta nonzero, numerator (a/g) delta + z0 + p (a/g) l mod U, l < 4p
        unif = True
        for delta in range(1, p):
            for z0 in (0, p, 5 * p % U):
                hist = {}
                for l in range(4 * p):
                    x = ((a // g) * delta + z0 + p * (a // g) * l) % U
                    hist[x] = hist.get(x, 0) + 1
                if len(hist) != Q or len(set(hist.values())) != 1 or any((x - (a // g) * delta) % p for x in hist):
                    unif = False
        # distribution (27)
        cnt = [0] * b; tot = 0
        for R in range(U):
            if R % p == 0: continue
            cnt[b * R // U] += 1; tot += 1
        u = [F(c, tot) for c in cnt]
        dev = max(abs(x - F(1, b)) for x in u)
        bound = F(2, U - U // p)
        sym = all(u[c] == u[p - c] for c in range(b))
        out.append(f"k'={kk}: a={a} s={s} g={g} U={U} Q={Q} unit={unit} Q|4p={qdiv} gcd(a/g,Q)=1:{cop} lift-uniform={unif} "
                   f"max|u-1/b|*p^2={float(dev*p*p):.3f} (29 holds: {dev <= bound and bound <= F(6, p*(p-1))}) sym={sym}")
    print(f"b={b} p={p} d={d}:\n   " + "\n   ".join(out))
# (27) vs (2) for odd primes
for p in (5, 7, 11, 13, 101):
    b = p + 1; U = p * p
    cnt = [0] * b
    for R in range(U):
        if R % p: cnt[b * R // U] += 1
    want = [p - 1] + [p - 2] * (p - 1) + [p - 1]
    print("prime p", p, "(27)==(2):", cnt == want)
