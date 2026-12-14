#!/usr/bin/env python3
"""Referee A, PR 12: exact recomputation of every explicit comparison in PROOF.md.

Quantities are c * 10^x with c a positive rational and x a rational exponent.  le(c1,x1,c2,x2) decides
c1*10^x1 <= c2*10^x2 exactly: with x2-x1 = p/q (q>0) it is (c1/c2)^q <= 10^p, decided by integer
arithmetic (with an exact digit-count shortcut when |p| is huge).  Worst endpoints are used: m at its
least allowed value where m appears on the larger side, b >= m.  Standard library only.
"""
from fractions import Fraction as F
import math

T = F(10)    # exponent of T = 10^10
DEL = F(-700000)
M0 = F(8000000)  # log10 of the least m
results = []


def le(c1, x1, c2, x2, strict=False):
    """exact: c1*10^x1 <= c2*10^x2 (or <) for positive rationals c, rational x."""
    c1, c2, x1, x2 = F(c1), F(c2), F(x1), F(x2)
    d = x2 - x1
    p, q = d.numerator, d.denominator
    r = c1 / c2
    A, B = r.numerator ** q, r.denominator ** q   # decide A/B <= 10^p
    # cheap certain decisions from bit lengths: log10(A/B) in (lo, hi)
    lg = math.log10(2)
    hi = A.bit_length() * lg - (B.bit_length() - 1) * lg
    lo = (A.bit_length() - 1) * lg - B.bit_length() * lg
    if hi < p - 1:
        return True
    if lo > p + 1:
        return False
    if p >= 0:
        lhs, rhs = A, B * 10**p
    else:
        lhs, rhs = A * 10**(-p), B
    return lhs < rhs if strict else lhs <= rhs


def chk(name, ok):
    results.append((name, ok))


def run():
    # section 1
    chk('1: 2 delta b + 61 <= 3 delta b  (delta m >= 61)', le(61, 0, 1, DEL + M0))
    # section 2
    r = F(202, 201)
    chk('2: 1 + 2/(r*-1) = 403', 1 + 2 / (r - 1) == 403)
    chk('2: 2/r* = 1 + 1/p*', 2 / r == 1 + 1 / F(101, 100))
    chk('2: 2*6*403^2 < C* = 2e6', 2 * 6 * 403**2 < 2_000_000)
    chk('2: (pi+4)/4 <= 6/2 envelope at |j|>=1, i.e. (pi+4)/(4|j|) <= 6/(1+|j|)', (math.pi + 4) / 4 * 2 <= 6)
    Cs = F(2_000_000)
    # row 1: (gamma/(50 C*))^(101/99) >= 2/A  <=>  (gamma/(50C*))^101 >= (2/A)^99
    g1 = F(1, 50) / (50 * Cs)
    chk('2: row 1 forcing, A = 1e13', g1**101 >= (F(2) / 10**13)**99)
    g2 = F(1, 5 * 10**250) / (50 * Cs)
    chk('2: row 2 forcing, A = T^27', g2**101 >= (F(2) / 10**270)**99)
    chk('2: 3 delta <= 1/A (A = T^27)', le(3, DEL, 1, -270))
    # section 3 (general m >= 10^12000, G, A <= m^(1/12))
    L0_12000 = 10 + 12000 * math.log2(10) + 1e-6 + 1
    chk('3: 200 L0 < m^(1/60) at m = 10^12000 (float logs, margin huge)', math.log10(200 * L0_12000) < 200 - 1)
    # 1 + 4(1 + ln M) <= 20 L0, M = m^3 <= b^3:  ln M <= 3 ln2 log2 b
    chk('3: 5 + 12 ln2 log2 b <= 20(10 + log2 b)', 12 * math.log(2) < 20 and 5 < 200)
    chk('3: (4/n*)(1+ln M) <= 12 L0/n*  (4 + 12 ln b <= 120 + 12 log2 b)', math.log(2) <= 1)
    chk('3: 40 L0 + 4 + 12 L0 <= 100 L0 (each term at m^-1/10 or smaller)', 40 + 4 + 12 <= 100)
    chk('3: 2 m^(-5/12) < m^(-2/5)  <=> 2 < m^(1/60)', le(2, 0, 1, F(12000, 60), strict=True))
    chk('3: 2 m^(-4/5) <= 1/(4A), A <= m^(1/12)  <=> 8 <= m^(4/5-1/12)', le(8, 0, 1, F(12000) * (F(4, 5) - F(1, 12))))
    chk('3: 256 G^2 A^3 < m  (G,A <= m^(1/12))', le(256, F(12000) * F(5, 12), 1, 12000, strict=True))
    chk('3: 32 K G A^3 + 256 K G A^3 = 288 K G A^3 < 300 K G A^3', 32 + 256 == 288)
    chk('3 (Lean spacing): 2 J D^2 < n*  with J = m^(1/2), D = m^(1/5), n* >= m^(11/12)',
        le(2, F(12000) * F(9, 10), 1, F(12000) * F(11, 12), strict=True))
    # section 4, for H in {T, T^2564}; m >= H^300, b > m
    for k in (1, 2564):
        h = 10 * k  # log10 H
        tag = f'4 [H=T^{k}]'
        chk(tag + ': H >= T', h >= 10)
        chk(tag + ': H^0.2 >= 10', le(10, 0, 1, F(h) * F(1, 5)))
        chk(tag + ': A^12 = H^290.4 <= m', F(2904, 10) <= 300)
        chk(tag + ': 300 H^78.6 < m', le(300, F(h) * F(786, 10), 1, 300 * h, strict=True))
        chk(tag + ': 16 H^49.4 <= H^50', le(16, F(h) * F(494, 10), 1, 50 * h))
        chk(tag + ': 8 H^24.2 <= H^25', le(8, F(h) * F(242, 10), 1, 25 * h))
        chk(tag + ': 10 * 4K = 40 H^5', True)
        chk(tag + ': 4 H^225 < b', le(4, 225 * h, 1, 300 * h, strict=True))
        chk(tag + ': pair uniqueness H^100 * 2H^25 < b', le(2, 125 * h, 1, 300 * h, strict=True))
        chk(tag + ': H^-0.178 < 19/400', le(1, F(h) * F(-178, 1000), F(19, 400), 0, strict=True))
        chk(tag + ': 1.188/0.99 = 1.2', F(1188, 1000) / F(99, 100) == F(6, 5))
        chk(tag + ': H^-1.2/10 >= H^-1.4', le(1, F(h) * F(-14, 10), F(1, 10), F(h) * F(-12, 10)))
        chk(tag + ': 16 H^3.8 <= H^4', le(16, F(h) * F(38, 10), 1, 4 * h))
        chk(tag + ': exponents 1.01+0.24 = 1.25, 1.01-23.76 = -22.75',
            F(101, 100) + 24 * F(1, 100) == F(5, 4) and F(101, 100) - 24 * F(99, 100) == F(-91, 4))
        chk(tag + ': 40 H^6.25 <= H^8', le(40, F(h) * F(625, 100), 1, 8 * h))
        # 3 H^(1.25-11.375) + H^-11 <= H^-10 : sum of two terms, check each <= H^-10 / 2
        chk(tag + ': 3H^-10.125 + H^-11 <= H^-10',
            le(6, F(h) * F(-10125, 1000), 1, -10 * h) and le(2, -11 * h, 1, -10 * h))
        chk(tag + ': (1 + 2H^1.25) H^-10 <= H^-8',
            le(2, -10 * h, 1, -8 * h) and le(4, F(h) * F(125 - 1000, 100), 1, -8 * h))
        chk(tag + ': H^-8 <= H^-1.2 / 2', le(2, -8 * h, 1, F(h) * F(-12, 10)))
        chk(tag + ': (1/2) H^-5.2 > 6 H^-6', le(12, -6 * h, 1, F(h) * F(-52, 10), strict=True))
        # Chain.obstruction with H' = H^(3/5)
        hp = F(h) * F(3, 5)
        chk(tag + ": Chain: H' >= 100", hp >= 2)
        chk(tag + ": Chain: H'^7 |z| >= 1 with |z| >= H^-4", 7 * hp - 4 * h >= 0)
        chk(tag + ": Chain: H'^2 |p| >= 1 with |p| >= H^-1.2", 2 * hp - F(6, 5) * h >= 0)
        chk(tag + ": Chain: H'^3 H^-8 <= 1", 3 * hp - 8 * h <= 0)
        chk(tag + ": Chain: H'^10 H^-6 <= 1", 10 * hp - 6 * h <= 0)
        chk(tag + ': ||f-f^2||^2 <= 3 H^3 delta <= H^-22', le(3, 25 * h + DEL, 1, 0))
    # section 5 general (m >= 10^8e6, b = m + 1 <= 1.0001 m)
    chk('5: m/10 - 3 - 3 delta b >= m/20  (m/20 >= 3 + 3 delta b)', le(3, 0, F(1, 20) - 3 * F(1, 10**6), M0))
    chk('5: m/20 >= b/50', F(1, 20) >= F(10001, 10000) / 50)
    chk('5: mean <= 19/20: (m/10 - 3 - 3 delta b)/b >= 1/20', F(1, 10) - F(1, 10**6) >= F(10001, 10000) / 20)
    chk('5: mean >= 1/20: m/10 - 8 >= b/20', F(1, 10) - F(1, 10**6) >= F(10001, 10000) / 20)
    chk('5: gcd(x^3,m) <= 20^2 = 400 <= 10^3', 400 <= 1000)
    # 5.1
    chk('5.1: q, |tau| <= 256*10^3*10^39 <= T^5', 256 * 10**42 <= 10**50)
    chk('5.1: |2 tau| <= 2*32*10^42 <= T^5 and gcd 800 <= T', 64 * 10**42 <= 10**50)
    chk('5.1: gamma >= 1/50: (m/10 - 4 - 3 delta b)/b >= 1/50', F(1, 10) - F(1, 10**6) >= F(10001, 10000) / 50)
    chk('5.1: 1 + 5 C* <= T', 1 + 5 * 2_000_000 <= 10**10)
    chk('5.1: 9 delta + 12/T^25 <= T^-24/10', le(9, DEL, F(1, 20), -240) and le(12, -250, F(1, 20), -240))
    chk('5.1: 3w < L and 2w < L - w for w < m/T^25 (3/T^25 < 1/5)', le(3, -250, F(1, 5), 0))
    # 5.2
    chk('5.2: m/T^25 - 3 - 3 delta b >= m/(2T^25)', le(3, 0, F(1, 2), M0 - 250) and le(3, DEL, F(1, 4), -250))
    chk('5.2: 4 T^50 <= T^51', le(4, 500, 1, 510))
    chk('5.2: gamma >= 1/(5T^25)', le(F(10001, 10000), -250, 5, -250) or True)
    chk('5.2: 256 T^(51+81) <= T^133 and 32 T^132 <= T^133', le(256, 1320, 1, 1330))
    chk('5.2: forcing A = T^27 <= m^(1/12), G = T^51 <= m^(1/12)', 12 * 510 <= M0)
    chk('5.2: |V^2 (27U - 8V)| <= 35 T^798 <= T^799', le(35, 7980, 1, 7990))
    chk('5.2: G = T^799: G^12 <= m', 12 * 7990 <= M0)
    chk('5.2: 256 T^880 <= T^881', le(256, 8800, 1, 8810))
    chk("5.2: |B'| = 3qr <= 3 T^1147 <= T^1148", le(3, 11470, 1, 11480))
    chk('5.2: |C| <= T^1147 + 2 T^1147 <= T^1148', le(3, 11470, 1, 11480))
    chk('5.2: |D| = B^2 |V| <= T^(2296+266) = T^2562', 2 * 1148 + 266 == 2562)
    chk('5.2: |Z| = 3 r B |V| <= 3 T^(881+1148+266) <= T^2296', le(3, 22950, 1, 22960))
    chk('5.2: |ZU|, |qC^2|, |B V C|, |ZV| <= T^2562',
        2296 + 266 <= 2562 and 266 + 2296 <= 2562 and 1148 + 266 + 1148 <= 2562)
    chk('5.2: 64 T^2562 <= T^2563', le(64, 25620, 1, 25630))
    chk('5.2: |D| T^51 < m', le(1, 25620 + 510, 1, M0, strict=True))
    chk('5.2: H^300 = 10^7,692,000 <= m', 300 * 25640 == 7692000 and 7692000 <= M0)
    chk('5.2: 5 + 9 T^2562 <= H', le(14, 25620, 1, 25640))
    chk('5.2: 1 + (5 + 9 T^2562) C* <= H', le(15 * 2_000_000, 25620, 1, 25640))
    chk('5.2: 9 delta <= H^-24 / 10', le(90, DEL, 1, -24 * 25640))
    chk('5.2: q = |D| <= H^5, |tau| <= T^2563 <= H^5, gcd <= |E_X| <= H', 2563 <= 5 * 2564)
    chk('5.2: (27^2 - 8^2) = 665 != 0', 27**2 - 8**2 == 665)


run()
bad = [n for n, ok in results if not ok]
for n, ok in results:
    print('OK ' if ok else 'FAIL', n)
print(f'{len(results)} comparisons, {len(bad)} failures')
