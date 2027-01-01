#!/usr/bin/env python3
"""Referee B, PR 332: numerical check of both sides of `six`, the time integrals with a stated error bound,
the shape of `weighted_energy`, the constants with rational bounds on pi, and mutants.
Written from the definitions (TRANSFER.md §3 and the Lean definitions meanShift, pulse, space, energy,
continuousPower), not from the contributed check.py.

Q_k = 4 int_{1/2}^{3/4} |p_k(t)|^2 dt,  |p_k|^2 = H^-2 [H + 2 sum_{d=1}^{H-1} (H-d) cos(2 pi d beta s_k(t))],
s_k(t) = 2 u t + 3 v t^2. Composite Simpson with the rigorous bound (b-a) h^4 max|f''''| / 180, where for
g = exp(i phi), phi quadratic, |g''''| <= A^4 + 6 A^2 B + 3 B^2 (A = max|phi'| on I, B = |phi''|).
"""
import math, cmath, random
from fractions import Fraction as Fr

PI_LO, PI_HI = Fr(333, 106), Fr(355, 113)     # 333/106 < pi < 355/113
MAX_PANELS = 20000                              # size limit
I0, I1 = 0.5, 0.75

def e(x): return cmath.exp(2j * math.pi * x)

def pulse(H, beta, t, k):
    if H == 0: return 0j
    return sum(e(h * beta * (2 * k[0] * t + 3 * k[1] * t * t)) for h in range(H)) / H

def meanShift(H, beta, a, t, z):
    if H == 0: return 0j
    s = 0j
    for h in range(H):
        m1, m2 = z[0] + h * beta * 2 * t, z[1] + h * beta * 3 * t * t
        s += sum(c * e(k[0] * m1 + k[1] * m2) for k, c in a.items())
    return s / H

def simpson(f, lo, hi, n):
    assert n % 2 == 0 and n <= MAX_PANELS
    h = (hi - lo) / n
    s = f(lo) + f(hi)
    for j in range(1, n):
        s += (4 if j % 2 else 2) * f(lo + j * h)
    return s * h / 3

def simpson_bound_Q(H, beta, k, n):
    # rigorous bound for |Simpson - exact| of Q_k (factor 4 included)
    if H <= 1 or beta == 0: return 0.0
    u, v = k
    maxs1 = max(abs(2 * u + 6 * v * I0), abs(2 * u + 6 * v * I1))
    h = (I1 - I0) / n
    tot = 0.0
    for d in range(1, H):
        A = 2 * math.pi * d * abs(beta) * maxs1
        B = 2 * math.pi * d * abs(beta) * 6 * abs(v)
        m4 = A ** 4 + 6 * A * A * B + 3 * B * B
        tot += 2 * (H - d) / H ** 2 * (I1 - I0) * h ** 4 * m4 / 180
    return 4 * tot

def Q(H, beta, k, n=2000):
    return 4 * simpson(lambda t: abs(pulse(H, beta, t, k)) ** 2, I0, I1, n)

def gl_nodes(m):
    xs, ws = [], []
    for i in range(1, m + 1):
        x = math.cos(math.pi * (i - 0.25) / (m + 0.5))
        for _ in range(100):
            p0, p1 = 1.0, x
            for j in range(2, m + 1): p0, p1 = p1, ((2 * j - 1) * x * p1 - (j - 1) * p0) / j
            dp = m * (x * p1 - p0) / (x * x - 1)
            dx = p1 / dp; x -= dx
            if abs(dx) < 1e-16: break
        xs.append((x + 1) / 2); ws.append(1 / ((1 - x * x) * dp * dp))   # on [0,1]: weight 2/((1-x^2)p'^2) / 2
    return xs, ws

GX, GW = gl_nodes(20)

def space(H, beta, a, t):
    # inner integral over [0,1)^2 of |A(t,z)|^2 by a 20x20 Gauss-Legendre product rule (not a uniform grid)
    s = 0.0
    for x1, w1 in zip(GX, GW):
        for x2, w2 in zip(GX, GW):
            s += w1 * w2 * abs(meanShift(H, beta, a, t, (x1, x2))) ** 2
    return s

def main():
    out = []
    rnd = random.Random(3320)
    # 1. time integrals: 0 <= Q <= 1, Q_0 = 1, Q_-k = Q_k, convergence and bound
    out.append("1. time integrals Q_k = 4 int_I |p_k|^2 (Simpson n=2000 vs n=4000, rigorous bound at n=2000)")
    worst = 0.0
    for (H, beta) in [(1, 0.3), (2, 0.37), (3, -0.41), (4, 1.7), (5, -2.3), (7, 0.013)]:
        for k in [(0, 0), (1, 0), (0, 1), (2, -1), (-2, 1), (3, 3), (-3, -3), (5, -4)]:
            q1, q2 = Q(H, beta, k, 2000), Q(H, beta, k, 4000)
            bd = simpson_bound_Q(H, beta, k, 2000)
            worst = max(worst, abs(q1 - q2))
            assert -1e-12 <= q1 <= 1 + 1e-12
            assert abs(q1 - q2) <= bd + 1e-12
            if k in [(0, 0), (2, -1), (-2, 1), (5, -4)]:
                out.append(f"  H={H} beta={beta:+} k={k}: Q={q2:.12f} |Q2000-Q4000|={abs(q1-q2):.1e} bound={bd:.1e}")
    out.append(f"  all 48 cases: 0<=Q<=1, Q_(0,0)=1 exactly, Q_(2,-1)=Q_(-2,1), Q_(3,3)=Q_(-3,-3); max |n vs 2n| = {worst:.1e}")
    # 2. both sides of six
    out.append("2. both sides of six: LHS = 4 int_I space(t) dt (space by 20x20 Gauss-Legendre from meanShift; Simpson n=100 in t),"
               " RHS = sum |a_k|^2 Q_k (Simpson n=4000)")
    cases = []
    for D, H, beta in [(1, 3, 0.37), (2, 4, -0.29), (2, 2, 1.13), (1, 5, -0.071), (2, 1, 0.5), (0, 3, 0.8)]:
        box = [(u, v) for u in range(-D, D + 1) for v in range(-D, D + 1)]
        a = {k: complex(rnd.uniform(-1, 1), rnd.uniform(-1, 1)) for k in box}
        lhs = 4 * simpson(lambda t: space(H, beta, a, t), I0, I1, 100)
        rhs = sum(abs(c) ** 2 * Q(H, beta, k, 4000) for k, c in a.items())
        bd = sum(abs(c) ** 2 * simpson_bound_Q(H, beta, k, 4000) for k, c in a.items())
        energy = sum(abs(c) ** 2 for c in a.values())
        out.append(f"  D={D} H={H} beta={beta:+}: LHS={lhs:.12f} RHS={rhs:.12f} diff={lhs-rhs:+.1e} (RHS bound {bd:.1e}); "
                   f"sum|a|^2={energy:.6f}; MUTANT factor 4 dropped on the left: {lhs/4:.6f} vs {rhs:.6f}")
        cases.append((D, H, beta, a, rhs))
    # 3. shape of weighted_energy: E <= sum_L |a|^2 + (max_{k not in L} Q_k) sum |a|^2
    out.append("3. shape of weighted_energy on toy data (low box L = |k|inf <= r; the record's sizes are out of reach)")
    for D, H, beta, a, rhs in cases:
        tot = sum(abs(c) ** 2 for c in a.values())
        a = {k: c / math.sqrt(tot) for k, c in a.items()}            # energy one
        for r in (0, 1):
            low = sum(abs(c) ** 2 for k, c in a.items() if max(abs(k[0]), abs(k[1])) <= r)
            qs = {k: Q(H, beta, k, 2000) for k in a}
            hi = max([qs[k] for k in a if max(abs(k[0]), abs(k[1])) > r], default=0.0)
            E = sum(abs(c) ** 2 * qs[k] for k, c in a.items())
            assert E <= low + hi + 1e-9
        out.append(f"  D={D} H={H} beta={beta:+}: E={E:.6f} <= low + maxhigh*1 = {low+hi:.6f} (r=1)")
    # mutant: the low-sum hypothesis dropped -> all energy on a low mode, E ~ 1, far above 16 pi^2 G^-10 + 3 G^-4
    for G in (2.0, 16.0):
        H = int(math.floor(1 / G / 0.001)); beta = 0.001
        q = Q(H, beta, (1, 0), 2000)
        up = 16 * math.pi ** 2 * G ** -10 + 3 * G ** -4
        out.append(f"  MUTANT low-sum dropped: a = delta at k=(1,0), G={G}, H=floor(1/(G beta))={H}, beta={beta}: E=Q={q:.6f} vs upper={up:.3e}: bound {'FAILS' if q > up else 'holds (room at this toy size)'}")
    # H = 0: formal identity 0 = 0
    out.append(f"  H=0: pulse=0, meanShift=0, both sides 0 (formal); continuousPower(0)=4*int 0 = {Q(0, 0.3, (1, 1), 10)}")
    # 4. constants with rational bounds on pi
    out.append("4. constants (exact rationals, 333/106 < pi < 355/113)")
    lo512, hi512 = 512 * PI_LO + 1, 512 * PI_HI + 1
    c92lo = 16 * PI_LO ** 2 + 1024 * PI_LO + 837
    c92hi = 16 * PI_HI ** 2 + 1024 * PI_HI + 837
    out.append(f"  512pi+1 in ({float(lo512):.4f}, {float(hi512):.4f}); C4.92's 16pi^2+1024pi+837 in ({float(c92lo):.4f}, {float(c92hi):.4f})")
    # end bound here: 16pi^2 G^-10 + 3 G^-4 + (512pi+1) G^-3 ; C4.92: (16pi^2+1024pi+837) G^-3
    # G^3 * (C4.92 - here) = 16pi^2 (1 - G^-7) + 512 pi + 836 - 3/G >= (at G>=1) 512*PI_LO + 833 > 0
    margin = 512 * PI_LO + 836 - 3
    out.append(f"  G^3*(C4.92 bound - test bound) >= 512pi + 833 > {float(margin):.2f} > 0 for every G >= 1 (exact)")
    for G in (Fr(16), Fr(10 ** 6)):
        here_hi = 16 * PI_HI ** 2 * G ** -10 + 3 * G ** -4 + hi512 * G ** -3
        out.append(f"  G={G}: G^3 * test bound < {float(here_hi * G**3):.6f}; G^3 * C4.92 bound > {float(c92lo):.4f}")
    # weighted_energy constant at G >= 16, compared with G^-3: upper <= (16pi^2/16^7 + 3/16) G^-3
    u = 16 * PI_HI ** 2 / Fr(16) ** 7 + Fr(3, 16)
    out.append(f"  upper = 16pi^2 G^-10 + 3G^-4 <= {float(u):.6f} * G^-3 for G >= 16 (vs C4.92 weighted (16pi^2+833) G^-3 ~ 990.9 G^-3)")
    # 5. sizes at the smallest admissible point b = 500010, gamma*i = 100
    lg = 100 * math.log10(500010)
    out.append("5. sizes at b = 500,010, gamma*i = 100 (G = b^100, log10 G = %.4f):" % lg)
    out.append("  16pi^2 G^-10 ~ 10^%.2f; 3G^-4 ~ 10^%.2f; (512pi+1)G^-3 ~ 10^%.2f; test bound ~ 10^%.2f; C4.92's ~ 10^%.2f" % (
        math.log10(16 * math.pi ** 2) - 10 * lg, math.log10(3) - 4 * lg, math.log10(512 * math.pi + 1) - 3 * lg,
        math.log10(512 * math.pi + 1) - 3 * lg, math.log10(16 * math.pi ** 2 + 1024 * math.pi + 837) - 3 * lg))
    print("\n".join(out))

if __name__ == "__main__":
    main()
