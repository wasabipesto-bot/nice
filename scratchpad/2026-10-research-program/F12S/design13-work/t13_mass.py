"""Round 13 design, sanity tests of the frozen statements of the layers M and A that are not chains of constants
(`F12S/sketch/round13/R13Layer.lean`), at the smallest and at degenerate parameters.  Floating point with a
tolerance of 1e-9 where a statement is real-valued, exact integers and fractions elsewhere.

  M1 x1_I_le_one     x1_I(z) <= 1 on a grid (numerical integration); x1_I(0) = 1; x1_I(z) <= 0 for |z| >= 1/2
  M2 sub_kernel      B in {1, 1.0001, 1.25, 1.5, 2, 2.5, 3.7, 10, k + 1/n}; Delta on a grid and at B v +- 1/2
  M3 sub_count       brute force: m <= 36, every k | m, every s with gcd(s, m) | k (s = 0, negative s), T = 0..12,
                     i also beyond T, negative l and a0
  M4 sub_mass        m in {2, 6, 12, 18, 20, 36}, every n k = m (n = 1, n = m), arbitrary I (empty, singleton,
                     repeated residues), C = the largest count
  M5a med_sub        m in {2, 3, 6, 8, 12, 18, 36}, every n k = m with g | k, every s (s = 0, negative), T = 1..12,
                     arbitrary subsets I, J of card (T+1)/2 (no distinct residues assumed), every frequency z n
  M5 seg_cert13      the fourth conclusion on the actual median structure of `median_struct` (threshold sets of
                     card (T+1)/2 of the two progressions), m in {8, 12, 16, 18, 24, 36, 72}, every digit x, every
                     n k = m with g | k, T = 1.. (distinct residues), both orientations; the second conclusion
                     (total mass) as a control
  A3 nest_sum        random instances (k0 = L, empty, full and non-nested S, negative U); a counter-example
                     without k0 <= L
  A6a theta13        a grid of theta at the extreme parameters
  A1b red_exists     brute force incl. h = 0, X = 0, negative X
  A1c sub_r          structured and random h at i = 21, 22, 57
"""
import math, cmath, random, sys
from fractions import Fraction as Fr
from math import gcd

random.seed(1313)
TOL = 1e-9
res = []


def report(name, ok, detail=""):
    res.append(ok)
    print(("PASS " if ok else "FAIL ") + name + ("   " + detail if detail else ""))


def Fmin(t):
    t = abs(t)
    return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0


def eX(t):
    return cmath.exp(2j * math.pi * t)


def x1_I(z, n=4000):          # Simpson on [0, 2]
    f = lambda v: (2 - v + math.sin(math.pi * v) / math.pi) / 4 * (2 * math.cos(2 * math.pi * v * z))
    h = 2.0 / n
    s = f(0) + f(2)
    for j in range(1, n):
        s += (4 if j % 2 else 2) * f(j * h)
    return s * h / 3


# --- M1 ----------------------------------------------------------------------------------------------------
zs = [j / 40 for j in range(-240, 241)]
vals = [x1_I(z) for z in zs]
report("M1 x1_I_le_one: x1_I(z) <= 1 on 481 points of [-6, 6]", all(v <= 1 + TOL for v in vals),
       "max %.9f at z = %.3f; x1_I(0) = %.9f" % (max(vals), zs[vals.index(max(vals))], x1_I(0)))
report("M1 control (round 10's x1_I_nonpos): x1_I(z) <= 0 for |z| >= 1/2",
       all(v <= TOL for z, v in zip(zs, vals) if abs(z) >= 0.5),
       "largest value there %.3e" % max(v for z, v in zip(zs, vals) if abs(z) >= 0.5))

# --- M2 ----------------------------------------------------------------------------------------------------
def kernel(B, Dl):
    H = int(2 * B) + 2
    return sum(Fmin(h / B) * math.cos(2 * math.pi * h * Dl / B) for h in range(-H, H + 1))

bad = 0
n1 = n2 = 0
worst1 = worst2 = -1e9
for B in (1.0, 1.0001, 1.25, 1.5, 2.0, 2.5, 3.7, 10.0, 4 + 1 / 9, 36 + 1 / 2, 9 + 1 / 4):
    pts = [(-3 + 6 * j / 1200) * B for j in range(1201)]
    for v in range(-3, 4):
        pts += [B * v + 0.5, B * v - 0.5, B * v + 0.5 + 1e-7, B * v, B * v + 0.4999]
    for Dl in pts:
        S = kernel(B, Dl)
        n1 += 1
        worst1 = max(worst1, S - B)
        if S > B + TOL:
            bad += 1
        if all(abs(B * v - Dl) >= 0.5 for v in range(-8, 9)):
            n2 += 1
            worst2 = max(worst2, S)
            if S > TOL:
                bad += 1
report("M2 sub_kernel: kernel <= B (%d points), kernel <= 0 when no B v is within 1/2 of Delta (%d points)" % (n1, n2),
       bad == 0, "largest (kernel - B) %.3e, largest kernel in the second case %.3e" % (worst1, worst2))
report("M2 degenerate B = 1: kernel = 1/2 + cos(2 pi Delta)/2 (value 1 at Delta = 0, 0 at Delta = 1/2)",
       abs(kernel(1.0, 0.0) - 1) < TOL and abs(kernel(1.0, 0.5)) < TOL)

# --- M3 ----------------------------------------------------------------------------------------------------
def cg(g):
    return 3 if g == 1 else 1

cases = bad = 0
tight = Fr(0)
for m in list(range(2, 25)) + [27, 30, 32, 36]:
    for k in [k for k in range(1, m + 1) if m % k == 0]:
        ss = list(range(0, m)) + [-1, -2, -m, m, m + 1, 2 * m + 3]
        for s in ss:
            g = gcd(s, m)             # Int.gcd s m (gcd(0, m) = m)
            if k % g:
                continue
            for T in (0, 1, 2, 3, 5, 8, 12):
                for (l, a0) in ((0, 0), (5, -3), (-7, 11)):
                    a = [(l + (a0 + i) * s) % m for i in range(T + 4)]
                    for i in range(T + 4):
                        cnt = sum(1 for i2 in range(T) if (a[i] - a[i2]) % k == 0 or (a[i] - a[i2] + 1) % k == 0
                                  or (a[i] - a[i2] - 1) % k == 0)
                        bound = cg(g) * (1 + Fr((T - 1) * g, k))
                        cases += 1
                        if cnt > bound:
                            bad += 1
                        if bound > 0:
                            tight = max(tight, Fr(cnt) / bound)
report("M3 sub_count: %d cases (m <= 36, T = 0..12, s = 0 and negative s, i beyond T)" % cases, bad == 0,
       "largest count/bound %.4f (equality is attained)" % float(tight))

# --- M4 ----------------------------------------------------------------------------------------------------
cases = bad = 0
worst = 0.0
for m in (2, 6, 12, 18, 20, 36):
    b = m + 1
    for n in [n for n in range(1, m + 1) if m % n == 0]:
        k = m // n
        for trial in range(30):
            size = random.choice([0, 1, 2, 3, 5, 8])
            I = random.sample(range(10), size)
            al = [random.randrange(0, m) if trial % 3 else random.choice([0, 1, m - 1]) for _ in range(10)]
            if not I:
                C = -1.0
            else:
                C = max(sum(1 for i2 in I if (al[i] - al[i2]) % k == 0 or (al[i] - al[i2] + 1) % k == 0
                            or (al[i] - al[i2] - 1) % k == 0) for i in I)
            Z = (2 * b) // n + 2
            lhs = sum(Fmin(z * n / b) * abs(sum(eX(-(z * n) * al[i] / b) for i in I)) ** 2 for z in range(-Z, Z + 1))
            rhs = b / n * (len(I) * C)
            cases += 1
            if lhs > rhs + TOL:
                bad += 1
            if rhs > 0:
                worst = max(worst, lhs / rhs)
report("M4 sub_mass: %d cases (n = 1 .. n = m, empty and singleton I, repeated residues)" % cases, bad == 0,
       "largest lhs/rhs %.4f" % worst)

# --- M5, fourth conclusion (and the second as a control) ---------------------------------------------------
cases = bad = bad2 = 0
worst = 0.0
for m in (8, 12, 16, 18, 24, 36, 72):
    b = m + 1
    for x in range(1, m):
        s = (x * x) % m
        g = gcd(m, x * x)
        for T in [T for T in (1, 2, 3, 4, 5, 6, 7, 9, 12) if T <= m // g]:
            n2 = (T + 1) // 2
            for (l, a0, top) in ((0, 0, True), (3, 5, False), (m - 1, -4, True)):
                ai = [(l + (a0 + i) * s) % m for i in range(T)]
                bj = [(j * s) % m for j in range(T)]
                if len(set(ai)) < T or len(set(bj)) < T:
                    continue
                oi = sorted(range(T), key=lambda i: ai[i])
                oj = sorted(range(T), key=lambda j: bj[j])
                I = oi[T - n2:] if top else oi[:n2]
                J = oj[:n2] if top else oj[T - n2:]
                def w(h):
                    P = abs(sum(eX(-h * ai[i] / b) for i in I)) / n2
                    Q = abs(sum(eX(h * bj[j] / b) for j in J)) / n2
                    return P * Q
                ws = {h: w(h) for h in range(1, 2 * m)}
                tot = sum(2 * Fmin(h / b) * ws[h] for h in range(1, 2 * m))
                if tot > 2 * b / T + TOL:
                    bad2 += 1
                for n in [n for n in range(1, m + 1) if m % n == 0]:
                    k = m // n
                    if k % g:
                        continue
                    lhs = sum(2 * Fmin(h / b) * ws[h] for h in range(1, 2 * m) if h % n == 0)
                    rhs = 2 * cg(g) * (g + k / T) * (b / m)
                    cases += 1
                    if lhs > rhs + TOL:
                        bad += 1
                    worst = max(worst, lhs / rhs)
report("M5 seg_cert13, fourth conclusion: %d cases on the median structure (every digit x of 7 moduli, "
       "T = 1.., k = g .. k = m)" % cases, bad == 0, "largest lhs/rhs %.4f" % worst)
report("M5 control: the second conclusion (total mass <= 2b/T) on the same instances", bad2 == 0)

# --- M5a med_sub: arbitrary subsets of card (T+1)/2, every frequency z n (zero included), no distinctness ------
cases = bad = 0
worst = 0.0
for m in (2, 3, 6, 8, 12, 18, 36):
    b = m + 1
    for n in [n for n in range(1, m + 1) if m % n == 0]:
        k = m // n
        for s in list(range(0, m)) + [-1, m + 5]:
            g = gcd(s, m)
            if k % g:
                continue
            for T in (1, 2, 3, 4, 7, 12):
                n2 = (T + 1) // 2
                for trial in range(3):
                    l, a0 = random.randrange(-20, 20), random.randrange(-20, 20)
                    I = random.sample(range(T), n2) if trial else list(range(n2))
                    J = random.sample(range(T), n2) if trial else list(range(T - n2, T))
                    ai = [(l + (a0 + i) * s) % m for i in range(T)]
                    bj = [(j * s) % m for j in range(T)]
                    Zr = (2 * b) // n + 2
                    lhs = 0.0
                    for z in range(-Zr, Zr + 1):
                        P = abs(sum(eX(-(z * n) * ai[i] / b) for i in I)) / n2
                        Q = abs(sum(eX((z * n) * bj[j] / b) for j in J)) / n2
                        lhs += Fmin(z * n / b) * P * Q
                    rhs = 2 * cg(g) * (g + k / T) * (b / m)
                    cases += 1
                    if lhs > rhs + TOL:
                        bad += 1
                    worst = max(worst, lhs / rhs)
report("M5a med_sub: %d cases (m = 2..36, every n k = m with g | k, s = 0, T = 1..12, arbitrary subsets, "
       "repeated residues)" % cases, bad == 0, "largest lhs/rhs %.4f" % worst)

# --- A3 ----------------------------------------------------------------------------------------------------
cases = bad = 0
for trial in range(4000):
    N = random.choice([0, 1, 3, 7, 12])
    k0 = random.randrange(0, 4)
    L = k0 + random.choice([0, 0, 1, 2, 5])
    a = [random.choice([0.0, random.random()]) for _ in range(N)]
    lev = sorted([random.random() for _ in range(L - k0 + 2)], reverse=True)
    if trial % 5 == 0:
        lev[-1] = 0.0
    u = {k0 + j: lev[j] for j in range(L - k0 + 2)}
    mode = trial % 4
    S = {}
    for k in range(k0, L + 1):
        if mode == 0:
            S[k] = set()
        elif mode == 1:
            S[k] = set(range(N))
        elif mode == 2:
            S[k] = set(h for h in range(N) if random.random() < 0.5)           # not nested
        else:
            S[k] = set(h for h in range(N) if h % (k - k0 + 1) == 0)
    U = []
    for h in range(N):
        cap = u[k0]
        for k in range(k0, L + 1):
            if h not in S[k]:
                cap = min(cap, u[k + 1])
        U.append(cap - random.choice([0.0, random.random(), 3.0]))
    M = {k: sum(a[h] for h in S[k]) + random.choice([0.0, random.random()]) for k in range(k0, L + 1)}
    Mtot = sum(a) + random.choice([0.0, random.random()])
    lhs = sum(a[h] * U[h] for h in range(N))
    rhs = sum((u[k] - u[k + 1]) * M[k] for k in range(k0, L + 1)) + u[L + 1] * Mtot
    cases += 1
    if lhs > rhs + TOL:
        bad += 1
report("A3 nest_sum: %d random instances (k0 = L, empty, full and non-nested S, U negative)" % cases, bad == 0)
# without k0 <= L: k0 = 2, L = 0: the sum over Icc 2 0 is empty, the right side is u(1) * Mtot; u(1) = 0, u(2) = 1,
# one frequency with a = 1, U = 1 (allowed by hin), Mtot = 1: 1 <= 0 is false
report("A3 without k0 <= L the statement is false (k0 = 2, L = 0, u(1) = 0, u(2) = 1, a = U = Mtot = 1)", 1 * 1 > 0 * 1)

# --- A6a ---------------------------------------------------------------------------------------------------
cases = bad = hyp = 0
for (gam, R, M) in ((0.0221, 1024.0, 9 * 2.0**21), (0.0442, 384.0, 9 * 2.0**21), (0.0442, 9.0, 9 * 2.0**21),
                    (0.0221, 1.0, 9 * 2.0**21), (0.0221, 0.0, 9 * 2.0**21), (0.0442, 9.0, 9 * 2.0**57),
                    (0.0221, 1024.0, 9 * 2.0**57), (1.0, 1024.0, 9 * 2.0**21)):
    T = 0.04439 * M
    for j in range(0, 2001):
        th = 0.5 * 10 ** (-12 * j / 2000)
        for U in (gam, 1.5 * gam, 1.0):
            if U < gam:
                continue
            cases += 1
            s = math.sin(math.pi * th)
            if U <= R * math.sqrt(R) / (T * T * s * s):
                hyp += 1
                if not (th <= 1e-3 and gam * (3.14 * 0.04439 * (M * th)) ** 2 <= R * math.sqrt(R) * (1 + 1e-12)):
                    bad += 1
report("A6a theta13: %d grid points at the extreme parameters, hypothesis true at %d of them" % (cases, hyp),
       bad == 0 and hyp > 0)

# --- A1b ---------------------------------------------------------------------------------------------------
cases = bad = 0
for m in range(1, 40):
    for X in (-7, -3, 0, 1, 2, 5, 6, 12, 35, 36, m, 3 * m + 1):
        for h in range(0, 2 * m + 1):
            g = gcd(h * X, m)
            r = m // g
            a = h * X // g
            cases += 1
            if not (r >= 1 and gcd(a, r) == 1 and h * X * r == a * m):
                bad += 1
report("A1b red_exists: %d cases with r = m/gcd(hX, m), a = hX/gcd(hX, m) (h = 0, X = 0, negative X)" % cases,
       bad == 0)

# --- A1c ---------------------------------------------------------------------------------------------------
cases = bad = vac = 0
Kg = {1: 9, 8: 72, 9: 9}
for i in (21, 22, 57):
    m = 9 * 2**i
    for d in (1, 8, 9):
        for trial in range(1500):
            Z = random.choice([1, 3, 5, -7, 9, 27, 2 * random.randrange(10**9) + 1])
            k = random.randrange(0, 18)
            sub = m // (Kg[d] * 2**k)
            mode = trial % 4
            if mode == 0:
                h = random.randrange(0, 2 * m)
            elif mode == 1:
                h = sub * random.randrange(0, 40) // 2 if sub % 2 == 0 else sub * random.randrange(0, 40)
            elif mode == 2:
                h = (sub // 2) * (2 * random.randrange(0, 20) + 1) if sub % 2 == 0 else random.randrange(1, 100)
            else:
                h = 2 ** random.randrange(0, i + 2) * random.choice([1, 3, 9, 5, 45])
            g = gcd(h * d * Z, m)
            r = m // g
            cases += 1
            if h % sub == 0:
                vac += 1
                continue
            if r < 2 ** (k + 1):
                bad += 1
report("A1c sub_r: %d cases at i = 21, 22, 57 (%d inside the subgroup, where nothing is claimed)" % (cases, vac),
       bad == 0 and vac < cases)

print("ALL PASS" if all(res) else "SOME FAIL")
