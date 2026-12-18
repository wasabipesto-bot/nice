# referee B: J, K from the (validated) digit formulas in exact Python integers, for x in [x0, x1); checks the
# 128-bit arithmetic of ends.c at large m.  usage: python3 -I ref2.py m x0 x1
import sys
m, x0, x1 = map(int, sys.argv[1:]); b = m + 1; L = -(-b // 5)
for x in range(x0, x1):
    X = x ** 3; q2, s = divmod(x * x, m)
    cube = lambda k: b * ((X * (k * (k - 1) // 2) * m * m + X * k * m + X) % m ** 3) // m ** 3
    def sql(k):
        if k == 0: return x * x % b
        N = ((k + 1) * s - q2 - 1) % m; y = N + (N >= s)
        if k == 1 and x * x % b == 0: y = (y + 1) % b
        return y
    sqh = lambda j: (lambda N: N + (N + s >= m))((q2 + (j - 1) * s) % m)
    seen = set(); J = 0
    for k in range(L):
        a, c = sql(k), cube(-k - 1)
        if a == c or a in seen or c in seen: break
        seen |= {a, c}; J = k + 1
        if J >= L - 1: break
    z2 = 0
    while sqh(z2 + 1) == 0: z2 += 1
    z3 = 0
    while cube(z3) == 0: z3 += 1
    seen = set(); K = 0
    for u in range(1, L):
        bad = False
        if u >= 4 and u - 3 >= z2 + 1:
            y = sqh(u - 3); bad = y in seen; seen.add(y)
        if not bad and u >= 5 and u - 4 >= z3 + 1:
            y = cube(u - 5); bad = y in seen; seen.add(y)
        if bad: break
        K = u
    print(x, min(J, L - 1), max(K, 7))
