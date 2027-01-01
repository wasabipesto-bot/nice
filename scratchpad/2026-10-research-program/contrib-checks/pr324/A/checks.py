"""Referee A, PR 324: exact checks written from the mathematics (standard library only).
Sections: N normaliser, S summation, T thresholds and sizes, E event/stability, M mutants."""
import resource
try:
    resource.setrlimit(resource.RLIMIT_AS, (1 << 30, 1 << 30))
except Exception:
    pass
from fractions import Fraction as F
from math import ceil, floor, isqrt, log10, log2, perm
import random

def nsub(a, b):                      # Lean natural subtraction
    return a - b if a >= b else 0

def normalizer(b, n, d):             # n.descFactorial(2d) / b^(2d)
    return F(perm(n, 2 * d) if 2 * d <= n else 0, b ** (2 * d))

def factor(b, z, i):                 # choices z (2i) / b^2, choices z n = (z-n)*(z-n-1) in N
    return F(nsub(z, 2 * i) * nsub(nsub(z, 2 * i), 1), b * b)

def falling(z, k):                   # record's falling factorial, product form
    r = 1
    for j in range(k):
        r *= (z - j)
    return r

# ---------------- N: normaliser ----------------
cases = exhausted = ratio_ok = ratio_zero = 0
for b in range(2, 61):
    for z in range(0, b + 1):
        for i in range(0, b + 1):
            p, p1 = normalizer(b, z, i), normalizer(b, z, i + 1)
            assert p1 == factor(b, z, i) * p, (b, z, i)
            assert p == F(falling(z, 2 * i), b ** (2 * i))          # same as the record's p_i
            assert (p > 0) == (2 * i <= z)
            if 2 * i + 2 > z:
                exhausted += 1
                assert p1 == 0
            if p > 0:
                assert p1 / p == factor(b, z, i); ratio_ok += 1
            else:
                ratio_zero += 1
            cases += 1
print(f"N1 next_mass exact: {cases} cases (b<=60, all z<=b, i<=b), {exhausted} with 2i+2>z (p_(i+1)=0), "
      f"{ratio_ok} ratio p_(i+1)/p_i = factor, {ratio_zero} with p_i=0; 0 failures")

# lower bound b^(2i) <= 4^i (z)_(2i) under 3b<=4z, 10i<=b: full grid b<=150, edge (z=ceil(3b/4), i=floor(b/10)) b<=3000
full = 0
for b in range(2, 151):
    for z in range((3 * b + 3) // 4, b + 1):
        for i in range(0, b // 10 + 1):
            assert b ** (2 * i) <= 4 ** i * perm(z, 2 * i); full += 1
edge = 0; minmargin = None
for b in range(2, 3001):
    z, i = (3 * b + 3) // 4, b // 10
    lhs, rhs = b ** (2 * i), 4 ** i * perm(z, 2 * i)
    assert lhs <= rhs; edge += 1
    if i >= 1:
        m = log10(rhs) - log10(lhs)
        if minmargin is None or m < minmargin[0]:
            minmargin = (m, b)
print(f"N2 p_i >= 4^(-i): {full} cases (b<=150, all admissible z, i), {edge} edge cases z=ceil(3b/4), i=floor(b/10) "
      f"(b<=3000); smallest log10 margin at the edge with i>=1: {minmargin[0]:.4f} at b={minmargin[1]}; 0 failures")

# ---------------- S: summation (accumulate) ----------------
def acc_ok(f, T, d, q, C, late=False):
    start = T + 2 if late else T + 1
    return abs(f[d] - f[T]) + 2 * C * q ** (d + 1) <= 2 * C * q ** start

random.seed(324)
qs = [F(0), F(1, 16), F(1, 3), F(1, 2)]
s_cases = s_eq = late_fail = 0
for C in (F(1), F(997174410, 10**6)):
    for q in qs:
        for T in (0, 1, 5):
            for width in range(0, 8):
                d = T + width
                for mode in ("plus", "minus", "alt", "zero", "rand"):
                    f = {T: F(random.randint(-9, 9), 7)}
                    for i in range(T + 1, d + 1):
                        e = C * q ** i
                        inc = {"plus": e, "minus": -e, "alt": e * (-1) ** i, "zero": 0,
                               "rand": e * F(random.randint(-1000, 1000), 1000)}[mode]
                        f[i] = f[i - 1] + inc
                    assert acc_ok(f, T, d, q, C); s_cases += 1
                    lhs = abs(f[d] - f[T]) + 2 * C * q ** (d + 1)
                    s_eq += lhs == 2 * C * q ** (T + 1)
                    if width >= 1 and mode in ("plus", "minus") and q > 0:
                        late_fail += not acc_ok(f, T, d, q, C, late=True)
print(f"S1 accumulate: {s_cases} rational sequences (q in 0,1/16,1/3,1/2; T in 0,1,5; d-T in 0..7; "
      f"extremal, alternating, zero, random increments; C=1 and C=997.17441): 0 failures; equality in {s_eq} "
      f"(all d=T cases, and q=1/2 with same-sign extremal increments)")
print(f"M1 sum started one term late (2Cq^(T+2)): fails in {late_fail} of the same-sign extremal cases with d>T, q>0")
# q slightly above 1/2 breaks it
q = F(51, 100); f = {0: F(0)}
for i in range(1, 30): f[i] = f[i - 1] + q ** i
print(f"M1b q=51/100, T=0, d=29, same-sign extremal increments: accumulate holds? {acc_ok(f, 0, 29, q, F(1))}")

# ---------------- T: thresholds ----------------
def iroot_ceil(a, k, log2a=None):     # least x with x^k >= a
    if k == 1: return a
    if log2a is None:
        x = 1 << ((a.bit_length() + k - 1) // k)
    else:                             # start just above the root from a 60-bit estimate of 2^(log2a/k)
        e = F(log2a, k); ip = floor(e); fr = float(e - ip)
        x = (int(2 ** fr * 2 ** 60) + (1 << 24)) << max(ip - 60, 0) if ip >= 60 else int(2 ** float(e)) + 2
    while True:
        y = ((k - 1) * x + a // x ** (k - 1)) // k
        if y >= x: break
        x = y
    assert x ** k >= a or (x + 1) ** k >= a, "start below the root"
    while x ** k < a: x += 1
    while x > 1 and (x - 1) ** k >= a: x -= 1
    return x

print("T1 gamma | T=ceil(100/g) | g(T-1)<100<=gT | log2 B0 | B0^p>=16^(4q)>(B0-1)^p | 10T<=B0 | "
      "log10 K/B0^25 | log10 eta* = 2K/B0^25")
Klo_log = None
for g in (F(1, 512), F(1, 501), F(2, 1001), F(3, 2000), F(499, 250000), F(1, 1000), F(1, 10000)):
    assert 100 * g < F(1, 5)                                   # admissible with c = 1/5
    T = ceil(100 / g)
    okT = g * (T - 1) < 100 <= g * T
    pnum, qden = g.numerator, g.denominator
    a = 16 ** (4 * qden)                                       # B0 = ceil(a^(1/p))
    B0 = iroot_ceil(a, pnum, 16 * qden)
    okB = B0 ** pnum >= a and (B0 - 1) ** pnum < a
    l2 = log2(B0) if B0.bit_length() < 1000 else B0.bit_length() - 1 + log2(B0 >> (B0.bit_length() - 60)) - 59
    lK = log10(2083.17)
    print(f"   {g} | {T} | {okT} | {l2:.4f} | {okB} | {10*T <= B0} | {lK - 25*l2*log10(2):.2f} | "
          f"{log10(2) + lK - 25*l2*log10(2):.2f}")
# exact power case: gamma = 1/512, b = B0 = 2^8192: q = 16/b^(gamma/2) = 2^-4, q^T = b^-25 exactly
g = F(1, 512); T = 51200; b_exp = 8192
q_exp = 4 - b_exp // 1024            # log2 q = 4 - 8192/1024
print(f"T2 gamma=1/512, b=2^8192: log2 q = {q_exp} (q = 1/16 = b^(-gamma/4)); log2 q^T = {q_exp*T}, "
      f"log2 b^-25 = {-25*b_exp}: q^T = b^(-25) exactly, q^(T+1) = b^(-25)/16")
print("   admissible tuple: c=1/5, gamma=1/512 (100g = 25/128 < 1/5), b=2^8192, d=T=51200 <= b/10, "
      f"N = b^((4/5+6/512)*51200) = b^{F(4,5)*51200 + F(6,512)*51200}, Z = range b: all hypotheses of bound hold")

# K bracket with rigorous pi bounds (Machin, alternating series) and integer square roots
def atan_inv(x, terms):               # atan(1/x) enclosed: partial sums alternate around the limit
    s = F(0)
    for j in range(terms):
        s += F((-1) ** j, (2 * j + 1) * x ** (2 * j + 1))
    nxt = F(1, (2 * terms + 1) * x ** (2 * terms + 1))
    return (s, s + nxt) if terms % 2 == 0 else (s - nxt, s)
a5, a239 = atan_inv(5, 60), atan_inv(239, 30)
pilo, pihi = 16 * a5[0] - 4 * a239[1], 16 * a5[1] - 4 * a239[0]
assert F(314159265358979, 10**14) < pilo < pihi < F(314159265358980, 10**14)
def sqrt_br(x, scale=10**40):
    lo = F(isqrt(floor(x * scale * scale)), scale)
    return lo, lo + F(1, scale)
def Kbr():
    slo, _ = sqrt_br(16 * pilo**2 + 1024 * pilo + 837)
    _, shi = sqrt_br(16 * pihi**2 + 1024 * pihi + 837)
    Clo = 96 + 40 * pilo + 72 * pilo**2 + slo
    Chi = 96 + 40 * pihi + 72 * pihi**2 + shi
    return Clo, Chi, 2 * Clo + 9 * pilo**2, 2 * Chi + 9 * pihi**2
Clo, Chi, Klo, Khi = Kbr()
# Lean's C: (64+36pi^2)+(32+40pi+36pi^2)+sqrt(...) = 96+40pi+72pi^2+sqrt(...)  (same polynomial)
print(f"T3 C in [{float(Clo):.9f}, {float(Chi):.9f}], K = 2C+9pi^2 in [{float(Klo):.9f}, {float(Khi):.9f}]")
for k in (0, 1, 6, 25, 100, 1000):
    eta = F(1, 10 ** k)
    u = iroot_ceil(ceil(2 * Khi / eta), 25)
    exact = (u - 1) ** 25 < 2 * Klo / eta and u ** 25 >= 2 * Khi / eta
    strict = Khi / u ** 25 < eta and Khi / u ** 25 <= eta / 2
    print(f"   eta=10^-{k}: ceil((2K/eta)^(1/25)) = {u if u < 10**12 else 'about 10^%.3f' % (len(str(u))-1)} "
          f"(determined by the K bracket: {exact}); K/u^25 <= eta/2 < eta: {strict}")

# ---------------- E: event and stability ----------------
def letter(b, k, x):
    return floor(b ** (k + 1) * x) - b * floor(b ** k * x)
def written(b, i, t, j):
    return letter(b, i - 1 - j // 2, t * t if j % 2 == 0 else t ** 3)
def readpair(b, i, t, j):            # C4.96: (u if j even else v) / b^(j/2) mod b, u = floor(b^i t^2)
    u, v = floor(b ** i * t * t), floor(b ** i * t ** 3)
    return (u if j % 2 == 0 else v) // b ** (j // 2) % b
def longdiv(b, i, x):                # first i fractional digits by long division
    r = x - floor(x); out = []
    for _ in range(i):
        r *= b; dgt = floor(r); out.append(dgt); r -= dgt
    return out
def event(b, i, Z, t):
    w = [written(b, i, t, j) for j in range(2 * i)]
    return len(set(w)) == 2 * i and all(a in Z for a in w)
def record_event(b, i, Z, t):        # the record's words: first i digits of t^2 and of t^3, jointly distinct, in Z
    w = longdiv(b, i, t * t) + longdiv(b, i, t ** 3)
    return len(set(w)) == len(w) and set(w) <= set(Z)
def window(xi, N):
    return range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi))
ecount = hits = diffs = 0; nonempty = 0
for b in (2, 3, 5, 7, 10, 12):
    for i in (1, 2, 3):
        Zs = [set(range(b)), set(range(b)) - {0}, set(range(0, b, 2)), set(range((b + 1) // 2))]
        for N in (F(40), F(77, 2), F(1000)):
            for xi in (F(0), F(-5, 3), F(1, 2), F(9, 4)):
                W = list(window(xi, N))
                for j in W:
                    t = (j + xi) / N
                    assert F(1, 2) <= t < F(3, 4)
                    for jj in range(2 * i):
                        assert written(b, i, t, jj) == readpair(b, i, t, jj)
                    assert [written(b, i, t, jj) for jj in range(2 * i - 2, -1, -2)] == longdiv(b, i, t * t)
                    assert [written(b, i, t, jj) for jj in range(2 * i - 1, -1, -2)] == longdiv(b, i, t ** 3)
                    hits += (b ** i * t * t).denominator == 1 or (b ** i * t ** 3).denominator == 1
                    for Z in Zs:
                        e, r = event(b, i, Z, t), record_event(b, i, Z, t)
                        assert e == r; ecount += 1
                # the window against the real condition for all integers nearby
                for j in range(floor(N / 2 - xi) - 3, ceil(3 * N / 4 - xi) + 3):
                    assert (j in W) == (F(1, 2) <= (j + xi) / N < F(3, 4))
print(f"E1 written = readPair (C4.96) = long division, event = record's event: {ecount} (point, Z) cases, "
      f"{hits} point-depth pairs with an exact hit (terminating t^2 or t^3 at the depth read); window = "
      f"{{j : 1/2 <= (j+xi)/N < 3/4}} checked with negative, fractional and >1 shifts; 0 failures")

# stability: closed against half-open at an exact hit
def agrees(b, d, x, y): return all(letter(b, k, x) == letter(b, k, y) for k in range(d))
b, d, s = 10, 2, 4
t = F(6999, 10000); u = t + F(1, b ** s)
closed_fail = not (agrees(b, d, t * t, u * u) and agrees(b, d, t ** 3, u ** 3))
# on [t, u) both powers are increasing and stay below the next boundary iff digits at u^- agree: u^2 = 49/100 exactly
half_open_ok = floor(b ** d * t * t) + 1 >= b ** d * u * u and floor(b ** d * t ** 3) + 1 > b ** d * u ** 3
print(f"M2 half-open stability interval: b=10, d=2, s=4, t=6999/10000: closed test fails ({closed_fail}), "
      f"half-open passes ({half_open_ok}); u^2 = {u*u}. The mutant event differs from Endpoint.stable, but lies "
      "between A_d^(s) and A_d, so the mutated bound cannot fail (room)")

# ---------------- M: further mutants ----------------
# z = ceil(3b/4) - 1 in the lower bound p_i >= 4^(-i)
fails = []
for b in range(2, 3001):
    z = (3 * b + 3) // 4 - 1
    for i in ([b // 10] if b > 200 else range(0, b // 10 + 1)):
        if b ** (2 * i) > 4 ** i * perm(z, 2 * i): fails.append((b, i))
print(f"M3 z = ceil(3b/4)-1: hypothesis 3b<=4z false; p_i >= 4^(-i) fails at {len(fails)} (b, i) "
      f"(b<=3000{'; first ' + str(fails[:5]) if fails else ''}): {'room' if not fails else 'fails'}")
# q = 4/b^(gamma/2) in cost_eq: at b = 2^1024, gamma = 1/512, b^(gamma/2) = 2: 4^i*C*2^-i*4^i = C*8^i; mutant C*2^i
bad = sum(1 for i in range(1, 60) if F(4) ** i * F(1, 2 ** i) * F(4) ** i != F(2) ** i)
good = sum(1 for i in range(0, 60) if F(4) ** i * F(1, 2 ** i) * F(4) ** i == F(8) ** i)
print(f"M4 cost_eq at b=2^1024, gamma=1/512 (b^(gamma/2)=2): true form holds for {good}/60 i; q=4/b^(gamma/2) "
      f"fails for {bad}/59 i>=1")
# B0 = ceil(16^(2/gamma)): gamma = 1/512 gives b = 2^4096 and q = 16/2^4 = 1
print("M5 B0' = ceil(16^(2/gamma)), gamma=1/512: b = 2^4096, b^(gamma/2) = 2^4, q = 1: q<=1/2 false "
      "(accumulate inapplicable), q^i = 1 > b^-25 for every i: fails")
# gamma*i just below 100: i = T-1 at b = 2^8192, gamma = 1/512
print(f"M6 gamma*i < 100 (i = T-1 = 51199) at b = 2^8192: log2 q^i = {-4*51199} > log2 b^-25 = {-204800}: "
      "rate fails")
print("M7 s just below 2d: normalized_loss (C4.83) needs 2d <= s; the proof of endpoint stops there; the event "
      "loss can only grow as s decreases; not decided at the record's sizes (room or failure unknown)")
