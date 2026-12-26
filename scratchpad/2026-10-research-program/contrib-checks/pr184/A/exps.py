"""Referee A, PR 184: exact exponent ledger (Fractions). Exponents of N; v = N^x, eps symbolic via sample values."""
from fractions import Fraction as F
ok = 0
def chk(name, cond):
    global ok
    assert cond, name
    ok += 1
# (4) from (5)+(6): sqrt(v/N) Lambda^(1/14), Lambda = N^(1-3x)
for i in range(0, 3001):
    x = F(1, 3) + F(i, 9000)              # x in [1/3, 2/3]
    lam = 1 - 3 * x
    H1, H2 = -lam / 7, -2 * lam / 7       # exponents of H1, H2
    chk('H1<=H2<=v', 0 <= H1 <= H2 <= x)
    terms = [-2 * H1, -H2, -x, (lam + H1 + H2) / 2, -x - (lam + H1 + H2) / 2]
    chk('max term = 2lam/7', max(terms) == 2 * lam / 7)
    chk('v^-1<=Lam^(4/7) iff v^5<=N^4', (-x <= 4 * lam / 7) == (5 * x <= 4))
    e4 = (x - 1) / 2 + lam / 14
    chk('(4) exponent', e4 == F(-3, 7) + 2 * x / 7)
    chk('1/sqrt(Nv) below', (-1 - x) / 2 <= e4)
    chk('(6) secondary term absorbed (classical k=4 test)', F(3, 4) * x - lam / 14 <= x + lam / 14)
    chk('(4) beats (2) for x>1/3', x == F(1, 3) or 2 * e4 < x - 1)
# section 5 ledger, for (a,c,z,k) on a grid satisfying (1) with margin 20 eps
cnt = 0
for a in range(0, 61):
    for c in range(0, 61, 3):
        for z in range(0, 31, 5):
            for k in range(0, 31, 5):
                A, C, Z, Kp = F(a, 100), F(c, 100), F(z, 100), F(k, 100)
                V = A + C + Z + Kp
                m = min(F(2, 3), 1 - C, (6 - 4 * A) / 7)
                if not V < m:
                    continue
                eps = min(F(1, 101), (m - V) / 21)
                cnt += 1
                tot = V + 2 * eps
                chk('small-v branch', tot - min(F(2, 3), 1 - C) + 2 * eps < 0)
                chk('(4) branch', tot - (6 - 4 * A) / 7 + F(4, 7) * eps < 0)
                chk('(4) range', A + eps <= F(2, 3))
                chk('v=0 first', tot + C + eps - 1 < 0)
                chk('v=0 second', Z + Kp - 1 < 0)
                chk('root only', 3 * Kp - 2 < 0)
                chk('kernel J ranges', A + eps / 2 < F(2, 3) and C + eps / 2 < F(2, 3))
# endpoint: lone cube word
for i in range(0, 10001):
    a = F(i, 10000)
    chk('6/11', (a < min(F(2, 3), F(1), (6 - 4 * a) / 7)) == (a < F(6, 11)))
    chk('(11a-6)/7', a - (6 - 4 * a) / 7 == (11 * a - 6) / 7)
# examples
for (a, c, z, k) in [(F(54, 100), F(5, 1000), 0, 0), (F(33, 100), F(32, 100), F(1, 100), 0)]:
    V = a + c + z + k
    m = min(F(2, 3), 1 - c, (6 - 4 * a) / 7)
    print('example', a, c, z, k, 'V =', V, 'min =', m, '(which:', [F(2, 3), 1 - c, (6 - 4 * a) / 7].index(m), ') margin =', m - V, float(m - V))
    chk('example', V < m)
# Phi^(4): d^4/dj^4 (j-beta)^(3/2) = 9/16 (j-beta)^(-5/2); ratio over [3v/(4b^2), 12v] = (16 b^2)^(5/2)
chk('coeff', F(3, 2) * F(1, 2) * F(-1, 2) * F(-3, 2) == F(9, 16))
print('grid points under (1):', cnt, '| exact checks passed:', ok)
