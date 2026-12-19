# Referee B, PR 102: the §5 family built directly: m = h*N, x = z + a*N, z = +-2, gcd(a, h) = 1,
# kept when g = 4, Q*X/4 = m*A + Q*z with gcd(Q, A) = 1 (Q = 3 for h = 3, 9; Q = 4 for h = 4),
# 16e6 <= m < 1e9, 5 !| m, m != 2 mod 4.  Covers every residue of N mod 4h^3 (two N per residue where possible).
# output: m x g d Q t sgn shape intable kind
import sys, random
from math import gcd
sys.path.insert(0, '.')
from gen import TABLE, mok
rng = random.Random(int(sys.argv[1]))
per = int(sys.argv[2]); where = sys.argv[3]; frac = float(sys.argv[4])
for h, Q in ((3, 3), (9, 3), (4, 4)):
    W = 4 * h ** 3
    Nlo, Nhi = -(-16_000_000 // h), (10 ** 9 - 1) // h
    for res in range(W):
        if rng.random() > frac: continue
        Ns = set()
        base = Nlo + ((res - Nlo) % W)
        if base <= Nhi and where in ('bottom', 'both'): Ns.add(base)
        top = Nhi - ((Nhi - res) % W)
        if top >= Nlo and where in ('top', 'both'): Ns.add(top)
        for _ in range(per):
            k = rng.randrange(0, (Nhi - base) // W + 1); Ns.add(base + k * W)
        for N in sorted(Ns):
            m = h * N
            if not mok(m): continue
            for a in range(1, h):
                if gcd(a, h) != 1: continue
                for z in (2, -2):
                    x = (z + a * N) % m
                    if x == 0: continue
                    g = gcd(m, x * x)
                    if g != 4: continue
                    X = x ** 3
                    if (Q * X - 4 * Q * z) % (4 * m): continue
                    A = (Q * X - 4 * Q * z) // (4 * m)
                    if gcd(Q, A) != 1: continue
                    d = gcd(m, X); t = abs(Q * z)
                    print(m, x, g, d, Q, t, 1 if z > 0 else -1, f"h{h}:N%{W}={res}", int((g, d, Q, t) in TABLE), "sec5")
