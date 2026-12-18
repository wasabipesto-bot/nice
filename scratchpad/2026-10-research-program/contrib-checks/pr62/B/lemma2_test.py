"""Referee B, PR 62: exact test of the two-centre lemma (section 2.1) and of the integer-wall step of (1).

Lemma (2) as used: x = e*y nonunit (e=2: d=8, D=3; e=3: d=27, D=1), Y = y^3, P = m/(dD), q prime to 6,
t = qY - mH with gcd(t,P) = 1.  Half-integer centres c+1/2 with t*c + H = 0 (mod P).  If
|t|/m < w/(2 beta d D^2) (w from z = [Y]_m / m: P odd: 2 min(z,1-z); P even: |2z-1|), then at the two consecutive
centres c, c+P at least one of the pairs (c+(1-qD)/2, c+(1+qD)/2), (same + P) has equal cube digits.
We test this on random nonunit digits and every q <= qmax prime to 6 with the hypothesis, several centres each,
with cube digits by big integers.  Usage: python3 lemma2_test.py m ndigits qmax seed
"""
import sys, random
from math import gcd
from fractions import Fraction as Fr

def cube(m, X, k):
    b = m + 1; M3 = m**3
    return b * (pow(b, k, M3) * X % M3) // M3

def run(m, nd, qmax, seed):
    R = random.Random(seed)
    tested = fails = hyp = 0
    for _ in range(nd):
        e = R.choice((2, 3))
        d, D = (8, 3) if e == 2 else (27, 1)
        P = m // (d * D)
        while True:
            y = R.randrange(1, m // e)
            if y % 3 and (y % 2 or (e == 2 and (m & -m) == 8)):
                break
        x = e * y; X = x**3; Y = y**3
        Z = Y % m; z = Fr(Z, m)
        w = 2 * min(z, 1 - z) if P % 2 else abs(2 * z - 1)
        beta = Fr(m + 1, m)
        bound = w / (2 * beta * d * D * D)
        for q in range(1, qmax + 1):
            if q % 2 == 0 or q % 3 == 0:
                continue
            H = (q * Y + m // 2) // m
            t = q * Y - m * H
            if not Fr(abs(t), m) < bound:
                continue
            hyp += 1
            assert gcd(t, P) == 1
            c0 = (-H * pow(t, -1, P)) % P
            for _ in range(3):
                c = c0 + P * R.randrange(-50, 50)
                qD = q * D
                k1, k2 = c + (1 - qD) // 2, c + (1 + qD) // 2
                ok = cube(m, X, k1) == cube(m, X, k2) or cube(m, X, k1 + P) == cube(m, X, k2 + P)
                tested += 1
                if not ok:
                    fails += 1
                    print('FAIL', m, x, q, t, c)
    print('m=%d digits=%d (q with hypothesis)=%d centre-pairs tested=%d failures=%d' % (m, nd, hyp, tested, fails))

if __name__ == '__main__':
    m, nd, qmax, seed = map(int, sys.argv[1:5])
    run(m, nd, qmax, seed)
