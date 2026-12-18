"""PR 70 referee A: exact tests of the three-divisor (block) lemma and the diagonal divisibility (own code)."""
import random
from math import gcd, prod

random.seed(7001)

def check_block(m, c, L):
    """among l in [c0, c0+L) count G(l)=gcd(m, l+c) with G^3 > m L^3 (i.e. G > L m^(1/3))."""
    big = [l for l in range(L) if gcd(m, l + c) ** 3 > m * L ** 3]
    return big

def divisibility(m, A, B, C):
    g1, g2, g3 = gcd(m, A), gcd(m, B), gcd(m, C)
    return (m * (B - A) * (C - A) * (C - B)) % (g1 * g2 * g3) == 0

moduli = []
moduli += [2 ** k for k in (10, 20, 30, 40, 50)] + [3 ** k for k in (10, 20, 30)] + [5 ** 12, 7 ** 15]
moduli += [prod([2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]), 2 ** 10 * 3 ** 6 * 5 ** 4 * 7 ** 3 * 11 ** 2 * 13,
           720720, 2 ** 28 * 3 ** 17, 2 ** 40 * 3 ** 20 * 5 ** 10]
for _ in range(60):
    k = random.randint(2, 6)
    ps = random.sample([2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43], k)
    moduli.append(prod(p ** random.randint(1, 12) for p in ps))

maxcount = 0
ntests = 0
twos = 0
for m in moduli:
    for L in (2, 3, 8, 64, 256):
        for _ in range(300):
            c = random.randrange(m)
            big = check_block(m, c, L)
            ntests += 1
            maxcount = max(maxcount, len(big))
            twos += len(big) == 2
            assert len(big) <= 2, (m, c, L, big)
print("random translates:", ntests, "max exceptional", maxcount, "with two:", twos)

# CRT constructions: force three positions l1<l2<l3 in a block to have huge gcd: m = a*b*e coprime parts
crt = 0
best = 0.0
for trial in range(4000):
    ps = random.sample([2, 3, 5, 7, 11, 13, 17, 19, 23], 3)
    es = [random.randint(1, 25) for _ in ps]
    parts = [p ** e for p, e in zip(ps, es)]
    m = prod(parts)
    L = random.choice([4, 16, 64, 256])
    ls = sorted(random.sample(range(L), 3))
    # c with c + ls[i] = 0 mod parts[i]
    c = 0; mod = 1
    for li, q in zip(ls, parts):
        # solve c = -li mod q, c = c mod mod
        t = ((-li - c) * pow(mod, -1, q)) % q
        c, mod = c + mod * t, mod * q
    G = [gcd(m, c + l) for l in ls]
    assert all(divisibility(m, c + ls[0], c + ls[1], c + ls[2]) for _ in [0])
    big = check_block(m, c, L)
    assert len(big) <= 2
    crt += 1
    # how close does the product come to the bound m * Delta?
    Delta = (ls[1] - ls[0]) * (ls[2] - ls[0]) * (ls[2] - ls[1])
    best = max(best, prod(G) / (m * Delta))
print("CRT constructions:", crt, "max G1G2G3/(m*Delta) =", best)

# direct divisibility on random triples incl. negative and zero letters
for _ in range(200000):
    m = random.choice(moduli)
    A = random.randrange(-10 ** 6, 10 ** 6); B = A + random.randint(1, 300); C = B + random.randint(1, 300)
    if random.random() < 0.5:
        # make letters share big factors with m
        d = gcd(m, random.randrange(1, m))
        A = A - A % d
    assert divisibility(m, A, B, C)
print("divisibility: 200000 random triples ok")

# diagonal: m | r s Q^2 (l+n) with r = r_Q((1,-1)), s = r_Q((l,n)), unit x
cnt = 0
for _ in range(3000):
    m = random.choice(moduli + [random.randrange(10 ** 6, 10 ** 12) for _ in range(5)])
    x = random.randrange(1, m)
    if gcd(x, m) != 1:
        continue
    R = pow(x * x, -1, m); X = x ** 3
    for Q in (1, 2, 3, 5):
        r = m // gcd(m, Q * Q * (1 - R) * X)
        for _ in range(20):
            l, n = random.randint(-50, 50), random.randint(-50, 50)
            if l + n == 0:
                continue
            s = m // gcd(m, Q * Q * (l + n * R) * X)
            assert (r * s * Q * Q * (l + n)) % m == 0
            cnt += 1
# and on digits close to the diagonal (x = Z + a m/h): r small
for _ in range(2000):
    h = random.choice([2, 3, 9]); N = random.randrange(10 ** 5, 10 ** 9); m = h * N
    a = random.randrange(1, h); Z = random.choice([1, -1]); x = (Z + a * N) % m
    if gcd(x, m) != 1:
        continue
    R = pow(x * x, -1, m); X = x ** 3
    r = m // gcd(m, (1 - R) * X)
    for _ in range(20):
        l, n = random.randint(-50, 50), random.randint(-50, 50)
        if l + n == 0:
            continue
        s = m // gcd(m, (l + n * R) * X)
        assert (r * s * (l + n)) % m == 0 and s * r * abs(l + n) >= m
        cnt += 1
print("diagonal divisibility checks:", cnt)
