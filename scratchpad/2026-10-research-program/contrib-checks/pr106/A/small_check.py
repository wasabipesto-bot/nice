#!/usr/bin/env python3
"""Referee A, PR 106: small-base exact tests of section 2 (own code, standard library).
(1) the square-digit formulas (low, high) and the cube label Z(k) against b-adic digits computed directly;
(2) the implication: one equality y_p = Z(k) inside the windows => J < E (low) resp. K < E (high),
    with J, K computed from their definitions ([C12], XII2 s.0), for every E in a range.
"""
import sys
from math import gcd

def digits_low(num, den, b, D):
    # b-adic expansion of num/den (gcd(den,b)=1), lowest D digits
    M = b ** D
    v = num * pow(den, -1, M) % M
    out = []
    for _ in range(D):
        out.append(v % b); v //= b
    return out

def digits_high(num, den, b, D):
    # digits 1..D after the point of num/den in [0,1); index j -> out[j]
    out = [None]
    r = num % den
    for _ in range(D):
        r *= b
        out.append(r // den); r %= den
    return out

def Z(m, X, k):
    b = m + 1
    # floor(b * frac(F(k)/m)), F(k)/m = X*C(k,2)/m + X*k/m^2 + X/m^3
    c = k * (k - 1) // 2
    num = X * (c * m * m + k * m + 1)   # over m^3
    return (b * (num % m**3)) // m**3

def sq_low(m, x, p):
    s = x * x % m; B = x * x // m
    n = ((p + 1) * s - B - 1) % m
    return n + (1 if n >= s else 0)

def sq_high(m, x, p):
    s = x * x % m; B = x * x // m
    n = (B + (p - 1) * s) % m
    return n + (1 if n >= m - s else 0)

def lead_zeros(dh):
    z = 0
    j = 1
    while dh[j] == 0:
        z += 1; j += 1
    return z

def JK(m, x, sl, cl, sh, ch):
    b = m + 1; L = -(-b // 5)
    J = 0
    for v in range(1, L):
        vals = sl[:v] + cl[:v]
        if len(set(vals)) == 2 * v: J = v
        else: break
    z2 = lead_zeros(sh); z3 = lead_zeros(ch)
    K = None
    for u in range(L - 1, 0, -1):
        vals = sh[z2 + 1:u - 2] + ch[z3 + 1:u - 3]
        if len(set(vals)) == len(vals):
            K = u; break
    K = max(K or 0, 7)
    return J, K, z2, z3

def main(m_lo, m_hi):
    nform = nimp = nlong = 0
    bad = 0
    for m in range(m_lo, m_hi + 1):
        b = m + 1; L = -(-b // 5); D = L + 8
        for x in range(1, m):
            X = x ** 3
            sl = digits_low(x * x, m * m, b, D)
            cl = digits_low(-X, m ** 3, b, D)
            sh = digits_high(x * x, m * m, b, D)
            ch = digits_high(X, m ** 3, b, D)
            # (1) formulas
            for p in range(2, D):
                if sl[p] != sq_low(m, x, p): bad += 1; print("lowsq", m, x, p)
                if sh[p] != sq_high(m, x, p): bad += 1; print("highsq", m, x, p)
                nform += 2
            for j in range(0, D):
                if cl[j] != Z(m, X, -j - 1): bad += 1; print("lowcube", m, x, j)
                nform += 1
            for j in range(1, D):
                if ch[j] != Z(m, X, j - 1): bad += 1; print("highcube", m, x, j)
                nform += 1
            J, K, z2, z3 = JK(m, x, sl, cl, sh, ch)
            assert z2 <= 1 and z3 <= 2
            # (2) implication for every E with 8 <= E <= L-1 (at E = 7 the convention K >= 7 makes K >= E vacuous)
            for E in range(8, L):  # E = 7 excluded: K >= 7 holds by convention
                hit_low = any(sq_low(m, x, p) == Z(m, X, k)
                              for p in range(2, E - 2) for k in range(-E, 0))
                hit_high = any(sq_high(m, x, p) == Z(m, X, k)
                               for p in range(2, E - 2) for k in range(2, E - 4))
                nimp += 1
                if J >= E: nlong += 1
                if K >= E: nlong += 1
                if hit_low and J >= E: bad += 1; print("IMPL low", m, x, E, J)
                if hit_high and K >= E: bad += 1; print("IMPL high", m, x, E, K)
    print(f"m in [{m_lo},{m_hi}]: formula checks {nform}, (x,E) implication cases {nimp}, "
          f"long-end cases {nlong}, failures {bad}")

if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]))
