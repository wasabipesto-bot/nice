#!/usr/bin/env python3
"""Referee A, PR 18, point (3): for each explicit size condition used in PUSH24/V2/PROOF.md (and in the
contribution's own sections 1-2), the set of p in [2, 60] at which it holds, by exact arithmetic.
Imports design.py (my own, same directory) for the offsets of Definition 5.1 and the cube law u."""
import sys
from fractions import Fraction as Fr
sys.path.insert(0, sys.argv[1])
import design as D

P_RANGE = range(2, 61)


def holds_from(name, pred):
    ok = [p for p in P_RANGE if pred(p)]
    bad = [p for p in P_RANGE if not pred(p)]
    first = min((p for p in P_RANGE if all(pred(x) for x in range(p, P_RANGE.stop))), default=None)
    print("%-62s holds for all p in [%s, 60]; fails at p in %s" % (name, first, bad[-8:] if bad else "[]"))


def off(p):
    return D.offsets(p + 1)


def lemma51a(p):
    N1, sigma, eps0, t, z, s, w = off(p)
    ok = Fr(12, 100) / (p + Fr(2, 10)) <= sigma <= Fr(12, 100) / (p - Fr(4, 10)) if p > 0 else False
    ok &= Fr(27, 100) - Fr(24, 1000) / p <= z <= Fr(27, 100) + Fr(52, 1000) / p
    if p % 2:
        ok &= z >= Fr(27, 100)
    ok &= max(w[1:]) <= Fr(67, 64 * p)
    return ok


def lemma51b_tail(p):
    N1, sigma, eps0, t, z, s, w = off(p)
    return 1 - 3 * z >= eps0 and z < 2 * t[1]


def lemma51b_sep(p):
    # all multisets of <= 3 indices from 1..q: distinct sums pairwise >= eps0 (O(q^6) -> only for p <= 40)
    if p > 30:
        return True
    N1, sigma, eps0, t, z, s, w = off(p)
    q = p + 1
    sums = [Fr(0)]
    idx = range(1, q + 1)
    for a in idx:
        sums.append(t[a])
        for b_ in idx:
            if b_ >= a:
                sums.append(t[a] + t[b_])
                for c in idx:
                    if c >= b_:
                        sums.append(t[a] + t[b_] + t[c])
    sums.sort()
    return all(y - x >= eps0 for x, y in zip(sums, sums[1:]))


def contrib_s_w(p):
    N1, sigma, eps0, t, z, s, w = off(p)
    return Fr(237, 2000) <= s <= Fr(1, 8) and (p - 1) * max(w[1:]) <= Fr(67, 64)


def contrib_2a_generic(p):   # 5(p-1)/(p+1) - 3 >= 3/2, i.e. (p-1)Q >= 3/2 from (p-1)u_0 <= 1 alone
    return Fr(5 * (p - 1), p + 1) - 3 >= Fr(3, 2)


def contrib_2c_generic(p):   # 5/(p+1) - 3(p-3)/(p(p-1)) <= 11/100
    return p > 1 and Fr(5, p + 1) - Fr(3 * (p - 3), p * (p - 1)) <= Fr(11, 100)


def lemma73(p):
    return 2 * p * p + 5 * p + 25 <= 3 * p * p


def lemma81_line(p):         # b^{1/6} - 1 >= 0.64  <=>  b >= 1.64^6  <=>  b*100^6 >= 164^6
    b = p + 1
    return b * 100 ** 6 >= 164 ** 6


def lemma81_true(p):         # what Lemma 8.1 needs: each I_lambda (j = 3) contains a multiple of d^2
    b = p + 1
    d = p if p % 2 else 2 * p
    d2 = d * d
    j = 3
    # endpoints b^{j}, b^{j+1/3}, b^{j+1/2}, b^{j+2/3}, b^{j+1}: integer ceilings of real roots
    def iroot_ceil(n, k):     # least integer x with x^k >= n
        x = int(round(n ** (1.0 / k)))
        while x ** k < n:
            x += 1
        while x > 0 and (x - 1) ** k >= n:
            x -= 1
        return x
    E = [b ** j, iroot_ceil(b ** (3 * j + 1), 3), iroot_ceil(b ** (2 * j + 1), 2), iroot_ceil(b ** (3 * j + 2), 3), b ** (j + 1)]
    for lo, hi in zip(E, E[1:]):
        m = -(-lo // d2) * d2
        if not (m < hi):
            return False
    return True


if __name__ == "__main__":
    holds_from("Lemma 5.1(a) (sigma, z, z>=0.27 odd p, w_l<=67/(64p))", lemma51a)
    holds_from("Lemma 5.1(b) tail (1-3z>=eps0, z<2t1)", lemma51b_tail)
    holds_from("Lemma 5.1(b) separation (checked p<=30 only)", lemma51b_sep)
    holds_from("contrib: 237/2000<=s<=1/8, (p-1)w<=67/64", contrib_s_w)
    holds_from("contrib (2a) generic: 5(p-1)/(p+1)-3>=3/2", contrib_2a_generic)
    holds_from("contrib (2c) generic: Q-bound <= 11/100", contrib_2c_generic)
    holds_from("Lemma 7.3 last line: 2p^2+5p+25<=3p^2", lemma73)
    holds_from("Lemma 8.1 as written: b^{1/6}-1>=0.64", lemma81_line)
    holds_from("Lemma 8.1 conclusion, j=3 (exact)", lemma81_true)
