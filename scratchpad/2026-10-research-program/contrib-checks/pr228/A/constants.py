"""Referee A, pull request 228: the constants of the rate theorems in exact integer arithmetic."""
from decimal import Decimal, getcontext
getcontext().prec = 60


def icbrt_ceil(n):
    lo, hi = 0, 1
    while hi ** 3 < n:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if mid ** 3 >= n:
            hi = mid
        else:
            lo = mid + 1
    return lo


# 100^(2000N) <= p^3 at N = 1: least integer p
pmin = icbrt_ceil(100 ** 2000)
print('N=1: least p with 100^2000 <= p^3 has', len(str(pmin)), 'digits; leading', str(pmin)[:12])
assert pmin ** 3 >= 100 ** 2000 > (pmin - 1) ** 3
ln10 = Decimal(10).ln()
print('ln-threshold per unit N: (4000/3) ln 10 =', (Decimal(4000) / 3 * ln10).quantize(Decimal('1e-8')))
print('R4 condition 4621(A+1) implies it:', Decimal(4621) > Decimal(4000) / 3 * ln10)
# A = 9 row: 2l+7 <= floor(i/1000) at l = 1130
for i in (2266999, 2267000):
    print('A=9, l=1130, i =', i, ': 2l+7 <= i//1000 ?', 2 * 1130 + 7 <= i // 1000)
# C4.37 constants at A = 9
A = 9
k0 = A + 1
t0 = (A + 1) * k0 + A + 2
n = (A + 1) * t0 + A + 10
h = n + 1
print('A=9: k0, t0, n, h =', k0, t0, n, h, '; d0 >= 1000(A+1)(h+1) =', 1000 * (A + 1) * (h + 1))
# R4 corrected threshold i >= 200(A+1)(h+4) gives floor(i/(100(A+1))) >= 2h+8 >= 2h+7
ok = True
for A in range(0, 60):
    k0 = A + 1; t0 = (A + 1) * k0 + A + 2; n = (A + 1) * t0 + A + 10; h = n + 1
    i = 200 * (A + 1) * (h + 4)
    ok &= (i // (100 * (A + 1)) >= 2 * h + 7)
    ok &= ((i - 1) // (100 * (A + 1)) >= 2 * n + 7)  # depth i-1 with l = n
print('R4 threshold meets 2l+7 <= m at (i,h) and (i-1,n) for A = 0..59:', ok)
# depth cutoff 160900 against d = ceil(p^(2/5)) at the least p of the size condition: p^(2/5) >= 160900
print('p^2 >= 160900^5 at pmin:', pmin ** 2 >= 160900 ** 5)
# R^2 <= p^15 versus R <= p^(15/2) for integers: equivalent (both sides monotone); spot check
p = 7
lim = max(R for R in range(1, 10 ** 7) if R * R <= p ** 15)
print('p=7: largest R with R^2 <= p^15:', lim, '; floor(7^7.5) =', int(Decimal(7) ** Decimal('7.5')))
# the timed condition with L = 1: (100^i e^(2t))^2000 <= p^(3i) iff ln p >= (2000/3)(ln 100 + 2t/i)
# at i = d = ceil(p^(2/5)), t = C p^(1/4): 2t/i <= 2C p^(-3/20); at ln p = 3071 this is below 1e-190 for C <= 1e10
lnp = Decimal(3071)
print('2t/i bound at ln p = 3071, C = 1e10:', Decimal(2) * Decimal(10) ** 10 * (-(Decimal(3) / 20) * lnp).exp())
