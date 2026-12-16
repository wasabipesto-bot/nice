# reading B: Proposition 5' as pure arithmetic: every unit x with Q*X = m*A + Q*Z (gcd(Q,A)=1, Q<=3, Z=+-1) whose
# denominator r0 = r_Q((1,-1)) is in the allowed set lies in E(m) or {1, m-1}.
import sys
sys.path.insert(0, '.')
from math import gcd
from edigits import in_E
ALLOWED = {1: {1, 2, 3, 4}, 2: {1, 2}, 3: {1}}
bad = 0; hits = 0
for m in range(9, 6001):
    for x in range(1, m):
        if gcd(x, m) != 1: continue
        X = x ** 3; Xm = X % m
        if Xm not in (1, m - 1) and (2 * Xm) % m not in (2, m - 2) and (3 * Xm) % m not in (3, m - 3): continue
        R = pow(x * x % m, -1, m)
        for Q in (1, 2, 3):
            for Z in (1, -1):
                if (Q * X - Q * Z) % m: continue
                A = (Q * X - Q * Z) // m
                if gcd(Q, A) != 1: continue
                r0 = m // gcd(m, Q * Q * (1 - R) * X)
                if r0 not in ALLOWED[Q]: continue
                hits += 1
                if not (x in (1, m - 1) or in_E(m, x)):
                    bad += 1
                    if bad < 10: print('outside E:', m, x, Q, Z, r0)
print('hits', hits, 'outside E(m) and {1,m-1}:', bad)
