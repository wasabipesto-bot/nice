# PR 128 referee B: independent Fraction-arithmetic check of lemmaA / corollaryA / shift, literally as stated
# (digit m u = floor((m+1)*fract u); square = digit m (x^2 (eps + m a)/m^2); shifted = fract(fract(F/m) + eps x^2/m)).
# F is drawn with random denominators (not only the grid of lemma.c), and boundary instances are built exactly:
# u = 1/b, t = -u, and b | x^2.
import random, math
from fractions import Fraction as Fr
random.seed(128)
def fract(q): return q - math.floor(q)
def digit(m, u): return math.floor((m + 1) * fract(u))
def square(m, x, e, a): return digit(m, Fr(x * x * (e + m * a), m * m))
def shifted(m, x, e, F): return fract(fract(F / m) + Fr(e * x * x, m))
def inv(a, n):
    return 0 if n == 1 else pow(a, -1, n)
stats = dict(cases=0, hyp=0, fail=0, cor=0, corfail=0, u_lo=0, t_lo=0, bx=0)
def test(m, x, e, j, t, extra_as=(0, 1, -1, 5)):
    b = m + 1; g = math.gcd(m, x * x); M = m // g
    R = inv((x * x // g) % M, M) if M > 1 else 0
    F = t + Fr(e * x * x, m) + g * j
    u = shifted(m, x, e, F)
    h = (-u <= t < 1 - u) and (Fr(1, b) <= u < 1 - Fr(1, b))
    stats['cases'] += 1
    if h:
        stats['hyp'] += 1
        if u == Fr(1, b): stats['u_lo'] += 1
        if t == -u: stats['t_lo'] += 1
        if (x * x) % b == 0: stats['bx'] += 1
    for c in extra_as:
        a = (R * j) % M + c * M
        assert (a * x * x - g * j) % m == 0
        d1, d2 = digit(m, F / m), square(m, x, e, a)
        if h and d1 != d2:
            stats['fail'] += 1; print("LEMMA_A FAIL", m, x, e, j, t, a)
        if d1 != d2:
            stats['cor'] += 1
            v = u + t / 2; r = abs(t) / 2 + Fr(1, b)
            if not any(abs(v - i) <= r for i in range(math.floor(v) - 1, math.floor(v) + 3)):
                stats['corfail'] += 1; print("COR_A FAIL", m, x, e, j, t, a)
for rep in range(300000):
    m = random.choice([random.randint(1, 30), random.randint(31, 3000), random.choice([8, 24, 48, 63, 80, 255, 288, 440, 441, 999, 1023, 2047])])
    b = m + 1
    x = random.randint(0, m + 2)
    if random.random() < 0.2:            # force b | x^2 when b is not squarefree
        for p in range(2, int(b ** 0.5) + 1):
            if b % (p * p) == 0:
                x = random.choice([k for k in range(0, m + 3) if (k * k) % b == 0]); break
    e = random.choice([-1, 1, -1, 1, 0, 2, -2])
    j = random.randint(-3 * m - 3, 3 * m + 3)
    g = math.gcd(m, x * x)
    kind = random.random()
    c0 = Fr(e * x * x, m) + g * j        # F = t + c0
    if kind < 0.3:                        # u = 1/b exactly: t = m/b - e x^2 - e x^2/m - g j' + m n
        c = Fr(m, b) - e * x * x - Fr(e * x * x, m)
        t = c - g * math.floor(c / g)
        if t >= 1: t -= g
        if -1 < t < 1:
            jj = (c - t) / g; assert jj.denominator == 1
            j = int(jj) + (m // g) * random.randint(-3, 3)
        else:
            t = Fr(random.randint(-999, 999), 1000)
    elif kind < 0.6:                      # t = -u: t*b = m n - e x^2/m - g j - e x^2
        c = Fr(e * x * x, m) + g * j + e * x * x
        n0 = math.floor(c / m)
        cands = [(m * n - c) / b for n in range(n0 - 2, n0 + 3)]
        cands = [t for t in cands if -1 < t < 1]
        t = random.choice(cands) if cands else Fr(random.randint(-999, 999), 1000)
    else:
        t = Fr(random.randint(-10 ** 6, 10 ** 6), random.randint(1, 10 ** 6))
        if not (-1 < t < 1): t = fract(t)
    test(m, x, e, j, t)
print(stats)
# shift: 0 <= z < 1, fract(b z) = u + t, 1/b <= u < 1 - 1/b  =>  digit(m, z - t/m) = floor(b z)
sc = sf = 0
for rep in range(300000):
    m = random.choice([random.randint(2, 50), random.randint(51, 5000)]); b = m + 1
    z = Fr(random.randint(0, 10 ** 6 - 1), 10 ** 6) if random.random() < 0.5 else Fr(random.randint(0, b * m - 1), b * m)
    f = fract(b * z)
    u = random.choice([Fr(1, b), 1 - Fr(1, b) - Fr(1, 10 ** 9), Fr(random.randint(m * 7, m * b * 7 - 7 * m - 1), m * b * 7), f])
    if not (Fr(1, b) <= u < 1 - Fr(1, b)): continue
    t = f - u; sc += 1
    if digit(m, z - t / m) != math.floor(b * z): sf += 1; print("SHIFT FAIL", m, z, u)
print("shift cases", sc, "fails", sf)
