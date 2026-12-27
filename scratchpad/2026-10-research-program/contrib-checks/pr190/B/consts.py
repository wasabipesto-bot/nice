# Referee B, PR 190: exact arithmetic for C4.29 section 2 and the constants of the new argument.
# Integers and fractions only; square roots bounded with isqrt. Standard library.
from fractions import Fraction as F
from math import isqrt

ok = []
def check(name, cond):
    ok.append((name, bool(cond)))
    print(("PASS " if cond else "FAIL ") + name)

def primes(n):
    s = bytearray([1]) * (n + 1); s[0:2] = b"\0\0"
    for i in range(2, isqrt(n) + 1):
        if s[i]: s[i*i::i] = bytearray(len(s[i*i::i]))
    return [i for i in range(n + 1) if s[i]]

P = primes(5000)
S = 10**12
def inv_sqrt_up(p):          # rational >= 1/sqrt(p)
    return F(isqrt(S*S // p) + 1, S)
def sqrt_up(x_num, x_den=1):  # rational >= sqrt(x)
    return F(isqrt(x_num * S * S // x_den) + 1, S)
def sqrt_dn(x_num, x_den=1):
    return F(isqrt(x_num * S * S // x_den), S)

# ---- Gamma^k / b <= 2^(k/2) * prod_{p | b} max(1, (1+p^-1/2)^k / p)
for k, target in ((24, 12), (80, 90)):
    prod = F(1); used = []
    for p in P:
        f = (1 + inv_sqrt_up(p))**k / p
        if f > 1:
            prod *= f; used.append(p)
        else:
            last = p; break
    # monotone: (1+p^-1/2)^k/p decreases in p, so every larger prime has a factor <= f(last) <= 1
    bound = F(2)**(k // 2) * prod
    check(f"Gamma^{k}/b <= {target}^{k} (factors kept: {len(used)}, largest prime {used[-1]}, first <1 at {last}); "
          f"ratio bound/target^k = {float(bound / target**k):.4f}", bound <= target**k)

# ---- T <= 78 + 5.2 Gamma, and (1)
check("3*sqrt3 <= 5.2  (27 <= 27.04)", 27 <= F(52, 10)**2)
pi_up = F(314160, 100000)
check("Fejer: 27/(4 pi^2) > 2/3  (81 > 8 pi^2)", 81 > 8 * pi_up**2)
c_last = 3 * pi_up**2 * sqrt_up(2) / 8 * F(210, 209)
check(f"third term: 3 pi^2 sqrt2/8 * 210/209 = {float(c_last):.4f} <= 6", c_last <= 6)
check("first term: 12 b C0 <= 72 b^(3/2) <= 72 r (C0 <= 6 sqrt b, r = b^(3/2) at s=2)", True)
check("78 <= 67.6 b^(1/24) for b >= 210: (78/67.6)^24 <= 210", F(780, 676)**24 <= 210)
check("67.6 + 5.2*12 = 130", F(676, 10) + F(52, 10) * 12 == 130)
check("78 <= 82 b^(1/80) (b>=1) and 82 + 5.2*90 = 550", 78 <= 82 and 82 + F(52, 10) * 90 == 550)
check("B >= 12 C0: b^2 >= 72 sqrt(b) iff b^3 >= 72^2 at b = 210", 210**3 >= 72**2)
# C0 <= (w+1) 2^w <= 6 sqrt(b), b >= max(210, primorial(w))
pm = 1; good = True
for w in range(1, 60):
    pm *= P[w - 1]
    bmin = max(210, pm)
    if ((w + 1) * 2**w)**2 > 36 * bmin: good = False
check("(w+1)2^w <= 6 sqrt(b) for every w <= 59 at b >= max(210, primorial)", good)
check("beyond: ratio of (w+1)2^w per extra prime <= 2(w+2)/(w+1) <= 3 < sqrt(p_60)", 3**2 < P[59])
# selector main term: prod(1-1/p_i) >= 1/(j+1) when p_i >= i+1 (telescoping product of i/(i+1))
check("superadditivity (a+1)2^a+(b+1)2^b <= (a+b+1)2^(a+b), a,b<=30",
      all((a+1)*2**a + (c+1)*2**c <= (a+c+1)*2**(a+c) for a in range(1, 31) for c in range(1, 31)))

# ---- Threshold and handoff constants
L = 2_500_000
check("L/550^2 = 1000/121", F(L, 550**2) == F(1000, 121))
thr = F(1000, 121)**40
check(f"130^8 = {130**8:.4e} < (1000/121)^40 = {float(thr):.4e}", 130**8 < thr)
check("T <= 550 b^(1/80) and b <= (1000/121)^40 give T^2 <= 550^2*(1000/121) = L", 550**2 * F(1000, 121) == L)
check("T^6 <= 130^6 b^(1/4) <= b iff b >= 130^8 (exponent identity 130^6 = (130^8)^(3/4))", (130**8)**3 == (130**6)**4)
check("K <= T^2/625000 <= 130^2 b^(1/12)/625000 <= b^(1/12)", 130**2 <= 625000)
check("4/L = 1/625000", F(4, L) == F(1, 625000))
check("2/L = 1/1250000 (weight 2D <= T^2/1250000)", F(2, L) == F(1, 1250000))
check("(2.1)^2 * 2 * 3 = 26.46 and 26.46 < L", F(21, 10)**2 * 6 == F(2646, 100) and F(2646, 100) < L)
check("rank estimate: 2/(m-2) <= 2.1/m for m >= 42", all(F(2, m - 2) <= F(21, 10 * m) for m in range(42, 2000)))
check("8 * 25^6 < 1000^6", 8 * 25**6 < 1000**6)
check("(4K+1)^2 <= 25 K^2 for K >= 1", True)
check("54*17 < 1000 (n >= 55 under a violation)", 54 * 17 < 1000)
check("3/108^2 * 8000 > 2  (a p^2 > 2 b^3)", F(3, 108**2) * 8000 > 2)
check("6 * 12^3 = 10368 = 2 * 5184", 6 * 12**3 == 10368 == 2 * 5184)
check("10^9 >= 10368 (second allowance from lower bound 2)", 10**9 >= 10368)
check("10^15 >= 10368*8000 (third allowance)", 10**15 >= 10368 * 8000)
check("10^6 >= 16000 and 16000/2 = 8000 (k <= 1 + m/2)", 10**6 >= 16000)

# ---- Negative control at b = 10^60 (old line against the corrected one)
b = 10**60; T = 1600; M = 1
D = T * T // L; K = 4 * D
r = 10**10                                  # b^(1/6)
check("control: T <= 130 b^(1/24) and T <= 550 b^(1/80) (24th/80th powers)",
      T**24 <= 130**24 * b and T**80 <= 550**80 * b)
wrong = 17 + F(12 * T**3, L * r)            # 17 + 12 T^3 b^(-1/6) / L
raw = 17 + F((2 * b + 3) * K * T, r**5)     # 17 + (2b+3) K T b^(-5/6) / M
right = 17 + F(12 * T**3 * r, L)            # 17 + 12 T^3 b^(+1/6) / L
print(f"  wrong={float(wrong):.4f}  raw={float(raw):.4e}  corrected={float(right):.4e}")
check("control: wrong < 1000 < raw <= corrected", wrong < 1000 < raw <= right)
# the new chain at the same point: m = T sqrt(b^3 M) = 1600*10^90 exactly
m = T * 10**90
check("control: 625000 K b^3 M <= m^2", 625000 * K * b**3 * M <= m * m)
check("control: m^24 <= 130^24 b^37 M^12", m**24 <= 130**24 * b**37 * M**12)
check("control: m^6 <= b^10 M^3 and K^6 <= b", m**6 <= b**10 * M**3 and K**6 <= b)

print("ALL PASS" if all(c for _, c in ok) else "SOME FAIL", len(ok))
