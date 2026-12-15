# Referee B, PR 28: own exact checks of the algebraic steps (written from the mathematics).
import random
from fractions import Fraction as Fr
from math import gcd, log, exp, sqrt

rng = random.Random(28)

# 1. GREEDY §1: transitions for a = b-1 (mod b^2), k >= 2.
bad = 0; maxmult = 0; meanviol = 0; ntests = 0
for b in list(range(5, 61)) + [64, 72, 90, 96, 120, 210, 216]:
    for k in (2, 3, 5, 8):
        for _ in range(3):
            bk = b ** k
            a = b - 1 + b * b * rng.randrange(bk // (b * b))
            C2, C3 = a * a // bk, a ** 3 // bk
            c2, c3 = C2 % b, C3 % b
            Iplus = {}
            nxt2, nxt3 = [], []
            for d in range(b):
                x = a + d * bk
                A = (x * x // bk) % b
                B = (x ** 3 // bk) % b
                if A != (c2 - 2 * d) % b or B != (c3 + 3 * d) % b:
                    bad += 1
                if (3 * A + 2 * B) % b != (3 * c2 + 2 * c3) % b or (A + B - c2 - c3) % b != d:
                    bad += 1
                p2 = (x * x // (bk * b)) % b
                p3 = (x ** 3 // (bk * b)) % b
                if p2 != (C2 // b + 2 * d + (c2 - 2 * d) // b) % b:
                    bad += 1
                if p3 != (C3 // b - 6 * d + (c3 + 3 * d) // b) % b:
                    bad += 1
                Ip = (3 * p2 + 2 * p3) % b
                Iplus[Ip] = Iplus.get(Ip, 0) + 1
                nxt2.append(p2); nxt3.append(p3)
            maxmult = max(maxmult, max(Iplus.values()))
            ntests += 1
            # mean zero of next B_z for z of order 2 / 3
            if b % 2 == 0:
                s = sum((-1) ** v for v in nxt2)  # chi_{b/2}(c2^+)
                if s != 0:
                    meanviol += 1
            if b % 3 == 0:
                import cmath
                w = cmath.exp(2j * cmath.pi / 3)
                s = sum(w ** v for v in nxt3)  # chi_{b/3}(c3^+), v mod 3 well defined since 3|b
                if abs(s) > 1e-9:
                    meanviol += 1
print(f"1. transitions: {ntests} (b,k,a) cases, formula mismatches={bad}, max multiplicity of I+ = {maxmult} (claim <= 72), "
      f"nonzero means of next order-2/3 character = {meanviol}")

# 2. PROOF §1: a full block [HP,(H+1)P) inside I_b, b mod 5 != 1.
def ilen(x, b):
    n = 0
    while x:
        x //= b; n += 1
    return n

def iroot_ge(b, num, den, P):
    # least integer H with (H*P)^den >= b^(num) * P^den ... i.e. H >= b^(num/den)
    H = 1
    while H ** den < b ** num:
        H += 1
    return H

fails = []
for b in range(7, 400):
    if b % 5 == 1:
        continue
    L = (b + 3) // 5; m = L - 1; t = b - 5 * m - 2
    P = b ** m
    lo = [(0, 1), (1, 3), (1, 2), (2, 3), (1, 1)]
    num, den = lo[t]
    H = iroot_ge(b, num, den, P)
    ok = True
    for n in (H * P, (H + 1) * P - 1):
        if ilen(n * n, b) + ilen(n ** 3, b) != b:
            ok = False
    if not ok:
        fails.append(b)
print(f"2. block [HP,(H+1)P) in I_b (endpoints, I_b is an interval): failures among b=7..399, b%5!=1: {fails}")

# 3. PROOF (12): den(S*alpha) >= b^{max gap}/(j*R) with top frequency not divisible by b.
viol = 0; tot = 0
for _ in range(20000):
    b = rng.choice([2, 3, 4, 6, 8, 10, 12, 30, 7, 9])
    s = rng.randrange(0, 4)
    j = rng.randrange(1, 5)
    R = rng.choice([2, b, b * b])
    levels = sorted(rng.sample(range(s + 1, s + 14), j), reverse=True)
    hs = [rng.randrange(-R + 1, R) for _ in levels]
    if hs[0] == 0 or hs[0] % b == 0:
        continue
    if any(h == 0 for h in hs):
        continue
    alpha = sum(Fr(h, b ** l) for h, l in zip(hs, levels))
    Sa = alpha * b ** s
    gaps = [levels[i] - levels[i + 1] for i in range(len(levels) - 1)] + [levels[-1] - s]
    g = max(gaps)
    tot += 1
    if Sa.denominator * j * R < b ** g:
        viol += 1
print(f"3. denominator observation: {tot} random frequency vectors, violations of den(S alpha)*j*R >= b^maxgap: {viol}")

# 4. constants
cs = 0.4 + 0.6 * log(0.6)
print(f"4. c* = {-cs:.10f}... sign: int_0^0.4 log(1-x)dx = {cs:.10f};  theta* = {1-0.6*exp(-0.6):.10f}")
# Bonferroni even truncations approach from below for theta
for j in (2, 4, 6, 8, 10):
    p = sum((-0.6) ** k / __import__('math').factorial(k) for k in range(j + 1))
    print(f"   j={j}: 1-(3/5)*p_j = {1-0.6*p:.8f}")

# 5. leading-order size of the PROOF bound at finite b (ignoring o(1) and Bonferroni truncation):
#    s/b ~ 1/5 - x, g/b ~ 3/5 - 2x with x = 1/sqrt(ln b); bound 2s/b + (1-2s/b)(1-exp(-g/b)).
def lead(lnb):
    x = 1 / sqrt(lnb)
    sb = 0.2 - x; gb = 0.6 - 2 * x
    if sb < 0:
        return None
    return 2 * sb + (1 - 2 * sb) * (1 - exp(-gb))
for lnb in (25, 69.3, 100, 1000, 1e4, 1e5, 1e6):
    print(f"5. ln b = {lnb:g}: leading-order D/b bound = {lead(lnb)}")
lo_, hi_ = 26.0, 1e9
for _ in range(200):
    mid = sqrt(lo_ * hi_)
    if lead(mid) < 0.6405:
        lo_ = mid
    else:
        hi_ = mid
print(f"   leading-order bound exceeds 0.6405 only for ln b >= {hi_:.4g} (b >= e^{hi_:.4g})")
