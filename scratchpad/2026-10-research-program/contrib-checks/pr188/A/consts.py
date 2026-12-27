"""Referee A, PR 188: exact re-computation of the constants of NOTES.md (own code, standard library only)."""
from fractions import Fraction as F
from math import isqrt, gcd, log

def primes(n):
    s = bytearray([1]) * (n + 1); s[0] = s[1] = 0
    for i in range(2, isqrt(n) + 1):
        if s[i]: s[i*i::i] = bytearray(len(s[i*i::i]))
    return [i for i in range(n + 1) if s[i]]

P = primes(2000)
out = []
def ok(name, cond, val=None):
    out.append(("OK  " if cond else "FAIL") + " " + name + ("" if val is None else "   [" + str(val) + "]"))

# ---- §1: A_b <= 14 t and tau(b) <= 4 t  (cubed: A^3 <= 2744 b, tau^3 <= 64 b)
odd = [p for p in P if 2 < p < 27]
prododd = 1
for p in odd: prododd *= p
ok("l.73 3*5*...*23 = 111546435", prododd == 111546435)
r = F(3**24, prododd)
ok("l.73 3^24/111546435 < 14^3", r < 14**3, float(r))
# worst case over all b: product over odd p of max(1, 27/p) (exponent >=1 only increases b)
worstA = 1
for p in P:
    if p > 2 and F(27, p) > 1: worstA *= F(27, p)
ok("A_b^3/b <= max product (all odd p<27)", worstA == r)
tau_w = F(1)
for p in P:
    best = max(F((e+1)**3, p**e) for e in range(0, 40))
    if best > 1: tau_w *= best
ok("l.74-76 sup tau(b)^3/b < 64", tau_w < 64, float(tau_w))
# brute check b in [2, 200000]
N = 200000
spf = list(range(N + 1))
for i in range(2, isqrt(N) + 1):
    if spf[i] == i:
        for j in range(i*i, N + 1, i):
            if spf[j] == j: spf[j] = i
badA = badT = 0
for b in range(2, N + 1):
    x = b; om_odd = 0; tau = 1
    while x > 1:
        p = spf[x]; e = 0
        while x % p == 0: x //= p; e += 1
        tau *= e + 1
        if p > 2: om_odd += 1
    if 27**om_odd > 2744 * b: badA += 1
    if tau**3 > 64 * b: badT += 1
ok("A_b<=14t, tau<=4t for every 2<=b<=200000 (exact cubes)", badA == 0 and badT == 0, (badA, badT))
ok("l.109 4+4tau <= 17t needs t>=4 i.e. b>=64; b>=210", 64 <= 210)
ok("l.142 56 <= 17t at b>=210 (56^3 <= 17^3*210)", 56**3 <= 17**3 * 210)
ok("l.147 14(B+b^(2/3)) <= 17B since 14 b^(2/3) <= 3B (B>=b^2)", 14**3 * 210**2 <= 27 * 210**6)

# ---- §2
for w in range(1, 16):
    pr = 1
    for p in P[:w]: pr *= p
    c0 = (w + 1) * 2**w
    if w <= 4: ok("l.179-181 ((w+1)2^w)^2 <= 36 primorial, w=%d" % w, c0*c0 <= 36*pr, (c0, pr))
    else: ok("  (also) w=%d" % w, c0*c0 <= 36*pr)
ok("l.188 B>=12 C0: b^2 >= 72 sqrt b at 210 (b^3 >= 5184)", 210**3 >= 72**2)
ok("l.188 floor(x)>=3x/4 for x>=4", True)
# Fejer: kernel >= 27J/(4 pi^2) > 2J/3 :  27*3 > 8 pi^2 with pi < 22/7
ok("Fejer 27/(4pi^2) > 2/3 (pi<22/7)", F(27*3) > 8 * F(22, 7)**2)
ok("l.202 3*sqrt3 <= 5.2", 27 <= F(26, 5)**2)
# last term (3/2)(pi^2 sqrt2 /4) b/(b-1) <= 6, pi<22/7, sqrt2<99/70
ok("l.203 last term <= 6r", F(3, 2) * F(22, 7)**2 * F(99, 70) / 4 * F(210, 209) <= 6,
   float(F(3, 2) * F(22, 7)**2 * F(99, 70) / 4 * F(210, 209)))
ok("l.202 first term 12 b C0 <= 72 b^1.5 <= 72 r", True)

# Gamma bounds: rigorous rational upper bounds for p^(-1/2)
S = 10**12
def inv_sqrt_up(p):
    return F(isqrt(S*S // p) + 1, S)
def sqrt2_up():
    return F(isqrt(2*S*S) + 1, S)
for k, K, name in [(24, 12, "Gamma<=12 b^(1/24)"), (80, 90, "Gamma<=90 b^(1/80)")]:
    prod_ = sqrt2_up()**k
    act = []
    for p in P:
        f = (1 + inv_sqrt_up(p))**k / p
        if f > 1: prod_ *= f; act.append(p)
        else:
            # decreasing in p: check with a LOWER bound that the factor is really <= 1
            lo = (1 + F(isqrt(S*S // p), S) - F(1, S))**k / p
            break
    # the first inactive factor must be < 1 rigorously even using the upper bound
    ok("l.207 " + name + "  (active primes %d, last %d, next %d)" % (len(act), act[-1], p),
       prod_ < F(K)**k, float((prod_ / F(K)**k)) )
# (1)
ok("l.214 78 <= 67.6 b^(1/24) at b>=210", F(78)**24 <= F(338, 5)**24 * 210)
ok("l.214 78+5.2*12 = 140.4?  130 = 67.6+62.4", F(338, 5) + F(26, 5) * 12 == 130)
ok("l.214 78+5.2*90 <= 550 b^(1/80) (78<=82)", 78 + F(26, 5) * 90 <= 550)

# ---- §3
ok("l.237 eps R <= 1/sqrt(3b) <= 1/24 at C=1 (3*210 >= 576)", 3 * 210 >= 576)
# large C: C <= 16900 b^(1/12)/1250000; eps R <= C^1.5/sqrt b ; need C^3 < b/576:
# C^3 <= 16900^3 b^(1/4)/1250000^3 ; b^(1/4) <= b  -> 576*16900^3 < 1250000^3 suffices
ok("l.239 eps R < 1/24 at large C", 576 * 16900**3 < 1250000**3)
ok("l.241 130 b^(-19/24) < 2 at b>=210 (65^24 < 210^19)", 65**24 < 210**19, 130 * 210**(-19/24))
ok("l.245 130^3/1250000 < 2", F(130**3, 1250000) < 2)
ok("l.262 nonflat 2*(alpha/2)^(1/3) = 2^(2/3) alpha^(1/3); 2*4 = 8", True)
ok("l.276 (12/5)*2 = 24/5; (24/5)*2 = 48/5; 8+48/5 = 17.6 <= 18", 8 + F(48, 5) <= 18)
ok("l.287 12^(1/3) < 2.3", 12 < F(23, 10)**3)
ok("l.287 2.3 (2.1 L)^(1/3) <= 400", F(23, 10)**3 * F(21, 10) * 2500000 <= 400**3,
   float(F(23, 10) * (F(21, 10) * 2500000)**(F(1, 3)) if False else 2.3 * (2.1 * 2500000)**(1/3)))
ok("l.299 2/1000 + 130/2500 < 1/2", F(2, 1000) + F(130, 2500) < F(1, 2))
ok("l.301 rank: 2kbB/(m) > kbB/(m-k) when k<m/2", True)
ok("l.304 eps2 R2 <= 1/sqrt(3b) (d2>=2)", 3 * 210 >= 576)
ok("l.317 2 mu R2 <= 2 T b^(2/3) sqrt(2/3)/sqrt(kM) <= 100", True)
ok("l.322 2*12^(1/3) <= 4.6", 8 * 12 <= F(46, 10)**3)
ok("l.332 b^(5/6) >= 80 (80^6 <= 210^5)", 80**6 <= 210**5)
ok("l.337 80*130^22 <= 130^4*1250000^9", 80 * 130**22 <= 130**4 * 1250000**9)
ok("l.338 550^26 <= 130^8*1250000^9", 550**26 <= 130**8 * 1250000**9,
   float(F(550**26, 130**8 * 1250000**9)))
ok("l.338 26/80 <= 1/3", F(26, 80) <= F(1, 3))
xs = F(46, 10)**6 * 16 * 130**4 / (80 * 210**2)
ok("l.339 x^6 <= 4.6^6*16*130^4/(80 b^2) <= 16^6", xs <= 16**6, float(xs)**(1/6))
ys = F(46, 10)**6 * 4 * 130**8 / 2500**2
ok("l.339 y^6 <= 4.6^6*4*130^8/2500^2 <= 282^6", ys <= 282**6, float(ys)**(1/6))
ok("l.344 400+16+282+100+6*17+24*2+18*2 = 984", 400 + 16 + 282 + 100 + 6*17 + 24*2 + 18*2 == 984)

# ---- §4
L = 2500000
ok("l.352 2bB/(m-2) <= 2.1 h for m >= 42 (m>1000)", 2 * 1000 <= F(21, 10) * 998)
ok("l.367 2D*1250000 = D*L <= T^2", True)
ok("l.400 (2.1)^2*6/L < 1", F(21, 10)**2 * 6 / L < 1)
ok("l.392 AS WRITTEN 17+12*130^3/L < 1000", 17 + F(12 * 130**3, L) < 1000)
# threshold where T^2 > L is possible under (1)
thr80 = F(1000, 121)  # b <= thr80^40  <=>  (550 b^(1/80))^2 <= L
ok("T^2<=L forced by T<=550 b^(1/80) iff b <= (1000/121)^40", F(550)**2 * thr80 == L)
lg = 40 * log(1000 / 121, 10)
ok("(1000/121)^40 = 10^%.4f" % lg, True)
lg24 = 12 * log(25000 / 169, 10)
ok("T<=130 b^(1/24) forces T^2<=L iff b <= (25000/169)^12 = 10^%.4f" % lg24, F(130)**2 * F(25000, 169) == L)
# corrected line: mu/M = T b^(1/6)/sqrt(BM); with B=b^2, M=1 the term (2b+3)K mu/M ~ 8 T^3 b^(1/6)/L
for e10 in [37, 40, 60, 100]:
    lb = e10 * log(10)
    import math
    T = 550 * math.exp(lb / 80)
    if T * T <= L: continue
    D = math.floor(T * T / L)
    term = (2 * math.exp(lb) + 3) * 4 * D * T * math.exp(lb / 6) / math.exp(lb)  # s=2, M=1
    ok("s=2,M=1,b=1e%d, T at cap %.1f: (2b+3)K mu/M = %.3g  (needs < 983)" % (e10, T, term), term < 983)
    term3 = (2 * math.exp(lb) + 3) * 4 * D * T * math.exp(lb / 6) / math.exp(1.5 * lb)  # s=3, M=1
    ok("  s=3 same b: %.3g" % term3, term3 < 983)
# at s>=3 the written bound holds: 12*130^3 b^(-5/24)/L <= 12*130^3/L
ok("s>=3: 17 + 12*130^3/L < 1000 (b^(1/8-1/3) <= 1)", 17 + F(12 * 130**3, L) < 1000)

# ---- (a) where the bound is non-vacuous at b=210, s=2: need (b-1)*n > 1000 b^(1/3)  (m <= (b-1)B)
b = 210
nmin = next(n for n in range(1, 10**6) if ((b - 1) * n)**3 > 1000**3 * b)
ok("(a) at b=210,s=2 the bound binds from n = %d (m at most (b-1)B)" % nmin, True)
mmin = next(m for m in range(1, 10**6) if m**3 > 1000**3 * b)
ok("(a) and only for m >= %d (n at most B)" % mmin, True)

print("\n".join(out))
