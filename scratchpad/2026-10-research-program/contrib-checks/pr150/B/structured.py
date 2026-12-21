"""Referee B, PR 150: A(S) for structured and sampled sets at b = 2^14, 2^16, 2^18 (radix-2 FFT, stdlib).
Reports: intervals (= APs with unit difference, by dilation), unions of k random intervals, random m-sets,
the largest k / m with A <= sqrt(b)/100 found, and log-counts of the families they suggest."""
import math, cmath, random, sys

random.seed(150)


def fft(a):
    n = len(a)
    a = a[:]
    j = 0
    for i in range(1, n):
        bit = n >> 1
        while j & bit:
            j ^= bit
            bit >>= 1
        j |= bit
        if i < j:
            a[i], a[j] = a[j], a[i]
    length = 2
    while length <= n:
        wl = cmath.exp(-2j * math.pi / length)
        half = length // 2
        ws = [wl ** k for k in range(half)]
        for i in range(0, n, length):
            for k in range(half):
                u = a[i + k]
                v = a[i + k + half] * ws[k]
                a[i + k] = u + v
                a[i + k + half] = u - v
        length <<= 1
    return a


def A_of(ind):
    b = len(ind)
    return sum(abs(z) for z in fft([complex(x) for x in ind])) / b


def A_interval(b, l):
    s = l / b
    for j in range(1, b):
        s += abs(math.sin(math.pi * l * j / b) / (b * math.sin(math.pi * j / b)))
    return s


def lnC(n, k):
    return math.lgamma(n + 1) - math.lgamma(k + 1) - math.lgamma(n - k + 1)


for e in map(int, sys.argv[1:]):
    b = 1 << e
    thr = math.sqrt(b) / 100
    print(f"b = 2^{e} = {b}, threshold sqrt(b)/100 = {thr:.4f}")
    # sanity: fft against direct for a small random set
    if e == 14:
        ind = [0] * b
        for a in random.sample(range(b), 5):
            ind[a] = 1
        S = [a for a in range(b) if ind[a]]
        direct = sum(abs(sum(cmath.exp(-2j * math.pi * a * j / b) for a in S)) for j in range(b)) / b
        print(f"  fft check: {A_of(ind):.10f} vs direct {direct:.10f}")
    # intervals
    for l in (1, 2, 3, 10, 100, b // 5, b // 2):
        print(f"  interval length {l}: A = {A_interval(b, l):.4f}")
    # unions of k random intervals of random lengths
    for k in (1, 2, 4, 8, 16):
        vals = []
        for _ in range(3):
            ind = [0] * b
            for _ in range(k):
                st = random.randrange(b)
                ln = random.randrange(1, b // (2 * k))
                for a in range(st, st + ln):
                    ind[a % b] = 1
            vals.append(A_of(ind))
        print(f"  union of {k} random intervals: A = {', '.join(f'{v:.3f}' for v in vals)}")
    # random m-sets: A vs Cauchy-Schwarz sqrt(m) and the Rayleigh prediction
    for m in (1, 2, 4, 8, 16, 32, 64):
        vals = []
        for _ in range(3):
            ind = [0] * b
            for a in random.sample(range(b), m):
                ind[a] = 1
            vals.append(A_of(ind))
        pred = m / b + (b - 1) * math.sqrt(math.pi) / 2 * math.sqrt(m * (b - m) / b ** 3)
        print(f"  random {m}-set: A = {', '.join(f'{v:.3f}' for v in vals)}  (sqrt(m) = {math.sqrt(m):.3f}, Rayleigh {pred:.3f})")
    mCS = int(b / 10 ** 4)
    print(f"  every set of size <= {mCS} = floor(b/1e4) qualifies (A <= sqrt|S|); with radius b/200 = {b/200:.1f}:"
          f" ln C(b, {mCS + b//200})/b = {lnC(b, mCS + b // 200)/b:.5f}")
    sys.stdout.flush()
