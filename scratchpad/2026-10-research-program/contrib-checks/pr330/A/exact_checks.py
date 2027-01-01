"""pr330 referee A: exact checks (standard library only; Fractions throughout).

1. The index window of N' = 4n at shift x: Lean's form Ico(ceil(N'/2 - x), ceil(3N'/4 - x)) and direct
   membership 1/2 <= (j+x)/N' < 3/4, against {2n, ..., 3n-1}; at x = 1 and x = 0; n = 0.
2. int_0^1 L_n(x) dx = 4 int_[1/2,3/4] f for polynomial f, two independent exact routes; mutants.
3. The rate (CRRate) at its edges, exact; mutants G below 16, K below 2G^14, H = 1, K = 0.
4. radius_gap at its edges, exact; the low box / high region partition (mem_radius) for small b, m.
"""
import sys
from fractions import Fraction as Q
from math import comb, isqrt, log10, floor, ceil

LIMIT = 10**6  # size guard: no loop below exceeds this many iterations
count = 0


def tick():
    global count
    count += 1
    if count > LIMIT:
        sys.exit("size limit reached")


def qceil(x):
    return -((-x.numerator) // x.denominator)


def qfloor(x):
    return x.numerator // x.denominator


fails = []


def check(cond, label):
    if not cond:
        fails.append(label)
    return cond


# ---------------------------------------------------------------- 1. window
def lean_window(n, x):
    N = Q(4 * n)
    return list(range(qceil(N * Q(1, 2) - x), qceil(N * (Q(1, 2) + Q(1, 4)) - x)))


def direct_window(n, x):
    N = Q(4 * n)
    if N == 0:
        return []
    return [j for j in range(-2, 3 * n + 3) if Q(1, 2) <= (j + x) / N < Q(3, 4)]


cases = 0
for n in range(1, 41):
    shifts = {Q(0), Q(1) - Q(1, 10**9), Q(1, 10**9)}
    for q in (2, 3, 7, 10, 97):
        shifts.update(Q(r, q) for r in range(q))
    for x in shifts:
        tick()
        lw, dw = lean_window(n, x), direct_window(n, x)
        check(lw == dw == list(range(2 * n, 3 * n)), f"window n={n} x={x}")
        cases += 1
    lw1, dw1 = lean_window(n, Q(1)), direct_window(n, Q(1))
    check(lw1 == dw1 == list(range(2 * n - 1, 3 * n - 1)), f"window at x=1 n={n}")
    # outside [0,1): x = -1/2 moves the window up by one
    check(lean_window(n, Q(-1, 2)) == list(range(2 * n + 1, 3 * n + 1)), f"x=-1/2 n={n}")
check(lean_window(0, Q(1, 3)) == [], "n=0 window empty")
print(f"1. window: {cases} shifts in [0,1) for n=1..40 give exactly 2n..3n-1 (Lean ceil form = direct "
      f"membership); at x=1 both give 2n-1..3n-2 (n points, a different set) for n=1..40; n=0 empty")


# ---------------------------------------------------------------- 2. averaging identity
def peval(p, t):
    return sum(c * t**k for k, c in enumerate(p))


def antider(p):
    return [Q(0)] + [c / (k + 1) for k, c in enumerate(p)]


def integral(p, a, b):
    P = antider(p)
    return peval(P, b) - peval(P, a)


def lhs_route1(p, n, lo=2, scale=4, div=None):
    # sum_j int_0^1 f((lo*n + j + x)/(scale*n)) dx / n, via substitution
    c = Q(scale * n)
    tot = Q(0)
    for j in range(n):
        tick()
        a = Q(lo * n + j)
        tot += c * integral(p, a / c, (a + 1) / c)
    return tot / (n if div is None else div)


def lhs_route2(p, n):
    # expand L_n(x) as a polynomial in x and integrate over [0,1] term by term
    c = Q(4 * n)
    coeffs = [Q(0)] * len(p)
    for j in range(n):
        a = Q(2 * n + j)
        for k, ck in enumerate(p):
            tick()
            # ck * ((a + x)/c)^k = ck/c^k * sum_l C(k,l) a^(k-l) x^l
            for l in range(k + 1):
                coeffs[l] += ck * comb(k, l) * a**(k - l) / c**k
    return sum(cl / (l + 1) for l, cl in enumerate(coeffs)) / n


polys = [
    [Q(1)],
    [Q(0), Q(1)],
    [Q(3, 7), Q(-2), Q(5, 3)],
    [Q(1), Q(-11, 2), Q(0), Q(9, 4), Q(-1, 5)],
    [Q(k * k - 7, k + 2) for k in range(9)],
]
idc = 0
mut = {"four dropped": 0, "divide by 4n": 0, "x=1 window": 0, "closed-window n+1 points": 0}
for p in polys:
    rhs = 4 * integral(p, Q(1, 2), Q(3, 4))
    for n in range(1, 13):
        r1, r2 = lhs_route1(p, n), lhs_route2(p, n)
        check(r1 == r2 == rhs, f"identity p={p} n={n}")
        idc += 1
        if r1 != integral(p, Q(1, 2), Q(3, 4)):
            mut["four dropped"] += 1
        if lhs_route1(p, n, div=4 * n) != rhs:
            mut["divide by 4n"] += 1
        # the x = 1 index set 2n-1..3n-2 used for all x: covers [1/2 - 1/(4n), 3/4 - 1/(4n)]
        c = Q(4 * n)
        s1 = sum(c * integral(p, Q(2 * n - 1 + j) / c, Q(2 * n + j) / c) for j in range(n)) / n
        if s1 != rhs:
            mut["x=1 window"] += 1
        s2 = sum(c * integral(p, Q(2 * n + j) / c, Q(2 * n + j + 1) / c) for j in range(n + 1)) / (n + 1)
        if s2 != rhs:
            mut["closed-window n+1 points"] += 1
print(f"2. identity int_0^1 L_n = 4 int_[1/2,3/4] f: {idc} cases (5 polynomials incl. constant, n=1..12), "
      f"both exact routes equal the right side: {'yes' if not any(s.startswith('identity') for s in fails) else 'NO'}")
print(f"   mutants (cases of {idc} where the mutated identity FAILS): {mut}")
print("   (the constant polynomial keeps the x=1-window mutant equal; every non-constant one separates it)")

# ---------------------------------------------------------------- 3. rate
print("3. rate (exact): G, y = G^-1/beta, H = floor(y), K")


def rate_case(G, y, K, label, expect=True):
    beta = 1 / (G * y)
    H = qfloor(y)
    small = G**5 * beta <= 1
    ok_H = H > 0
    l1 = ok_H and 1 <= 2 * G * H * beta
    lt = ok_H and Q(1, H) <= 2 / G**4
    X = H * beta * K
    gX = X >= G**13
    osc = (832 * G**4) ** 2 <= X  # equivalent to 832/sqrt(X) <= 1/G^4
    allok = small and ok_H and l1 and lt and osc
    # actual value of the generic bound times G^4 (float, informational)
    val = (float(Q(1, H)) + 832 / float(X) ** 0.5) * float(G) ** 4 if ok_H and X > 0 else float("nan")
    print(f"   {label}: G^5b<=1 {small}, H>0 {ok_H}, 2GHb>=1 {l1}, 1/H<=2/G^4 {lt}, HbK>=G^13 {gX}, "
          f"(832G^4)^2<=HbK {osc}; G^4*(1/H+832/sqrt(HbK)) = {val:.6f}")
    check(allok == expect, "rate " + label)
    return allok


for G in (Q(16), Q(16) + Q(1, 10**6), Q(33, 2), Q(17), Q(2**10)):
    for yname, y in (("G^4", G**4), ("G^4+1-1e-9", G**4 + 1 - Q(1, 10**9)), ("2G^4-1e-9", 2 * G**4 - Q(1, 10**9)),
                     ("10G^4+1/2", 10 * G**4 + Q(1, 2))):
        for Kname, K in (("2G^14", 2 * G**14), ("ceil(2G^14)", Q(qceil(2 * G**14)))):
            if G > 100 and yname != "G^4":
                continue
            rate_case(G, y, K, f"G={float(G):g} y={yname} K={Kname}")
# mutants
print("   mutants:")
g_thr = Q(14)
lo, hi = Q(14), Q(16)
for _ in range(60):
    mid = (lo + hi) / 2
    if mid**5 >= 692224:
        hi = mid
    else:
        lo = mid
print(f"   the chain's threshold G^5 >= 832^2 = 692224: G >= {float(hi):.6f} (16^5 = {16**5})")
rate_case(Q(15999, 1000), Q(15999, 1000)**4, 2 * Q(15999, 1000)**14, "MUTANT G=15.999 (room, holds)", True)
G147 = Q(147, 10)
print(f"   G=14.7: Lean's step 832^2 <= G^5 is {832**2 <= G147**5} (G^5 = {float(G147**5):.1f}); the inequality itself:")
rate_case(G147, G147**4, 2 * G147**14, "MUTANT G=14.7 (proof step fails, statement holds: room)", True)
rate_case(Q(12), Q(12)**4, 2 * Q(12)**14, "MUTANT G=12 (the statement's inequality fails)", False)
rate_case(Q(16), Q(16)**4, 2 * Q(16)**14 / 3, "MUTANT K=2G^14/3 at G=16 (room, holds)", True)
rate_case(Q(16), Q(16)**4, 2 * Q(16)**14 / 4, "MUTANT K=2G^14/4 at G=16 (chain fails)", False)
# H = 1: Q(H=1) = 1 exactly (integrand one); bound 1 + 832/sqrt(beta K) >= 1; decay: a >= 1 so 833a >= 833
print("   MUTANT H=1: Q = 4*(3/4-1/2)*1 =", 4 * (Q(3, 4) - Q(1, 2)), "<= 1 + 832/sqrt(beta K): holds (room); "
      "in `rate` H = floor(G^-1/beta) >= G^4 >= 65536, so H = 1 never occurs there")
# K = 0: k = (0,0), pulse = 1, Q = 1; Lean's 832/sqrt(0) = 832/0 = 0, so the mutated bound reads 1 <= 1/H
for H in (2, 3, 10):
    check(not (Q(1) <= Q(1, H)), "K=0 mutant")
print("   MUTANT K=0 (k=(0,0)): Q = 1 while the bound with Lean's x/0 = 0 reads 1/H: 1 <= 1/2 false -> "
      "hypothesis 0 < K necessary (mutant FAILS, as it must); k=(0,0) lies in the low box, so `high` excludes it")

# smallest admissible point of `high`
print("   size of 3*b^(-4 gamma i) at gamma*i = 100: b=2 -> 10^(%.3f); b=500010 -> 10^(%.3f)"
      % (log10(3) - 400 * log10(2), log10(3) - 400 * log10(500010)))

# ---------------------------------------------------------------- 4. radius_gap
print("4. radius_gap: need 1 + 14*gamma*i <= m/3, m = floor(c i), from c > 100 gamma, gamma i >= 100")
rg = 0
for i in (50001, 50002, 10**6, 123457):
    gam = Q(100, i)  # gamma * i = 100 exactly
    for cname, c in (("100g+1e-12", 100 * gam + Q(1, 10**12)),
                     ("ci=int+1", Q(qfloor(100 * gam * i) + 1, i)),
                     ("ci just below int+1", Q(qfloor(100 * gam * i) + 1, i) - Q(1, 10**12 * i)),
                     ("(1-100g)/4-1e-12", (1 - 100 * gam) / 4 - Q(1, 10**12))):
        tick()
        if not (100 * gam < c):
            continue
        rec = 100 * gam < min(c, 1 - 4 * c)
        m = qfloor(c * i)
        lhs, rhs = 1 + 14 * gam * i, Q(m, 3)
        check(m > c * i - 1 and lhs <= rhs, f"radius_gap i={i} {cname}")
        rg += 1
        if i in (50001, 10**6):
            print(f"   i={i} gamma=100/i c={cname}: record range {rec}, m={m}, 1+14*gamma*i={lhs}, m/3={float(rhs):.4f},"
                  f" slack m/3-(1+14 gamma i) = {float(rhs - lhs):.4f}")
# the Lean linarith certificate: m > ci - 1 >= 100 gamma i - 1 and 100 gamma i - 1 - 3(1 + 14 gamma i) = 58 gamma i - 4
print(f"   {rg} edge cases hold; the linear certificate 3*(m/3) - 3*(1+14 gi) > 100gi - 1 - 3 - 42gi = 58gi - 4 >= 5796")
# mutant: gamma*i just below 100 and c just above 100 gamma is still fine (the gap is large)
gi = Q(58 * 0 + 4, 58)
print(f"   room: the certificate needs only gamma*i >= 4/58 = {float(gi):.4f} (given c > 100 gamma, b >= 2)")

# partition at the boundary with the low box: h in box(radius+1) <=> h <= radius <=> h^3 <= b^m
def icbrt(N):
    r = int(round(N ** (1 / 3))) if N < 2**60 else isqrt(N)
    lo, hi = 0, max(1, r + 2)
    while hi**3 <= N:
        hi *= 2
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if mid**3 <= N:
            lo = mid
        else:
            hi = mid - 1
    return lo


pc = 0
for b in range(2, 13):
    for m in range(0, 19):
        r = icbrt(b**m)
        for h in sorted({0, 1} | set(range(max(0, r - 3), r + 4))):
            tick()
            low = abs(h) <= r
            real_low = h**3 <= b**m  # h <= b^(m/3) for h >= 0
            check(low == real_low and (low != (h**3 > b**m)), f"partition b={b} m={m} h={h}")
            pc += 1
print(f"   partition: {pc} (b, m, h) with b=2..12, m=0..18, h in {{0,1}} and r-3..r+3: h <= floor(b^(m/3)) <=> h <= b^(m/3), and the high "
      f"region h > b^(m/3) is its exact complement (incl. perfect cubes, e.g. b=8, m=3: h=8 low, h=9 high)")

print("FAILURES:", fails if fails else "none")
