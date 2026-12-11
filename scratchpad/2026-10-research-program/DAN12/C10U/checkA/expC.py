# Lemma 4.1 arc count brute force; Lemma 6.1 dichotomy brute force; Lemma 3.1/3.2/3.4 random tests
from fractions import Fraction as F
import math, random, cmath
from itertools import product
random.seed(7)

def dist1(x):  # ||x|| for Fraction
    fl = x - (x.numerator // x.denominator)
    return min(fl, 1 - fl)

def ceil_log(b, x):  # ceil(log_b x) for Fraction x>0, exact
    k = 0
    while F(b) ** k < x:
        k += 1
    while k > 0 and F(b) ** (k - 1) >= x:
        k -= 1
    return k

worst_strings = 0
viol = 0
cases = 0
for b in (2, 3, 4, 6, 8, 10):
    for w in range(1, 6 if b <= 4 else 5):
        if b ** w > 20000:
            continue
        for Q in (F(1), F(3, 2), F(2), F(3), F(5)):
            for V in (F(0), F(1, 3), F(1), F(2), F(7, 2)):
                p = ceil_log(b, 2 * Q * Q)
                s = ceil_log(b, 2 * V + 1)
                rats = set()
                for q in range(1, int(Q) + 1):
                    for a in range(q):
                        rats.add(F(a, q))
                A = []
                for h in range(b ** w):
                    al = F(h, b ** w)
                    if any(dist1(al - r) <= V / b ** w for r in rats):
                        A.append(h)
                def fd(h):
                    return [(h // b ** (w - j)) % b for j in range(1, w + 1)]
                if p + s <= w:
                    pref = {}
                    for h in A:
                        dg = fd(h)
                        pref.setdefault(tuple(dg[:p]), set()).add(tuple(dg[:w - s]))
                    m = max((len(v) for v in pref.values()), default=0)
                    worst_strings = max(worst_strings, m)
                # random envelopes, part (b) and (a)
                for _ in range(3):
                    G = 0
                    gs = []
                    for j in range(w):
                        g = [random.random() ** 3 for _ in range(b)]
                        g[random.randrange(b)] = 1.0
                        gs.append(g)
                        G = max(G, sum(g))
                    G = max(G, 1.0)
                    tot = 0.0
                    tota = 0.0
                    for h in A:
                        dg = fd(h)
                        pr = 1.0
                        for j in range(w):
                            pr *= gs[j][dg[j]]
                        tot += pr
                        if p + s <= w:
                            pr2 = 1.0
                            for j in range(w):
                                if j < p or j >= w - s:
                                    pr2 *= gs[j][dg[j]]
                            tota += pr2
                    cases += 1
                    if tot > 4 * G ** (p + s) + 1e-9 or tota > 4 * G ** (p + s) + 1e-9:
                        viol += 1
print('Lemma 4.1: cases', cases, 'violations', viol, 'max strings per prefix', worst_strings)

# Lemma 6.1 brute force
def den(x):
    return x.denominator

def smooth(n, b):
    for p in range(2, n + 1):
        if n % p == 0 and b % p != 0:
            # p has a prime factor not dividing b? check primes only
            pass
    m = n
    g = math.gcd(m, b)
    while g > 1:
        while m % g == 0:
            m //= g
        g = math.gcd(m, b)
    return m == 1

def lam(b):
    best = 0
    m = b
    p = 2
    while m > 1:
        if m % p == 0:
            v = 0
            while m % p == 0:
                m //= p; v += 1
            best = max(best, math.log(b) / (v * math.log(p)))
        p += 1
    return best

bad = []
tight = 0
for b in (3, 4, 5, 6, 7, 8, 9, 10, 12, 15, 18, 30):
    lb = lam(b)
    for K in range(0, 3 if b <= 12 else 2):
        qmax = b ** K
        if qmax > 1000:
            continue
        rs = set()
        for q in range(1, qmax + 1):
            for a in range(q):
                rs.add(F(a, q))
        for r in rs:
            nJs = 0
            for J in range(b - 1):
                xJ = F(J, b - 1)
                y = r - xJ
                assert (r.denominator * (b - 1)) % den(y) == 0 and den(y) < b ** (K + 1)
                if smooth(den(y), b):
                    nJs += 1
                    assert r.denominator % den(y) == 0
                    # stabilisation index
                    i0 = 0
                    while dist1(F(b) ** i0 * r - xJ) != 0:
                        i0 += 1
                    if i0 > math.ceil(lb * K - 1e-12):
                        bad.append(('b', b, K, r, J, i0))
                    for i in range(i0, i0 + 5):
                        assert dist1(F(b) ** i * r - xJ) == 0
                else:
                    tau = F(1, b + 1)
                    for i in range(0, 3 * K + 8):
                        dd = dist1(F(b) ** i * r - xJ)
                        if not dd >= F(1, den(y)) or not dd > F(1, b ** (K + 1)):
                            bad.append(('c1', b, K, r, J, i))
                    for i in range(0, 2 * K + 6):
                        if all(dist1(F(b) ** k * r - xJ) < tau for k in range(i, i + K + 2)):
                            bad.append(('c2', b, K, r, J, i))
                        if sum(1 for k in range(i, i + K + 1) if dist1(F(b) ** k * r - xJ) < tau) == K + 1:
                            tight += 1
            if nJs > 1:
                bad.append(('d', b, K, r))
            # existence iff (b-1)r smooth
            if (nJs == 1) != smooth(((b - 1) * r).denominator, b):
                bad.append(('d2', b, K, r))
print('Lemma 6.1 failures:', bad[:10], len(bad), ' (runs of K+1 consecutive small seen:', tight, ')')

# Lemma 3.1 envelope, random
def e(x):
    return cmath.exp(2j * math.pi * x)

def phi1abs(t, b):
    t = t - math.floor(t)
    s = math.sin(math.pi * t)
    if abs(s) < 1e-15:
        return 1.0
    return abs(math.sin(math.pi * b * t)) / (b * abs(s))

def gam(j):
    return 1.0 if j <= 1 else 1 / (2 * (j - 1))

worst = -1
for b in (64, 65, 67, 100, 128, 1021):
    for _ in range(20000):
        c = random.uniform(-3, 3)
        a = random.randrange(b)
        k = random.choice([0, 1e-12, random.random(), 1 - 1e-12])
        t = (a + k) / b + random.randint(-2, 2)
        ac = math.floor(b * (c - math.floor(c)))
        m = (a - ac) % b
        g = gam(min(m, b - m))
        worst = max(worst, phi1abs(t - c, b) - g)
    # G_* formula
    Gs = sum(gam(min(j, b - j)) for j in range(b))
    H = lambda n: sum(1 / i for i in range(1, n + 1))
    form = 3 + H(b // 2 - 2) + 1 / (b - 2) if b % 2 == 0 else 3 + H((b - 3) // 2)
    assert abs(Gs - form) < 1e-12 and Gs <= math.log(b) + 3.33
print('Lemma 3.1 worst (|phi1| - g) =', worst)

# Lemma 3.2
w32 = 0
for b in (64, 65, 128, 1021):
    for _ in range(50000):
        t = random.uniform(1 / (3 * b), 0.5)
        w32 = max(w32, phi1abs(t, b))
    w32 = max(w32, phi1abs(1 / (3 * b), b))
print('Lemma 3.2 sup sample', w32)

# Lemma 3.4 identity
err = 0
for b in (3, 4, 6, 10):
    for Dp in (0, 1, 2):
        for k in (1, 2, 3):
            for _ in range(5):
                y = random.random()
                lhs = 1
                for i in range(Dp, Dp + k):
                    lhs *= sum(e(-d * b ** i * y) for d in range(b)) / b
                rhs = sum(e(-d * b ** Dp * y) for d in range(b ** k)) / b ** k
                err = max(err, abs(lhs - rhs))
                z = (b ** Dp * y) % 1
                nz = min(z, 1 - z)
                if abs(rhs) > min(1, 1 / (2 * b ** k * nz)) + 1e-12:
                    err = 99
print('Lemma 3.4 max err', err)
