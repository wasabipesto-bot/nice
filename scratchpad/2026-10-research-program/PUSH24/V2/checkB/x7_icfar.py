"""X7: IC(b) beyond 400 (law of Lemma 2.5, exact rationals) and the numeric constants of the hand proof of Prop. IC."""
import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from math import gcd, isqrt
from cb import params
from x4_fmap import nominal


def u_law(b):
    p, d, _, _ = params(b)
    us = []
    for kp in (1, 2):
        g = gcd(3 * kp, d * d // p); U = d * d // g
        cnt = []
        for c in range(b):
            lo = -(-(c * U) // b); hi = -(-((c + 1) * U) // b)
            cnt.append((hi - lo) - ((hi - 1) // p - (lo - 1) // p))
        tot = sum(cnt)
        us.append([Fr(x, tot) for x in cnt])
    return [(2 * x + y) / 3 for x, y in zip(*us)]


def margins(b):
    p = b - 1
    u = u_law(b)
    t, e0 = nominal(b)
    t1, z = t[0], t[-1]
    Q = Fr(5, b) - 3 * u[0]
    Abar = [Q] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    As0 = Q / (2 * (1 - t1)); Asc = (1 - As0) / (p - 1)
    Ap = [(Abar[c] - (1 + t1 - z) * (As0 if c == 0 else Asc)) / (z - t1) for c in range(p)]
    wl = [(t[l] - t[l - 1]) / (z - t1) for l in range(1, p + 1)]
    eps = Fr(1, 20)
    m0 = min(Ap[0] - eps * wl[0], Ap[0])  # residue 0 entries
    mc = min(Ap[c] - eps * wl[c] for c in range(1, p))
    return float(As0 * p), float(Asc * (p - 1)), float((Ap[0] - eps * wl[0]) * p), float(mc * (p - 1))


def is_prime(n):
    return n >= 2 and all(n % t for t in range(2, isqrt(n) + 1))


t0 = time.time()
worst = (9, None)
bad = []
wp = (9, None)
for b in list(range(216, 701)) + [800, 1001, 1500, 2048, 3001]:
    a, bb, c, dd = margins(b)
    mn = min(2 * a * (b - 2) / (b - 1), 2 * bb, 2 * c * (b - 2) / (b - 1), 2 * dd)  # entry * 2(p-1)
    if mn < 1:
        bad.append(b)
    if dd < worst[0]:
        worst = (dd, b)
print(f"IC(b) for b in 216..700 and 800,1001,1500,2048,3001: fails at {bad}; min over b of (p-1)*min_c(A_l)_c (c != 0) = {worst[0]:.4f} at b={worst[1]} (hand proof claims >= 0.5201)")
pr = [b for b in range(20, 1200) if is_prime(b - 1) and b - 1 >= 19]
w2 = min((margins(b)[3], b) for b in pr)
w0 = min((margins(b)[2], b) for b in pr)
w1 = min((margins(b)[0], b) for b in pr)
print(f"prime p in [19,1199]: min (p-1)(A_l)_c = {w2[0]:.4f} at b={w2[1]} (claim >= 0.5773); min p(A_l)_0 = {w0[0]:.3f} at b={w0[1]} (claim >= 6.83); min p(A_*)_0 = {w1[0]:.3f} at b={w1[1]} (claim >= 1.02)")
print(f"({time.time()-t0:.0f}s)")
