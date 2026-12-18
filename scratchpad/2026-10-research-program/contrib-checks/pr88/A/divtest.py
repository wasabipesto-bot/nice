# Referee A, PR 88: brute-force test of the §4 claim
#   m | s2 * H^2 * (4i+j)   (Q >= 2),   m | s2 * H * (4i+j)   (Q = 1)
# where x unit, Z = +-2, H = m/gcd(m, x-Z) <= 8, Q = m/gcd(m, x^3-Z^3),
# R = x^-2 mod m, s2 = m/gcd(m, Q^2 (i + jR) X).
# Also records the smallest valid multiplier B (so that m | s2*B*(4i+j) always).
import sys
from math import gcd
def main(mlo, mhi, box):
    viol = {}
    worst = {}
    n = 0
    for m in range(mlo, mhi):
        for Z in (2, -2):
            for H in range(1, 9):
                if m % H: continue
                step = m // H
                for jj in range(0, H + 1):
                    x = Z + jj * step
                    if not (1 <= x <= m - 1): continue
                    if gcd(x, m) != 1: continue
                    if m // gcd(m, x - Z) != H: continue
                    X = x ** 3
                    Q = m // gcd(m, X - Z ** 3)
                    assert H % Q == 0
                    R = pow(x * x, -1, m)
                    for i in range(-box, box + 1):
                        for j in range(-box, box + 1):
                            if (i, j) == (0, 0): continue
                            c = 4 * i + j
                            if c == 0: continue  # on the line (1,-4)
                            s2 = m // gcd(m, Q * Q * (i + j * R) * X)
                            n += 1
                            claim = H * H if Q >= 2 else H
                            if (s2 * claim * c) % m:
                                key = (Q, H)
                                viol[key] = viol.get(key, 0) + 1
                                if key not in worst:
                                    worst[key] = (m, x, Z, i, j, s2)
                            # ratio actually needed: m/(s2*|c|) vs claim
    print("tested", n)
    for k in sorted(viol):
        print("violations Q,H", k, viol[k], "first", worst[k])
    if not viol: print("no violations")
if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]))
