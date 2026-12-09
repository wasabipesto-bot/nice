# Lemma 3.1^p (envelope, odd b) brute force; G_* formula; Lemma 3.2^p (|phi1| <= 0.8287 for ||t|| >= 1/(3b)).
import math, random
from fractions import Fraction

def phi1abs(u, b):
    # |phi_1(u)| = |sin(pi b u)| / (b |sin(pi u)|), u real; =1 at integers
    s = math.sin(math.pi * u)
    if abs(s) < 1e-300:
        return 1.0
    return abs(math.sin(math.pi * b * u)) / (b * abs(s))

def gamma(j):
    return 1.0 if j <= 1 else 1.0 / (2 * (j - 1))

def env(b, a, ac):
    j = (a - ac) % b
    return gamma(min(j, b - j))

def Gstar_exact(b):
    tot = Fraction(0)
    for j in range(b):
        m = min(j, b - j)
        tot += 1 if m <= 1 else Fraction(1, 2 * (m - 1))
    return tot

def H(n):
    return sum(Fraction(1, i) for i in range(1, n + 1))

print('--- G_* exact vs formula')
for b in [65, 67, 81, 125, 127, 243, 257, 1021, 64, 128]:
    g = Gstar_exact(b)
    f = 3 + H((b - 3) // 2) if b % 2 else 3 + H(b // 2 - 2) + Fraction(1, b - 2)
    print(b, float(g), g == f, 'G* <= ln b + 3.33:', float(g) <= math.log(b) + 3.33, 'G*-ln b = %.5f' % (float(g) - math.log(b)))
worst = max(float(Gstar_exact(b)) - math.log(b) for b in range(64, 2001))
print('max over b=64..2000 of G_* - ln b = %.6f (claim <= 3.31 odd, <= 3.33 all)' % worst)

print('--- pointwise envelope, centres on cell boundaries and random; t on 41-point grids incl. cell ends')
rng = random.Random(7)
for b in [65, 67, 81, 125, 127, 243, 257, 1021]:
    worst = 0.0; wcase = None; n = 0
    centres = []
    for ac in [0, 1, b // 2, b - 1, rng.randrange(b)]:
        centres.append(ac / b)                    # left end of a cell
        centres.append((ac + 1) / b - 1e-13)      # just below the right end
        centres.append((ac + rng.random()) / b)
    for c in centres:
        ac = math.floor(b * (c % 1.0))
        for a in range(b):
            for k in range(41):
                t = (a + k / 40.0 * (1 - 1e-12)) / b   # t in [a/b, (a+1)/b)
                v = phi1abs(t - c, b)
                g = env(b, a, ac)
                r = v / g
                n += 1
                if r > worst:
                    worst = r; wcase = (c, t, a, ac)
    print('b=%d points=%d max |phi1|/g = %.9f %s' % (b, n, worst, 'FAIL' if worst > 1 + 1e-9 else 'ok'))

print('--- Lemma 3.2^p: sup |phi1(t)| over ||t|| >= 1/(3b), every b = 64..5000')
def supphi(b, nfine=800, ncoarse=300):
    best = 0.0; arg = None
    xs = [1/3 + (3 - 1/3) * i / nfine for i in range(nfine + 1)]
    xs += [3 + (b / 2 - 3) * i / ncoarse for i in range(ncoarse + 1)] if b > 6 else []
    for x in xs:
        v = phi1abs(x / b, b)
        if v > best:
            best = v; arg = x
    return best, arg
gmax = 0.0; gb = None; at_third = []
for b in range(64, 5001):
    s, x = supphi(b, 300 if b > 600 else 800, 150)
    if s > gmax:
        gmax, gb = s, (b, x)
    at_third.append(phi1abs(1 / (3 * b), b))
print('max over b in [64,5000] of sup: %.7f at (b, x=bt) = %s; claim <= 0.8287' % (gmax, gb))
print('|phi1(1/(3b))| range over b in [64,5000]: %.7f .. %.7f' % (min(at_third), max(at_third)))
print('--- larger b sampled (odd and even)')
for b in [5001, 9999, 10000, 65535, 65536, 65537, 10**6 + 3, 2**20, 3**13, 10**9 + 7, 2**40, 3**30]:
    s, x = supphi(b, 1000, 200)
    print('b=%d sup=%.8f at x=%.4f  |phi1(1/(3b))|=%.8f' % (b, s, x, phi1abs(1 / (3 * b), b)))
lim = math.sin(math.pi / 3) / (math.pi / 3)
print('limit b->inf at x=1/3: sin(pi/3)/(pi/3) = %.9f ; with 0.998 factor: %.9f' % (lim, lim / 0.998))
# below threshold: show a point with ||t|| < 1/(3b) exceeds 0.8287 (the test can fail)
print('control: |phi1(0.3/b)| at b=1021 = %.5f (> 0.8287 expected)' % phi1abs(0.3 / 1021, 1021))
