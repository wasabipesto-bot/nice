# Exact exponent margins of O §3.1, §4 at rho = log_p R (b = p^(rho+1)); fractions only.
from fractions import Fraction as F

n, h = 800, 801

def s31(rho, i):
    # O §3.1 with m = floor(i/100), D = floor(i/4); exponents of p (log factors separate)
    m, D = i // 100, i // 4
    beta = rho + 1
    t1 = 2 * beta * m - D                      # boxes * p^-D
    t2 = 2 * beta * m + m - (i // 2) + D       # boxes * p^(m - floor(i/2) + D)
    t3 = 2 * beta * m - i                      # boxes * O(1/N) rounding
    return t1, t2, t3, F(-i, 20)

def s4(rho):
    # b^t + 3 <= 2 p^v / R  <=>  (rho+1) t < v - rho (leading exponents), margin = v - rho - (rho+1) t
    out = {}
    for v, t in ((800, 80), (80, 8)):
        out[(v, t)] = v - rho - (rho + 1) * t
    out['v=9 next digit'] = (9 - 1) - rho        # R = O(p^(v-1)) at v = 9
    return out

for rho in (F(7), F(15, 2)):
    print('rho =', rho)
    for i in (10**4, 10**6, 10**8 + 37):
        t1, t2, t3, target = s31(rho, i)
        print('  i=%d  t1/i=%s t2/i=%s t3/i=%s target/i=%s  min margin/i=%s' % (
            i, F(t1, i), F(t2, i), F(t3, i), target / i, min(target - t1, target - t2) / i))
    print('  §4 margins (exponent of p):', {k: str(v) for k, v in s4(rho).items()})

# break thresholds (leading order, i large): §3.1 needs (2(rho+1)+1)/100 - 1/4 < -1/20
print('§3.1 breaks at rho =', F(19, 2) - 1, '(b = p^(19/2))')
print('§4 (800,80) breaks at rho =', F(800 - 80, 81), '; (80,8) at rho =', F(80 - 8, 9), '; v=9 at rho = 8')
# test count N_* = 2(R + R^n + R^(n+1)): degree in p
print('deg N_* at rho=15/2:', (n + 1) * F(15, 2))
# eps_i absorption: p^(-i/400) * N_* <= p^(-i/1000) needs 3i/2000 >= deg + 1
print('i needed for N_* absorption at rho=15/2:', ((n + 1) * F(15, 2) + 1) * F(2000, 3))
# 2 eps_(i-1) <= 1/b: (i-1)/1000 >= rho + 1 + log_p 2
print('i needed for 2eps<=1/b at rho=15/2 (p>=2^10):', 1 + 1000 * (F(17, 2) + F(1, 10)))
