# Reference J, K from the definitions with plain rational arithmetic (small m only). Referee B, PR 90.
# Usage: python3 -I ref.py MMAX  -> prints "m x J K" for all 3 <= b <= MMAX+1, all digits x.
import sys
def badic(p, q, b, n):  # first n b-adic digits of p/q, gcd(q,b)=1
    inv = pow(q, -1, b); out = []
    for _ in range(n):
        d = (p * inv) % b; out.append(d); p = (p - d * q) // b
    return out
def high(p, q, b, n):  # first n digits after the point of p/q in base b, 0<=p<q
    out = []
    for _ in range(n):
        p *= b; out.append(p // q); p %= q
    return out
def ends(m, x):
    b = m + 1; L = -(-b // 5)
    ls = badic(x * x, m * m, b, L); lc = badic(-x ** 3, m ** 3, b, L)
    J = 0
    for v in range(1, L):
        vals = ls[:v] + lc[:v]
        if len(set(vals)) == 2 * v: J = v
        else: break
    hs = high(x * x, m * m, b, L + 2); hc = high(x ** 3, m ** 3, b, L + 2)
    z2 = 0
    while hs[z2] == 0: z2 += 1
    z3 = 0
    while hc[z3] == 0: z3 += 1
    K = 0
    for u in range(0, L):
        vals = [hs[j - 1] for j in range(z2 + 1, u - 2)] + [hc[j - 1] for j in range(z3 + 1, u - 3)]
        if len(set(vals)) == len(vals): K = u
        else: break
    return J, max(K, 7)
MMAX = int(sys.argv[1])
for m in range(2, MMAX + 1):
    for x in range(1, m):
        J, K = ends(m, x); print(m, x, J, K)
