"""Exact exponent bookkeeping for O (C4.36) at R <= p^A, and for paired-heads §2.1.
All exponents are of p; Fractions only. Run: python3 -I -B arith.py"""
from fractions import Fraction as F

def o_constants(A):
    beta = A + 1
    n, T, t1 = 800, 80, 8
    out = {}
    # §3.1 with m = i/100, D = i/4: exponents per unit i (floors cost O(1), logs O(log i))
    m = F(1, 100); D = F(1, 4)
    out['3.1 first term 2*m*beta - D'] = 2*m*beta - D
    out['3.1 second term m*(2beta+1) - 1/2 + D'] = m*(2*beta+1) - F(1, 2) + D
    out['3.1 claim -1/20 holds (both < -1/20)'] = max(2*m*beta - D, m*(2*beta+1) - F(1, 2) + D) < F(-1, 20)
    # §4: top-string bound needs v - A >= beta*t (sufficient; 2X >= b^t + 3 with X >= p^(v-A))
    out['4 (800,80): v-A-beta*t'] = n - A - beta*T
    out['4 (80,8): v-A-beta*t'] = T - A - beta*t1
    # §4 sequential tier: v >= 9 must give p^(v-1)/R >= 1, i.e. 8 - A >= 0
    out['4 seq tier: (9-1)-A'] = 8 - A
    # minimal n for O's three-tier shape: t1 = A, middle v >= beta*t1 + A, T = that + 1, n >= beta*T + A
    t1min = A; v2 = beta*t1min + A; Tmin = v2 + 1
    out['4 minimal n for the tiered argument'] = beta*Tmin + A
    return out

def p21_constants(A):
    beta = A + 1
    k0 = A + 1; t0 = (A+1)*k0 + A + 2; n = (A+1)*t0 + A + 10; h = n + 1
    out = dict(k0=k0, t0=t0, n=n, h=h, d0_threshold=1000*(A+1)*(h+1))
    m0 = F(1, 100*(A+1)); D = F(1, 4)
    out['boxes exponent 2*beta*m0 (claim 1/50)'] = 2*beta*m0
    out['first term'] = 2*beta*m0 - D
    out['second term'] = 2*beta*m0 + m0 - F(1, 2) + D
    out['both < -1/20'] = max(2*beta*m0 - D, 2*beta*m0 + m0 - F(1, 2) + D) < F(-1, 20)
    out['(n,t0) margin n-A-beta*t0'] = n - A - beta*t0
    out['(t0,k0) margin t0-A-beta*k0'] = t0 - A - beta*k0
    out['seq tier: v = k0+1, (v-1)-A'] = k0 - A
    # (1): m0 - l >= i/(100(A+1)) - (h+1); at i >= d0 = 1000(A+1)(h+1): (h+1) <= i/(1000(A+1))
    out['(1) m0 - l per unit i at i>=d0 (>= 9/(1000(A+1)))'] = F(1, 100*(A+1)) - F(1, 1000*(A+1))
    out['(1) half of it vs 1/(400(A+1))'] = (F(9, 1000*(A+1))/2, F(1, 400*(A+1)))
    out['eps: gap 1/(400(A+1)) - 1/(1000(A+1))'] = F(1, 400*(A+1)) - F(1, 1000*(A+1))
    out['eps: log2 p needed > 10/gap'] = 10 / (F(1, 400*(A+1)) - F(1, 1000*(A+1)))
    out['tests exponent A*(n+1)'] = A*(n+1)
    return out

for A in (7, 9):
    print('== O own constants, A =', A)
    for k, v in o_constants(A).items():
        print(' ', k, ':', v)
for A in (7, 9, 11):
    print('== paired-heads §2.1, A =', A)
    for k, v in p21_constants(A).items():
        print(' ', k, ':', v)
# own-window: top ten-digit string of the full narrow word at A = 9, n = 1129
A = 9; n = 1129
print('own-window (n,10) margin n-A-10*(A+1):', n - A - 10*(A+1))
print('own-window lambda_s = 1 - 1/25 - 1/5 =', 1 - F(1, 25) - F(1, 5))
print('own-window eps normalisation: need p^(1/20000) >= 2, log2 p >=', 20000)
