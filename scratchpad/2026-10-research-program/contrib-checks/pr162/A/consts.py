"""Referee A, PR 162: the explicit constants and elementary inequalities, exact arithmetic with rational bounds on e and ln 2."""
from fractions import Fraction as Fr
from math import prod, factorial

E_LO, E_HI = Fr(2718281828, 10**9), Fr(2718281829, 10**9)
L2_LO, L2_HI = Fr(693147, 10**6), Fr(693148, 10**6)
ff = lambda K, m: prod(range(K - m + 1, K + 1))

# (K)_(2i) >= (K/e)^(2i) for every 2i <= K <= 300, hence p_i(A) >= (2e)^(-2i) when K >= b/2 + i
bad = 0
for K in range(1, 301):
    for m in range(1, K + 1):
        if ff(K, m) * E_LO ** m < K ** m: bad += 1
print("(K)_m >= (K/e)^m, 1<=m<=K<=300: failures", bad)
# and K >= b/2 so K/e >= b/(2e): monotone, nothing to compute

# n! >= (n/e)^n
print("n! >= (n/e)^n for n<=400:", all(factorial(n) * E_LO ** n >= n ** n for n in range(1, 401)))

# 1 - p_d(empty) <= 2 d^2/b and C(2d,2) < 2 d^2
ok = all(1 - Fr(ff(b, 2 * d), b ** (2 * d)) <= Fr(2 * d * d, b) for b in range(2, 120) for d in range(1, b // 2 + 1))
print("1 - (b)_(2d)/b^(2d) <= 2d^2/b, b<120:", ok, "; C(2d,2) < 2d^2:", all(d * (2 * d - 1) < 2 * d * d for d in range(1, 10**4)))

# ln(16 e^2) = 4 ln 2 + 2
c16 = (4 * L2_LO + 2, 4 * L2_HI + 2)
print("ln(16e^2) in", [float(x) for x in c16])
# (2): (16e^2)^i (16 b^(-m/16) + 4 J^(-k/2))^(1/2) <= e^(-40 i) with m >= i/7, k >= i/8, J = 2^4096.
# sqrt(x+y) <= sqrt x + sqrt y: (16e^2)^i * 4 b^(-i/224) <= e^(-40i)/2 for all i >= 1 iff ln b >= 224 (ln(16e^2) + 40 + ln 8)
thrA = 224 * (c16[1] + 40 + 3 * L2_HI)
# (16e^2)^i * 2 * 2^(-1024 k/ 4 ... ): J^(-k/4) = 2^(-1024 k) <= 2^(-128 i)
lhsB = c16[1] - 128 * L2_LO + 40  # exponent per i of 2*(16e^2)^i 2^(-128 i) e^(40 i); need i*lhsB + ln 4 <= 0 for i >= 1
print("(2): b-part needs ln b >=", float(thrA), "; J-part exponent per level", float(lhsB), "(<= -ln4 needed):", lhsB + 2 * L2_HI <= 0)
# m = floor(i/6) >= i/7 iff i >= 35 ; k = m - l >= i/8 with l <= D/100 <= i/100
print("floor(i/6) >= i/7 for i>=35:", all(Fr(i // 6) >= Fr(i, 7) for i in range(35, 5000)),
      "; first failing i:", max(i for i in range(1, 35) if Fr(i // 6) < Fr(i, 7)))
print("floor(i/6) - i/100 >= i/8 for i >= 120:", all(Fr(i // 6) - Fr(i, 100) >= Fr(i, 8) for i in range(120, 20000)))

# section 4: (2e)^(2D) < b^5/2 with D = ceil(ln b) <= ln b + 1:  2(1+ln2)(L+1) + ln2 < 5L
thr = (2 * (1 + L2_HI) + L2_HI) / (5 - 2 * (1 + L2_HI))
print("(2e)^(2D) < b^5/2 once ln b >", float(thr))
# telescoping: at most b/2 steps of 2 b^-40 + b^-15 <= b^-10 (b >= 2)
print("telescoping (b/2)(2b^-40+b^-15) <= b^-10 for 2<=b<=50:", all(Fr(b, 2) * (Fr(2, b**40) + Fr(1, b**15)) <= Fr(1, b**10) for b in range(2, 51)))
# coefficient of R: H^2 sqrt(3^n/n!) <= (3 e H*^4 / n)^(n/2) [H <= H*^n, n! >= (n/e)^n]; <= b^-20 needs
# (n/2) ln(n/(3e H*^4)) >= 20 ln b with n ~ ln b/(2 ln H*): ln n >= 84 ln H* + ln(3e) asymptotically.
J = 2 ** 4096
lnJ_lo = 4096 * L2_LO
# ln H* = ln J! >= J (ln J - 1)
print("ln ln b must exceed about 84 ln H* >= 84 J (ln J - 1): ln J - 1 >=", float(lnJ_lo - 1), "; J has", len(str(J)), "digits")
# sampling bound: (b/H + 1)/(K - n + 1) <= 3/H with H <= sqrt b, K >= b/2, n <= ln b
import math
okS = all((Fr(b) / H + 1) / (Fr(b, 2) - n + 1) <= Fr(3) / H
          for b in range(64, 3000, 7) for H in {1, 2, math.isqrt(b)} for n in range(1, int(math.log(b)) + 1))
print("sampling (b/H+1)/(b/2-n+1) <= 3/H, 64<=b<3000, H<=sqrt b, n<=ln b:", okS)

# section 6 algebra: rho_i >= 1/2, b(rho_(i+1)-rho_i) <= 1/2, x=b-2i, 2(i+1)<=b => (x-1) rho_(i+1) <= b rho_i
worst = None
for b in range(4, 60):
    for i in range(1, b // 2):
        x = b - 2 * i
        r = Fr(1, 2); t = r + Fr(1, 2 * b)  # extreme case
        assert (x - 1) * t <= b * r
        assert Fr(ff(b, 2 * i + 2), b ** (i + 1)) == Fr(ff(b, 2 * i), b ** i) * Fr(x * (x - 1), b)  # M_(i+1)/M_i = x(x-1)/b
print("section 6 algebra and M_(i+1)/M_i = x(x-1)/b: ok")

# section 6 using PR 160 (arithmetic only): ln b >= 2760:
L = 2760
# 3200 (14 L)^2 / b^2 + 2 b^(-3.6) < 1/(2b)  <=  b * (3200*196 L^2 / b^2 + 2 b^-3.6) * 2 < 1
# logs: ln(2*3200*196*L^2) - L < 0 and ln 4 - 2.6 L < 0
print("PR160 bridge arithmetic at ln b = 2760: ln(2*3200*196*L^2) =", math.log(2 * 3200 * 196 * L * L), "< L; 1.10 L > ln 4:", 1.1 * L > math.log(4))
print("TB.8 thresholds at i = 1080: 36i^2-18i =", 36 * 1080**2 - 18 * 1080, "; 96i^2+16i =", 96 * 1080**2 + 16 * 1080)
print("1080/300 =", Fr(1080, 300))
