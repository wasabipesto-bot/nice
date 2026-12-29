"""Referee A, pull request 230: exact arithmetic of the named constants and inequalities.
Own code, standard library, integers and fractions only. Bounded: every loop has a stated range,
the largest integer built is b^(n+46) with b <= 13*13^4 and n <= 5 (under 2^1000)."""
from fractions import Fraction as F
from math import isqrt
import resource
try:  # in-script bound (may be refused by the OS); the stated size limit above is the real bound
    resource.setrlimit(resource.RLIMIT_AS, (1 << 30, 1 << 30))
except (ValueError, OSError):
    print("note: address-space limit refused by the OS; size limit by construction only")


def fact(k):
    r = 1
    for j in range(2, k + 1):
        r *= j
    return r


def exp_lower(x, terms=60):
    """Rational lower bound of e^x for rational x >= 0 (partial Taylor sum)."""
    s, t = F(0), F(1)
    for k in range(terms):
        s += t
        t = t * x / (k + 1)
    return s


out = []
P = out.append

# 1. Thresholds 10000*N*D.
D1 = 9 * (800 + 46)
P(f"original: D = {D1}, 10000*1*D = {10000*1*D1}")
def block(A):
    return (A + 1) * ((A + 1) * (A + 1) + A + 2) + A + 10
n9 = block(9)
D9 = 10 * (n9 + 46)
P(f"A=9: block = {n9}, D = {D9}, 10000*10*D = {10000*10*D9}")
assert 10000 * D1 == 76_140_000 and 10000 * 10 * D9 == 1_175_000_000

# 2. block against the recursion of C4.44 section 3.1 / C4.37 section 2.1, A = 0..100.
worst = None
for A in range(101):
    Y = A + 1
    k0 = A + 1
    t0 = (A + 1) * k0 + A + 2
    n = (A + 1) * t0 + A + 10
    assert n == block(A) == Y**3 + Y**2 + 2*Y + 9, A
    assert n + 46 <= 64 * Y**3
    assert 10000 * Y**2 * (n + 46) <= 640000 * Y**5
    assert n**2 <= 4096 * Y**6
    assert n - (A + 1) * t0 - A == 10 and t0 - (A + 1) * k0 - A == 2
    lean = 10000 * Y * (Y * (n + 46))
    r4 = F(4621) * Y
    ratio = F(lean) / r4
    if A in (0, 7, 9, 20, 100):
        P(f"A={A}: n={n}, Lean log-p bound 10000*Y^2*(n+46) = {lean}, R4's 4621*Y = {4621*Y}, ratio ~ {float(ratio):.4g}")
    # (2l+7)*100*Y <= 2000*Y*D for every l <= n+1  (the step 'large')
    assert (2 * (n + 1) + 7) * 100 * Y <= 2000 * Y * (Y * (n + 46))
P("block = C4.44's n for A = 0..100; n+46 <= 64Y^3; cost <= 640000 Y^5; n^2 <= 4096 Y^6; 'large' margin holds")
# smallest slack of block_size
P("block_size slack at A=0: 64 - (1+1+2+55) = " + str(64 - (1 + 1 + 2 + 55)))

# 3. The size chain of 'slots' on a grid (every inequality separately).
cases = 0
for p in (5, 7, 11, 13):
    for A in range(0, 5):
        Rs = {1, 2, 3, 4, 6, p**A - 1, p**A}
        for R in sorted(Rs):
            if R < 1 or R > p**A or R % p == 0:
                continue
            b = p * R
            for n in (0, 1, 2, 5):
                for s in sorted({0, 1, b // 10, b}):
                    card = 2 * (R * (s + 1) + R**n + R**(n + 1) + b**40)
                    assert R * (s + 1) <= 2 * b**(n + 40)
                    assert card <= 10 * b**(n + 40)
                    assert 10 * b**(n + 40) <= b**(n + 46)
                    assert b**(n + 46) <= p**((A + 1) * (n + 46))
                    cases += 1
P(f"slots chain: {cases} grid cases, every link holds")
# R <= p^8 from R^2 <= p^15 at the boundary
for p in (5, 7, 11, 101):
    Rmax = isqrt(p**15)
    assert Rmax**2 <= p**15 < (Rmax + 1)**2 and Rmax <= p**8
P("R^2 <= p^15 => R <= p^8 at the largest admissible R for p = 5, 7, 11, 101")

# 4. room / pays / budget constants.
assert 10000 * 46 == 460000 >= 204000 == 2000 * 102
assert 2000 * 1 * D1 == 15_228_000 >= 160900
# at the threshold log p = x = 10000*N*D the proof only knows i >= 1 + 2x/5
for (N, D, n, m_div) in [(1, D1, 800, 100), (10, D9, n9, 1000)]:
    x = 10000 * N * D
    imin = 1 + (2 * x) // 5
    assert imin >= 2000 * N * D
    m = imin // m_div
    assert 2 * (n + 1) + 7 <= m and n + 1 < m
    P(f"N={N}: x={x}, minimal i the proof sees {imin}, m={m}, 2(n+1)+7={2*(n+1)+7}")
# budget: ((L B)^(400N))^5 = (L B)^(2000N); p^(3i) p^(-5i) = p^(-2i); square root p^(-i)
assert 400 * 5 == 2000 and 1000 * 2 == 2000 and 3 - 5 == -2
P("room: 460000N >= 204000N, i >= 1+4000ND >= 2000ND; pays: 102*2000 = 204000; budget exponents 400*5 = 1000*2")

# 5. Centres on a grid, exact.
cc = 0
for b in (10, 12, 50):
    for i in range(0, b // 2 + 2):
        lam = lambda j: 1 - F(2 * j, b)
        for arity in range(0, 4):
            from itertools import product
            for due in product((0, 1, i, b // 2, b + 1), repeat=arity):
                for w in (F(0), F(1, 3), F(1)):
                    u1 = w
                    for d in due:
                        u1 *= lam(min(i, d))
                    u0 = lam(i) ** arity
                    if 2 * i <= b:
                        assert 0 <= u1 <= 1 and abs(u0) <= 1
                    cc += 1
# the hypothesis 2i <= b is needed: one step beyond gives lambda < 0 and, at odd arity, |lambda^a| could exceed 1 only if 2i > 2b
assert 1 - F(2 * 6, 10) < 0
P(f"centres: {cc} exact cases; both centres in [-1,1] (in fact [0,1]) whenever 2i <= b; lambda_6 < 0 at b = 10")

# 6. schedule_ok: p^(1/4) (1+K/b)^(s-j) <= p^(1/4) e^K, checked as (1+K/b)^(s-j) <= e^K exactly
sc = 0
for b in (10, 50, 100):
    for K in (F(0), F(1, 2), F(1), F(5)):
        eK = exp_lower(K)
        for s in (0, b // 10, b):
            for j in range(0, s + 3):
                e = max(s - j, 0)
                assert (1 + K / b) ** e <= eK
                sc += 1
P(f"schedule: {sc} exact cases of (1+K/b)^(s-j) <= e^K (natural subtraction), s <= b")

# 7. sufficient: the size of X it needs at C = 0, M = 1 (illustration of 'large').
# (640100)^5 * 1 <= X^2  <=>  X >= 640100^(5/2)
Xmin = isqrt(640100**5) + 1
P(f"sufficient at C=0, M=1 needs log log p >= about {Xmin:.4e}" if False else
  f"sufficient at C=0, M=1 needs log log p >= {Xmin} (about 10^{len(str(Xmin))-1})")
# while Ready at fixed A only needs log p >= 10000 Y^2 (n+46):
P("Ready at A=7: log p >= " + str(10000 * 8 * 8 * (block(7) + 46)))

# 8. The depth: integer i >= p^(2/5) iff i >= ceil(p^(2/5)); checked for p = 5..200 by i^5 >= p^2
for p in range(5, 201):
    d = 1
    while d**5 < p**2:
        d += 1
    # d = ceil(p^(2/5)) since d^5 >= p^2 > (d-1)^5
    assert d**5 >= p**2 and (d - 1)**5 < p**2
P("depth: ceil(p^(2/5)) is the least integer i with i^5 >= p^2 (p = 5..200)")

# 9. O's (6) uses (2) at (i, n+1) and (i-1, n): both l in [1, n+1]; the split block sizes
for i in (160901, 10**6 + 1, 15_228_001):
    for (l, dep) in ((801, i), (800, i - 1)):
        m = dep // 100
        assert 1 <= l <= 801 and l < m and 2 * l + 7 <= m
P("(6)'s two applications: l = 801 at depth i, l = 800 at depth i-1, both 1 <= l <= 801 and l < m")

for line in out:
    print(line)
print("ALL ASSERTIONS PASSED")
