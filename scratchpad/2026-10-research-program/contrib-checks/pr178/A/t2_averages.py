"""Referee A, PR 178: exact averages over A_b (our definitions) of the quadratic
middle-cube-digit phase, untwisted and with the cubic twists e(a n^3/N^2), a < amax.
At every base here k = floor(lambda L) = 0, so (1) itself says nothing; the run looks
for resonances and checks the root-interval facts used (I_b an interval inside [N/b, N))."""
import cmath, math, random, sys, time

def ndig(x, b):
    c = 0
    while x: x //= b; c += 1
    return c

def interval(b):
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    hi = b ** (b // 2 + 2)
    def first(target):  # least n with f(n) >= target (f nondecreasing)
        lo, h = 1, hi
        while lo < h:
            m = (lo + h) // 2
            if f(m) >= target: h = m
            else: lo = m + 1
        return lo
    a, c = first(b), first(b + 1)
    assert f(a) == b and f(c - 1) == b and f(a - 1) < b and f(c) > b
    return a, c  # I_b = [a, c)

rng = random.Random(178)
bases = [b for b in range(5, 26) if b % 5 != 1 and b % 4 != 3]
budget = 2.5e7
print("b L |A_b| I_b-in-[N/b,N) |pure c=1| max|pure rand units| |interior c=1| max_a|cubic twist| argmax amax 1/sqrt|A|", flush=True)
for b in bases:
    t0 = time.time()
    L = -(-b // 5); N = b ** L
    lo, hi = interval(b)
    inside = (N // b <= lo) and (hi <= N)
    r = (b * (b - 1) // 2) % (b - 1)
    A = [n for n in range(lo, hi) if (n * n * (n + 1) - r) % (b - 1) == 0]
    mids = []
    for n in A:
        c3 = n ** 3
        mids.append([(c3 // b ** (L + i)) % b for i in range(L)])
    def avg(cs, S, twist=None):
        s = 0
        for idx, n in enumerate(A):
            ph = sum(cs[i] * mids[idx][i] ** 2 for i in S) / b
            if twist is not None: ph += twist[idx]
            s += cmath.exp(2j * math.pi * ph)
        return abs(s) / len(A)
    units = [u for u in range(1, b) if math.gcd(u, b) == 1]
    full = list(range(L)); interior = [i for i in range(L) if 0.01 * L <= i < 0.99 * L]
    p1 = avg([1] * L, full)
    pr = max(avg([rng.choice(units) for _ in range(L)], full) for _ in range(5))
    pin = avg([1] * L, interior) if interior else float('nan')
    amax = int(min(b ** (L + 1), max(50, budget // max(1, len(A)))))
    # cubic twist scan: phase sum_{n} e(F(n)) e(a n^3/N^2), incremental in a
    base = [cmath.exp(2j * math.pi * sum(mids[idx][i] ** 2 for i in full) / b) for idx in range(len(A))]
    step = [cmath.exp(2j * math.pi * ((n ** 3) % (N * N)) / (N * N)) for n in A]
    cur = base[:]; best, arg = 0.0, 0
    for a in range(amax):
        if a:
            cur = [x * y for x, y in zip(cur, step)]
        v = abs(sum(cur)) / len(A)
        if a and v > best: best, arg = v, a
    print(b, L, len(A), inside, "%.4f" % p1, "%.4f" % pr, "%.4f" % pin, "%.4f" % best, arg, amax, "%.4f" % (len(A) ** -0.5), "(%.0fs)" % (time.time() - t0), flush=True)
print("DONE", flush=True)
