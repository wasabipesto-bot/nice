# Referee B, PR 40: exact tests at P = 4,000,037 of the separation claims of §§4-5 and of the parity bound on |U|.
import math, cmath, sys
P = int(sys.argv[1]); m = 4*P; b = m + 1
assert P % 3 == 2
def cbrt(c): return pow(c % P, (2*P - 1)//3, P)
def cen(a, mod):
    a %= mod; return a - mod if a > mod//2 else a
worst = {}
nI = 0
for q in (1, 3, 5, 7):
    for tau in range(-121, 122, 2):
        r = cbrt(tau * pow(q, -1, P))
        for k in range(4):
            x = r + k*P
            if not (1 <= x < m) or x % 2 == 0: continue
            X = x**3
            if (q*X - tau) % (2*P) or ((q*X - tau)//(2*P)) % 2 == 0: continue
            A = (q*X - tau)//(2*P); g = math.gcd(q, A); qr, tr = q//g, tau//g
            nI += 1
            s = x*x % m
            act = [j for j in (1, 2, 3, 5, 6, 7) if (j if j % 2 else j//2) % qr == 0]
            mn = min(abs(cen((i - j*P)*s, m)) for j in act for i in range(-5, 6))
            key = 'q=1' if qr == 1 else 'q>=3'
            sabs = abs(cen(s, m))
            if key not in worst or mn < worst[key][0]: worst[key] = (mn, x, q, tau, qr, sabs)
print('class I digits found:', nI)
for kk, v in worst.items(): print('  %s: min |(i-jP)s|_m over active j, |i|<=5 = %d  (x=%d q=%d tau=%d reduced q=%d |s|_m=%d); claim > %d'
                                   % (kk, v[0], v[1], v[2], v[3], v[4], v[5], 100 if kk == 'q=1' else 35))
nII = 0; w2 = None
for tau in range(-15, 16, 2):
    r = cbrt(tau)
    for k in range(4):
        x = r + k*P
        if not (1 <= x < m) or (x**3 - tau) % m: continue
        nII += 1
        if x in (1, m - 1): continue
        s = x*x % m
        mn = min(abs(cen(i*s, m)) for i in range(-35, 36) if i)
        if w2 is None or mn < w2[0]: w2 = (mn, x, tau)
print('class II digits (|tau|<=15):', nII, ' min over x not in {1,m-1}, 1<=|i|<=35 of |is|_m =', w2, ' claim > 180')
# parity bound |U(h)| <= sqrt(r)/T, odd digit, triangle weights, centre kc
def U(x, h, T, kc):
    X = x**3; m3 = m**3; tot = 0j
    for i in range(-T + 1, T):
        k = kc + i
        N = h * (X * (k*(k-1)//2) * m * m + X * k * m + X) % m3
        tot += (T - abs(i)) * cmath.exp(2j*math.pi*N/m3)
    return abs(tot)/T**2
T = ((-(-(3*P - 1500)//10)) - 5)//2
x = 1234567 | 1
for h in (1, 3, 2, 6, 4, 12, 4*P - 2, 2*P + 2):
    if h % P == 0: continue
    r = m // math.gcd(m, h)
    u = U(x, h, T, -T - 1)
    print('x=%d h=%d r=%d |U|=%.3e sqrt(r)/T=%.3e ratio=%.3f' % (x, h, r, u, math.sqrt(r)/T, u/(math.sqrt(r)/T)))
