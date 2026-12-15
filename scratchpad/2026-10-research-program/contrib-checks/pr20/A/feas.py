# Exact comparison of pinned KFeasible b k with criterion (11), b=2..30, k=1..KMAX.
import sys

def iroot(x, e):
    # floor of x^(1/e)
    if x < 2:
        return x
    lo, hi = 0, 1 << ((x.bit_length() + e - 1) // e + 1)
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if mid ** e <= x:
            lo = mid
        else:
            hi = mid - 1
    return lo

def ceilroot(x, e):
    r = iroot(x, e)
    return r if r ** e == x else r + 1

def ln(b, x):
    n = 0
    while x:
        x //= b; n += 1
    return n

def nrange(b, T):
    """[lo, hi) of n >= 1 with len(n^2)+len(n^3) == T, via monotonicity and exact thresholds."""
    # f(n) >= T  iff  n >= g(T); compute g by candidates: thresholds are b^(l-1), ceilroot(b^(2l-1),2), ceilroot(b^(3l-2),3), ceilroot(b^(3l-1),3)
    def g(T):
        # smallest n>=1 with f(n) >= T
        l = 1
        while 5 * l < T:
            l += 1
        cands = sorted({b ** (l - 1), ceilroot(b ** (3 * l - 2), 3), ceilroot(b ** (2 * l - 1), 2),
                        ceilroot(b ** (3 * l - 1), 3), b ** l, max(1, b ** (l - 2)) })
        for c in cands:
            if c >= 1 and ln(b, c * c) + ln(b, c ** 3) >= T:
                # verify minimality: c-1 below
                assert c == 1 or ln(b, (c - 1) ** 2) + ln(b, (c - 1) ** 3) < T, (b, T, c)
                return c
        raise RuntimeError
    return g(T), g(T + 1)

EXACT_LIMIT = int(sys.argv[2])
def kfeasible(b, k):
    p = b - 1
    T = k * b
    if T > EXACT_LIMIT:
        # l >= EXACT_LIMIT/5: every length class interval has >= b^(l-1)(b^(1/6)-1) > p integers, all residues occur
        if T % 5 == 1: return False
        target = (k * (b * (b - 1) // 2)) % p if p > 1 else 0
        return p == 1 or any((r*r + r**3) % p == target for r in range(p))
    lo, hi = nrange(b, T)
    if hi <= lo:
        return False
    target = (k * (b * (b - 1) // 2)) % p if p > 1 else 0
    if p == 1:
        return True
    res = set()
    n = lo
    while n < hi and len(res) < p:
        res.add(n % p); n += 1
    return any((r * r + r ** 3) % p == target for r in res)

def crit(b, k):
    return (k * b) % 5 != 1 and (b % 4 != 3 or k % 2 == 0)

KMAX = int(sys.argv[1])
mism = []
for b in range(2, 31):
    last = None
    for k in range(1, KMAX + 1):
        f, c = kfeasible(b, k), crit(b, k)
        if f != c:
            mism.append((b, k, f, c)); last = k
    print(b, "last mismatch k =", last, flush=True)
print("mismatches:", mism)
