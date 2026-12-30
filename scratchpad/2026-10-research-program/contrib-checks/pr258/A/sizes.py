# Referee A, PR 258: exact size arithmetic (integers only).
from math import prod

# budget 40(n+1) <= 3p
for n in (800, 1129):
    q = 40 * (n + 1)
    pmin = -(-q // 3)
    print(f"n={n}: 40(n+1)={q}, smallest p with 40(n+1)<=3p: {pmin}")

# coarse constant C = (2 + 4*9^(n+1)) * a at n = 800
n = 800
C1 = 2 + 4 * 9 ** (n + 1)
for a in (1, 3, 800):
    print(f"C at n=800, a={a}: {len(str(C1 * a))} digits")

# 3(floor(p/2) + 2(n+1)) <= 2p from 40(n+1) <= 3p: exhaustive check on small ranges
bad = [(p, m) for m in range(0, 60) for p in range(1, 3000) if 40 * (m + 1) <= 3 * p and not 3 * (p // 2 + 2 * (m + 1)) <= 2 * p]
print("budget -> coarse condition, counterexamples on n<60, p<3000:", bad[:5])
# 2(j+n+1) <= pR from 8j <= pR and 40(n+1) <= 3p
bad2 = [(p, R, j, m) for p in range(1, 120) for R in range(1, 6) for m in range(0, 10) for j in range(0, 200)
        if 8 * j <= p * R and 40 * (m + 1) <= 3 * p and not 2 * (j + m + 1) <= p * R]
print("8j<=b and budget -> 2(i+1)<=b, counterexamples:", bad2[:5])


# fine branch reachable at all? R = 1, j = 0: the ordinary word test on all b^n words has value
# prod_{k=1..n} (1 - k/p) (digits nonzero and distinct) against centre 1; it is within 1/10 iff
# 10 * prod(p - k) >= 9 * p^n.
def ok(p, n):
    return 10 * prod(p - k for k in range(1, n + 1)) >= 9 * p ** n


for n in (800, 1129):
    lo, hi = n + 1, 10 ** 9
    while lo < hi:
        mid = (lo + hi) // 2
        if ok(mid, n):
            hi = mid
        else:
            lo = mid + 1
    print(f"n={n}, R=1, j=0: the all-words word test has |delta| <= 1/10 iff p >= {lo} (n(n+1)/(2*0.10536) = {n*(n+1)/(2*0.105361):.0f})")
