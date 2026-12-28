# Referee A, PR 220: exact checks of the explicit inequalities (stdlib only, integers and Fractions).
import random
from fractions import Fraction as F
from math import gcd

out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))

# ---- §3.1 parameters and the two counting bounds of the narrow classes (worst case Q = p^A) ----
say("== §3.1 parameters, next-letter and top-string bounds (Q = p^A is the worst case) ==")
for A in range(7, 41):
    k0 = A + 1; t0 = (A + 1) * k0 + A + 2; n = (A + 1) * t0 + A + 10; h = n + 1
    ok_v = (n >= A + (A + 1) * t0 + 2) and (t0 >= A + (A + 1) * k0 + 2)
    if A <= 10 or A in (16, 20, 40):
        say(f"A={A} k0={k0} t0={t0} n={n} h={h} v>=A+(A+1)t+2 at (n,t0),(t0,k0): {ok_v}")
    assert ok_v
for A in (7, 8, 10, 16):
    k0 = A + 1; t0 = (A + 1) * k0 + A + 2; n = (A + 1) * t0 + A + 10
    for p in (7, 11, 13):
        Q = p ** A; b = p * Q
        v = k0 + 1
        nl = F(p ** (v - 1) + Q, p ** v - Q)          # (p^(v-1)/Q+1)/(p^v/Q-1)
        assert nl <= F(4, p), (A, p)
        for (vv, t) in ((n, t0), (t0, k0)):
            X = F(p ** vv, Q)
            lhs = (X / b ** t + 1) / (X - 1)
            assert lhs <= F(3, b ** t), (A, p, vv, t)
    say(f"A={A}: next-letter <= 4/p and top-string <= 3/b^t hold exactly at p=7,11,13, Q=p^A")

# ---- box sum exponent: i/50 + max(-floor(i/4), m0 - floor(i/2) + floor(i/4)) against -i/20 ----
say("== §3.1 box sum: exponent of p, per unit i, worst margin below -1/20 ==")
for A in (7, 8, 16, 40):
    worst = None
    for i in range(100 * (A + 1), 40001):
        m0 = i // (100 * (A + 1))
        e = F(i, 50) + max(-(i // 4), m0 - i // 2 + i // 4)
        marg = (F(-i, 20) - e) / i
        worst = marg if worst is None or marg < worst else worst
    say(f"A={A}: min over i in [100(A+1), 4e4] of (-i/20 - exponent)/i = {float(worst):.5f} (>0 needed)")
    assert worst > 0

# ---- line (Cauchy/Parseval) bound: least i with m0 - h >= i/(200(A+1)) + 1 ----
say("== §3.1 line bound: least depth i where p^((h-m0)/2) <= p^(-i/(400(A+1)))/sqrt(2) for all p>=3 ==")
for A in (7, 8, 16, 40):
    k0 = A + 1; t0 = (A + 1) * k0 + A + 2; n = (A + 1) * t0 + A + 10; h = n + 1
    lo, hi = 1, 10 ** 12
    # monotone: find least i with m0 - h - i/(200(A+1)) >= 1 (then also for larger i, up to floor jitter: check +-)
    def good(i):
        return (i // (100 * (A + 1))) - h - F(i, 200 * (A + 1)) >= 1
    while lo < hi:
        mid = (lo + hi) // 2
        if good(mid): hi = mid
        else: lo = mid + 1
    i0 = lo
    assert all(good(j) for j in range(i0 + 100 * (A + 1), i0 + 100 * (A + 1) + 5000))
    # p needed so that d0 = ceil(p^(2/5)) >= i0 + 100(A+1)
    need = (i0 + 100 * (A + 1))
    say(f"A={A}: h={h}, threshold i ~ {i0}; d0=ceil(p^(2/5)) exceeds it once p >= {need}^(5/2) ~ 10^{len(str(need))*5/2:.0f}")

# ---- cost 2^(10 i) against p^(-i/(400(A+1))) -> p^(-i/(1000(A+1))): ln p >= 20000 ln2 (A+1)/3 ----
say("== §3.1 sign/bin cost: need p^(3/(2000(A+1))) >= 2^10, i.e. log2 p >= 20000(A+1)/3 ==")
for A in (7, 8, 16, 40):
    say(f"A={A}: log2 p >= {F(20000 * (A + 1), 3)} = {20000 * (A + 1) / 3:.0f}")

# ---- background sizes: .24b <= l <= .25b+1, l-m+a >= .04b, z >= .7b (z = floor(3b/4), m = 2s = b/5) ----
say("== §5 sizes over b = 10s in [70, 200000], d in {0, floor(b/100)} ==")
bad = 0
for b in range(70, 200001, 10):
    z = (3 * b) // 4; m = b // 5
    for d in (0, b // 100):
        l = b - z - d
        if not (F(24, 100) * b <= l <= F(25, 100) * b + 1): bad += 1
        if not (l - m >= F(4, 100) * b): bad += 1   # a >= 0
        if not (z >= F(7, 10) * b): bad += 1
say(f"violations: {bad}")
assert bad == 0

# ---- §9 base construction ----
say("== §9 base for dimension d ==")
def iroot_ceil(d, k):
    x = int(round(d ** (1.0 / k)))
    while x ** k < d: x += 1
    while x > 1 and (x - 1) ** k >= d: x -= 1
    return x
def ilog2_floor(x):
    return x.bit_length() - 1
def isprime(q):
    if q < 2: return False
    i = 2
    while i * i <= q:
        if q % i == 0: return False
        i += 1
    return True
for d in (400000, 10 ** 6, 10 ** 9, 10 ** 15, 10 ** 30, 10 ** 60):
    ll = ilog2_floor(ilog2_floor(d))
    r = int(round(ll ** 0.1))
    while r ** 10 > ll: r -= 1
    while (r + 1) ** 10 <= ll: r += 1
    L = max(8, r)
    c = iroot_ceil(d, L)
    p = c
    while not isprime(p): p += 1
    assert p <= 2 * c
    Q = 10 * (-(-100 * d // (10 * p)))  # least multiple of 10 >= 100d/p
    while gcd(Q, p) != 1: Q += 10
    b = p * Q
    ok = (p > 5 and 100 * d <= b < 100 * d + 20 * p and d <= b // 100 and b % 10 == 0
          and p ** 6 <= Q <= p ** (2 * L))
    import math
    say(f"d=1e{len(str(d))-1}: L={L} p={p} Q~1e{len(str(Q))-1} b~1e{len(str(b))-1} log_p Q={math.log(Q)/math.log(p):.3f} log_b p={math.log(p)/math.log(b):.4f} checks={ok}")
    assert ok

# ---- §8 window identity under the shift, and one bin per step ----
say("== §8 window identity: digits L..L+s-1 of (xB+y)^3 = low s digits of floor(y^3/B^2) + 3 Q^s eta^2 H ==")
def digits_low(v, b, k):
    r = []
    for _ in range(k):
        r.append(v % b); v //= b
    return r
rng = random.Random(220)
for (p, Q) in ((7, 10), (11, 10), (13, 20)):
    b = p * Q; s = b // 10; L = (b + 3) // 5; B = b ** s
    assert L == 2 * s
    cnt = 0
    for _ in range(1500):
        eta = rng.randrange(1, p ** s)
        if eta % p == 0: continue
        y = Q ** s * eta
        if y >= B: continue
        H = rng.randrange(p ** s)
        # t with x = p^s H + p^(2s) t in [B/2, B)
        tlo = -(-(B // 2 - p ** s * H) // p ** (2 * s)); thi = (B - 1 - p ** s * H) // p ** (2 * s)
        if tlo > thi: continue
        t = rng.randrange(max(tlo, 0), thi + 1)
        x = p ** s * H + p ** (2 * s) * t
        n = x * B + y
        win = [(n ** 3 // b ** (L + i)) % b for i in range(s)]
        ident = digits_low(y ** 3 // B ** 2 + 3 * Q ** s * eta ** 2 * H, b, s)
        assert win == ident, (p, Q, eta, H, t)
        # one bin per step: vary digit i of H (base p)
        i = rng.randrange(s)
        Hi = H - ((H // p ** i) % p) * p ** i
        letters = [digits_low(y ** 3 // B ** 2 + 3 * Q ** s * eta ** 2 * (Hi + p ** i * tt), b, s)[i] for tt in range(p)]
        assert len(set(letters)) == p and len({c % Q for c in letters}) == 1
        cnt += 1
    say(f"p={p} Q={Q} b={b} s={s}: {cnt} random (eta, H, t) agree; each step's p letters distinct in one bin mod Q")

# p | eta forces a repeat in E(y): b | y, so the two lowest digits of y^2 are 0
for (p, Q) in ((7, 10), (11, 10)):
    b = p * Q; s = b // 10; B = b ** s
    for eta in range(p, p ** 3, p):
        y = Q ** s * eta
        sq = digits_low(y * y, b, s)
        assert sq[0] == 0 and sq[1] == 0
say("p | eta => low two digits of y^2 are 0 (repeat in E(y)): checked p=7,11, eta < p^3")

print("\n".join(out))
print("ALL ASSERTIONS PASSED")
