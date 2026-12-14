"""t7: soundness of the Lemma 1B fallback as implemented in cov3.c: for the digits that cov3 certifies and cov2 does not
(file of x values), the longest run of consecutive positions k in [-5N, 5N] with pairwise distinct cube digits must be
< N.  Usage: t7_1Bcheck.py b num den XFILE"""
import sys
b, num, den = map(int, sys.argv[1:4]); m = b - 1; N = -(-num * m // den) - 6; den3 = m ** 3
xs = [int(l) for l in open(sys.argv[4]) if l.strip()]
worst = 0; bad = 0
for x in xs:
    X = x ** 3
    ds = [b * ((X * ((k * (k - 1) // 2) * m * m + k * m + 1)) % den3) // den3 for k in range(-5 * N, 5 * N)]
    best = 0; last = {}; start = 0
    for i, dd in enumerate(ds):
        if dd in last and last[dd] >= start: start = last[dd] + 1
        last[dd] = i; best = max(best, i - start + 1)
    worst = max(worst, best)
    if best >= N: bad += 1; print('UNSOUND', b, x, best)
print(f'b={b} N={N} digits checked {len(xs)} unsound {bad} longest distinct cube run {worst}')
