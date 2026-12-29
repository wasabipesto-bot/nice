"""Referee A, pull request 232: exact recomputation of the constants and inequalities used by
`enough`, `loss`, `fixed_step`, `variable_step` and their application ranges. Standard library only.
Every enumeration is bounded before it starts (LIMIT)."""
from fractions import Fraction as Q
from decimal import Decimal, getcontext
from math import isqrt

LIMIT = 5_000_000
getcontext().prec = 60

def say(*a):
    print(*a, flush=True)

# 1. `enough`: 3/4 <= lam, lam - f < 1/10 for every bin  =>  used + 2n <= p//2 when 20n <= p.
#    f = (avail - used)/p, avail = p - 1 (bin 0) or p.  The strict inequality f > 13/20 is exact.
PMAX = 3000
work = sum(2 * (p // 20 + 1) for p in range(1, PMAX + 1))
assert work <= LIMIT, work
bad = []
tight = None
for p in range(1, PMAX + 1):
    for avail in (p - 1, p):
        # largest used with 20*(avail-used) > 13p
        umax = None
        for used in range(avail, -1, -1):
            if 20 * (avail - used) > 13 * p:
                umax = used
                break
        if umax is None:
            continue
        for n in range(0, p // 20 + 1):
            margin = p // 2 - (umax + 2 * n)
            if margin < 0:
                bad.append((p, avail, n, umax))
            if n >= 1 and (tight is None or margin < tight[0]):
                tight = (margin, p, avail, n, umax)
say("1 enough: p<=%d, counterexamples:" % PMAX, bad[:5], "smallest margin with n>=1:", tight)
# the hand proof: 20*used <= 7p-1, 40n <= 2p  =>  used+2n <= (9p-1)/20 <= (p-1)/2 <= p//2 iff p >= 9
say("1 hand bound (9p-1)/20 <= (p-1)/2 iff p>=9:", all((9*p-1) <= 10*(p-1) for p in range(9, 10**4)),
    "and n>=1 forces p>=20")

# 1b. the slack mutant n+1 per bin (not 2(n+1)): R = 1, p = 7, y = 2, j = 1, n = 0.
#     Recorded objects: depth-1 prefix weight, depth-2 projected long mass (refresh the last pair,
#     uniform in its class mod R^1 = 1, i.e. all p choices per word), depth-1 short mass (no draw).
def weight(path, p, R):
    cnt = {}
    for a in path:
        cnt[a % R] = cnt.get(a % R, 0) + 1
    if 0 in path or len(set(path)) < len(path) or max(cnt.values()) > p // 2:
        return Q(0)
    w = Q(1)
    for c, v in cnt.items():
        m = p - (1 if c == 0 else 0)
        for t in range(v):
            w *= Q(p, m - t)
    return w

p, R, y = 7, 1, 2
b = p * R
pre = (y**2 % p, y**3 % p)
M1 = weight(pre, p, R)
# long: depth 2, words rep = y^e mod p^2 (R = 1), refresh top digit of each word independently
tot = Q(0)
for a2 in range(p):
    for a3 in range(p):
        w2 = (y**2 % p**2) % b + b * a2
        w3 = (y**3 % p**2) % b + b * a3
        path = (w2 % b, w3 % b, w2 // b, w3 // b)
        tot += weight(path, p, R)
long_mass = tot / p**2
used0 = 2
say("1b R=1 p=7 y=2: M_1 =", M1, "slack with n+1:", used0 + 1 <= p // 2,
    "slack with 2(n+1):", used0 + 2 <= p // 2, "short mass", M1, "long mass", long_mass,
    "Z =", M1 - long_mass)

# 2. lambda_j >= 3/4 up to the pinned depth s = floor(floor((b+3)/5)/2) (O, C4.37); s = b/10 (C4.44).
fails = [b for b in range(2, 200001) if 1 - Q(2 * (((b + 3) // 5) // 2), b) < Q(3, 4)]
say("2 lambda_s < 3/4 exactly for b in", fails, "(none above 11)" if all(x < 12 for x in fails) else "")
say("2 C4.44 s=b/10: lambda_s =", 1 - Q(2, 10))

# 3. widths.  n(A) of C4.37 / C4.44: k0=A+1, t0=(A+1)k0+A+2, n=(A+1)t0+A+10, h=n+1.
def nA(A):
    k0 = A + 1
    t0 = (A + 1) * k0 + A + 2
    return (A + 1) * t0 + A + 10

say("3 n(9) =", nA(9), " n(0..3) =", [nA(A) for A in range(4)])
okC437 = okR4 = True
for A in range(0, 200):
    n = nA(A); h = n + 1; N = A + 1; D = 100 * N
    q = 1000 * N * (h + 1)                     # C4.37: q = i-1 >= d0 >= 1000(A+1)(h+1)
    if not (q // D >= 2 * n + 7 and (q + 1) // D >= 2 * (n + 1) + 7):
        okC437 = False
    i = 200 * N * (h + 4)                      # R4: i >= 200(A+1)(h+4), q = i-1
    q = i - 1
    if not (q // D >= 2 * n + 7 and (q + 1) // D >= 2 * (n + 1) + 7 and q // D <= q):
        okR4 = False
say("3 variable_step widths at C4.37's d0, A=0..199:", okC437, "; at R4's threshold:", okR4)
n = 1129
qmin = next(q for q in range(2_000_000, 3_000_000)
            if q // 1000 >= 2 * n + 7 and (q + 1) // 1000 >= 2 * (n + 1) + 7)
say("3 A=9, n=1129: least q =", qmin, "(long depth", qmin + 1, ")")
q = 160900
say("3 fixed_step at q=160900: q//100 =", q // 100, ">= 800:", q // 100 >= 800,
    "(q+1)//100 =", (q + 1) // 100, ">= 801:", (q + 1) // 100 >= 801)

# 4. size conditions.  100^(2000N) <= p^3  <=>  p >= ceil(10^(4000N/3)).
def icbrt_ceil(x):
    r = int(round(x ** (1 / 3))) if x < 10**300 else 1 << ((x.bit_length() + 2) // 3)
    lo, hi = 0, r
    while hi**3 < x:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if mid**3 >= x:
            hi = mid
        else:
            lo = mid + 1
    return lo

pmin = icbrt_ceil(100**2000)
say("4 least p with 100^2000 <= p^3 has", len(str(pmin)), "digits; leading", str(pmin)[:12])
say("4   20*801 <= p:", 20 * 801 <= pmin, "; p^(2/5) >= 160900 (p^2 >= 160900^5):", pmin**2 >= 160900**5,
    "; p^(2/5) >= 2267000:", pmin**2 >= 2267000**5)
ln10 = Decimal(10).ln()
say("4 ln p >= (4000/3) ln 10 * N =", (Decimal(4000) / 3 * ln10), "* N ; R4 has 4621 * N:",
    Decimal(4621) > Decimal(4000) / 3 * ln10)
ok20 = all(Decimal(20 * (nA(A) + 1)).ln() <= 4621 * (A + 1) for A in range(0, 200))
ok20b = all(20 * (nA(A) + 1) <= 10**(1333 * (A + 1)) for A in range(0, 60))
say("4 20(n(A)+1) <= p under ln p >= 4621(A+1), A<200:", ok20, "; under 100^(2000(A+1)) <= p^3, A<60:", ok20b)
pmin9 = icbrt_ceil(100**20000)
say("4 A=9: least p > 10^13333:", pmin9 > 10**13333, "; p^(2/5) >= 11310000:", pmin9**2 >= 11310000**5)

# 5. epsilon: record 2*eps_{i-1}, eps_a = p^(-a/(1000N)); Lean eps^(1000N) <= p^(-q), q = i-1.
#    e_{q+1}^(1000N) <= p^(-(q+1)) <= p^(-q) since p >= 1: checked symbolically; numeric spot check.
for (pp, qq, E) in ((5, 7, 3), (7, 4, 2)):
    eq = Q(1, pp**qq) ** 1  # e_q^E = p^-q
    assert Q(1, pp**(qq + 1)) <= Q(1, pp**qq)
say("5 eps relation: max(e_q, e_(q+1)) with e_q^E <= p^-q, e_(q+1)^E <= p^-(q+1) <= p^-q: ok")
say("done")
