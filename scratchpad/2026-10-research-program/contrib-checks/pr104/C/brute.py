# Referee C (pr104): J and K straight from the [C12] definitions with big integers, small bases only.
# Output "m x J K" for every digit 1..m-1 of each base given on the command line.
import sys

def ends(b, x):
    m = b - 1
    L = -(-b // 5)
    V = L - 1
    # low: n = x(b^V - 1)/m is congruent to -x/m mod b^V, so n^2, n^3 carry the low digits of x^2/m^2, -x^3/m^3
    n = x * (b**V - 1) // m
    mod = b**V
    s2 = n * n % mod; s3 = n**3 % mod
    seen = set(); J = 0
    for k in range(V):
        d2 = s2 % b; s2 //= b; d3 = s3 % b; s3 //= b
        if d2 in seen: break
        seen.add(d2)
        if d3 in seen: break
        seen.add(d3)
        J = k + 1
    # high: digits after the point of (x/m)^2 and (x/m)^3
    def hd(num, den, j):
        return (num * b**j // den) % b
    sq = [None] + [hd(x * x, m * m, j) for j in range(1, L + 2)]
    cu = [None] + [hd(x**3, m**3, j) for j in range(1, L + 2)]
    z2 = 0
    while z2 + 1 < len(sq) and sq[z2 + 1] == 0: z2 += 1
    z3 = 0
    while z3 + 1 < len(cu) and cu[z3 + 1] == 0: z3 += 1
    K = 0; seen = set(); ok = True
    for u in range(1, L):
        js, jc = u - 3, u - 4
        if js >= z2 + 1:
            if sq[js] in seen: ok = False
            else: seen.add(sq[js])
        if ok and jc >= z3 + 1:
            if cu[jc] in seen: ok = False
            else: seen.add(cu[jc])
        if not ok: break
        K = u
    return J, max(K, 7)

for a in sys.argv[1:]:
    b = int(a)
    for x in range(1, b - 1):
        J, K = ends(b, x)
        print(b - 1, x, J, K)
