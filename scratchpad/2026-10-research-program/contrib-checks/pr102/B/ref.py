# Referee B, PR 102: reference ends from the definitions by plain big-integer arithmetic (small m only).
# usage: python3 ref.py mlo mhi  -> lines "m x J K L"
import sys
def ends(m, x):
    b = m + 1; L = -(-b // 5); cap = L - 1
    # low: b-adic digits of x^2/m^2 and -x^3/m^3 modulo b^cap
    Bc = b ** (cap + 1)
    ys = (x * x * pow(m * m, -1, Bc)) % Bc
    yc = (-x ** 3 * pow(m ** 3, -1, Bc)) % Bc
    seen = set(); J = 0
    for v in range(1, cap + 1):
        ds = (ys // b ** (v - 1)) % b; dc = (yc // b ** (v - 1)) % b
        if ds in seen or dc in seen or ds == dc: break
        seen.add(ds); seen.add(dc); J = v
    # high: digit j of (x/m)^2 = floor(b^j x^2 / m^2) mod b
    def hd(num, den, j): return (b ** j * num // den) % b
    sq = [None] + [hd(x * x, m * m, j) for j in range(1, cap + 12)]
    cu = [None] + [hd(x ** 3, m ** 3, j) for j in range(1, cap + 12)]
    z2 = 0
    while sq[z2 + 1] == 0: z2 += 1
    z3 = 0
    while cu[z3 + 1] == 0: z3 += 1
    K = 0
    for u in range(1, cap + 1):
        digs = [sq[j] for j in range(z2 + 1, u - 2)] + [cu[j] for j in range(z3 + 1, u - 3)]
        if len(set(digs)) == len(digs): K = u
        else: break
    K = min(max(K, 7), cap)
    return J, K, L
lo, hi = int(sys.argv[1]), int(sys.argv[2])
for m in range(lo, hi + 1):
    for x in range(1, m):
        J, K, L = ends(m, x)
        print(m, x, J, K, L)
