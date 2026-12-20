# Referee B, PR 134: brute force J, K straight from the F12S definitions (LowOK, HighOK, JGe/KGe as maxima)
# at small m = 2^e, to validate ends.c.  usage: cross.py e   -> prints "x J K" for 1 <= x < m
import sys
e = int(sys.argv[1]); m = 2 ** e; b = m + 1
L = (b + 4) // 5

def dig(b, n, i): return n // b ** i % b
def fracDig(b, p, q, j): return b ** j * p // q % b
def lead0(b, p, q): return 0 if q <= b * p else (1 if q <= b * b * p else 2)

def lowOK(x, v):
    M = b ** v
    y = x * x * pow(m * m, -1, M) % M if v > 0 else 0
    z = (-x ** 3) * pow(m ** 3, -1, M) % M if v > 0 else 0
    ds = [dig(b, y, i) for i in range(v)] + [dig(b, z, i) for i in range(v)]
    return len(set(ds)) == len(ds)

def highOK(x, u):
    p2, q2, p3, q3 = x * x, m * m, x ** 3, m ** 3
    z2, z3 = lead0(b, p2, q2), lead0(b, p3, q3)
    ds = [fracDig(b, p2, q2, j) for j in range(z2 + 1, u - 2)] + [fracDig(b, p3, q3, j) for j in range(z3 + 1, u - 3)]
    return len(set(ds)) == len(ds)

for x in range(1, m):
    J = max(v for v in range(0, L) if lowOK(x, v))
    K = max(u for u in range(0, L) if highOK(x, u))
    print(x, J, K)
