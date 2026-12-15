# Referee B, PR 20: KFeasible b k (pinned definition) versus the criterion
#   kb != 1 (mod 5), and k even if b = 3 (mod 4)
# exact integers; len(x) = number of base-b digits (0 for x = 0).
import sys
from math import isqrt

def ifloor_root(x, e):
    if x < 2:
        return x
    if e == 2:
        return isqrt(x)
    y = 1 << ((x.bit_length() + e - 1) // e)  # y >= root
    while True:
        z = ((e - 1) * y + x // y ** (e - 1)) // e
        if z >= y:
            break
        y = z
    while y ** e > x:
        y -= 1
    while (y + 1) ** e <= x:
        y += 1
    return y

def iroot_ceil(x, e):
    # least n >= 0 with n**e >= x
    if x <= 0:
        return 0
    r = ifloor_root(x, e)
    return r if r ** e == x else r + 1

def feasible(b, k):
    S = k * b
    p = b - 1
    T = (k * (b * (b - 1) // 2)) % p if p > 1 else 0
    for l2 in range(1, S):
        l3 = S - l2
        if abs(3 * l2 - 2 * l3) > 8:
            continue
        lo = max(iroot_ceil(b ** (l2 - 1), 2), iroot_ceil(b ** (l3 - 1), 3))
        hi = min(iroot_ceil(b ** l2, 2), iroot_ceil(b ** l3, 3)) - 1
        if lo > hi:
            continue
        if p <= 1:
            return True
        if hi - lo + 1 >= p:
            # all residues of n mod p occur
            for r in range(p):
                if (r * r + r ** 3 - T) % p == 0:
                    return True
        else:
            for n in range(lo, hi + 1):
                if (n * n + n ** 3 - T) % p == 0:
                    return True
    return False

def crit(b, k):
    if (k * b) % 5 == 1:
        return False
    if b % 4 == 3 and k % 2 == 1:
        return False
    return True

def main():
    B = int(sys.argv[1]); KMAX = int(sys.argv[2])
    tot = 0
    for b in range(2, B + 1):
        diffs = []
        for k in range(1, KMAX + 1):
            f = feasible(b, k); c = crit(b, k)
            tot += 1
            if f != c:
                diffs.append((k, f, c))
        print(b, "pairs", KMAX, "disagreements", len(diffs), diffs[:12])
    print("total pairs", tot)

main()
