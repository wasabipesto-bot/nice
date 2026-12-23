#!/usr/bin/env python3
"""The digit-sum part of P6 by computation, for bases where Theorem D's construction does not fit.

For each admissible b in [B_MIN, B_MAX] and each root class r mod m = b-1, find members n_0, n_1, ..., n_t of the
class with gcd_i (S(n_i) - S(n_0))/m = 1, where S(n) = s_b(n^2) + s_b(n^3) (base-b digit sums). Then the difference
lattice of the class contains a vector v with sum_d d v_d = m (Lemma 5 of P6-CONGRUENCE.md).
Output: 'MPART b r n_0 n_1 ... n_t' ; 'MFAIL b r ...'.  A second, independent digit-sum routine re-checks every line
(mode 'check').
Usage: mpart.py run B_MIN B_MAX OUT  |  mpart.py check FILE
"""
import math
import random
import sys


def iroot_ceil(x, e):
    """smallest integer y >= 0 with y^e >= x."""
    if x <= 0:
        return 0
    y = int(round(x ** (1.0 / e))) if x.bit_length() < 1000 else 1 << ((x.bit_length() + e - 1) // e)
    # Newton downward from an upper bound
    y = max(y, 1)
    while y ** e < x:
        y *= 2
    while True:
        z = ((e - 1) * y + x // y ** (e - 1)) // e
        if z >= y:
            break
        y = z
    while y ** e >= x and y > 0:
        y -= 1
    return y + 1


def interval(b):
    r = b % 5
    if r == 1:
        return None
    if r == 2:
        K = (b - 2) // 5
        return b ** K, iroot_ceil(b ** (3 * K + 1), 3) - 1
    if r == 3:
        K = (b - 3) // 5
        return iroot_ceil(b ** (3 * K + 1), 3), iroot_ceil(b ** (2 * K + 1), 2) - 1
    if r == 4:
        K = (b - 4) // 5
        return iroot_ceil(b ** (2 * K + 1), 2), iroot_ceil(b ** (3 * K + 2), 3) - 1
    K = (b - 5) // 5
    return iroot_ceil(b ** (3 * K + 2), 3), b ** (K + 1) - 1


class DigitSum:
    def __init__(self, b):
        self.b = b
        self.pows = [b]  # b^(2^i)

    def s(self, x):
        while self.pows[-1] <= x:
            self.pows.append(self.pows[-1] ** 2)
        return self._s(x, len(self.pows) - 1)

    def _s(self, x, i):
        if x < self.b:
            return x
        while i > 0 and self.pows[i] > x:
            i -= 1
        hi, lo = divmod(x, self.pows[i])
        return self._s(hi, i) + self._s(lo, i)

    def ndig(self, x):
        c = 0
        while x:
            x //= self.b
            c += 1
        return c


def run(bmin, bmax, out):
    with open(out, "w") as f:
        for b in range(bmin, bmax + 1):
            if b % 5 == 1 or b % 4 == 3:
                continue
            lo, hi = interval(b)
            m = b - 1
            c = (b * (b - 1) // 2) % m
            roots = [r for r in range(m) if (r * r * (r + 1) - c) % m == 0]
            if not roots:
                f.write(f"NOROOT {b}\n")
                continue
            DS = DigitSum(b)
            rng = random.Random(b)
            nf = 0
            for r in roots:
                first = lo + ((r - lo) % m)
                size = (hi - first) // m + 1
                ns = [first]
                S0 = DS.s(first * first) + DS.s(first ** 3)
                g = 0
                for _ in range(60):
                    n = first + m * rng.randrange(1, size)
                    S = DS.s(n * n) + DS.s(n ** 3)
                    d = (S - S0) // m
                    if math.gcd(g, d) != g:
                        g = math.gcd(g, d)
                        ns.append(n)
                    if g == 1:
                        break
                if g == 1:
                    f.write(f"MPART {b} {r} " + " ".join(map(str, ns)) + "\n")
                else:
                    nf += 1
                    f.write(f"MFAIL {b} {r} g={g}\n")
            f.write(f"DONE {b} roots={len(roots)} fails={nf}\n")
            f.flush()


def ds_plain(x, b):
    t = 0
    while x:
        x, d = divmod(x, b)
        t += d
    return t


def check(fn):
    tot = ok = 0
    for line in open(fn):
        p = line.split()
        if not p or p[0] != "MPART":
            continue
        b, r = int(p[1]), int(p[2])
        ns = [int(x) for x in p[3:]]
        m = b - 1
        c = b * (b - 1) // 2
        good = True
        S = []
        for n in ns:
            # membership in I_b by digit lengths (plain repeated division)
            l2 = l3 = 0
            x = n * n
            while x:
                x //= b
                l2 += 1
            x = n ** 3
            while x:
                x //= b
                l3 += 1
            good &= (l2 + l3 == b) and (n * n * (n + 1) - c) % m == 0 and (n - r) % m == 0
            S.append(ds_plain(n * n, b) + ds_plain(n ** 3, b))
        g = 0
        for s in S[1:]:
            assert (s - S[0]) % m == 0
            g = math.gcd(g, (s - S[0]) // m)
        good &= g == 1
        tot += 1
        ok += good
        if not good:
            print("BAD", b, r)
    print(f"SUMMARY mpart lines={tot} ok={ok}")


if __name__ == "__main__":
    if sys.argv[1] == "run":
        run(int(sys.argv[2]), int(sys.argv[3]), sys.argv[4])
    else:
        check(sys.argv[2])
