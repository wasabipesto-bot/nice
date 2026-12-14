#!/usr/bin/env python3
"""verify_wit.py DIGITS WITS : own re-verification of the witnesses of Computation X.
DIGITS: lines 'b n x1..xn' (input of probe3); WITS: probe3 output with W lines 'W b x L|H k p d'.
Checks from the definitions (own code, not lib13): every listed digit has exactly one witness per end; the positions
lie in the window of length C = ceil(7m/100); the cube digit and the square digit are equal to d.
  low end : cube digit j = -k-1 of the b-adic -x^3/m^3, square digit p of the b-adic x^2/m^2;
  high end: cube digit k+1 after the point of (x/m)^3, square digit p after the point of (x/m)^2.
b-adic digit j of R/Q (gcd(Q, b) = 1): N_j = (R/Q - sum_{i<j} d_i b^i)/b^j = R_j/Q with R_j = R b^{-j} mod Q or that - Q,
and d_j = R_j Q^{-1} mod b; R_j < 0 for j >= 1 once a digit is nonzero (checked: d_0 != 0 here, else exact fallback)."""
import sys

def high(R, Q, b, j):            # digit j >= 1 after the point of R/Q, 0 <= R < Q
    return b * (R * pow(b, j - 1, Q) % Q) // Q

def low_cube(b, x, j):           # -x^3/m^3: R = -x^3, R_j = -(x^3 b^{-j} mod Q), Q^{-1} = -1 mod b
    m = b - 1; Q = m ** 3
    r = x ** 3 * pow(b, -j, Q) % Q
    return (-r) * pow(Q, -1, b) % b

def low_sq(b, x, j):             # x^2/m^2: R_0 = x^2 > 0; R_j = R_{j-1}/b > 0 while the digits are 0 (Q^{-1} = 1 mod b);
    m = b - 1; Q = m * m           # after the first nonzero digit j0, R_j = (x^2 b^{-j} mod Q) - Q < 0
    R = x * x; j0 = 0
    while R % b == 0: R //= b; j0 += 1
    if j < j0: return 0
    if j == j0: return R % b
    r = x * x * pow(b, -j, Q) % Q
    return (r - Q) * pow(Q, -1, b) % b

def low_sq_exact(b, x, j):
    m = b - 1; B = b ** (j + 1)
    return (x * x * pow(m * m, -1, B) % B) // b ** j

def low_cube_exact(b, x, j):
    m = b - 1; B = b ** (j + 1)
    return ((-x ** 3) * pow(m ** 3, -1, B) % B) // b ** j

def main():
    need = {}
    for line in open(sys.argv[1]):
        f = list(map(int, line.split()))
        b = f[0]
        for x in f[2:]: need[(b, x)] = 0
    n = bad = 0; ex = 0; ends = {}
    for line in open(sys.argv[2]):
        f = line.split()
        if not f or f[0] != 'W': continue
        b, x, end, k, p, d = int(f[1]), int(f[2]), f[3], int(f[4]), int(f[5]), int(f[6])
        m = b - 1; C = -(-7 * m // 100); n += 1
        key = (b, x, end); ends[key] = ends.get(key, 0) + 1
        if end == 'L':
            j = -k - 1
            ok = 0 <= j <= C - 1 and 2 <= p <= C - 1
            ok = ok and low_cube(b, x, j) == d and low_sq(b, x, p) == d
            if ok and max(j, p) < 60:
                ex += 1; ok = low_cube_exact(b, x, j) == d and low_sq_exact(b, x, p) == d
        else:
            ok = 2 <= k <= C - 5 and 2 <= p <= C - 3
            ok = ok and high(x ** 3, m ** 3, b, k + 1) == d and high(x * x, m * m, b, p) == d
        if not ok:
            bad += 1
            if bad <= 10: print('BAD', line.strip())
    miss = sum(1 for (b, x) in need for e in 'LH' if ends.get((b, x, e), 0) != 1)
    extra = sum(1 for (b, x, e) in ends if (b, x) not in need)
    print('digits %d, bases %d, witnesses %d, wrong %d, digit-ends without exactly one witness %d, witnesses of unlisted digits %d, also by exact b-adic division %d'
          % (len(need), len({b for b, x in need}), n, bad, miss, extra, ex))

main()
