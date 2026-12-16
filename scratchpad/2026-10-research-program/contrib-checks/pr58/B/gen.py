# Referee B, PR 58: my own generator of the necessary list of §4 (from the congruences as I derived them), and a
# membership test for single digits (used for the completeness test on real bases).
# Rows: x = y (y odd, 3 !| y): |N y^3|_m <= 83, N in {1,2,4,5}   (d = 1, K = 3, j = 1..5, N = j/gcd(j,3))
#       x = 2y (y odd, 3 !| y): |N y^3|_m <= 83, N = j/gcd(j,3), j = 1..47 (d = 8, K = 24)
#       x = 3y (y odd):         |9 N y^3|_m <= 31, N = 1..5       (d = 3, K = 3, K/d = 1)
#       extra (6), only when asked: x = 3y, |18 y^3|_m < 444000
import sys
from math import gcd

def Ns(row):
    if row == 1: return sorted({j // gcd(j, 3) for j in range(1, 6)})
    if row == 2: return sorted({j // gcd(j, 3) for j in range(1, 48)})
    return list(range(1, 6))

def cmod(v, m):
    r = v % m
    return r - m if r > m // 2 else r

def member(x, m, six=False):
    """return list of reasons (row, c, t) for which x is in the list"""
    out = []
    if x % 2 == 1 and x % 3:
        y, row = x, 1
    elif x % 4 == 2 and (x // 2) % 3:
        y, row = x // 2, 2
    elif x % 2 == 1 and x % 3 == 0:
        y, row = x // 3, 3
    else:
        return out
    Z = y ** 3 * (9 if row == 3 else 1)
    bound = 31 if row == 3 else 83
    for N in Ns(row):
        t = cmod(N * Z, m)
        if abs(t) <= bound: out.append((row, N, t))
    if six and row == 3:
        t = cmod(2 * Z, m)
        if abs(t) < 444000: out.append((3, '6', t))
    return out

def cuberoot_odd(a, P):
    # unique odd cube root of odd a modulo P = 2^e: exponent = inverse of 3 modulo the exponent of the unit group
    e = P.bit_length() - 1
    if e <= 1: return 1 % P
    if e == 2: return a % 4  # odd cubes mod 4 fix residues
    ex = pow(3, -1, P // 4) if P >= 8 else 1
    r = pow(a, ex, P)
    # fix: unit group mod 2^e is {+-1} x cyclic of order 2^(e-2); cubing is a bijection; check and adjust
    for cand in (r, (-r) % P, (r * pow(-1, 1)) % P):
        if pow(cand, 3, P) == a % P: return cand
    for cand in range(1, P, 2):  # tiny P only
        if pow(cand, 3, P) == a % P: return cand
    raise ValueError

def generate(i, six=False):
    m = 3 << i
    S = {}
    def add(x, why):
        S.setdefault(x, []).append(why)
    for row in (1, 2, 3):
        h = row
        bound = 31 if row == 3 else 83
        cs = [(N, (9 * N if row == 3 else N)) for N in Ns(row)]
        if six and row == 3: cs.append(('6', 18))
        for N, c in cs:
            bd = 444000 if N == '6' else bound + 1
            tr = range(-bd + 1, bd) if N == '6' else range(-bound, bound + 1)
            f = c & -c  # 2-part of c
            P = (1 << i) // f
            co = c // f
            for t in tr:
                # c y^3 = t + m*H  ->  mod 2^i: y^3 = (t/f) * co^-1  mod P (t/f must be odd), and mod 3: c y^3 = t mod 3
                if t % f or (t // f) % 2 == 0: continue
                rhs = (t // f) * pow(co, -1, P) % P
                r = cuberoot_odd(rhs, P)
                y = r
                while h * y < m:
                    if y % 2 == 1 and (c * y ** 3 - t) % m == 0 and (row == 3 or y % 3):
                        add(h * y, (row, N, t))
                    y += P
    return S

if __name__ == "__main__":
    i = int(sys.argv[1]); six = len(sys.argv) > 2 and sys.argv[2] == 'six'
    S = generate(i, six)
    m = 3 << i
    rows = {1: 0, 2: 0, 3: 0}
    for x in S: rows[S[x][0][0]] += 1
    print("i", i, "listed", len(S), "rows", rows, "m-2 in", (m - 2) in S)
    if len(sys.argv) > 3:
        with open(sys.argv[3], 'w') as f:
            for x in sorted(S): f.write("%d\n" % x)
