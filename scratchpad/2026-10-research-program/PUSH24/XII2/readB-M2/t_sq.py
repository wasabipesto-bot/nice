# Lemma Sq and the R0 cube formula, small exact tests on ivory (seconds).
import random, math, sys
from fractions import Fraction as Fr
sys.path.insert(0, '.')
from rb import *
random.seed(20261215)
def sq_model(b, a, c, u, v, l):
    m = b - 1; M = m // 4; L = u + v
    h = {}
    for e, val in ((2*L, a*a), (L+v, 2*a*(c-a)), (2*v, (c-a)**2), (L, -2*a*c), (v, -2*c*(c-a)), (0, c*c)):
        h[e] = h.get(e, 0) + val
    H = sum(x for e, x in h.items() if e <= l); E = sum(e*x for e, x in h.items() if e <= l)
    assert H % 4 == 0 and E % 4 == 0
    Hp, Ep = H//4, E//4
    th = Fr(-Hp, 4*M); n0 = math.floor(th); f0 = th - n0; d = 4*f0
    Z = (Hp*(l+1) - Ep + n0) % M
    uu = 4*Z + d + (Z + f0)/M
    return math.floor(uu), uu, h
tested = 0; skipped = 0; bad = 0
for trial in range(60):
    M = random.randrange(100, 700); b = 4*M + 1; m = b - 1
    a = 2*random.randrange(1, 2*M); c = 2*random.randrange(1, 2*M)
    if a == c: continue
    L = (b + 4)//5; v = random.randrange(5, L - 5); u = L - v
    n = a*(b**u - 1)//m*b**v + c*(b**v - 1)//m
    dg = base_digits(n*n, b); dg += [0]*(2*L + 2 - len(dg))
    exps = sorted(set([0, v, 2*v, L, L+v, 2*L]))
    for l in range(0, 2*L):
        low = max(e for e in exps if e <= l)
        if l - low < 3: continue
        fl, uu, h = sq_model(b, a, c, u, v, l)
        dist = min(uu - math.floor(uu), math.ceil(uu) - uu)
        if dist < Fr(12, b**3): skipped += 1; continue
        tested += 1
        if fl != dg[l]: bad += 1
print('Lemma Sq: positions tested', tested, 'skipped (near integer)', skipped, 'mismatches', bad)
# slope/intercept table: Z(l+1) - Z(l) = H' on each segment
# R0(b): cube digits of m - 2 vs formula, at k in (0.15M, 0.29M) and s, for a few M
bad = 0; cnt = 0
for M in (1000, 1234, 3001, 4096):
    b = 4*M + 1; m = b - 1; x = m - 2
    p = 4*M*M - 6*M + 3
    assert (2*M - 1)**3 == 2*M*p - 1
    lo, hi = int(0.15*M) + 1, int(0.29*M)
    Dd = cube_digits(b, x, -hi - 1, hi + 1)
    for k in range(lo, hi + 1):
        z = (-k*k + 4*k - 2) % M
        Wp = 2 + Fr(3 - 2*k, M) - Fr(1, 2*M*M)
        pred = 4*z + math.floor(Wp + Fr(z, M) + Wp/m)
        zz = (-k*k - 4*k - 2) % M
        Wpp = 2 + Fr(3 + 2*k, M) - Fr(1, 2*M*M)
        pred2 = 4*zz + math.floor(Wpp + Fr(zz, M) + Wpp/m)
        cnt += 2; bad += (pred != Dd[k]) + (pred2 != Dd[-k])
    # R0(a) square digits: high (x/m)^2 digit j = 4j-8 for 3<=j<=0.6M ; low digit k = 4k+8
    N = 10**0
print('R0(b) cube formula: tested', cnt, 'mismatches', bad)
# R0(a) via digits of the actual square of x/m truncated
for M in (1000, 3001):
    b = 4*M + 1; m = b - 1; x = m - 2; J = int(0.6*M)
    num = x*x * b**(J + 1) // (m*m)          # floor(b^(J+1) x^2/m^2): digits 1..J+1 after the point
    d = base_digits(num, b)[::-1]           # high first: d[0] = integer part? x^2/m^2 < 1 so first is digit 1
    ok = all(d[j - 1] == 4*j - 8 for j in range(3, J + 1))
    inv = pow(m*m, -1, b**(M//2)); y = (x*x*inv) % b**(M//2); ld = base_digits(y, b)
    ok2 = all(ld[k] == 4*k + 8 for k in range(1, (m - 8)//4 if (m-8)//4 < M//2 else M//2 - 1))
    print('R0(a) M', M, 'high 4j-8 ok', ok, 'low 4k+8 ok', ok2, 'len', len(d))
