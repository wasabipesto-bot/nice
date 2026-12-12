import sys, random
sys.path.insert(0, '.')
from ra import *
from root import *
# Lemma 0.1(a)
random.seed(3)
for b in (2, 3, 5, 8, 10, 20, 217):
    for _ in range(4000):
        n = random.randint(1, b ** random.randint(1, 12))
        assert (ndigits(n * n, b) + ndigits(n ** 3, b)) % 5 != 1
    for n in range(1, 3000):
        assert (ndigits(n * n, b) + ndigits(n ** 3, b)) % 5 != 1
# Lemma 8.1: for every j >= 3 and lambda in {2..5} a multiple A of d^2 in [b^j, b^(j+1)) with l(A^2)+l(A^3) = 5j+lambda
from math import isqrt
def iroot(n, k):
    lo, hi = 0, 1
    while hi ** k <= n: hi *= 2
    while lo < hi - 1:
        mid = (lo + hi) // 2
        if mid ** k <= n: lo = mid
        else: hi = mid
    return lo
cnt = 0
for b in list(range(20, 80)) + [216, 217, 400, 1000, 1001]:
    p, d, ups = base_consts(b)
    for j in (3, 4, 7):
        # exact interval endpoints: A >= b^(j+1/3) <=> A^3 >= b^(3j+1), etc.
        c1 = iroot(b ** (3 * j + 1) - 1, 3) + 1      # least A with A^3 >= b^(3j+1)
        c2 = isqrt(b ** (2 * j + 1) - 1) + 1         # least A with A^2 >= b^(2j+1)
        c3 = iroot(b ** (3 * j + 2) - 1, 3) + 1
        ends = [b ** j, c1, c2, c3, b ** (j + 1)]
        assert ends == sorted(ends)
        for lam in (2, 3, 4, 5):
            lo, hi = ends[lam - 2], ends[lam - 1]     # A in [lo, hi)
            A = -(-lo // (d * d)) * d * d
            assert A < hi, ('no multiple of d^2', b, j, lam)
            assert ndigits(A * A, b) + ndigits(A ** 3, b) == 5 * j + lam
            A2 = ((hi - 1) // (d * d)) * d * d
            assert A2 >= lo and ndigits(A2 * A2, b) + ndigits(A2 ** 3, b) == 5 * j + lam
            cnt += 1
print('Lemma 0.1(a) ok; Lemma 8.1 ok for %d (b, j, lambda)' % cnt)
# Lemma 8.2 residue on a real root
for b in (8, 9, 20, 22):
    p, d, ups = base_consts(b); P = mult_order(b, d ** 3); m = 8; q = 2
    strings = [[random.randrange(p) for _ in range(m)] for _ in range(q + 1)]
    lifts = [random.randrange(4 * p) for _ in range(m)]
    for r in range(p):
        C, Dm = coeffs_from_strings(b, m, q, strings, [0] * m)
        Hc = (r - sum(C[i] + sum(Dm[i][1:]) for i in range(m))) % p
        C, Dm = coeffs_from_strings(b, m, q, strings, lifts)
        poly = root_poly(b, m, q, 100 * P, [0, 20 * P, 27 * P], C, Dm, Hc, {5 * P: d * d * 7, 9 * P: d * d * 3})
        n = value(sorted(poly.items()), b, d)
        assert n > 0 and n % p == r
print('Lemma 8.2 residue ok (n = r mod p with H_c^(r) computed at L = 0, lifts applied afterwards)')
