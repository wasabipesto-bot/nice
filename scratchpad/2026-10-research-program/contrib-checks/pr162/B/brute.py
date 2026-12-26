# Referee B, PR 162: brute-force T_d(b) for validation of tcount.c (small b, d).
import sys
def digits(x, b, d):
    out = []
    for _ in range(d):
        out.append(x % b); x //= b
    return out
def T(b, d):
    n = 0
    for v in range(b ** d):
        L = digits(v * v, b, d) + digits(v ** 3, b, d)
        if len(set(L)) == 2 * d: n += 1
    return n
for b in range(3, 13):
    print("b=%d" % b, *[T(b, d) for d in range(1, min(b // 2, 4 if b <= 9 else 3) + 1)])
