"""PR6 check, program P (Python integers only; shares no code with chkA/chkB).
n is assembled from a binary string of the s-1 interior blocks (each correction checked to fit its m-digit block,
so the string is exactly the sum), plus the repunit computed as sum of b^j by a binary string of '0..01' groups,
plus the other terms by integer arithmetic.  n**2, n**3 by Python.  Digits: bin() string cut into k-bit slices.
Usage: python3 -I chkpy.py k m s f A B Delta M C"""
import sys, time

t0 = time.time()
k, m, s, f, A, B, Dl, M, C = map(int, sys.argv[1:10])
b = 1 << k
p = b - 1
L = (b + 3) // 5
E = s * m
RB = (b - 2) // 5 + 1
blk = k * m
parts = []
for i in range(1, s):
    c = (B + (i - 1) * Dl) % M
    assert 0 <= c < b ** m
    parts.append(format(c, '0%db' % blk))
interior = int(''.join(parts), 2) * b ** m          # block i at b^{(s-i) m}
rep = int(('0' * (k - 1) + '1') * E, 2)             # sum_{j<E} b^j
assert rep * p == b ** E - 1
n = f * p * p * b ** (L - 3) + rep + A * b ** E + interior + C
assert n > 0
lenn = -(-n.bit_length() // k)
below = n < b ** RB
sq = n * n
cu = sq * n
seen = bytearray(b)


def mark(x):
    st = bin(x)[2:]
    r = len(st) % k
    if r:
        st = '0' * (k - r) + st
    for j in range(0, len(st), k):
        seen[int(st[j:j + k], 2)] = 1
    assert int(st[:k], 2) != 0
    return len(st) // k


l2 = mark(sq)
l3 = mark(cu)
D = sum(seen)
print("P k=%d len(n)=%d rootBound=%d n<b^rootBound=%s len2=%d len3=%d sum=%d sum==b=%s D=%d 3b/4=%d 4D>=3b=%s surplus=%d "
      "n%%1e9+7=%d n%%1e9+9=%d time=%.0fs" % (k, lenn, RB, below, l2, l3, l2 + l3, l2 + l3 == b, D, 3 * b // 4,
                                              4 * D >= 3 * b, D - 3 * b // 4, n % 1000000007, n % 1000000009,
                                              time.time() - t0))
