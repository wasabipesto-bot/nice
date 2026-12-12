"""T8 (turn-2 Tests B and C) on the 11 triples (b, a, c, u, v) whose ends avoid all square-involving cross repeats.
Normal form (verified in T6): x = 2r, x^3 = P m + 8t, p = P/4 (requires 4 | P), q_x(k) = t k^2 + (p - t) k, W_x(k) = p/M + t/(2M^2) + 2tk/M.
High digit a: k = j - 1, j in [3, u-4]; low digit c: k = -j-1, j in [1, v-1].
Test B: for every h with min |W_a - W_c - 4h| < 1: Delta_h = 4 t_a t_c h - t_c B_a^2 + t_a B_c^2 (mod Pr), Pr = largest prime of M;
classify singular split/anisotropic by the Legendre symbol of t_c/t_a.  Test C: actual cross cube-cube coincidences
(pairs with equal exact digits) against the volume (1/M) sum_{i,j,h} (1 - |W_a(i) - W_c(j) - 4h|)_+."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from math import floor, ceil
from lib import high_cu, low_cu
def nf(b, x):
    m = b-1; M = m//4; X = x**3; P = (X + m//2)//m; tau = X - P*m
    if tau % 8 or P % 4: return None
    return tau//8, P//4
def lpf(n):
    f = 1; d = 2
    while d*d <= n:
        while n % d == 0: f = d; n //= d
        d += 1
    return max(f, n)
def leg(a, p): a %= p; return 0 if a == 0 else (1 if pow(a, (p-1)//2, p) == 1 else -1)
for line in sys.stdin:
    b, a, c, u, v = map(int, line.split()); m = b-1; M = m//4
    na, nc = nf(b, a), nf(b, c)
    if na is None or nc is None: print(b, a, c, "not in normal form (4 does not divide P or tau not 8t)", na, nc); continue
    (ta, pa), (tc, pc) = na, nc
    Pr = lpf(M); Ba, Bc = pa - ta, pc - tc
    Wa = lambda k: F(pa, M) + F(ta, 2*M*M) + F(2*ta*k, M)
    Wc = lambda k: F(pc, M) + F(tc, 2*M*M) + F(2*tc*k, M)
    Ia = range(2, u-4); Ic = range(-v, -1)
    vals = [Wa(Ia[0]) - Wc(Ic[0]), Wa(Ia[0]) - Wc(Ic[-1]), Wa(Ia[-1]) - Wc(Ic[0]), Wa(Ia[-1]) - Wc(Ic[-1])]
    lo, hi = min(vals), max(vals)
    hs = list(range(ceil((lo-1)/4), floor((hi+1)/4)+1))
    hs = [h for h in hs if (4*h > lo-1 and 4*h < hi+1)]
    cats = []
    for h in hs:
        D = (4*ta*tc*h - tc*Ba*Ba + ta*Bc*Bc) % Pr
        if D: cats.append((h, 'nonsingular'))
        else:
            s = leg(tc*pow(ta, -1, Pr), Pr)
            cats.append((h, 'singular-split' + ('-rational' if ta == tc else '') if s == 1 else 'singular-ANISOTROPIC'))
    # Test C
    hd = {k: high_cu(b, a, k+1) % m for k in Ia}
    ld = {k: low_cu(b, c, -k-1) % m for k in Ic}
    inv = {}
    for k, d in ld.items(): inv.setdefault(d, []).append(k)
    actual = sum(len(inv.get(d, [])) for d in hd.values())
    vol = F(0)
    for i in Ia:
        wa = Wa(i)
        for j in Ic:
            dlt = wa - Wc(j)
            for h in hs:
                z = 1 - abs(dlt - 4*h)
                if z > 0: vol += z
    vol = float(vol / M)
    print(b, a, c, u, v, "M=%d (prime %d) t_a=%d t_c=%d" % (M, Pr, ta, tc), "h:", cats, "| cross CC pairs actual", actual, "volume", round(vol, 2), "ratio", round(actual/vol, 2) if vol else None, flush=True)
