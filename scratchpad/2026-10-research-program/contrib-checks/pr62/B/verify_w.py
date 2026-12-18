"""Referee B, PR 62: re-check witness lines of cert.c with Python big integers (independent arithmetic).
cube digit at k : floor(b * [b^k x^3]_{m^3} / m^3)          (XII2 Lemma N / XII5 Lemma 1(c); k<0 via modular inverse)
high square j   : floor(b * [b^(j-1) x^2]_{m^2} / m^2)       (digit j of (x/m)^2)
low square j>=2 : m - floor(b * [b^(-j-1) x^2]_{m^2} / m^2)   (digit j of x^2/m^2 = complement of -x^2/m^2 plus 1;
                                                              the carry stops at j <= 1 for 0 < x < m)
Windows: low: squares [2,E-3], cubes [-E,-1]; high: squares [2,E-3], cubes [2,E-5].
Usage: python3 verify_w.py FILE...  (lines 'W m x side type k1 k2'; type 1 = cube k1 / square j=k2, 2,3 = cube k1 / cube k2)
       python3 verify_w.py --dig m x k c sh sl  (compare one 'cert dig' output)
"""
import sys

def cube(m, x, k):
    b = m + 1; M3 = m**3
    return b * (pow(b, k, M3) * x**3 % M3) // M3

def sqh(m, x, j):
    b = m + 1; M2 = m * m
    return b * (pow(b, j - 1, M2) * x * x % M2) // M2

def sql(m, x, j):
    b = m + 1; M2 = m * m
    return m - b * (pow(b, -j - 1, M2) * x * x % M2) // M2

def check(line):
    _, m, x, side, typ, k1, k2 = line.split()
    m, x, typ, k1, k2 = int(m), int(x), int(typ), int(k1), int(k2)
    E = -((-888 * m) // 10000)
    lo, hi = ((-E, -1) if side == 'low' else (2, E - 5))
    assert lo <= k1 <= hi, line
    v1 = cube(m, x, k1)
    if typ == 1:
        assert 2 <= k2 <= E - 3, line
        v2 = sql(m, x, k2) if side == 'low' else sqh(m, x, k2)
    else:
        assert lo <= k2 <= hi and k1 != k2, line
        v2 = cube(m, x, k2)
    assert v1 == v2, line
    return typ

if __name__ == '__main__':
    if sys.argv[1] == '--dig':
        m, x, k, c, sh, sl = map(int, sys.argv[2:8])
        j = max(abs(k), 2)
        ok = (cube(m, x, k) == c and sqh(m, x, j) == sh and sql(m, x, j) == sl)
        print('OK' if ok else 'MISMATCH %d %d %d' % (m, x, k))
        sys.exit(0)
    n = {1: 0, 2: 0, 3: 0}
    for fn in sys.argv[1:]:
        for line in open(fn):
            if line.startswith('W '):
                n[check(line)] += 1
    print('verified witnesses: sq-cube %d, cube-cube(probe) %d, cube-cube(wall) %d' % (n[1], n[2], n[3]))
