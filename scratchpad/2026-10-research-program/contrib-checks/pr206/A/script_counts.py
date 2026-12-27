# Referee A, PR 206: recompute the structural counts recorded for check.mjs (own code).
from fractions import Fraction
# (1) vertex counts of TRANSFER §2.2 at K = 512, beta = 1/q, delta = min(beta, K^(-1/3)) = min(1/q, 1/8)
K = 512
for q in (3, 16, 64):
    n = near = exact = 0
    for v in range(1, 2*K):
        for a in range(1, 2*K):
            if max(v, a) < K or 4*a < 3*v or a > 3*v: continue
            n += 1
            x = Fraction(a*a, 3*v*q)          # |beta*u^2/(3v)| with u = -a
            fr = x - (x.numerator // x.denominator)
            dist = min(fr, 1 - fr)
            if dist <= 2*min(Fraction(1, q), Fraction(1, 8)): near += 1
            if fr == 0: exact += 1
    print("vertex", q, n, near, exact, "K^(5/3) =", round(K**(5/3)))
# (2) grid sizes of the two TZ3 rows: points x = 0 mod Mx, x = r1 mod b-1, x/B in [1/2, 3/4)
for P2, Q in ((40, 11), (80, 11)):
    p = 3; R = P2*Q; b = p*R; s = b//10; B = b**s
    Mx = p**(2*s) * P2**s * Q**(s//2)
    step = Mx*(b-1)
    N = Fraction(B, step)
    print("b", b, "s", s, "N/4 =", float(N/4), "points in band per class ~", int(N/4), "or", int(N/4)+1)
