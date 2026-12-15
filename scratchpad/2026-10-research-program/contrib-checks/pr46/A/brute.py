# Independent brute force of the end bound from the definitions (b-adic via modular inverse, high via long division)
import sys
def lowdigits(p, q, b, n):
    B = b**n; a = (p * pow(q, -1, B)) % B
    out = []
    for _ in range(n): out.append(a % b); a //= b
    return out
def highdigits(p, q, b, n):  # digits 1..n after the point of p/q, 0 <= p < q
    out = []
    for _ in range(n): p *= b; out.append(p // q); p %= q
    return out
for e in map(int, sys.argv[1:]):
    m = 2**e; b = m + 1; E = -(-m // 10); bad = []
    for x in range(1, m):
        sq = lowdigits(x*x, m*m, b, E); cu = lowdigits(-x**3, m**3, b, E)
        lowlong = len(set(sq + cu)) == 2*E
        hs = highdigits(x*x, m*m, b, E+4); hc = highdigits(x**3, m**3, b, E+4)
        z2 = next(i for i, d in enumerate(hs) if d)  # number of leading zeros
        z3 = next(i for i, d in enumerate(hc) if d)
        S = hs[z2:E-3]; C = hc[z3:E-4]   # digits z2+1..E-3, z3+1..E-4 (1-based)
        highlong = len(set(S + C)) == len(S) + len(C)
        if lowlong: bad.append(('low', x))
        if highlong: bad.append(('high', x))
    print(e, len(bad), sorted(bad))
