# Referee A, PR 258: is the narrow coefficient 4 (not 1) ever needed on a case where Windows holds?
# For (p, R, n) with b^n <= LIMIT, gcd(p, R) = 1, R >= 2 and Windows for some l, t <= n:
# max over narrow classes, positions, letters of (count of repeat-free words with that letter) * p / |W|.
from fractions import Fraction as F
from math import gcd
from collections import Counter

LIMIT = 200_000


def windows(p, R, n, l, t):
    b, B = p * R, R ** (n + 1)
    sub = lambda a, c: max(a - c, 0)
    return (2 * B <= b ** n and B * p ** sub(n, l) <= b ** n and
            B <= b ** sub(n, t) and B * p ** sub(n, t) <= b ** sub(n, l))


rows = 0
best = None
for n in range(1, 7):
    for R in range(2, 12):
        for p in range(2, 61):
            b = p * R
            if b ** n > LIMIT:
                break
            if gcd(p, R) != 1:
                continue
            if not any(windows(p, R, n, l, t) for l in range(n + 1) for t in range(n + 1)):
                continue
            m = R ** (n + 1)
            size, cnt, cntall = Counter(), Counter(), Counter()
            for x in range(b ** n):
                dg = [x // b ** q % b for q in range(n)]
                c = x % m
                size[c] += 1
                for q, y in enumerate(dg):
                    cntall[(c, q, y)] += 1
                if len(set(dg)) == n:
                    for q, y in enumerate(dg):
                        cnt[(c, q, y)] += 1
            mx = max(F(v * p, size[c]) for (c, q, y), v in cnt.items())
            mxall = max(F(v * p, size[c]) for (c, q, y), v in cntall.items())
            rows += 1
            print(f"p={p} R={R} n={n}: max narrow mass*p repeat-free {float(mx):.4f}  with repeats {float(mxall):.4f}")
            if best is None or mx > best[0]:
                best = (mx, p, R, n, mxall)
print("cases", rows, "largest repeat-free", best[0], float(best[0]), "at p,R,n =", best[1:4], "with repeats", float(best[4]))
