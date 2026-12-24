#!/usr/bin/env python3
"""Round 11 design, test of the frozen statement A1 `pair_alg` (EB section 2.3, with the design decisions D-1, D-3).

Part 1 (exact rationals, exhaustive): the algebraic core.  alpha, gamma run through the signed end slopes t/Q of
`EndList`; z, w through all t/Q with 1 <= Q <= 7, |t| <= 17 (0 included: the case P | Z).  U = z + 2 alpha,
V = w + 2 gamma.  The text: U V = 9 alpha gamma and U^2 = 3 alpha V over Q (after the size argument), hence
gamma = sigma alpha, sigma = +-1, z = (3 sigma - 2) alpha.  Checked: (a) the size bounds that turn the two
congruences modulo P into equalities, maximised over ALL tuples (not only the text's worst-case estimate);
(b) every tuple satisfying both equalities has |alpha| = |gamma|, U = 3 sigma alpha.

Part 2 (exact integers, exhaustive over small primes): the modular part.  For every odd prime P in a range, all
odd A, C in (0, 4P), A != C, with end relations Q A^3 = 8 P h + t, gcd(h, Q) = 1, (Q, |t|) in the odd rows of
EndList, slopes gamma = sigma alpha and C = sigma A (mod P): the statement's conclusion must hold unless
sigma = -1 with |alpha| in {5, 7, 5/3, 7/3} (excluded in the text by the numerator bound of z = -5 alpha).
This is the text's parity argument for both Q = 6 (its last paragraph of 2.3) and both Q = 2 (decision D-1,
replacing the citation of XII14 Corollary 8(b)); it does not depend on the size of P.

Part 3: the even column: slopes 4, 2, 4/3 occur only for even y, and no odd-row slope equals one of them.
Run: python3 -I t_alg.py
"""
from fractions import Fraction as Fr
from math import gcd

ODD_ROWS = {2: (2, 6, 10, 14), 4: (4, 12), 6: (2, 10, 14)}
EVEN_ROWS = {2: (8,), 4: (8,), 6: (8,)}


def end_slopes(rows):
    out = []
    for Q, ts in rows.items():
        for t in ts:
            for sg in (1, -1):
                out.append((Q, sg * t, Fr(sg * t, Q)))
    return out


def part1():
    ends = end_slopes(ODD_ROWS) + end_slopes(EVEN_ROWS)
    mids = sorted({Fr(t, Q) for Q in range(1, 8) for t in range(-17, 18)})
    midset = set(mids)
    # (a) the size bounds.  With a3 = 3 alpha, g3 = 3 gamma (integers for every row of the list), z = tz/d,
    # w = tw/f:  9df(UV - 9 alpha gamma) = X Y - 9 d f a3 g3,  9d^2f(U^2 - 3 alpha V) = f X^2 - 3 d^2 a3 Y,
    # X = 3 tz + 2 d a3, Y = 3 tw + 2 f g3.  Both are convex in tz for fixed tw and linear in tw, so the maxima of
    # the absolute values over |tz|, |tw| <= 17 are attained at tz, tw in {-17, 17}; these are enumerated.
    a3s = sorted({3 * al for (_, _, al) in ends})
    assert all(x.denominator == 1 for x in a3s)
    a3s = [int(x) for x in a3s]
    max1 = max2 = 0
    for a3 in a3s:
        for g3 in a3s:
            for d in range(1, 8):
                for f in range(1, 8):
                    for tz in (-17, 17):
                        for tw in (-17, 17):
                            X = 3 * tz + 2 * d * a3
                            Y = 3 * tw + 2 * f * g3
                            max1 = max(max1, abs(X * Y - 9 * d * f * a3 * g3))
                            max2 = max(max2, abs(f * X * X - 3 * d * d * a3 * Y))
    print(f"part 1a: max |9df(UV - 9 alpha gamma)| = {max1}, max |9d^2f(U^2 - 3 alpha V)| = {max2} over all rows, "
          f"d, f <= 7, |numerators| <= 17 (text's estimates: {345**2 + 9*21**2*49}, {345**2*7 + 3*21*345*49}); "
          f"both < 2,000,000: {max1 < 2000000 and max2 < 2000000}; largest |3 alpha| = {max(map(abs, a3s))}")
    assert max1 < 2000000 and max2 < 2000000
    # (b) all solutions of UV = 9 alpha gamma, U^2 = 3 alpha V with z, w in the allowed set
    sols = 0
    bad = 0
    table = {}
    for (QA, tA, al) in ends:
        for (QC, tC, ga) in ends:
            for z in mids:
                U = z + 2 * al
                V = U * U / (3 * al)
                if U * V != 9 * al * ga:
                    continue
                w = V - 2 * ga
                if w not in midset:
                    continue
                sols += 1
                sig = U / (3 * al)
                ok = abs(al) == abs(ga) and sig in (1, -1) and ga == sig * al and z == (3 * sig - 2) * al \
                    and w == (3 * sig - 2) * ga
                if not ok:
                    bad += 1
                table[(abs(al), int(sig))] = table.get((abs(al), int(sig)), 0) + 1
    print(f"part 1b: {sols} tuples (end row A, end row C, z, w) satisfy both equalities; all have |alpha| = |gamma|, "
          f"gamma = sigma alpha, z = (3 sigma - 2) alpha, w = (3 sigma - 2) gamma: {bad == 0}")
    assert bad == 0
    for sg in (1, -1):
        surv = sorted({k[0] for k in table if k[1] == sg})
        print(f"         sigma = {sg:+d} occurs for |alpha| in", [str(x) for x in surv])
    return table


def is_prime(p):
    return p > 1 and all(p % q for q in range(2, int(p ** .5) + 1))


def part2(pmax=260):
    tot = 0
    concl_ok = 0
    excluded_by_z = 0
    viol = 0
    kinds = {}
    for P in range(3, pmax):
        if not is_prime(P):
            continue
        rel = {}
        for A in range(1, 4 * P, 2):
            lst = []
            for Q, ts in ODD_ROWS.items():
                for t0 in ts:
                    for t in (t0, -t0):
                        if (Q * A ** 3 - t) % (8 * P) == 0:
                            h = (Q * A ** 3 - t) // (8 * P)
                            if gcd(h, Q) == 1:
                                lst.append((Q, t))
            if lst:
                rel[A] = lst
        for A, la in rel.items():
            for C, lc in rel.items():
                if A == C:
                    continue
                for (QA, tA) in la:
                    for (QC, tC) in lc:
                        al, ga = Fr(tA, QA), Fr(tC, QC)
                        if abs(al) != abs(ga):
                            continue
                        sig = 1 if ga == al else -1
                        if (C - sig * A) % P != 0:
                            continue
                        tot += 1
                        z = (3 * sig - 2) * al
                        z_ok = any(z == Fr(t, Q) for Q in range(1, 8) for t in range(-17, 18))
                        if not z_ok:
                            excluded_by_z += 1
                            continue
                        concl = (QA == 4 or QC == 4) and QA in (2, 4) and QC in (2, 4) and \
                            ((abs(tA) == QA and abs(tC) == QC) or (abs(tA) == 3 * QA and abs(tC) == 3 * QC))
                        if concl:
                            concl_ok += 1
                            kinds[(QA, QC, str(abs(al)), sig)] = kinds.get((QA, QC, str(abs(al)), sig), 0) + 1
                        else:
                            viol += 1
                            print("VIOLATION", P, A, C, QA, tA, QC, tC)
    print(f"part 2: primes 3..{pmax}: {tot} configurations (A != C odd, end relations with gcd(h, Q) = 1, "
          f"|alpha| = |gamma|, C = sigma A mod P); excluded by the numerator bound of z: {excluded_by_z}; "
          f"with the statement's conclusion: {concl_ok}; violations: {viol}")
    print("        surviving kinds (Q_A, Q_C, |alpha|, sigma): count:", dict(sorted(kinds.items())))
    assert viol == 0
    # the two parity claims separately, for the record: no configuration with Q_A = Q_C = 6 or Q_A = Q_C = 2
    return kinds


def part3():
    odd = {abs(s) for (_, _, s) in end_slopes(ODD_ROWS)}
    even = {abs(s) for (_, _, s) in end_slopes(EVEN_ROWS)}
    print("part 3: odd-row slopes", sorted(map(str, odd), key=lambda x: Fr(x)), "; even-row slopes",
          sorted(map(str, even), key=lambda x: Fr(x)), "; disjoint:", odd.isdisjoint(even))
    assert odd.isdisjoint(even)
    # the mod-8 table of EB 2.2: Q y^3 = t (mod 8), gcd(Q, t) = gcd(Q, 8), |t| <= 17, t != 0, |t| != 16
    for Q in (2, 4, 6):
        got_odd = sorted({abs(t) for t in range(-17, 18) if t and abs(t) != 16 and gcd(Q, abs(t)) == gcd(Q, 8)
                          and any((Q * y ** 3 - t) % 8 == 0 for y in (1, 3, 5, 7))})
        got_even = sorted({abs(t) for t in range(-17, 18) if t and abs(t) != 16 and gcd(Q, abs(t)) == gcd(Q, 8)
                           and any((Q * y ** 3 - t) % 8 == 0 for y in (0, 2, 4, 6))})
        assert tuple(got_odd) == ODD_ROWS[Q] and tuple(got_even) == EVEN_ROWS[Q], (Q, got_odd, got_even)
    print("        the table of EB 2.2 (Q = 2, 4, 6; odd and even y) is reproduced from Q y^3 = t (mod 8), "
          "gcd(Q, t) = gcd(Q, 8), 0 < |t| <= 17, |t| != 16")


if __name__ == "__main__":
    part1()
    part2()
    part3()
    print("t_alg: all tests passed")
