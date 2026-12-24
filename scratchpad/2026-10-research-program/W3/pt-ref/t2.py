#!/usr/bin/env python3
# Referee's own evaluation of the criterion (5.1) of Theorem 2 of W3/P1T-MIDDLE.md, decided rigorously:
#   |G_i| * lambda_i  >=  2i * 2^(-M_i) * P_i * sum_{even r0} rho*_i(r0)        (5 <= i <= (q-1)/2, q >= 19)
# lambda_i and P_i are exact integers; rho(i) = G(q)/G(q-i) is enclosed with integers scaled by 2^PREC
# (G(0) = 1/sqrt(pi), G(f) = (f/2)/G(f-1), directed rounding).  A level is "holds" only if the inequality
# holds with the upper end of rho, "fails" only if it fails with the lower end, otherwise "undecided".
# The numbers of even residues of each order d are phi(d) for d | q-1, minus one at d = ord_q(3/2)
# (sigma = 1/2 is no node); checked against a direct count for small q.
# usage: t2.py QLO QHI        every prime in [QLO, QHI]
import os
import sys
from fractions import Fraction as F
from math import gcd, isqrt
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import acc

PREC = 320
S = 1 << PREC
PI_LO, PI_HI = acc.PI_LO, acc.PI_HI


def divisors(n):
    ds = [d for d in range(1, isqrt(n) + 1) if n % d == 0]
    return sorted(set(ds + [n // d for d in ds]))


def phi(n):
    r = n
    m = n
    p = 2
    while p * p <= m:
        if m % p == 0:
            while m % p == 0:
                m //= p
            r -= r // p
        p += 1
    if m > 1:
        r -= r // m
    return r


def order_div(x, q, ds):
    for d in ds:
        if pow(x, d, q) == 1:
            return d
    raise ValueError


def counts(q):
    ds = divisors(q - 1)
    lam_excl = 3 * pow(2, -1, q) % q   # sigma = 1/2
    dex = order_div(lam_excl, q, ds)
    cnt = {d: phi(d) - (1 if d == dex else 0) for d in ds}
    assert sum(cnt.values()) == q - 2
    return cnt


def G_enclosure(q):
    # scaled enclosures of G(f), f = 0..q
    # 1/sqrt(pi): lo = floor(S / sqrt(PI_HI)), hi = ceil(S / sqrt(PI_LO))
    # sqrt(S^2 / PI_HI) lower: isqrt(floor(S^2 * den / num)); upper: isqrt(ceil(..)) + 1
    lo = isqrt((S * S * PI_HI.denominator) // PI_HI.numerator)
    hi = isqrt(-((-S * S * PI_LO.denominator) // PI_LO.numerator)) + 1
    Glo = [lo]
    Ghi = [hi]
    for f in range(1, q + 1):
        # G(f) = f/(2 G(f-1)), scaled: f S^2 / (2 Ghi) rounded down, f S^2/(2 Glo) rounded up
        Glo.append((f * S * S) // (2 * Ghi[f - 1]))
        Ghi.append(-((-f * S * S) // (2 * Glo[f - 1])))
    return Glo, Ghi


def levels(q):
    b = 2 * q
    cnt = counts(q)
    Glo, Ghi = G_enclosure(q)
    lam = (q - 5) * (b - 18) * (b - 26) * (b - 34)   # lambda_5
    Pi = 1
    for j in range(1, 5):
        Pi *= (b - 2 * j)                            # P_5
    res = {}
    dl = sorted(cnt)
    for i in range(5, (q - 1) // 2 + 1):
        if i > 5:
            lam *= (b - 4 * (i - 1) - 2)
            Pi *= (b - 2 * (i - 1))
        M = (i - 3) // 2
        ng = sum(cnt[d] for d in dl if d >= 2 and (2 * i) % d and (2 * i - 2) % d)
        nsmall = sum(cnt[d] for d in dl if d <= 2 * i - 3)
        nbig = (q - 2) - nsmall
        rho_hi = -((-Ghi[q] * S) // Glo[q - i])
        rho_lo = (Glo[q] * S) // Ghi[q - i]
        lhs = ng * lam * S << M
        if lhs >= 2 * i * Pi * (nbig * S + nsmall * rho_hi):
            res[i] = 1
        elif lhs < 2 * i * Pi * (nbig * S + nsmall * rho_lo):
            res[i] = 0
        else:
            res[i] = -1
    return res


def runs(res):
    out = []
    cur = None
    for i in sorted(res):
        if res[i] == 1:
            if cur and cur[1] == i - 1:
                cur[1] = i
            else:
                cur = [i, i]
                out.append(cur)
    return out


def main():
    qlo, qhi = int(sys.argv[1]), int(sys.argv[2])
    for q in range(max(qlo, 19), qhi + 1):
        if not acc.is_prime(q):
            continue
        if q < 400:
            assert counts(q) == acc.order_counts(q)
        res = levels(q)
        rs = runs(res)
        und = sum(1 for v in res.values() if v == -1)
        if rs:
            longest = max(rs, key=lambda r: r[1] - r[0])
            print('q %d levels 5..%d holds %d undecided %d longest %d..%d (%.4f q) runs %s' % (
                q, (q - 1) // 2, sum(1 for v in res.values() if v == 1), und, longest[0], longest[1], longest[1] / q,
                ' '.join('%d-%d' % (a, b_) for a, b_ in rs[:12]) + (' ...' if len(rs) > 12 else '')), flush=True)
        else:
            print('q %d levels 5..%d holds 0 undecided %d' % (q, (q - 1) // 2, und), flush=True)


if __name__ == '__main__':
    main()
