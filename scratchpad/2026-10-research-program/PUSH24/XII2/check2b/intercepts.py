"""Lemmas Omega (steps 1-4), R6/R7 (the arithmetic) and the slope sets, on every core prime P = 1 mod 3 in [lo, hi).
Family digits from the definition (CRT), intercepts d = -H/m mod 4 from the h_e sums (exact rationals),
slopes from H' mod M. Checks:
  Omega: slopes = {w, 2e-w, 2e-w^2, w^2} with w = R mod P (bot, nbot, ntop, top), e = t_a t_c; (4) B* = e/P mod 4;
         (5) A*+C* = odd/2 - 1/(2P); min rho over the four listed pairs <= 0.8 (record max over primes).
  R1:    slopes of the 3 non-resonant segments = {w, 2t+(2t-1)w, (2t-1)+2tw} (w := R if a = m-2, T if c = m-2,
         t = partner's t); sum of the 3 intercepts = -+1/M mod 4; if (6) holds then (7) holds; counts.
Usage: intercepts.py lo hi"""
import sys, time
from fractions import Fraction as Fr
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from cert2_lib import sieve, sqrt_mod, family_core

lo, hi = int(sys.argv[1]), int(sys.argv[2])
t0 = time.time()
S = sieve(hi)


def dist4(x):
    x = x % 4
    return min(x, 4 - x)


def intercepts(a, c, m):
    return {"bot": Fr(-c * c, m) % 4, "nbot": Fr(c * c - 2 * a * c, m) % 4,
            "ntop": Fr(2 * a * c - a * a, m) % 4, "top": Fr(a * a, m) % 4}


def slopes(a, c, M):
    return {"bot": (c * c // 4) % M, "nbot": ((2 * a * c - c * c) // 4) % M,
            "ntop": ((2 * a * c - a * a) // 4) % M, "top": (a * a // 4) % M}


np_ = 0
bad = {"om_slope": 0, "om4": 0, "om5": 0, "om_rho": 0, "r_slope": 0, "r_sum": 0, "r7": 0}
om_worst = 0.0
r_sat6 = r_viol6 = 0
r7_ext = [9, 0, 9, 0]  # min x, max x, min y, max y among (6)-satisfying
for P in range(max(lo, 7), hi):
    if not S[P] or P % 3 != 1:
        continue
    np_ += 1
    M = 2 * P; m = 4 * M
    fam = family_core(P)
    podd = [(x, t, r) for x, t, p, r in fam if p % 2 == 1]
    omd = [f for f in podd if f[0] != m - 2]
    assert len(podd) == 3 and len(omd) == 2
    # omega-omega, both orders
    for (a, ta, ra), (c, tc, rc) in ((omd[0], omd[1]), (omd[1], omd[0])):
        e = ta * tc
        w = (rc * rc) % P
        sl = slopes(a, c, M)
        want = {"bot": w, "nbot": (2 * e - w) % P, "ntop": (2 * e - w * w) % P, "top": w * w % P}
        if any(sl[k] % P != want[k] for k in want) or any(sl[k] % 2 != 1 for k in sl):
            bad["om_slope"] += 1
        d = intercepts(a, c, m)
        Bs = Fr(2 * a * c, m)
        if (Bs - Fr(e, P)) % 4 != 0:
            bad["om4"] += 1
        s = Fr(a * a + c * c, m)
        k2 = (s + Fr(1, 2 * P)) * 2
        if k2.denominator != 1 or k2.numerator % 2 != 1:
            bad["om5"] += 1
        rho = min(dist4(d["bot"] - d["top"]), dist4(d["bot"] - d["ntop"]),
                  dist4(d["top"] - d["ntop"]), dist4(d["bot"] - d["nbot"]))
        om_worst = max(om_worst, float(rho))
        if rho > Fr(4, 5):
            bad["om_rho"] += 1; print("OMEGA-RHO", P, float(rho))
    # R1
    x2 = [f for f in podd if f[0] == m - 2][0]
    for (pt, tp, rp) in omd:
        for high in (True, False):
            if high:
                a, c = m - 2, pt; nonres = ("bot", "nbot", "ntop"); w = (rp * rp) % P  # R = c^2/4 = r_c^2
            else:
                a, c = pt, m - 2; nonres = ("nbot", "ntop", "top"); w = (rp * rp) % P  # T = r_a^2
            t = tp
            sl = slopes(a, c, M)
            want = {w, (2 * t + (2 * t - 1) * w) % P, ((2 * t - 1) + 2 * t * w) % P}
            if {sl[k] % P for k in nonres} != want:
                bad["r_slope"] += 1; print("R-SLOPE", P, high)
            d = intercepts(a, c, m)
            ds = [d[k] for k in nonres]
            tot = sum(ds) % 4
            if tot != (Fr(-1, M) % 4 if high else Fr(1, M)):
                bad["r_sum"] += 1
            six = all(Fr(95, 100) < x < Fr(375, 100) for x in ds) and all(
                dist4(ds[i] - ds[j]) > Fr(72, 100) for i in range(3) for j in range(i + 1, 3))
            if six:
                r_sat6 += 1
                x, y, z = sorted(ds)
                ok7 = (x + y + z in (8 + Fr(1, M), 8 - Fr(1, M))) and Fr(12199, 10000) < x < Fr(19467, 10000) \
                    and Fr(24849, 10000) < y < Fr(303, 100)
                if not ok7:
                    bad["r7"] += 1; print("R7", P, high, [float(v) for v in ds])
                r7_ext = [min(r7_ext[0], float(x)), max(r7_ext[1], float(x)), min(r7_ext[2], float(y)), max(r7_ext[3], float(y))]
            else:
                r_viol6 += 1
print("intercepts [%d,%d): primes %d; failures %s; omega-omega worst min-rho %.4f; R1 pairs: (6) holds %d, (6) fails %d; "
      "(6)-pairs: x in [%.4f, %.4f], y in [%.4f, %.4f]; %.1fs"
      % (lo, hi, np_, bad, om_worst, r_sat6, r_viol6, *r7_ext, time.time() - t0))
