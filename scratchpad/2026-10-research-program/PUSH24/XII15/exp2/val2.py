#!/usr/bin/env python3
"""XII-15 exp2: independent big-integer J, K (definitions of [C12], XII2 PROOF.md section 0) for every digit of
small bases; prints the E lines (end >= ceil(3m/40)) and P lines (K(a) + J(c) >= L) in bridge2's format, so that the
two outputs can be compared.  Usage: val2.py LO HI  (bases LO <= b < HI, every b, including b == 1 mod 5)."""
import sys


def low_digits(N, b, n):
    out = []
    for _ in range(n):
        out.append(N % b)
        N //= b
    return out


def ends(b, x):
    m = b - 1
    L = -(-b // 5)
    n = L + 2
    bn = b ** n
    # b-adic 1/m^2 = sum (j+1) b^j ; -1/m^3 = sum C(j+2,2) b^j   (mod b^n)
    inv2 = sum((j + 1) * b ** j for j in range(n)) % bn
    ninv3 = sum((j + 1) * (j + 2) // 2 * b ** j for j in range(n)) % bn
    ls = low_digits(x * x * inv2 % bn, b, n)
    lc = low_digits(x ** 3 * ninv3 % bn, b, n)
    # J
    J = 0
    seen = set()
    for v in range(1, L):
        s, c = ls[v - 1], lc[v - 1]
        if s == c or s in seen or c in seen:
            break
        seen.add(s); seen.add(c)
        J = v
    # high digits after the point, 1-indexed, by long division
    if x == m:
        return J, min(L - 1, 2)
    hs, hc = [None], [None]
    r2, r3 = x * x, x ** 3
    m2, m3 = m * m, m ** 3
    for j in range(1, L + 2):
        r2 *= b; hs.append(r2 // m2); r2 %= m2
        r3 *= b; hc.append(r3 // m3); r3 %= m3
    z2 = 0
    while hs[z2 + 1] == 0: z2 += 1
    z3 = 0
    while hc[z3 + 1] == 0: z3 += 1
    if L - 1 < 8:
        return J, L - 1

    def ok(u):
        vals = [hs[j] for j in range(z2 + 1, u - 2)] + [hc[j] for j in range(z3 + 1, u - 3)]
        return len(vals) == len(set(vals))
    if not ok(8):
        return J, 7
    K = 8
    for u in range(9, L):
        if ok(u):
            K = u
        else:
            break
    return J, K


def main():
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    for b in range(lo, hi):
        m = b - 1
        L = -(-b // 5)
        E0 = -(-3 * m // 40)
        JK = [None] + [ends(b, x) for x in range(1, b)]
        for x in range(1, b):
            J, K = JK[x]
            if J >= E0: print(f"E {b} {x} J {J}")
            if K >= E0: print(f"E {b} {x} K {K}")
        for a in range(1, b):
            for c in range(1, b):
                if a != c and JK[a][1] + JK[c][0] >= L:
                    print(f"P {b} {a} {c} {JK[a][1]} {JK[c][0]}")


main()
