"""Referee C, PR 20: which k are KFeasible at b = 2, 3 (pinned definition read literally), via exact thresholds."""
from math import isqrt
def icbrt(x):
    if x <= 0: return 0
    r = 1 << ((x.bit_length() + 2) // 3)
    while True:
        y = (2*r + x // (r*r)) // 3
        if y >= r: break
        r = y
    while r**3 > x: r -= 1
    while (r+1)**3 <= x: r += 1
    return r
def ell(x, b):
    n = 0
    while x: x //= b; n += 1
    return n
for b in (2, 3):
    sums = set()
    for l in range(1, 40):
        lo, hi = b**(l-1), b**l - 1
        # candidate n: interval ends and the threshold points where ell(n^2) or ell(n^3) changes
        cands = {lo, hi}
        for e in range(2*l - 2, 2*l + 1):
            t = isqrt(b**e - 1) + 1 if b**e > 0 else 0   # least n with n^2 >= b^e
            cands |= {t - 1, t}
        for e in range(3*l - 3, 3*l + 1):
            t = icbrt(b**e - 1) + 1
            cands |= {t - 1, t}
        for n in cands:
            if lo <= n <= hi:
                sums.add(ell(n*n, b) + ell(n**3, b))
    feas = []
    for k in range(1, 60):
        cong = True if b == 2 else ((3*k) % 2 == 0)   # n^2+n^3 = n^2(n+1) is even
        if (k*b) in sums and cong:
            feas.append(k)
    print(f"b={b}: KFeasible k in [1,59]:", feas)
