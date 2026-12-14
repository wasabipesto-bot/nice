"""t3: validation of cov.c. (i) an independent Python transcription of the advisor's test (38)/(39), digit by digit;
(ii) soundness: for every certified digit, the longest run of consecutive positions k in [-2m, 2m] with pairwise
distinct cube digits C(k) must be < N (the certificate's claim).  Usage: t3_check.py num den b1 b2 ..."""
import sys, math
num, den = int(sys.argv[1]), int(sys.argv[2])
def cert(m, x, N):
    b = m + 1; X = x ** 3
    for D in sorted(d for d in range(2, m) if m % d == 0):
        M = m // D
        if N < 3 * M + D or math.gcd(X, M) != 1: continue
        z = (X * M) % D; gam = min(z, D - z)
        if gam == 0: continue
        for j in range(1, (N - 3 * M) // D + 1):
            t = D * j
            if (j * X * (t - 1)) % 2 or math.gcd(j, M) != 1: continue
            r = (j * X) % m; R = min(r, m - r)
            if 4 * b * D * R >= m * m: continue
            S = (N - t) // M; h = (S - 1) // 2
            if 2 * b * D * D * R < h * h * m * m * gam: return (D, j, h)
    return None
def maxrun(m, x):
    b = m + 1; X = x ** 3; den3 = m ** 3
    ds = [b * ((X * ((k * (k - 1) // 2) * m * m + k * m + 1)) % den3) // den3 for k in range(-2 * m, 2 * m)]
    best = 0; last = {}; start = 0
    for i, d in enumerate(ds):
        if d in last and last[d] >= start: start = last[d] + 1
        last[d] = i; best = max(best, i - start + 1)
    return best
for b in map(int, sys.argv[3:]):
    m = b - 1; N = -(-num * m // den) - 6
    unc = []; bad = 0; nc = 0
    for x in range(1, m):
        c = cert(m, x, N)
        if c is None: unc.append(x); continue
        nc += 1
        if maxrun(m, x) >= N: bad += 1; print('UNSOUND', b, x, c)
    print(f'b={b} N={N} certified {nc} uncertified {len(unc)} unsound {bad} first-unc {unc[:12]}')
