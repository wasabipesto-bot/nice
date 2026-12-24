"""Referee of P4T2: exact check of Lemma TOP-k's inequality on random sub-intervals [A', B') of I_b, exhaustive
counting (Python integers), b = 23, 25, 27; random J (q = b/3), random level sets S of one power (k = 2, 3) with
top-distance d1 >= 2.  Reports the largest ratio count/bound (the lemma claims <= 1)."""
import random, math
random.seed(24122026)

def interval(b):
    L = (b + 3) // 5
    def tot(n):
        def nd(x):
            k = 0
            while x: x //= b; k += 1
            return k
        return nd(n * n) + nd(n ** 3)
    lo, hi = b ** (L - 1), b ** L
    a, c = lo, hi
    while a < c:
        m = (a + c) // 2
        if tot(m) >= b: c = m
        else: a = m + 1
    A = a; a, c = lo, hi
    while a < c:
        m = (a + c) // 2
        if tot(m) > b: c = m
        else: a = m + 1
    return A, a

worst = (0, None)
for b in (23, 25, 27):
    A, B = interval(b)
    ell = {e: len(_digits) for e, _digits in ((2, None), (3, None))} if False else None
    def ndig(x):
        k = 0
        while x: x //= b; k += 1
        return k
    l = {2: ndig(A * A), 3: ndig(A ** 3)}
    for trial in range(30):
        e = random.choice((2, 3)); k = random.choice((2, 3))
        d1 = random.randint(2, min(7, l[e] - 3))
        span = random.randint(k, 5)
        ds = sorted(random.sample(range(d1, d1 + span), k - 1) + [d1]) if span > 1 else [d1]
        ds = sorted(set([d1] + random.sample(range(d1 + 1, d1 + span + 1), k - 1)))
        ts = [l[e] - d for d in ds]           # t1 > ... > tk
        t1, tk = ts[0], ts[-1]; w = t1 - tk + 1
        q = b // 3; J = set(random.sample(range(b), q))
        length = random.choice((min(B - A, 60000), 8000, 1500))
        Ap = random.randint(A, B - length); Bp = Ap + length
        cnt = 0
        for n in range(Ap, Bp):
            v = n ** e
            if all((v // b ** t) % b in J for t in ts): cnt += 1
        f = (q / b) ** len(ts)
        bound = f * ((Bp - Ap) + A * b ** (2 - ds[0]) + 2 * b ** w) + f * (Bp ** e - Ap ** e) / b ** tk
        r = cnt / bound
        if r > worst[0]: worst = (r, (b, e, ds, len(ts), q, Ap, Bp, cnt, round(bound, 1)))
print("largest count/bound over 90 random cases:", round(worst[0], 4), worst[1])
