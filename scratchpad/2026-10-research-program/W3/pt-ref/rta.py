#!/usr/bin/env python3
# Referee's analysis of the output of rt.c: a direct test of Theorem 1 and of every lemma of
# W3/P1T-MIDDLE.md on exact tree counts.  Exact integers / Fractions; inequalities that involve pi are
# decided with the rigorous enclosure of acc.py (a pass needs the unfavourable end of the enclosure).
# usage: rta.py rt_<b>.txt
import os
import sys
from fractions import Fraction as F
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import acc  # my own (same folder)

PI_LO, PI_HI = acc.PI_LO, acc.PI_HI


def main(fn):
    T = {}
    N = {}
    CH = {}
    G = {}
    H = {}
    V = {}
    b = None
    for line in open(fn):
        p = line.split()
        if not p:
            continue
        if p[0] == '#':
            b = int(p[2].split('=')[1])
            K = int(p[4].split('=')[1])
        elif p[0] == 'T':
            T[int(p[1])] = int(p[2])
        elif p[0] == 'C':
            i, r0, m = int(p[1]), int(p[2]), int(p[3])
            N[(i, r0, m)] = int(p[4])
            CH[(i, r0, m)] = int(p[5])
        elif p[0] == 'G':
            G[(int(p[1]), int(p[2]))] = tuple(int(x) for x in p[3:])
        elif p[0] == 'H':
            H[int(p[1])] = tuple(int(x) for x in p[2:])
        elif p[0] == 'V':
            V[int(p[1])] = tuple(int(x) for x in p[2:])
    q = b // 2
    assert acc.is_prime(q)
    print('== %s: b = %d, q = %d, nodes of depth 1..%d with all their children (T_1..T_%d exact)' % (fn, b, q, K, K + 1))
    print('T_k:', ' '.join(str(T[i]) for i in sorted(T)))

    def P(k):
        r = 1
        for i in range(1, k):
            r *= (b - 2 * i)
        return r

    g = acc.g_table(q)
    rr, ee = acc.rho_exact(q, g)

    def rho_lo(i):
        return rr[i] * (PI_LO if ee[i] else 1)

    def rho_hi(i):
        return rr[i] * (PI_HI if ee[i] else 1)

    evens = [r0 for r0 in range(2, b, 2) if r0 % q not in (0, 1)]
    units = [r0 for r0 in range(1, b, 2) if r0 % q not in (0, 1)]
    order = {r0: acc.order(3 * (r0 // 2) % q, q) for r0 in evens}
    assert T[1] == 2 * q - 4 == len(evens) + len(units)
    fails = 0

    def chk(cond, msg):
        nonlocal fails
        if not cond:
            fails += 1
            print('   FAIL', msg)

    # 1. Theorem 1 and each level
    worst = max(F(T[k], T[1] * P(k)) for k in sorted(T) if P(k) > 0)
    for k in sorted(T):
        chk(T[k] <= T[1] * P(k), 'product bound k=%d' % k)
    print('1. product bound T_k <= T_1 P_k for k = 1..%d: ratios %s' % (
        max(T), ' '.join('%.5f' % (T[k] / (T[1] * P(k))) if P(k) else ('0/0' if T[k] == 0 else 'BAD') for k in sorted(T))))
    lv = [i for i in sorted(T) if i + 1 in T and 2 * i < b]
    for i in lv:
        chk(T[i + 1] <= (b - 2 * i) * T[i], 'level %d' % i)
    print('   levels T_{i+1} <= (b-2i) T_i, i = %d..%d: all hold' % (lv[0], lv[-1]) if fails == 0 else '   (see FAIL)')

    depths = sorted(set(i for (i, _, _) in N))

    def n(i, r0, m):
        return N.get((i, r0, m), 0)

    def c(i, r0, m):
        return CH.get((i, r0, m), 0)

    # 2. (1.1): the class structure of the children
    cells = 0
    for i in depths:
        if i + 1 not in depths:
            continue
        for r0 in evens:
            for m in range(1, i):
                cells += 1
                chk(n(i + 1, r0, m) == c(i, r0, m), '(1.1) m<i cell %s' % ((i, r0, m),))
            cells += 1
            chk(n(i + 1, r0, i) + n(i + 1, r0, i + 1) == c(i, r0, i), '(1.1) capped sum %s' % ((i, r0),))
            chk(n(i + 1, r0, i) == n(i + 1, r0, i + 1), '(1.1) capped halves %s' % ((i, r0),))
    print('2. (1.1) class structure of the children: %d cells' % cells)

    # 3. Lemma 2 per unit residue
    cells = 0
    for i in depths:
        for r0 in units:
            if n(i, r0, 0):
                cells += 1
                chk(c(i, r0, 0) <= (b - 2 * i) * n(i, r0, 0), 'Lemma 2 cell %s' % ((i, r0),))
    print('3. Lemma 2 per unit residue and depth: %d cells' % cells)

    # 4. Lemma P, Lemma P'
    cP = cPp = 0
    maxP = F(0)
    maxPp = F(0)
    outside = 0
    outside_viol = 0
    for i in depths:
        Pi = P(i)
        for r0 in evens:
            d = order[r0]
            for m in range(1, i + 1):
                x = n(i, r0, m)
                if x == 0:
                    continue
                mp = m if m < i else i - 1
                cP += 1
                chk(x * 2 ** mp <= Pi * rho_lo(i), 'Lemma P cell %s' % ((i, r0, m),))
                maxP = max(maxP, F(x * 2 ** mp) / (Pi * rho_lo(i)))
                if d >= 2 and d >= 2 * i - 2:
                    cPp += 1
                    chk(x * 2 ** mp <= Pi, "Lemma P' cell %s" % ((i, r0, m),))
                    maxPp = max(maxPp, F(x * 2 ** mp, Pi))
                else:
                    outside += 1
                    if x * 2 ** mp > Pi:
                        outside_viol += 1
    print("4. Lemma P: %d cells, largest N 2^m'/(P_i rho(i)) = %.6f;  Lemma P': %d cells, largest N 2^m'/P_i = %.6f" % (
        cP, float(maxP), cPp, float(maxPp)))
    print("   (cells outside the hypothesis of P': %d, of which %d exceed 2^-m' P_i: the hypothesis is not idle)" % (
        outside, outside_viol))

    # 5. Theorem C, whole class and per residue
    cC = cCr = 0
    for i in depths:
        for m in range(1, i + 1):
            if 2 * m + 3 > i:
                continue
            tn = sum(n(i, r0, m) for r0 in evens)
            tc = sum(c(i, r0, m) for r0 in evens)
            if tn:
                cC += 1
                chk(tc <= (b - 2 * i) * tn, 'Theorem C class %s' % ((i, m),))
            for r0 in evens:
                if n(i, r0, m):
                    cCr += 1
                    chk(c(i, r0, m) <= (b - 2 * i) * n(i, r0, m), 'Theorem C per residue %s' % ((i, r0, m),))
    print('5. Theorem C: %d classes (i, m) with m <= (i-3)/2; per residue %d cells' % (cC, cCr))

    # 6. Lemma A / Lemma S
    cA = cSa = cSb = cSc = 0
    excl = exclEq = 0
    goodEq = 0
    for (i, r0), (ng, sumL, minL, maxL, nEq) in sorted(G.items()):
        if i < 5:
            continue
        d = order[r0]
        cA += 1
        chk(4 * ng == n(i, r0, 1), 'groups partition X_{i,1}(r0) %s' % ((i, r0),))
        chk(sumL == 4 * b * ng - c(i, r0, 1), 'group losses add up %s' % ((i, r0),))
        cSa += 1
        chk(minL >= 8 * i, 'Lemma S: sum_u L >= 8i %s' % ((i, r0),))
        chk(c(i, r0, 1) <= (b - 2 * i) * n(i, r0, 1), 'Lemma S (a) %s' % ((i, r0),))
        if d >= 2 and (2 * i) % d != 0 and (2 * i - 2) % d != 0:
            cSb += 1
            chk(minL >= 8 * i + 4, 'Lemma S (b) per group %s' % ((i, r0),))
            chk(c(i, r0, 1) <= (b - 2 * i - 1) * n(i, r0, 1), 'Lemma S (b) %s' % ((i, r0),))
            goodEq += nEq
        else:
            excl += 1
            if nEq:
                exclEq += 1
        if d >= 2:
            cSc += 1
            chk(maxL <= 16 * i + 8, 'Lemma S (c) per group %s' % ((i, r0),))
            chk(c(i, r0, 1) >= (b - 4 * i - 2) * n(i, r0, 1), 'Lemma S (c) %s' % ((i, r0),))
    for i in sorted(H):
        if i >= 5:
            chk(H[i] == (0, 0, 0), 'Lemma A at depth %d: %s' % (i, H[i]))
    # every class-1 cell of depth >= 5 must have a G line
    for i in depths:
        if i >= 5:
            for r0 in evens:
                chk((n(i, r0, 1) > 0) == ((i, r0) in G), 'G line present %s' % ((i, r0),))
    print('6. Lemma A (every group, depth >= 5): %d cells (depth, residue), violations per depth (letters, formula, digit pairs): %s' % (
        cA, ' '.join('%d:%s' % (i, H[i]) for i in sorted(H))))
    print('   Lemma S: sum_u L >= 8i and (a): %d cells; (b): %d cells (groups with sum = 8i there: %d); (c): %d cells' % (
        cSa, cSb, goodEq, cSc))
    print('   excluded cells (d = 1 or d | 2i or d | 2i-2): %d, of which %d contain a group with sum_u L = 8i' % (excl, exclEq))

    # 7. Lemma U
    us = [r0 for r0 in units if ((r0 * r0) // b) % 2 == 1]
    assert len(us) == acc.n1(q)
    cU = 0
    for r0 in us:
        chk(c(1, r0, 0) <= b - 4, 'Lemma U N_2 r0=%d' % r0)
        for k in depths:
            if k >= 2:
                cU += 1
                chk(n(k, r0, 0) * (q - 1) <= P(k) * (q - 2), 'Lemma U N_k k=%d r0=%d' % (k, r0))
    print('7. Lemma U: n1 = %d residues, N_2 = %s (<= %d); N_k <= P_k (1 - 1/(q-1)): %d cells' % (
        len(us), ' '.join(str(c(1, r0, 0)) for r0 in us), b - 4, cU))
    oth = [r0 for r0 in units if r0 not in us]
    print('   (the other unit residues: N_2 = %s; b - 2 = %d)' % (' '.join(str(c(1, r0, 0)) for r0 in oth), b - 2))

    # 8. the accounting (4.1), piece by piece, for 6 <= k <= min(q, deepest depth counted)
    cnt = acc.order_counts(q)
    n1 = acc.n1(q)

    def good(d, j):
        return d >= 2 and (2 * j) % d != 0 and (2 * j - 2) % d != 0

    pieces = 0
    for k in range(6, min(q, max(T)) + 1):
        M = (k - 3) // 2
        Pk = P(k)
        tot_hi = F(0)
        # units
        for r0 in units:
            nk = n(k, r0, 0) if k in depths else None
        # class 1
        for r0 in evens:
            d = order[r0]
            s = F(1)
            for j in range(5, k):
                if good(d, j):
                    s *= F(b - 2 * j - 1, b - 2 * j)
            r1lo = F(1) if (d >= 2 and d >= 8) else rho_lo(5)
            if k in depths:
                pieces += 1
                chk(n(k, r0, 1) <= F(Pk, 2) * r1lo * s, 'accounting class 1 k=%d r0=%d' % (k, r0))
                rres = F(1) if (d >= 2 and d >= 2 * k - 2) else rho_lo(k)
                rest = sum(n(k, r0, m) for m in range(M + 1, k + 1))
                pieces += 1
                chk(rest * 2 ** M <= Pk * rres, 'accounting classes > M k=%d r0=%d' % (k, r0))
        if k in depths:
            for m in range(2, M + 1):
                srho = sum((F(1) if (order[r0] >= 2 and order[r0] >= 4 * m + 4) else rho_lo(2 * m + 3)) for r0 in evens)
                pieces += 1
                chk(sum(n(k, r0, m) for r0 in evens) * 2 ** m <= Pk * srho, 'accounting class m=%d k=%d' % (m, k))
        # (4.1) as a whole, with my own Excess and Savings (lower end of the right side)
        ex = F(0)
        for m in range(1, M + 1):
            ex += F(sum(cc for d, cc in cnt.items() if d <= 4 * m + 3), 2 ** m) * (rho_lo(2 * m + 3) - 1)
        ex += F(sum(cc for d, cc in cnt.items() if d <= 2 * k - 3), 2 ** M) * (rho_lo(k) - 1)
        sav = F(0)
        for d, cc in cnt.items():
            if d >= 2:
                s = F(1)
                for j in range(5, k):
                    if good(d, j):
                        s *= F(b - 2 * j - 1, b - 2 * j)
                sav += F(cc, 2) * (1 - s)
        rhs = Pk * (T[1] - F(n1, q - 1) + ex - sav)
        pieces += 1
        chk(T[k] <= rhs, '(4.1) at k=%d' % k)
        print('   k = %d: T_k = %d, right side of (4.1) = %.1f (T_1 P_k = %d); Excess - Savings - n1/(q-1) = %.4f' % (
            k, T[k], float(rhs), T[1] * Pk, float(ex - sav - F(n1, q - 1))))
    print('8. accounting (4.1) and its pieces (class 1 per residue; classes 2..M; classes > M per residue): %d inequalities' % pieces)

    # 9. pieces of Theorem 2's lower bound that can be tested here
    c9 = 0
    for r0 in evens:
        if order[r0] >= 2:
            c9 += 1
            chk(n(2, r0, 1) >= q - 5, 'Theorem 2: |X_{2,1}(r0)| >= q-5, r0=%d' % r0)
            for j in (2, 3, 4):
                if n(j, r0, 1):
                    c9 += 1
                    chk(c(j, r0, 1) >= (b - 8 * j - 2) * n(j, r0, 1), 'Theorem 2: depth %d factor r0=%d' % (j, r0))
    print("9. Theorem 2's lower bound, the factors of depths 1-4 (per residue with d >= 2): %d cells" % c9)

    # 10. per-node lines
    names = ['even nodes', "Lemma 3' (t, t+q same digits)", 'parities of new digits', 'Lemma P (a)', "in range of Claim 1 (diagonal)",
             'Claim 1', 'exceptional type', 'exceptional with ch = 2 f1', "diagonal, d >= 2, outside the range", "of these exceeding 2(f-1)",
             '(1.1) per node', 'halves per node', 'Lemma 2 per unit node', 'low digits (strict)']
    tot = [sum(V[i][j] for i in V) for j in range(14)]
    print('10. per node, all depths 1..%d:' % max(V))
    for j in range(14):
        kind = 'violations' if j in (1, 2, 3, 5, 10, 11, 12, 13) else 'count'
        print('    %-40s %12d  (%s)' % (names[j], tot[j], kind))
        if kind == 'violations':
            chk(tot[j] == 0, names[j])
    print('RESULT %s: %d failures' % (fn, fails))


if __name__ == '__main__':
    main(sys.argv[1])
