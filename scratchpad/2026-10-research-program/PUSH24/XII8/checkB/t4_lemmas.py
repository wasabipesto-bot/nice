"""Test 4: (a) Lemma 7's reduced phases on real class digits with c = m - a (G = 3, 8, 9);
(b) Lemma A's conclusion min_j d_j(X1), d_j(X7) >= h_G at a few fresh primes above its bound;
(c) Lemma 8's grid bound, re-implemented independently (different cell layout: uniform in x as well as y,
    a bound of sinc^2 on an x-interval by the maximum over the interval's endpoints and interior critical points
    replaced by a Lipschitz bound computed with the exact max |d/dx sinc^2(x)| = 2*max|sinc*sinc'|)."""
import sys, os, math, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from libB import F, tau_of


def isprime(n): return n > 1 and all(n % d for d in range(2, int(n ** 0.5) + 1))


def cuberoots(r, p):
    r %= p
    if p % 3 == 2: return [pow(r, (2 * p - 1) // 3, p)]
    return [x for x in range(1, p) if pow(x, 3, p) == r]


def classdigits(G, M):
    """K_G(m) from the normal forms, each digit then checked against the definition"""
    m = G * M; out = []
    if G == 3:
        for t in (1, -1):
            for xp in cuberoots(t * pow(3, -1, M), M): out.append(3 * xp)
    elif G == 8:
        for t in (1, -1, 3, -3):
            for r0 in cuberoots(t, M):
                for xp in range(r0, 4 * M, M):
                    if (xp ** 3 - t) % (4 * M) == 0: out.append(2 * xp)
    else:
        for t in (1, -1):
            for r0 in cuberoots(t * pow(2, -1, M), M):
                for xp in range(r0, 3 * M, M):
                    if (2 * xp ** 3 - t) % (3 * M) == 0: out.append(3 * xp)
    g = {3: 3, 8: 4, 9: 9}[G]
    for x in out:
        assert 0 < x < m and math.gcd(x * x, m) == g and abs(tau_of(G, m, x)) in {3: (9,), 8: (8, 24), 9: (27,)}[G]
    return sorted(set(out))


# (a)
R = random.Random(99)
bad = 0; cnt = 0
for G in (3, 8, 9):
    done = 0
    while done < 8:
        M = R.randrange(2000, 60000)
        if not isprime(M): continue
        K = classdigits(G, M); m = G * M; Gm = G * m
        for a in K:
            c = m - a; assert c in K
            X1 = 3 * a * c * c - 2 * c ** 3; X7 = 3 * a * a * c - 2 * a ** 3
            X5 = a ** 3 + 3 * a * c * c - 6 * a * a * c; X3 = c ** 3 - 6 * a * c * c + 3 * a * a * c
            ta = tau_of(G, m, a)
            for j in range(1, 2 * G):
                cnt += 1
                if G in (3, 8):
                    C = 30 if G == 3 else 10 * abs(ta) // 8
                    for X in (X5, -X3):
                        r = j * X % Gm
                        # want r/(Gm) = +-C j / m mod 1, i.e. r = +-C j G (mod Gm)
                        if r not in ((C * j * G) % Gm, (-C * j * G) % Gm): bad += 1
                else:
                    for X in (X1, -X7):
                        r = (2 * j * X) % (2 * Gm)   # 2 r / (2 G m) = j/2 +- 15 j/(2m)  <=>  2jX = j G m +- 15 j G
                        if r not in ((j * Gm + 15 * j * G) % (2 * Gm), (j * Gm - 15 * j * G) % (2 * Gm)): bad += 1
            done += 1 if a == K[-1] else 0
        if not K: continue
print('(a) Lemma 7 phases: %d (pair, j) checked, %d wrong' % (cnt, bad))

# (b)
hG = {3: 360, 8: 496, 9: 702}
picks = {3: [], 8: [], 9: []}
R2 = random.Random(5)
while len(picks[3]) < 4:
    M = R2.randrange(121025, 400000)
    if isprime(M) and M % 3 == 1: picks[3].append(M)
while len(picks[8]) < 3:
    M = R2.randrange(5903327, 9000000)
    if isprime(M) and M % 3 == 2: picks[8].append(M)
while len(picks[9]) < 2:
    M = R2.randrange(725356, 1000000)
    if isprime(M) and M % 3 == 1: picks[9].append(M)
for G, Ms in picks.items():
    for M in Ms:
        K = classdigits(G, M); m = G * M; Gm = G * m
        dmin = None
        for a in K:
            for c in K:
                if a == c or a + c == m: continue
                for X in (3 * a * c * c - 2 * c ** 3, 3 * a * a * c - 2 * a ** 3):
                    for j in range(1, 2 * G):
                        r = j * X % Gm; d = min(r, Gm - r)
                        dmin = d if dmin is None else min(dmin, d)
        print('(b) G=%d M=%d |K|=%d least d_j over generic pairs = %s (h_G = %d) %s' %
              (G, M, len(K), dmin, hG[G], '' if dmin is None or dmin >= hG[G] else 'VIOLATION'))


# (c)
def sinc2(t):
    if t == 0: return 1.0
    s = math.sin(math.pi * t) / (math.pi * t); return s * s


# max |d/dt sinc^2(t)| numerically on a fine grid, then +5% margin
LIP1 = 1.05 * max(abs(sinc2(t + 1e-6) - sinc2(t - 1e-6)) / 2e-6 for t in [i / 2000 for i in range(1, 20000)])


def supbound(G, C, step, theta, m0, cells):
    idx = [i for i in range(1, 2 * G) if step * i < 2 * G]
    Ft = {i: F(step * i / G) + 1.0 / m0 for i in idx}
    kap = {i: (math.pi * i * C / m0 / math.sin(math.pi * i * C / m0)) ** 2 for i in idx}
    odd = 0.0
    if step == 2:
        Tmin = (theta * m0 - 4) / 2
        odd = sum(2 * (F(j / G) + 1.0 / m0) for j in range(1, 2 * G, 2)) / (Tmin * math.sin(math.pi * 0.49)) ** 2
    ymax = 0.1 + 0.5 / m0
    def Eb(y): return 8 * math.sqrt(m0 / G) * (m0 + 1) / ((y * m0 - 4) * ((m0 + 1) / 5 - y * m0 - 4))
    worst = 0.0; wy = None
    for n in range(cells):
        y0 = theta + (ymax - theta) * n / cells; y1 = theta + (ymax - theta) * (n + 1) / cells
        xlo = C * (y0 / 2 - 2.0 / m0); xhi = C * y1 / 2
        # S on [xlo, xhi]: max of endpoint values + Lipschitz * half-width, termwise
        S = 0.0
        for i in idx:
            v = max(sinc2(i * xlo), sinc2(i * xhi)) + LIP1 * i * (xhi - xlo) / 2
            S += 2 * Ft[i] * kap[i] * min(1.0, v)
        val = S + odd + max(Eb(y0), Eb(y1)) + 3 * math.pi ** 2 / (4 * (m0 + 1) ** 3)
        if val > worst: worst, wy = val, y0
    return worst, wy


print('(c) max|d sinc^2/dt| ~ %.4f (proof uses pi = %.4f)' % (LIP1 / 1.05, math.pi))
for (G, C, step, theta, m0) in ((3, 30, 1, 0.07, 1101000), (8, 30, 1, 0.07, 447000), (9, 15, 2, 0.0885, 949000),
                                (3, 30, 1, 0.07, 1100000), (8, 30, 1, 0.07, 446000), (9, 15, 2, 0.0885, 948000),
                                (3, 30, 1, 0.07, 1050000), (8, 30, 1, 0.07, 420000), (9, 15, 2, 0.0885, 900000)):
    bd, y = supbound(G, C, step, theta, m0, 40000)
    print('(c) G=%d theta=%.4f m0=%d: bound %.5f at y=%.4f' % (G, theta, m0, bd, y))
