# pr340 referee B: the real objects at small analogue sizes (b = 10s, s = 1, 2): share_i on 338's wide window for
# EVERY alphabet with >= 7s digits, exact rationals. Not the theorem's range (that needs b > 2^8000); evidence on
# what the start hypothesis asks and on the telescoping identity with real data. Own code.
import sys
from fractions import Fraction as F
from math import ceil, floor
from operator import add

CASES = [(10, 1, F(1000)), (20, 2, F(4000))]
XIS = [F(0), F(1, 3), F(7, 10)]
assert all(b <= 20 for b, _, _ in CASES)   # size limit: 2^b masks


def letter(b, k, x):
    return floor(b ** (k + 1) * x) - b * floor(b ** k * x)


def desc(n, k):
    r = 1
    for j in range(k):
        r *= max(0, n - j)
    return r


def mass(b, n, d):
    return F(desc(n, 2 * d), b ** (2 * d))


def factor(b, n, i):
    a = max(0, n - 2 * i)
    return F(a * max(0, a - 1), b * b)


def zeta(h, nb):
    f = h[:]
    for j in range(nb):
        step = 1 << j
        blk = step << 1
        for base in range(0, 1 << nb, blk):
            f[base + step: base + blk] = list(map(add, f[base + step: base + blk], f[base: base + step]))
    return f


for b, s, N in CASES:
    minstart = {T: (F(10 ** 9), None) for T in range(1, s + 1)}
    minend = (F(10 ** 9), None)
    maxinc = {i: F(0) for i in range(1, s + 1)}
    ident_fail = 0
    nZ = 0
    for xi in XIS:
        lo, hi = ceil(N / 2 - xi), ceil(199 * N / 200 - xi)
        W = hi - lo
        hist = {i: [0] * (1 << b) for i in range(1, s + 1)}
        for j in range(lo, hi):
            t = (j + xi) / N
            assert F(1, 2) <= t < F(199, 200)
            t2, t3 = t * t, t * t * t
            digs = []
            for i in range(1, s + 1):
                digs += [letter(b, i - 1, t2), letter(b, i - 1, t3)]
                if len(set(digs)) == 2 * i:
                    m = 0
                    for dgt in digs:
                        m |= 1 << dgt
                    hist[i][m] += 1
        cnt = {i: zeta(hist[i], b) for i in hist}
        for Z in range(1 << b):
            n = bin(Z).count("1")
            if n < 7 * s:
                continue
            nZ += 1
            a = {0: F(1)}
            for i in range(1, s + 1):
                a[i] = F(cnt[i][Z], W)
            for T in range(1, s + 1):
                v = a[T] / mass(b, n, T)
                if v < minstart[T][0]:
                    minstart[T] = (v, (n, xi, [d for d in range(b) if not Z >> d & 1]))
            for i in range(1, s + 1):
                maxinc[i] = max(maxinc[i], abs(a[i] - factor(b, n, i - 1) * a[i - 1]))
            # telescoping identity (exact): a_s/p_s - a_0/p_0 = sum (a_i - factor(i-1) a_(i-1))/p_i
            lhs = a[s] / mass(b, n, s) - a[0] / mass(b, n, 0)
            rhs = sum((a[i] - factor(b, n, i - 1) * a[i - 1]) / mass(b, n, i) for i in range(1, s + 1))
            if lhs != rhs:
                ident_fail += 1
            v = F(cnt[s][Z], 1)
            if a[s] / mass(b, n, s) < minend[0]:
                minend = (a[s] / mass(b, n, s), (n, xi, cnt[s][Z], W))
    print("b=%d s=%d N=%s xi in %s: (alphabet, xi) pairs %d" % (b, s, N, [str(x) for x in XIS], nZ))
    for T in minstart:
        v, w = minstart[T]
        print("  min share_T/p_T at T=%d: %.6f  (n, xi, removed digits) = %s" % (T, float(v), w))
    print("  min share_s/p_s: %.6f at (n, xi, #good, #wide) = %s" % (float(minend[0]), minend[1]))
    for i in maxinc:
        print("  max |a_i - factor(i-1) a_(i-1)| at i=%d: %.6f (4^i = %d)" % (i, float(maxinc[i]), 4 ** i))
    print("  telescoping identity failures:", ident_fail)
    sys.stdout.flush()
