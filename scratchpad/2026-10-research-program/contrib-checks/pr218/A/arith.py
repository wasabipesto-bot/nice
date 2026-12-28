#!/usr/bin/env python3
"""PR 218 referee A: exact arithmetic of the explicit inequalities in NOTES.md (own code, standard library only).
Run on the second machine under nice -n 19 with a memory bound set below."""
import resource, math
from fractions import Fraction as F
CAP = 2 * 1024**3
for name in ("RLIMIT_AS", "RLIMIT_DATA", "RLIMIT_RSS"):  # soft limit only, below the existing hard limit
    try:
        lim = getattr(resource, name)
        soft, hard = resource.getrlimit(lim)
        new = CAP if hard == resource.RLIM_INFINITY else min(CAP, hard)
        resource.setrlimit(lim, (new, hard))
        print("memory bound set:", name, new)
        break
    except Exception as e:
        print("memory bound refused:", name, e)

out = []
def say(*a):
    print(*a, flush=True)

# 1. Constants of §3 (c = .24, gamma = .0001) against TRANSFER's constraints, exact fractions.
c, g = F(24, 100), F(1, 10000)
T = math.ceil(100 / g)
say("1. c, gamma, T =", c, g, T)
say("   100g < min(c, 1-4c):", 100 * g, "<", min(c, 1 - 4 * c), 100 * g < min(c, 1 - 4 * c))
say("   1-c+6g =", 1 - c + 6 * g, "=", float(1 - c + 6 * g))
sh = [4 * c - 1 + 7 * g, (17 * c - 6) / 3 + F(17, 3) * g, (8 * c - 2) / 3 + 4 * g]
say("   shell exponents:", [str(x) for x in sh], "each < -20g:", all(x < -20 * g for x in sh))
say("   1 >= 4c+9g (Lambda^-1/3 <= w):", 4 * c + 9 * g, 1 >= 4 * c + 9 * g)
say("   Nw exponent 1-2c+3g > 0:", 1 - 2 * c + 3 * g)
# m = floor(c i) >= 100 g i - 1 and low modes 2m/3 - 2 >= g i for all i >= T (worst case at i = T, linear growth)
ok_m = all(math.floor(c * i) >= 100 * g * i - 1 and F(2, 3) * math.floor(c * i) - 2 >= g * i for i in range(T, T + 1000))
say("   m >= 100 g i - 1 and 2m/3 - 2 >= g i on i in [T, T+1000) (both sides linear, slopes .24 > .01):", ok_m)
# beta <= b^(-5 g i): r' = i - floor(c i) <= (1-c) i + 1, needs (1-c) i + 1 + 5 g i <= (1-c+6g) s for i <= s, i.e. g i >= 1
say("   g*T >= 1 (so (1-c)i+1+5gi <= (1-c+6g)i for i >= T):", g * T >= 1)

# 2. Test count and the derandomisation exponent of §4 (exponents of b).
mesh = 4
cnt = 2 * (2 + mesh) + mesh + (2 + mesh) + 1  # J endpoints in [0,b^2] (two), alpha in [1/2,2], beta in [0,b^2), e
say("2. tests: exponent of b =", cnt, "; expected 200th-moment sum exponent 23 + 200/16 - 50 =", F(23) + F(200, 16) - 50)

# 3. §5 and §8 exponents (theta = b^-1/16, k = b^1/8, delta = b^-1/32, h ~ b^3/4)
say("3. theta^2 sqrt b exponent", F(1, 2) - F(2, 16), "> k exponent", F(1, 8), "; h exponent", F(3, 4), "> k exponent")
say("   b theta/delta exponent", 1 - F(1, 16) + F(1, 32), "; b sqrt(delta) exponent", 1 - F(1, 64))

# 4. p_i lower bound threshold: normalized error (16 e^30 b^(-g/4))^i must be <= 1/2 per factor
lnb_needed = (4 / float(g)) * (30 + math.log(32))
say("4. ln b needed for 16 e^30 b^(-g/4) <= 1/2: ln b >=", round(lnb_needed), "(ineffective, as stated)")
# a!/b^a >= e^-b checked exactly via b^a/a! <= sum_k b^k/k! (trivial); spot check with integers that a!*e^b >= b^a
for b in (100, 1000, 3000):
    a = b // 100
    lhs = a * math.log(b) - math.lgamma(a + 1)
    say(f"   b={b} a={a}: ln(b^a/a!) = {lhs:.3f} <= b: {lhs <= b}")

# 5. Explicit bases b = 90*ceil(100 d'/90) + 30
bad = 0
for d1 in range(1, 200001):
    b = 90 * (-(-100 * d1 // 90)) + 30
    Q = b // 3
    if not (b % 10 == 0 and b % 3 == 0 and Q % 3 != 0 and math.gcd(3, Q) == 1 and b // 100 >= d1
            and 100 * d1 + 30 <= b < 100 * d1 + 120 and b >= 5 * d1 - 3):
        bad += 1
say("5. explicit bases, d' in [1, 200000]: failures =", bad)

# 6. Family conditions at e = 0 for (P^(2s), Q^s), every b = PQ coprime, 10 | b, b <= 3000, P >= 3
def fac(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f
nf = 0; nsplit = 0
for b in range(10, 3001, 10):
    s = b // 10
    fb = fac(b)
    primes = list(fb)
    for mask in range(1 << len(primes)):
        P = 1
        for k, p in enumerate(primes):
            if mask >> k & 1: P *= p ** fb[p]
        Q = b // P
        if P < 3 or Q < 2: continue
        nsplit += 1
        for p, a in fb.items():
            al = 2 * s * a if P % p == 0 else 0
            ga = s * a if Q % p == 0 else 0
            e = 0
            if not (3 * al >= a * e and 2 * al + ga >= a * (s + e) and al + 2 * ga >= a * (2 * s + e)):
                nf += 1
say("6. family conditions (P^(2s), Q^s), e = 0, 10|b<=3000:", nsplit, "splits, failures", nf)

# 7. Schedule and N condition at P = 3 on the explicit family: least b (b = 30 mod 90) where all hold
#    N = b^s/((b-1) 3^(2s)) >= b^((1-c+6g)s); h = least even >= b^(3/4) < s/3; R = largest even <= s with b^(R+4) <= N,
#    R > 2s/3 + 2; #even levels in [s/3, 2s/3] >= floor(b/100). Logs in double precision; margins printed.
def sched(b, P=3):
    s = b // 10
    lnN = s * math.log(b) - math.log(b - 1) - 2 * s * math.log(P)
    condN = lnN - float(1 - c + 6 * g) * s * math.log(b)
    h = math.ceil(b ** 0.75); h += h % 2
    R = math.floor(lnN / math.log(b)) - 4; R -= R % 2; R = min(R, s - s % 2)
    lo, hi = -(-s // 3), (2 * s) // 3
    nev = len([l for l in range(lo, hi + 1) if l % 2 == 0])
    return s, condN, h, R, nev
first = None
for k in range(0, 100000):
    b = 90 * k + 30
    s, condN, h, R, nev = sched(b)
    if condN > 1 and h < s / 3 and R > 2 * s / 3 + 2 and nev >= b // 100:
        first = (b, s, condN, h, R, nev); break
say("7. least explicit P=3 base with N, h, R, slot conditions:", first)
for b in (first[0], 90 * 1111 + 30, 90 * 11111 + 30, 90 * 111111 + 30):
    s, condN, h, R, nev = sched(b)
    say(f"   b={b}: s={s} lnN-margin={condN:.1f} h={h} (s/3={s/3:.1f}) R={R} (2s/3+2={2*s/3+2:.1f}) s-R={s-R}"
        f" 2s*log_b3={2*s*math.log(3)/math.log(b):.2f} even slots={nev} d={b//100}")

# 8. Slope exclusion (§6): measure of {u in [1/2,199/200): ||3qu/2|| < 10/b}, summed over q <= sqrt b, exact rationals
def excl(b):
    tot = F(0)
    lo_u, hi_u = F(1, 2), F(199, 200)
    for q in range(1, math.isqrt(b) + 1):
        a = F(3 * q, 2); eps = F(10, b)
        lo, hi = a * lo_u, a * hi_u
        for n in range(math.floor(lo) - 1, math.ceil(hi) + 2):
            x0, x1 = max(lo, n - eps), min(hi, n + eps)
            if x1 > x0: tot += (x1 - x0) / a
    return tot
for b in (1000, 10000):
    m = excl(b)
    say(f"8. slope exclusion b={b}: measure {float(m):.5f}, times sqrt(b) = {float(m)*math.sqrt(b):.2f}")

# 9. Retention: digit j+1 forced to b-1 needs 2 b^(j+1-s) < 1 with j = floor(2s/3); and width of u^2 over [u,u+1/B]
say("9. retention: j+1-s <= -1 for s >= 6:", all((2 * s) // 3 + 1 - s <= -1 for s in range(6, 100000)))
say("   (u+1/B)^2-u^2 < 2/B for u < 199/200, B >= 10^6:", F(199, 100) * 1 + F(1, 10**6) < 2)

# 10. Background factor floor: (z - 2s)/b with z/b >= 3/4 - theta, s = b/10
for b in (10**4, 10**6, 10**8):
    th = 1 / math.ceil(b ** (1 / 16))
    say(f"10. b={b}: theta={th:.4f}, (z-2s)/b >= {0.75 - th - 0.2:.4f} (> 1/2: {0.75 - th - 0.2 > 0.5})")
say("done")
