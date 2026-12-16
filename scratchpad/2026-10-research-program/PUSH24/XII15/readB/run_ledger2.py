import sys
sys.path.insert(0, '.')
from ledgerB import *
from fractions import Fraction

def icbrt(n):
    r = round(n ** (1 / 3)) if n > 0 else 0
    for c in (r - 1, r, r + 1):
        if c >= 0 and c ** 3 == n: return True
    return False

def ratcube(u, Q, g):
    f = Fraction(u * u, Q * Q * g)
    return icbrt(f.numerator) and icbrt(f.denominator)

def rad(g):
    r = 1
    for p in range(2, g + 1):
        if g % p == 0 and all(p % k for k in range(2, p)): r *= p
    return r

print('NT', NT)
# pass 1 at alpha = 3/40 (Q1 = 80, kappa = 400, a0 = .026, beta = .012, gamma = .009)
for g in range(2, 14):
    f = lambda m: (lambda t: t[0] > t[1])(pass1(m, g, alpha=0.075, a0=0.026, beta=0.012, gam=0.009, Q1=80, kap=400))
    l, r, B0, B1, Lm = pass1(1e20, g, alpha=0.075, a0=0.026, beta=0.012, gam=0.009, Q1=80, kap=400)
    print('S\' pass1 g=%d m=1e20 lhs %.4e rhs %.4e least m %.3e' % (g, l, r, least_m(f, 1e8, 1e22)))
for g, Q, u in [(2, 6, 2), (4, 6, 2), (3, 4, 6)]:
    f = lambda m: (lambda t: t[0] > t[1])(pass2(m, g, Q, u, alpha=0.075))
    print('S\' pass2 g=%d Q=%d u=%d least m %.3e' % (g, Q, u, least_m(f, 1e12, 1e23)))
# g = 1 pass 2 least m worst case quoted (Q=6, u=1)
f = lambda m: (lambda t: t[0] > t[1])(pass2(m, 1, 6, 1))
print('line 9 g=1 Q=6 u=1 least m %.3e' % least_m(f, 1e12, 1e20))
# Prop 3: mu' for Q <= 5, |tau| <= 8, m = 2e17
mn = 1
for Q in range(1, 6):
    for t in range(1, 9):
        mu, tr, tb = mu_prime(2e17, 1, Q, t)
        mn = min(mn, mu)
        N0 = 0.5294 / mu
        print('Prop3 Q=%d tau=%d mu\'=%.5f N0=%.3f resultant bound %.3e' % (Q, t, mu, N0, N0**3 * Q**3 * t * (t * t + Q * Q)))
print('Prop3 min mu\' %.5f' % mn)
# Prop 4
m = 2e17; iota = 0.1 - 5 / m; a1 = 0.1 - 0.001 - 9 / m
tb = (1 - a1 * 8) / 2 + 8 / (2 * m) + 0.002
beta = gam = 0.01
aU, bU, aP, bP = iota - beta, beta, tb + gam + 2 / m, gam
pim = aU - aP * (aU + bU + 0.25)
B0, B1 = norms(aU, bU, aP, bP)
T2 = math.floor(m * min(0.002 / 8, 0.0005))
print('Prop4: tbar %.4f p %.4f pi- %.5f rhs %.5f' % (tb, aP, pim, m ** -0.25 * B1 + sqrt(m) / T2 * B0))
# Prop 5: survivors r0 on the line (1,-1)
for Q, gam in [(1, 0.04), (2, 0.01), (3, 0.01)]:
    mu, (aU, bU, aP, bP), tb = mu_prime(2e17, 1, Q, Q, beta=0.006, gam=gam)
    J = 200000
    uh = lambda n: abs(sin(pi * aU * n) * sin(pi * bU * n)) / (pi * pi * bU * n * n)
    ph = lambda n: abs(sin(pi * aP * n) * sin(pi * bP * n)) / (pi * pi * bP * n * n)
    prods = [uh(j) * ph(j) for j in range(1, J + 1)]
    tail = 2 * 2 / (pi * pi * J)  # |U^(n)||P^(n)| <= 1/(pi^2 n^2): sum_{j>J} <= 1/(pi^2 J), times 2 sides
    surv = []
    for r0 in range(1, 40):
        s = 2 * sum(p * sqrt(gcd(j, r0) / r0) for j, p in enumerate(prods, 1)) + tail
        if s >= mu: surv.append((r0, round(s, 5)))
    print('Prop5 Q=%d mu\'=%.5f survivors r0: %s' % (Q, mu, surv))
# Prop 7 / (S+) at alpha = 1/10, m = 1e16; and Theorem S' classes at alpha = 3/40, m = 1e20
for alpha, m, bar, gs in [(0.1, 1e16, 10, range(2, 10)), (0.075, 1e20, 13, range(2, 13))]:
    a1 = alpha - 0.001 - 9 / m
    keep = []; ncls = 0; minmu = 1; maxres = 0
    for g in gs:
        st = 8 if g == 8 else rad(g)
        for u in range(st, bar, st):
            for Q in range(1, bar):
                if 2 * Q + u > bar: continue
                ncls += 1
                t0 = max(0.0, 1 - a1 * u) / (2 * Q) + u / (2 * m)
                rc = ratcube(u, Q, g)
                if g * t0 > 0.98 or rc:
                    keep.append((g, Q, g * u, round(g * t0, 3), '*' if rc else ''))
                    continue
                room = 1 / g - t0
                nu = min(0.002, room / 10); gam = min(0.04, 0.3 * room)
                mu, tr, tb = mu_prime(m, g, Q, u, alpha=alpha, beta=0.01, gam=gam, nu=nu)
                N0 = 0.5294 / mu
                res = N0 ** 3 * Q ** 3 * g * u * ((g * u) ** 2 + Q * Q * g ** 3)
                minmu = min(minmu, mu); maxres = max(maxres, res)
                if mu <= 0 or res >= m: print('  FAIL', g, Q, u, mu, res)
    print('alpha %.3f: classes %d, kept %d, excluded min mu\' %.5f, max resultant bound %.3e' % (alpha, ncls, len(keep), minmu, maxres))
    for k in keep: print('   ', k)
