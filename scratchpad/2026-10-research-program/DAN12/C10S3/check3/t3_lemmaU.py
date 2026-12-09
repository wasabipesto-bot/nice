# Lemma U* for odd b: exact law U_N (floating, normalised convolution), N = 4..200, all x.
# Claim: |sigma_N sqrt(2 pi) U_N(x) - exp(-y^2/(2 sigma_N^2))| <= eps_U*(N), y = x - c_N.
import math, sys

def epsU(N):
    return 0.2001 / N + (1 + 0.7237 * math.sqrt(N)) * math.exp(-0.4111 * N) + 0.7237 * math.sqrt(N) * 2 ** (1 - N) / (N - 1)

def run(b, Nmax=200):
    dist = [1.0 / b] * b       # U_1
    out = []
    for N in range(2, Nmax + 1):
        # convolve with uniform on {0..b-1} by sliding window, divide by b
        L = len(dist)
        pre = [0.0] * (L + 1)
        acc = 0.0
        for i, v in enumerate(dist):
            acc += v; pre[i + 1] = acc
        new = [0.0] * (L + b - 1)
        for x in range(L + b - 1):
            hi = min(x, L - 1); lo = max(0, x - b + 1)
            new[x] = (pre[hi + 1] - pre[lo]) / b
        dist = new
        if N >= 4:
            sig2 = N * (b * b - 1) / 12.0
            sq = math.sqrt(2 * math.pi * sig2)
            cN = N * (b - 1) / 2.0
            m = 0.0
            for x, v in enumerate(dist):
                y = x - cN
                e = abs(sq * v - math.exp(-y * y / (2 * sig2)))
                if e > m:
                    m = e
            out.append((N, m, epsU(N)))
    return out

for b in [int(a) for a in sys.argv[1:]]:
    res = run(b)
    worst = max(r[1] / r[2] for r in res)
    Nerr = [r[0] * r[1] for r in res]
    fails = [r for r in res if r[1] > r[2]]
    print('b=%d: max err/eps_U* = %.4f over N=4..200; N*err range [%.4f, %.4f]; fails: %d' %
          (b, worst, min(Nerr), max(Nerr), len(fails)))
    for r in res:
        if r[0] in (4, 5, 6, 7, 8, 9, 16, 17, 63, 64, 65, 100, 101, 199, 200):
            print('   N=%3d err=%.3e epsU*=%.3e N*err=%.4f ratio=%.3f' % (r[0], r[1], r[2], r[0] * r[1], r[1] / r[2]))
    sys.stdout.flush()
