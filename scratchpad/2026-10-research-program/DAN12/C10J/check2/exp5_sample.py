# Exp 5: model vs sampling. b = 64, 128; m = 4. n uniform on A_b = {n in I_b : (b-1) | n^2 + n^3},
# I_b = {n : len_b(n^2) + len_b(n^3) = b} found by binary search (not from Lemma 1.1).
# Statistic: frequency of N(n) = (B,B,B,B) vs M_j(b) = b!/((b/m)!^m m^b).
# Falsifier (sanity only; b is far outside the theorem's range): a ratio many standard errors from 1,
# or a gross mismatch of the block-count marginals with the multinomial.
import random, math, sys
from math import factorial as F
random.seed(int(sys.argv[2]) if len(sys.argv) > 2 else 99)
k = int(sys.argv[1]); b = 2 ** k; m = 4; B = b // m
NS = int(sys.argv[3]) if len(sys.argv) > 3 else 500000
def blen(x):  # number of base-b digits
    return (x.bit_length() + k - 1) // k
def tot(n): return blen(n * n) + blen(n * n * n)
# I_b endpoints: tot is nondecreasing in n
def first_ge(target):
    lo, hi = 1, 1
    while tot(hi) < target: hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if tot(mid) >= target: hi = mid
        else: lo = mid + 1
    return lo
lo = first_ge(b); hi = first_ge(b + 1)   # I_b = [lo, hi)
assert tot(lo) == b and tot(hi - 1) == b and tot(hi) > b
R = [r for r in range(b - 1) if (r * r * (r + 1)) % (b - 1) == 0]
# class sizes
cls = []
for r in R:
    n1 = lo + ((r - lo) % (b - 1))
    cnt = 0 if n1 >= hi else (hi - 1 - n1) // (b - 1) + 1
    cls.append((r, n1, cnt))
total = sum(c for _, _, c in cls)
w2 = blen(lo * lo); w3 = b - w2
assert blen((hi - 1) ** 2) == w2
def masks(w):
    M1 = 0
    for i in range(w): M1 |= 1 << (i * k)
    return M1
M2 = masks(w2); M3 = masks(w3)
def counts(x, w, M1):
    hi_ = (x >> (k - 1)) & M1   # top bit of each digit
    lo_ = (x >> (k - 2)) & M1   # second bit
    c3 = (hi_ & lo_).bit_count()
    c2 = hi_.bit_count() - c3
    c1 = lo_.bit_count() - c3
    return (w - c1 - c2 - c3, c1, c2, c3)
hit = 0
marg = [[0] * (b + 1) for _ in range(m)]
for _ in range(NS):
    idx = random.randrange(total)
    for r, n1, c in cls:
        if idx < c: n = n1 + (b - 1) * idx; break
        idx -= c
    n2 = n * n; n3 = n2 * n
    a = counts(n2, w2, M2); bb = counts(n3, w3, M3)
    N = [a[i] + bb[i] for i in range(4)]
    if N[0] == B and N[1] == B and N[2] == B and N[3] == B: hit += 1
    for c in range(m): marg[c][N[c]] += 1
Mj = F(b) / (F(B) ** m * m ** b)
freq = hit / NS
se = math.sqrt(Mj * (1 - Mj) / NS)
print('b=%d k=%d m=%d I_b=[%d, %d) |A_b|=%d |R|=%d w2=%d w3=%d' % (b, k, m, lo, hi, total, len(R), w2, w3))
print('samples=%d hits=%d freq=%.6f  M_j(b)=%.6f  ratio=%.4f  z=%.2f  (1 SE of ratio = %.4f)' % (NS, hit, freq, Mj, freq / Mj, (freq - Mj) / se, se / Mj))
# marginal of N_0 vs Binomial(b, 1/m)
for c in range(m):
    mean = sum(i * marg[c][i] for i in range(b + 1)) / NS
    var = sum(i * i * marg[c][i] for i in range(b + 1)) / NS - mean * mean
    print('  block %d: mean %.4f (multinomial %.4f)  var %.4f (multinomial %.4f)' % (c, mean, b / m, var, b * (1 / m) * (1 - 1 / m)))
# check digit-count routine against a direct computation on a few samples
for _ in range(200):
    n = random.randrange(lo, hi)
    for x, w in ((n * n, w2), (n ** 3, w3)):
        d = []
        y = x
        for i in range(w): d.append(y % b); y //= b
        direct = [sum(1 for t in d if t // B == c) for c in range(m)]
        assert tuple(direct) == counts(x, w, masks(w)), (n, direct)
print('digit-count routine verified against direct base-b digits on 400 numbers')
