# Independent check of Theorem F (c) against the Lean definition of KFeasible.
# KFeasible b k := exists n, len(n^2) + len(n^3) = k*b  and  n^2+n^3 == k*(b*(b-1)//2) (mod b-1)
# (len b 0 = 0; Nat.ModEq mod 1 is always true).  Exact: the n with a given total length form an
# interval [a, c) (the total length is nondecreasing in n); located from the thresholds
# ceil(b^(m/2)), ceil(b^(m/3)) and verified by direct digit lengths.  Residues need at most b-1 n.
import sys, math

def ilen(x, b):
    if x == 0:
        return 0
    m = max(1, int(x.bit_length() * math.log(2) / math.log(b)) - 2)
    p = b ** m
    while p <= x:
        p *= b; m += 1
    while m > 0 and p // b > x:
        p //= b; m -= 1
    return m

def icbrt(x):
    if x < 2:
        return x
    y = 1 << ((x.bit_length() + 2) // 3)
    while True:
        z = (2 * y + x // (y * y)) // 3
        if z >= y:
            break
        y = z
    while y ** 3 > x: y -= 1
    while (y + 1) ** 3 <= x: y += 1
    return y

def ceil_root(x, e):
    r = math.isqrt(x) if e == 2 else icbrt(x)
    return r if r ** e == x else r + 1

import bisect
_P = {}
def powers(b, mmax):
    P = _P.get(b)
    if P is None or len(P) <= mmax:
        P = [1]
        for _ in range(mmax + 1):
            P.append(P[-1] * b)
        _P.clear(); _P[b] = P
    return P

def total(n, b, P):
    # len(x) = number of m >= 0 with b^m <= x  (x >= 1)
    return bisect.bisect_right(P, n * n) + bisect.bisect_right(P, n ** 3)

def interval(b, w):
    """[a, c): all n >= 1 with total(n) == w (possibly empty)"""
    L = -(-w // 5)
    P = powers(b, 3 * L + 6)
    cands = set()
    for m in range(max(0, 2 * L - 3), 2 * L + 2):
        cands.add(ceil_root(P[m], 2))
    for m in range(max(0, 3 * L - 4), 3 * L + 2):
        cands.add(ceil_root(P[m], 3))
    cands = sorted(c for c in cands if c >= 1)
    a = next(v for v in cands if total(v, b, P) >= w)
    c = next(v for v in cands if total(v, b, P) >= w + 1)
    assert a == 1 or total(a - 1, b, P) < w
    assert total(c - 1, b, P) <= w
    if total(a, b, P) != w:
        return a, a
    return a, c

def kfeasible(b, k):
    if k == 0:
        return True
    w = k * b
    a, c = interval(b, w)
    q = b - 1
    tgt = (k * (b * (b - 1) // 2)) % q if q > 0 else 0
    for n in range(a, min(c, a + q)):
        if q == 1 or (n * n + n ** 3 - tgt) % q == 0:
            return True
    return False, (c - a)

def closed(b, k):
    return (k * b) % 5 != 1 and not (b % 4 == 3 and k % 2 == 1)

if __name__ == "__main__":
    B = int(sys.argv[1]); K = int(sys.argv[2])
    bad = []
    nchk = 0
    B0 = int(sys.argv[3]) if len(sys.argv) > 3 else 2
    for b in range(B0, B + 1):
        for k in range(1, K + 1):
            r = kfeasible(b, k)
            feas = (r is True)
            nchk += 1
            if feas != closed(b, k):
                bad.append((b, k, k * b, feas, None if feas else r[1]))
    print("pairs checked", nchk, "b<=%d k<=%d" % (B, K))
    print("disagreements (b, k, kb, KFeasible, class size if infeasible):", len(bad))
    for x in bad[:80]:
        print("  ", x)
    print("max kb among disagreements:", max((x[2] for x in bad), default=None))
    print("max b among disagreements:", max((x[0] for x in bad), default=None))
