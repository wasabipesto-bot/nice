#!/usr/bin/env python3
"""Certificates for bases below the threshold of the proof (cost sample only).

For a base b and a root class r: members of the class built from the cube-template families (as in construct.py,
but with parameters g = 4, H = 4*14 that fit whenever K >= 57; the slot lemma is NOT assumed), plus NR random members
of the class.  The actual histograms are computed by exact arithmetic; the exact index of the span of all
differences h(n_i) - h(n_0) in Z^(b-1) is computed by a sparse Hermite form (high labels first).  Index b - 1 and
rank b - 1 prove P6(b, C) by Lemma 3 of W2/P6-CONGRUENCE.md, independently of any slot lemma.
Usage: gap.py NR b [b ...]   (all root classes of each b)"""
import random
import sys
import time
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import construct as C  # noqa: E402


def ndig(x, b):
    return len(C.digits(x, b)) if x else 0


def iroot_floor(N, k):
    """largest x with x^k <= N"""
    if N < 2:
        return N
    x = 1 << ((N.bit_length() + k - 1) // k)
    while True:
        y = ((k - 1) * x + N // x ** (k - 1)) // k
        if y >= x:
            break
        x = y
    while x ** k > N:
        x -= 1
    while (x + 1) ** k <= N:
        x += 1
    return x


def iroot_ceil(N, k):
    x = iroot_floor(N, k)
    return x if x ** k == N else x + 1


def interval(b):
    """I_b = [lo, hi) in closed form: {log_b n} in [theta0, theta1), see W2/P6-CONGRUENCE.md section 4"""
    j = {2: 0, 3: 1, 4: 2, 0: 3}[b % 5]
    K = (b - 2 - j) // 5
    bound = {0: (lambda: b ** K), 1: (lambda: iroot_ceil(b ** (3 * K + 1), 3)),
             2: (lambda: iroot_ceil(b ** (2 * K + 1), 2)), 3: (lambda: iroot_ceil(b ** (3 * K + 2), 3)),
             4: (lambda: b ** (K + 1))}
    return bound[j](), bound[j + 1]()


def interval_bisect(b):
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    lo, hi = 1, 1
    while f(hi) < b:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if f(mid) >= b:
            hi = mid
        else:
            lo = mid + 1
    start = lo
    lo, hi = start, 2 * start
    while f(hi) <= b:
        hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if f(mid) > b:
            hi = mid
        else:
            lo = mid + 1
    return start, lo  # I_b = [start, lo)


def main():
    NR = int(sys.argv[1])
    rng = random.Random(7)
    for b in map(int, sys.argv[2:]):
        t0 = time.time()
        m, K, A, roots = C.base_data(b)
        lo, hi = interval(b)
        g, H = 4, 56
        assert A * b ** K >= lo and (A + 1) * b ** K <= hi
        for r in roots:
            t1 = time.time()
            vecs = []
            ok_member = True
            for t in range(4, m + 1):
                fam = C.families(t)
                if fam is None:
                    continue
                R, Rp, _ = fam
                u = (r - A - sum(R.values())) % m
                n1 = C.member(b, A, K, R, g, [(u, H)])
                n2 = C.member(b, A, K, Rp, g, [(u, H)])
                if not (lo <= n1 < hi and lo <= n2 < hi):
                    ok_member = False
                    break
                vecs.append(C.vsub(C.hist(n1, b), C.hist(n2, b)))
            if not ok_member:
                print(f"b={b} r={r} family members leave I_b (K={K} too small)", flush=True)
                continue
            n0 = None
            hs = []
            for _ in range(NR):
                n = rng.randrange(lo, hi)
                n -= (n - r) % m
                if n < lo:
                    n += m
                if n >= hi:
                    continue
                hs.append(C.hist(n, b))
            vecs += [C.vsub(h, hs[0]) for h in hs[1:]]
            t2 = time.time()
            rk, ix = C.index_of_span(vecs, m)
            t3 = time.time()
            print(f"b={b} r={r} vectors={len(vecs)} rank={rk} index={ix} target={m} "
                  f"{'CERT' if rk == m and ix == m else 'NO'} hist_s={t2 - t1:.1f} hnf_s={t3 - t2:.1f}", flush=True)
        print(f"b={b} total_s={time.time() - t0:.1f}", flush=True)


if __name__ == "__main__":
    main()
