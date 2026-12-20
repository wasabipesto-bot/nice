# Referee B, PR 112: exact small instances of the lemmas of §§3-5 (own code, standard library).
import math, random, itertools
from fractions import Fraction as F

def dist(x):  # ||x|| for a Fraction
    f = x - math.floor(x)
    return min(f, 1 - f)

def primes_of(n):
    ps, p = set(), 2
    while p * p <= n:
        while n % p == 0:
            ps.add(p); n //= p
        p += 1
    if n > 1: ps.add(n)
    return ps

# (A) b-adic part: q <= b^K with all primes dividing b  =>  q | b^ceil(K log2 b); and how often q does NOT divide b^K
print("(A) b-adic divisibility")
for b in range(2, 61):
    pb = primes_of(b)
    for K in (1, 2, 3):
        lim = b ** K
        e = math.ceil(K * math.log2(b))
        nd, worst = 0, 0
        # enumerate q <= b^K supported on primes of b
        qs = [1]
        for p in pb:
            new = []
            for q in qs:
                x = q
                while x <= lim:
                    new.append(x); x *= p
            qs = new
        for q in qs:
            assert (b ** e) % q == 0, (b, K, q)
            if (b ** K) % q:
                nd += 1
            i = 0
            while (b ** i) % q: i += 1
            worst = max(worst, i)
        if b in (6, 10, 12, 30, 60) or (K == 3 and b in (2, 32)):
            print("  b=%d K=%d: %d smooth q <= b^K, %d do not divide b^K; max minimal i with q|b^i = %d; ceil(K log2 b) = %d"
                  % (b, K, len(qs), nd, worst, e))
print("  all asserts passed for 2<=b<=60, K<=3")

# (B) non-b-adic: r = a/q, q <= b^K, some prime of q not dividing b: ||b^i r|| >= 1/q for all i, and every K+1
#     consecutive i contain one with ||b^i r|| >= 1/(2b).  Exhaustive for small (b, K).
print("(B) non-b-adic dichotomy")
for b, K in [(3, 1), (3, 2), (5, 2), (6, 1), (6, 2), (7, 2), (9, 2), (10, 2), (12, 2), (15, 2), (18, 1), (6, 3), (10, 3)]:
    pb = primes_of(b)
    cnt, minwin = 0, None
    for q in range(2, b ** K + 1):
        if primes_of(q) <= pb:
            continue
        for a in range(1, q):
            if math.gcd(a, q) != 1:
                continue
            r = F(a, q)
            ds = [dist(r * b ** i) for i in range(0, 3 * K + 4)]
            assert all(d >= F(1, q) for d in ds), (b, K, r)
            for s in range(0, len(ds) - K):
                assert max(ds[s:s + K + 1]) >= F(1, 2 * b), (b, K, r, s)
            cnt += 1
    print("  b=%d K=%d: %d rationals checked, all windows of K+1 positions (start 0..2K+3) have ||b^i r|| >= 1/(2b)" % (b, K, cnt))

# (C) envelope of normalised factors: U = union of J disjoint intervals, t in [a/b,(a+1)/b):
#     |(1/|U|) sum_{x in U} e(-x t)| <= min(1, J b / (2 |U| min(a, b-1-a)))   (the inequality behind g of §3)
#     and the summed edge factor: sum over parts of |(1/b) sum_{x in part} e(-xt)| <= min(1, (#intervals)/(2 min(a,b-1-a)))
print("(C) envelope, random unions and partitions, adversarial t")
random.seed(112)
worst = 0.0
worst_edge = 0.0
for trial in range(20000):
    b = random.randint(5, 200)
    J = random.randint(1, max(1, b // 4))
    cuts = sorted(random.sample(range(b + 1), min(b + 1, 2 * J)))
    ivs = [(cuts[2 * j], cuts[2 * j + 1]) for j in range(len(cuts) // 2) if cuts[2 * j] < cuts[2 * j + 1]]
    if not ivs: continue
    U = [x for lo, hi in ivs for x in range(lo, hi)]
    Jr = len(ivs)
    for _ in range(4):
        a = random.randrange(b)
        eps = random.choice([0.0, 1e-9, 0.5, 1 - 1e-9, random.random()])
        t = (a + eps) / b
        s = sum(complex(math.cos(2 * math.pi * x * t), -math.sin(2 * math.pi * x * t)) for x in U)
        v = abs(s) / len(U)
        mn = min(a, b - 1 - a)
        bound = 1.0 if mn == 0 else min(1.0, Jr * b / (2 * len(U) * mn))
        worst = max(worst, v / bound)
        # partition of all labels into consecutive intervals (random cuts)
        pc = sorted(set([0, b] + random.sample(range(1, b), min(b - 1, random.randint(1, 6)))))
        tot = 0.0
        for lo, hi in zip(pc, pc[1:]):
            tot += abs(sum(complex(math.cos(2 * math.pi * x * t), -math.sin(2 * math.pi * x * t)) for x in range(lo, hi))) / b
        eb = 1.0 if mn == 0 else min(1.0, (len(pc) - 1) / (2 * mn))
        worst_edge = max(worst_edge, tot / eb)
print("  max ratio |factor|/bound = %.6f (must be <= 1); summed edge factor / bound = %.6f" % (worst, worst_edge))

# (D) the ratio B_y/P_* = b^d/(b)_d * prod (m_i)_{e_i}/m_i^{e_i}, exact, against the definition
print("(D) shifted multinomial identity")
def multinom(n, counts, probs):
    if any(c < 0 for c in counts): return F(0)
    v = F(math.factorial(n))
    for c, p in zip(counts, probs):
        v *= F(p) ** c / math.factorial(c)
    return v
def ff(u, v):
    r = 1
    for j in range(v): r *= (u - j)
    return r
nchk = 0
for trial in range(300):
    b = random.randint(6, 40)
    l = random.randint(2, 4)
    cuts = sorted(random.sample(range(1, b), l - 1))
    ms = [y - x for x, y in zip([0] + cuts, cuts + [b])]
    if min(ms) < 1: continue
    d = random.randint(0, min(ms) - 1)
    e = [0] * l
    for _ in range(d): e[random.randrange(l)] += 1
    if any(ei > mi for ei, mi in zip(e, ms)): continue
    probs = [F(m, b) for m in ms]
    By = multinom(b - d, [m - ei for m, ei in zip(ms, e)], probs)
    Ps = multinom(b, ms, probs)
    rhs = F(b ** d, ff(b, d))
    for m, ei in zip(ms, e): rhs *= F(ff(m, ei), m ** ei)
    assert By / Ps == rhs
    nchk += 1
print("  %d exact cases, identity holds" % nchk)

# (E) the contraction behind (5): interval of length N, ||t|| >= 1/(3b): |mean| <= max(1/2, 1 - c (N||t||)^2) ;
#     measure min over t of (1-|mean|)/(N||t||)^2 for N||t|| < 1 (a constant c is claimed to exist)
print("(E) contraction constant")
cmin = 9.0
for N in (4, 5, 8, 16, 50, 200, 1000):
    for k in range(1, 400):
        x = k / 400.0  # N||t||
        t = x / N
        m = abs(math.sin(math.pi * N * t) / (N * math.sin(math.pi * t)))
        cmin = min(cmin, (1 - m) / x ** 2)
print("  min (1-|interval mean|)/(N||t||)^2 over N>=4, 0<N||t||<1: %.4f (> 0)" % cmin)
