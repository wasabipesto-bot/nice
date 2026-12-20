#!/usr/bin/env python3
"""Referee A, PR 132: every explicit constant of the cube-pair proof in exact arithmetic (Fractions, integers,
isqrt bounds), plus small exact instances of the displacement identity and the carry arc. Standard library only.
Own code, written from the mathematics (Gap/ArcPair/Exhaust as stated), not from the contributed scripts."""
from fractions import Fraction as F
from math import isqrt, gcd
import random, sys

out = []
def say(*a):
    s = " ".join(str(x) for x in a); out.append(s); print(s, flush=True)

def ceil_div(p, q): return -((-p) // q)

# ---------- 1. delta = 8(m+1)g/m^2, g = m/(2t) ----------
say("## 1. delta")
# Lean's bound uses only 14g <= m and m >= 16e6: 8(m+1)g/m^2 <= 4(m+1)/(7m) <= 7/12 iff 48(m+1) <= 49 m iff m >= 48
say("4(m+1)/(7m) <= 7/12 iff m >= 48; check m=47:", F(4*48, 7*47) <= F(7, 12), " m=48:", F(4*49, 7*48) <= F(7, 12))
# smallest admissible m at t = 7: m >= max(16e6, 49e6), 14 | m
m = 49_000_000; t = 7; g = m // (2*t)
d = F(8*(m+1)*g, m*m)
say("t=7, m=49e6: delta =", d, "=", float(d), " 7/12 - delta =", F(7, 12) - d, "=", float(F(7, 12) - d))
worst = max(F(4*(mm+1), tt*mm) for tt in (7, 9, 11) for mm in [max(16_000_000, 10**6*tt*tt)])
say("delta decreasing in t and m; max over t>=7 at t=7, smallest m:", float(worst))

# ---------- 2. carry arc and c = 1/2 + 5e/24 ----------
say("## 2. arc")
D = F(7, 12)
c1 = F(1, 2) + F(5, 24)       # e = +1: frac in [1-delta, 1)
say("e=+1: c =", c1, " dist to 1 =", 1 - c1, " dist to 1-7/12 =", c1 - (1 - D))
c2 = F(1, 2) - F(5, 24)       # e = -1: frac in [0, delta)
say("e=-1: c =", c2, " dist to 0 =", c2, " dist to 7/12 =", D - c2)
say("both sides reach 7/24 exactly at delta = 7/12 (binding with equality; real delta <= 0.5715 gives 7/24 only at the open end)")
# cos(2 pi * 7/24) = cos(7 pi/12) = -sin(pi/12) = -(sqrt6 - sqrt2)/4 >= -1/3 ?
# (sqrt6-sqrt2)^2 = 8 - 4 sqrt3 <= 16/9  iff  sqrt3 >= 14/9  iff 3*81 >= 196
say("cos(7pi/12) >= -1/3 exactly: 3*81 >= 14^2 :", 3*81 >= 196)
# Lean's route: |2 pi x| - pi/2 <= pi/12 <= 1/3 using pi <= 4 (equality at pi = 4)
say("Lean route: pi/12 <= 4/12 = 1/3 (equality only at pi = 4; true pi gives pi/12 = 0.2618)")
# detect: Re = (2/3)y - (2y^2-1)/2 = 1/6 + (1-y)(y+1/3)
for y in (F(-1, 3), F(0), F(1), F(1, 2)):
    lhs = F(2, 3)*y - (2*y*y - 1)/2
    assert lhs == F(1, 6) + (1 - y)*(y + F(1, 3))
say("identity (2/3)y - (2y^2-1)/2 = 1/6 + (1-y)(y+1/3): checked symbolically at 4 points (degree 2 => identity)")
# value at y = cos(7pi/12) with rational enclosure: sin(pi/12) in [0.2588190, 0.2588191]
lo_s, hi_s = F(2588190, 10**7), F(2588191, 10**7)
# check enclosure: s = (sqrt6 - sqrt2)/4; verify via s^2 = (2 - sqrt3)/4 and sqrt3 in [1.7320508, 1.7320509]
s3lo, s3hi = F(17320508, 10**7), F(17320509, 10**7)
assert s3lo**2 <= 3 <= s3hi**2
assert lo_s**2 <= (2 - s3lo)/4 and hi_s**2 >= (2 - s3lo)/4 and lo_s**2 <= (2 - s3hi)/4
y = -hi_s
val = F(1, 6) + (1 - y)*(y + F(1, 3))
say("true minimum of Re detect on the arc >= ", float(val), "(Lean uses 1/6 =", float(F(1, 6)), ")")

# ---------- 3. tent bounds ----------
say("## 3. tent")
a = F(1, 100) + F(1, 9)
say("1/100 + 1/9 =", a, "=", float(a), " < 1/8:", a < F(1, 8), " margin 1/8 - it =", F(1, 8) - a, "=", float(F(1, 8) - a))
b7 = (F(2, 3) + F(1, 2)) * F(1, 8)
say("(2/3+1/2)/8 =", b7, " < 1/6:", b7 < F(1, 6), " margin =", F(1, 6) - b7, "=", float(F(1, 6) - b7))
say("with 109/900 in place of 1/8: (7/6)(109/900) =", F(7, 6)*a, "=", float(F(7, 6)*a))
say("62500 = 10^6/16:", 10**6 // 16 == 62500, " sqrt(62500) =", isqrt(62500), "(so 1/sqrt r <= 1/250; Lean uses 1/100)")

def checks_at(m, t):
    """exact integer checks at one (m, t): returns dict of slacks"""
    assert t % 2 == 1 and m % (2*t) == 0
    g = m // (2*t)
    T = m // (100*t)
    bar = ceil_div(m, 10)
    res = {}
    res["T2_ge_81m"] = T*T >= 81*m                     # T >= 9 sqrt m
    res["sqrt_m_ge_1000t"] = m >= 10**6 * t*t
    # window: k+g <= lo + bar - 7 with p <= lo+t-1, n <= 2T
    res["window"] = (t - 1) + t*2*T + g <= bar - 7
    res["window_slack"] = (bar - 7) - ((t - 1) + 2*t*T + g)
    res["tn_le_m50"] = 50*t*2*T <= m
    res["g_le_m14"] = 14*g <= m
    res["n_pos"] = T >= 1
    # reduced denominators for j=1,2, e=+-1
    rs = []
    for j in (1, 2):
        for e in (1, -1):
            z = j*8*e*t*t
            r = m // gcd(abs(z), m)
            assert m <= r*16*t*t and r <= m and (r*z) % m == 0
            rs.append(r)
    res["rmin"] = min(rs)
    res["r_ge_62500"] = min(rs) >= 62500
    # tent bound: max over r in [rmin, m] of 1/sqrt r + sqrt r / T (convex in sqrt r: endpoints)
    def ub(r):  # rigorous upper bound with isqrt: 1/sqrt r <= 1/isqrt(r), sqrt r <= isqrt(r)+1
        return F(1, isqrt(r)) + F(isqrt(r) + 1, T)
    res["tent_ub"] = max(ub(min(rs)), ub(max(rs)), ub(m))
    res["tent_lt_1_8"] = res["tent_ub"] < F(1, 8)
    return res

say("## 4. integer checks over every odd t in [7, 3000] at the smallest admissible m and nearby, and at 9e12")
bad = 0; worst_tent = F(0); worst_win = None; worst_T = None
for t in range(7, 3001, 2):
    m0 = max(16_000_000, 10**6*t*t)
    m0 = ceil_div(m0, 2*t) * 2*t
    for m in (m0, m0 + 2*t, m0 + 4*t*t, 2*m0, ceil_div(9*10**12, 2*t)*2*t):
        r = checks_at(m, t)
        ok = all(r[k] for k in ("T2_ge_81m", "sqrt_m_ge_1000t", "window", "tn_le_m50", "g_le_m14", "n_pos", "r_ge_62500", "tent_lt_1_8"))
        if not ok:
            bad += 1; say("FAIL", t, m, r)
        if r["tent_ub"] > worst_tent: worst_tent = r["tent_ub"]; wt = (t, m)
        q = F(r["window_slack"], m)
        if worst_win is None or q < worst_win[0]: worst_win = (q, t, m)
        T = m // (100*t); qq = F(T*T, m)
        if worst_T is None or qq < worst_T[0]: worst_T = (qq, t, m)
say("failures:", bad)
say("largest rigorous tent bound:", float(worst_tent), "at (t,m) =", wt, " vs 1/8")
say("smallest window slack / m:", float(worst_win[0]), "at", worst_win[1:])
say("smallest T^2/m:", float(worst_T[0]), "(need >= 81) at", worst_T[1:])
say("r = 62500 attained: t=7, m=49e6, j=2:", 49_000_000 // gcd(16*49, 49_000_000))

# thresholds: smallest m (multiple of 2t) where T >= 9 sqrt m holds, t = 7 and t = 3001
for t in (7, 9, 2999):
    lo_m = 2*t
    # monotone for large m; search from 0.5e6 t^2
    m = ceil_div(500_000*t*t, 2*t)*2*t
    while not ((m // (100*t))**2 >= 81*m):
        m += 2*t
    say(f"t={t}: smallest m (>= 5e5 t^2, 2t|m) with T >= 9 sqrt m: m = {m} = {m/(t*t):.1f} t^2 (hypothesis 1e6 t^2)")
say("fours cutoff equality: 10^6 * 3000^2 =", 10**6*3000**2, "= 9e12:", 10**6*3000**2 == 9*10**12, " 6000 | 9e12:", 9*10**12 % 6000 == 0)

# ---------- 5. small exact instances: displacement identity and carry arc ----------
say("## 5. exact small instances")
def U(m, X, k):  # (m+1)/m * X * (k(k-1)/2 + k/m + 1/m^2)
    return F(m+1, m) * X * (F(k*(k-1), 2) + F(k, m) + F(1, m*m))
def lab(m, X, k):  # floor((m+1) * X * poly / (2 m^3)) mod (m+1), poly = m^2 k(k-1) + 2mk + 2
    raw = (m+1) * X * (m*m*k*(k-1) + 2*m*k + 2)
    return (raw // (2*m**3)) % (m+1)
random.seed(132)
n_id = 0; n_arc = 0; n_arc_hits = 0; n_lab = 0
for t in (7, 9, 15, 21):
    for s in range(1, 40):
        m = 2*t*s
        g = m // (2*t)
        for x in range(1, m):
            X = x**3
            for e in (1, -1):
                if (X - 8*e) % (2*m): continue
                A = (X - 8*e) // (2*m)
                # start: p in [lo, lo+t) with t | 2e(2p+g-1)+A
                lo = random.randint(-50, 50)
                ps = [p for p in range(lo, lo+t) if (2*e*(2*p+g-1)+A) % t == 0]
                assert len(ps) == 1, (m, x, t, ps)
                p = ps[0]
                for n in range(0, 6):
                    k = p + t*n
                    assert (2*e*(2*k+g-1)+A) % t == 0
                    delta = F(8*(m+1)*g, m*m)
                    diff = U(m, X, k+g) - U(m, X, k) - e*delta
                    assert diff.denominator == 1 and diff.numerator % (m+1) == 0, (m, x, k)
                    n_id += 1
                    # label equals floor(U) mod b
                    from math import floor
                    uk = U(m, X, k)
                    assert lab(m, X, k) == (uk.numerator // uk.denominator) % (m+1); n_lab += 1
                    # carry arc: if labels differ and 0 <= delta < 1, frac(U(k)) on the arc
                    if delta < 1 and lab(m, X, k) != lab(m, X, k+g):
                        fr = uk - (uk.numerator // uk.denominator)
                        if e == 1: assert 1 - delta <= fr < 1
                        else: assert 0 <= fr < delta
                        n_arc_hits += 1
                    n_arc += 1
say("displacement identity checked on", n_id, "exact (m,x,e,k); label = floor(U) mod b on", n_lab,
    "; carry arc held at all", n_arc_hits, "pairs with distinct labels (of", n_arc, ")")
open(sys.argv[1] if len(sys.argv) > 1 else "constants.out", "w").write("\n".join(out) + "\n")
