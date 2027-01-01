#!/usr/bin/env python3
"""Referee B, PR 330: exact checks written from the definitions (not from the contributed check.py).
Standard library only; exact integers and Fractions; runs in about a second.
Parts: (1) index windows W(N', x) = {j : 1/2 <= (j+x)/N' < 3/4}; (2) the shift identity for polynomial f;
(3) rate arithmetic; (4) radius gap; (5) mutants of the exact kind."""
from fractions import Fraction as Fr
from math import comb, floor, ceil, log2
import random

random.seed(330)
out = []
P = out.append

def cl(q):  # exact ceiling of a Fraction
    return -((-q.numerator) // q.denominator)

def window(Np, x):
    """W = Ico ceil(Np/2 - x) ceil(3Np/4 - x), as in NearVertex.window xi N (1/2) (1/4)."""
    return list(range(cl(Np * Fr(1, 2) - x), cl(Np * Fr(3, 4) - x)))

def window_direct(Np, x):
    """Brute force from the membership definition."""
    lo = floor(Np / 2) - 3
    hi = ceil(Np) + 3
    return [j for j in range(lo, hi) if Fr(1, 2) <= (j + x) / Np < Fr(3, 4)]

# (1) windows
shifts = [Fr(0), Fr(1, 10**9), Fr(1, 7), Fr(1, 2), Fr(2, 3), Fr(999999, 10**6), Fr(10**9 - 1, 10**9)]
shifts += [Fr(random.randrange(0, 10**6), 10**6) for _ in range(30)]
bad = 0; cases = 0
for n in range(1, 61):
    for x in shifts:
        W = window(Fr(4 * n), x); Wd = window_direct(Fr(4 * n), x)
        cases += 1
        if W != Wd or W != list(range(2 * n, 3 * n)):
            bad += 1
P(f"(1) windows N'=4n, n=1..60, {len(shifts)} shifts in [0,1): {cases} cases, mismatches with "
  f"{{2n..3n-1}} or brute force: {bad}")
# at x = 1 and just outside
ex = []
for n in (1, 2, 5, 17):
    W1 = window(Fr(4 * n), Fr(1))
    pts1 = sorted(Fr(j + 1, 4 * n) for j in W1); pts0 = sorted(Fr(j, 4 * n) for j in range(2 * n, 3 * n))
    Wm = window(Fr(4 * n), Fr(-1, 10**6))
    ex.append((n, W1[0], W1[-1], len(W1), pts1 == pts0, Wm[0], Wm[-1], len(Wm)))
P("    x=1: (n, first, last, count, same point set as x=0, | x=-1e-6: first, last, count): " + str(ex))
# n = 0: window empty
P(f"    n=0: window at x=0 is {window(Fr(0), Fr(0))} (empty); mean := 0/0 = 0 in Lean")
# mutant: N' = 4n+1: window size depends on x
sizes = {}
for n in (1, 2, 3, 10):
    s = sorted({len(window(Fr(4 * n + 1), x)) for x in shifts})
    sizes[n] = s
P(f"    mutant N'=4n+1: window sizes seen over the shifts: {sizes}")

# (2) shift identity for polynomial f, exact
def int_poly(cs, a, b_):  # integral of sum c_k t^k over [a, b]
    return sum(c * (b_ ** (k + 1) - a ** (k + 1)) / (k + 1) for k, c in enumerate(cs))

def avg_shift(cs, n):
    """int_0^1 L_n(x) dx with L_n(x) = n^-1 sum_{j=2n}^{3n-1} f((j+x)/(4n)), by binomial expansion in x."""
    tot = Fr(0)
    for j in range(2 * n, 3 * n):
        for k, c in enumerate(cs):
            s = sum(comb(k, r) * Fr(j) ** (k - r) * Fr(1, r + 1) for r in range(k + 1))
            tot += c * s / Fr(4 * n) ** k
    return tot / n

bad = 0; cases = 0; bad4 = 0
for trial in range(40):
    deg = random.randrange(0, 9)
    cs = [Fr(random.randrange(-50, 51), random.randrange(1, 20)) for _ in range(deg + 1)]
    for n in (1, 2, 3, 7, 12):
        lhs = avg_shift(cs, n); rhs = 4 * int_poly(cs, Fr(1, 2), Fr(3, 4))
        cases += 1
        bad += (lhs != rhs)
        if int_poly(cs, Fr(1, 2), Fr(3, 4)) != 0 and lhs == int_poly(cs, Fr(1, 2), Fr(3, 4)):
            bad4 += 1
P(f"(2) shift identity int_0^1 L_n = 4 int_[1/2,3/4) f, exact, random polynomials deg<=8, n in 1,2,3,7,12: "
  f"{cases} cases, failures {bad}; mutant 'factor four dropped' holds in {bad4} of the nonzero cases")
# mutant: N'=4n+1 with its own window: average over x vs 4*int f
cs = [Fr(0), Fr(0), Fr(1)]  # f = t^2
n = 3; Np = 4 * n + 1
# split [0,1) at the breakpoints where the window changes, integrate exactly
brk = sorted({Fr(0), Fr(1)} | {Fr(cl(Np * Fr(1, 2) - 0) - Np * Fr(1, 2)) % 1} | {(cl(Np * Fr(3, 4)) - Np * Fr(3, 4)) % 1})
tot = Fr(0)
for a, b_ in zip(brk, brk[1:]):
    mid = (a + b_) / 2
    W = window(Fr(Np), mid)
    for j in W:  # int_a^b ((j+x)/Np)^2 dx / |W|
        tot += (((j + b_) / Np) ** 3 - ((j + a) / Np) ** 3) * Np / 3 / len(W)
P(f"    mutant N'=4n+1 (n=3, f=t^2): int_0^1 sample mean = {tot} = {float(tot):.10f} vs 4 int f = "
  f"{4*int_poly(cs, Fr(1,2), Fr(3,4))} = {float(4*int_poly(cs, Fr(1,2), Fr(3,4))):.10f}")

# (3) rate arithmetic, exact rationals
P(f"(3) 832^2 = {832**2}, 16^5 = {16**5}, 15^5 = {15**5}, 14^5 = {14**5}; smallest integer G with G^5 >= 832^2: "
  f"{min(g for g in range(1, 40) if g**5 >= 832**2)}")
def rate_case(G, beta, K):
    H = floor(1 / (G * beta))
    ok_s = G ** 5 * beta <= 1
    c1 = 2 * G * H * beta >= 1
    t1 = Fr(1, H) <= 2 / G ** 4 if H > 0 else False
    prod = H * beta * K
    t2 = Fr(832) ** 2 * G ** 8 <= prod  # 832/sqrt(HbK) <= 1/G^4
    # total: 1/H + 832/sqrt(prod) <= 3/G^4  (check via t1 and t2 exactly; also float for the value)
    return H, ok_s, c1, t1, t2
fails = 0; cases = 0; worst = None
for G in [Fr(16), Fr(33, 2), Fr(17), Fr(20), Fr(64), Fr(1000)]:
    for scale in [Fr(1), Fr(999, 1000), Fr(1, 2), Fr(1, 7), Fr(1, 1000)]:
        beta0 = scale / G ** 5
        # also betas just at a floor transition of H: 1/(G beta) = M and M - eps
        M = floor(1 / (G * beta0))
        for beta in [beta0, Fr(1) / (G * M), Fr(1) / (G * M) * Fr(10**12 + 1, 10**12)]:
            if G ** 5 * beta > 1:
                continue
            for K in [cl(2 * G ** 14), cl(2 * G ** 14) + 1, 10 * cl(G ** 14)]:
                H, ok_s, c1, t1, t2 = rate_case(G, beta, K)
                cases += 1
                if not (c1 and t1 and t2):
                    fails += 1
P(f"    rate: G in {{16, 33/2, 17, 20, 64, 1000}}, beta on and at floor transitions with G^5 beta <= 1, "
  f"K in {{ceil 2G^14, +1, 10G^14}}: {cases} cases, failures of (2GHb>=1, 1/H<=2/G^4, 832^2 G^8 <= HbK): {fails}")
# mutant G just below 16: 2GHb >= 1 and the rest
G = Fr(15999, 1000); beta = 1 / G ** 5
H, ok_s, c1, t1, t2 = rate_case(G, beta, cl(2 * G ** 14))
P(f"    mutant G=15.999, beta=G^-5, K=ceil 2G^14: 2GHb>=1 {c1}, 1/H<=2/G^4 {t1}, 832/sqrt(HbK)<=G^-4 {t2} "
  f"(the arithmetic survives; only the hypothesis 16 <= G is violated: room)")
# the real threshold of 832^2 <= G^5
lo, hi = Fr(14), Fr(15)
for _ in range(60):
    mid = (lo + hi) / 2
    if mid ** 5 >= 832 ** 2: hi = mid
    else: lo = mid
P(f"    G^5 >= 832^2 iff G >= {float(hi):.6f}; at G = 14 with K = 2G^14 and Hb = 1/(2G) the oscillation step fails: "
  f"{Fr(832)**2 * 14**8 <= Fr(1, 28) * 2 * 14**14}")
# smallest K from the bound alone, worst case
P("    smallest K making 1/H + 832/sqrt(HbK) <= 3/G^4 in the worst case 1/H = 2/G^4, Hb = 1/(2G): K >= 2*832^2*G^9 = "
  f"{2*832**2}*G^9 (log2 = {log2(2*832**2):.3f} + 9 log2 G); against 2G^14 and b^(m/3)")

# (4) radius gap 2 G^14 <= b^(m/3), G = b^(gamma i), m = floor(c i)
def gap_case(gam, c, i, b):
    m = (c * i).numerator // (c * i).denominator
    slack = Fr(m, 3) - 14 * gam * i  # need (slack) * log2 b >= 1
    return m, slack, float(slack) * log2(b) >= 1, slack >= 1
res = []; fails = 0; minslack = None
for gam in [Fr(1, 501), Fr(1, 500) - Fr(1, 10**9), Fr(1, 1000), Fr(1, 5000), Fr(2, 1003)]:
    i0 = cl(100 / gam)
    # c at the edge: just above 100 gamma, and near the upper edge (1 - 100 gamma)/4
    for c in [100 * gam + Fr(1, 10**12), 100 * gam + Fr(1, i0), (1 - 100 * gam) / 4 - Fr(1, 10**12)]:
        if not (100 * gam < min(c, 1 - 4 * c)):
            continue
        for i in [i0, i0 + 1, 2 * i0]:
            # also an i where c*i is just below an integer
            for b in [2, 3, 10, 500010]:
                m, slack, ok, ok2 = gap_case(gam, c, i, b)
                fails += (not ok)
                minslack = slack if minslack is None or slack < minslack else minslack
# c*i just below an integer at gamma i = 100
gam = Fr(1, 501); i = 50100
c = Fr(floor(100 * gam * i) + 1, i) - Fr(1, 10**15)  # c*i just below 10001
m, slack, ok, _ = gap_case(gam, c, i, 2)
P(f"(4) gap: edge cases (gamma i = 100, c just above 100 gamma, c*i just below an integer, b in 2,3,10,500010): "
  f"failures {fails}; smallest slack m/3 - 14 gamma i = {float(minslack):.4f} (need >= 1 at b = 2); "
  f"at gamma=1/501, i=50100, c*i just below 10001: m = {m}, slack {float(slack):.4f}")
# log2 sizes at b = 2, gamma i = 100, m = 10000
gi = 100; m = 10000
P(f"    at b=2, gamma i=100, m=10000: log2 b^(m/3) = {m/3:.2f}, log2 2G^14 = {1+14*gi}, "
  f"log2 (2*832^2 G^9) = {log2(2*832**2)+9*gi:.2f}; bound 3*2^-400 = {3*2.0**-400:.3e}")

# (5) mem_radius partition: k in box(floor(x)+1) iff |k|_inf <= x, for x = b^(m/3) (exact via integer cubes)
def height(k): return max(abs(k[0]), abs(k[1]))
fails = 0; cnt = 0
for b in (2, 3, 5, 7, 10):
    for m in range(1, 13):
        X3 = b ** m  # x^3 = b^m exactly
        r = 0
        while (r + 1) ** 3 <= X3: r += 1   # floor(x)
        for h in range(max(0, r - 3), r + 4):
            k = (h, -h // 2)
            in_box = h < r + 1        # box(r+1): height < r+1
            le_x = h ** 3 <= X3       # height <= x
            cnt += 1; fails += (in_box != le_x)
P(f"(5) mem_radius partition, exact via cubes, b in 2,3,5,7,10, m 1..12, heights around the radius: {cnt} cases, "
  f"disagreements {fails}; K just at b^(m/3) (m divisible by 3) lies in the LOW box, so `high` does not speak of it; "
  f"the arithmetic 2G^14 <= b^(m/3) would still cover it (room)")

print("\n".join(out))
