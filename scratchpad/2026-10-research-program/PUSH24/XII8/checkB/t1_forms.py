"""Test 1: (i) the exact oracle against big integers; (ii) the X of the six designated segments against the
table of PROOF section 0, and 'no exponent strictly inside the segment'; (iii) Lemma 3's closed form of the cube
digits and Lemma 2's square form on the windows, against big integers, for class words of G = 3, 8, 9;
(iv) Lemma 3(c) as an exact rational identity; (v) margins: how often the closed forms fail one step closer."""
import random, sys, os, math
from fractions import Fraction
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from libB import Word, terms, classes_brute, segments

random.seed(20261214)

# (i) oracle vs big integers
bad = 0; cnt = 0
for _ in range(120):
    b = random.randint(8, 300); m = b - 1; L = -(-b // 5)
    if L < 2: continue
    u = random.randint(1, L - 1); v = L - u
    a = random.randint(1, m); c = random.randint(0, m)
    if a == c: continue
    W = Word(a, c, u, v, b)
    for p in (2, 3):
        dg = W.bigdigits(p)
        for k in range(len(dg)):
            cnt += 1
            if W.digit(p, k) != dg[k]: bad += 1
print('(i) oracle vs big ints: %d digits, %d mismatches' % (cnt, bad))

# (ii) segment cubes
tabbad = 0; inside = 0; n = 0
for _ in range(3000):
    L = random.randint(10, 400); u = random.randint(1, L - 1); v = L - u
    a = random.randint(1, 10 ** 6); c = random.randint(0, 10 ** 6)
    X1 = 3 * a * c * c - 2 * c ** 3; X7 = 3 * a * a * c - 2 * a ** 3
    X5 = a ** 3 + 3 * a * c * c - 6 * a * a * c; X3 = c ** 3 - 6 * a * c * c + 3 * a * a * c
    want = [X1, X5, X7] if u >= v else [X1, X3, X7]
    segs = segments(a, c, u, v)
    w = min(u, v)
    exps = set(terms(3, 1, 2, u, v, 0).keys()) | set(terms(3, 2, 7, u, v, 0).keys())
    allexps = {0, v, 2 * v, 3 * v, L, L + v, L + 2 * v, 2 * L, 2 * L + v, 3 * L}
    for (lo, X), Xw in zip(segs, want):
        n += 1
        if X != Xw: tabbad += 1
        if lo not in allexps or any(lo < e < lo + w for e in allexps): inside += 1
print('(ii) %d segments: X differs from table %d; segment start not an exponent or exponent strictly inside: %d'
      % (n, tabbad, inside))


def isprime(n):
    return n > 1 and all(n % d for d in range(2, int(n ** 0.5) + 1))


# (iii)-(v) class words
res = {'cube_ok': 0, 'cube_bad': 0, 'sq_ok': 0, 'sq_bad': 0, 'c_ok': 0, 'c_bad': 0, 'cube_bad_m1': 0, 'cube_m1': 0,
       'sq_bad_m1': 0, 'sq_m1': 0}
for G, Ms in ((3, [101, 151, 211, 307]), (8, [41, 61, 83, 97]), (9, [37, 53, 71, 89])):
    for M in Ms:
        assert isprime(M)
        m = G * M; b = m + 1; L = -(-b // 5)
        K = classes_brute(G, m)
        pairs = [(a, c) for a in K for c in K if a != c]
        random.shuffle(pairs)
        for (a, c) in pairs[:6]:
            for u in sorted({12, L // 2, L - 12, random.randint(12, L - 12)}):
                v = L - u
                Wd = Word(a, c, u, v, b)
                d3 = Wd.bigdigits(3); d2 = Wd.bigdigits(2)
                Y = dict(terms(3, a, c, u, v, 0)); Z = dict(terms(2, a, c, u, v, 0))
                w = min(u, v)
                for lo, X in segments(a, c, u, v):
                    W1 = sum(f * y for f, y in Y.items() if f > lo)
                    def rho(k):
                        Q = sum(y * ((f - k - 1) * (f - k - 2) // 2) for f, y in Y.items() if f > k)
                        return (X + m * (W1 - (k + 1) * X) + m * m * Q) % m ** 3
                    for k in range(lo + 3, lo + w):
                        rk = rho(k)
                        dig = (b * rk) // m ** 3
                        if k >= lo + 4:
                            if dig == d3[k]: res['cube_ok'] += 1
                            else: res['cube_bad'] += 1
                        else:
                            res['cube_m1'] += 1
                            if dig != d3[k]: res['cube_bad_m1'] += 1
                    # Lemma 3(c): M*phi(k+1) - M*phi(k) == -X/(G m) mod 1, exactly
                    for k in range(lo + 4, lo + w - 1):
                        diff = Fraction(M * (rho(k + 1) - rho(k)), m ** 3) + Fraction(X, G * m)
                        if diff.denominator == 1: res['c_ok'] += 1
                        else: res['c_bad'] += 1
                # square window of the longer end, Lemma 2 form
                if u >= v:
                    ks = range(L + v + 2, 2 * L - 1); sig = a * a
                else:
                    ks = range(2, v); sig = -c * c
                S1 = sum(e * z for e, z in Z.items() if e > ks[0])
                B = sig % m; s1 = (sig - B) // m
                for k in ks:
                    N = (s1 + S1 - (k + 1) * sig) % m
                    y = N + (1 if N + B >= m else 0)
                    if k >= ks[0] + 1:
                        if y == d2[k]: res['sq_ok'] += 1
                        else: res['sq_bad'] += 1
                    else:
                        res['sq_m1'] += 1
                        if y != d2[k]: res['sq_bad_m1'] += 1
print('(iii) cube closed form at margin >= 4: ok %d bad %d; at margin 3: %d tested, %d wrong'
      % (res['cube_ok'], res['cube_bad'], res['cube_m1'], res['cube_bad_m1']))
print('(iii) square form at margin >= 3: ok %d bad %d; at margin 2: %d tested, %d wrong'
      % (res['sq_ok'], res['sq_bad'], res['sq_m1'], res['sq_bad_m1']))
print('(iv) Lemma 3(c) exact identity: ok %d bad %d' % (res['c_ok'], res['c_bad']))
