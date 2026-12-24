#!/usr/bin/env python3
"""analyze.py out_<b>.txt ... : exact tests of the lemmas of W3/P1T-MIDDLE.md on the tallies of ptree.c.

For b = 2q:
 (P)  Lemma P:   |X_{i,m}(r0)| <= 2^(-m') * P_i * (q+1)/(q-i+1),  m' = m (m < i), m' = i-1 (m = i, capped class)
 (C)  P1T Theorem C: sumch <= (b-2i)*N for classes 1 <= m <= (i-3)/2
 (A)  Lemma A: group identity (column bad = 0)
 (S)  Lemma S: class 1, i >= 5, d = ord_q(3*sigma) >= 2 dividing neither 2i nor 2i-2: no group with zero surplus,
      and sumch <= (b-2i-1)*N
 (LB) class-1 groups: sum_G ch >= 4(b-4i-2) at non-special residues
 Also prints, per depth k, max over even residues of N_k(r0)/P_k, and the unit maximum.
All arithmetic exact (Fractions).
"""
import sys
from fractions import Fraction as Fr
from collections import defaultdict


def order(x, q):
    x %= q
    k, y = 1, x
    while y != 1:
        y = y * x % q
        k += 1
    return k


def main(path):
    T = {}
    G = {}
    b = None
    for line in open(path):
        w = line.split()
        if w[0] == 'T':
            i, r0, m, N, S = map(int, w[1:])
            T[(i, r0, m)] = (N, S)
        elif w[0] == "V":
            continue
        elif w[0] == "G":
            i, r0, g, z, bad, lb = map(int, w[1:])
            G[(i, r0)] = (g, z, bad, lb)
    b = int(path.split('_')[-1].split('.')[0])
    q = b // 2
    K = max(k[0] for k in T)
    P = {1: 1}
    for i in range(2, K + 2):
        P[i] = P[i - 1] * (b - 2 * (i - 1))
    fail = defaultdict(int)
    tests = defaultdict(int)
    worstP = Fr(0)
    for (i, r0, m), (N, S) in T.items():
        if m < 0:
            tests['unit'] += 1
            if S > (b - 2 * i) * N:
                fail['unit'] += 1
            continue
        mm = m if m < i else i - 1
        bound = Fr(P[i] * (q + 1), (2 ** mm) * (q - i + 1))
        tests['P'] += 1
        worstP = max(worstP, Fr(N) / bound)
        if N > bound:
            fail['P'] += 1
        # (Pg) Lemma P in its Gamma form: N <= 2^-m' P_i rho(i), rho(i) = G(q)/G(q-i), G(f) = Gamma(f/2+1)/Gamma(f/2+1/2)
        from math import lgamma, exp
        rho = exp(lgamma(q / 2 + 1) - lgamma(q / 2 + 0.5) - lgamma((q - i) / 2 + 1) + lgamma((q - i) / 2 + 0.5))
        tests['Pg'] += 1
        if N > P[i] * rho / 2 ** mm * (1 + 1e-9):
            fail['Pg'] += 1
        # (P') refined potential: d = ord_q(3 sigma) >= 2 and d >= 2(i-1)  =>  N <= 2^-m' P_i exactly
        dd = order(3 * ((r0 // 2) % q) % q, q)
        if dd >= 2 and dd >= 2 * (i - 1):
            tests["P'"] += 1
            if N * 2 ** mm > P[i]:
                fail["P'"] += 1
        elif dd >= 2 and N * 2 ** mm > P[i]:
            tests["P'_fails_outside_its_range"] += 1
        if 1 <= m and 2 * m + 3 <= i:
            tests['C'] += 1
            if S > (b - 2 * i) * N:
                fail['C'] += 1
        if m == 1 and i >= 5:
            sigma = (r0 // 2) % q
            lam = 3 * sigma % q
            d = order(lam, q)
            good = d >= 2 and (2 * i) % d != 0 and (2 * i - 2) % d != 0
            if good:
                tests['S'] += 1
                if S > (b - 2 * i - 1) * N:
                    fail['S'] += 1
                if (i, r0) in G and G[(i, r0)][1] != 0:
                    fail['S_zero'] += 1
            else:
                tests['S_exceptional_level'] += 1
                if (i, r0) in G and G[(i, r0)][1] != 0:
                    tests['S_exceptional_with_zero_groups'] += 1
    for (i, r0), (g, z, bad, lb) in G.items():
        tests['A'] += 1
        if bad:
            fail['A'] += 1
        sigma = (r0 // 2) % q
        if 3 * sigma % q != 1:
            tests['LB'] += 1
            if lb:
                fail['LB'] += 1
        # consistency: 4*groups = N of class 1
        if 4 * g != T[(i, r0, 1)][0]:
            fail['groupcount'] += 1
    print(f"b={b} q={q} K={K}")
    print("  tests:", dict(tests))
    print("  failures:", dict(fail))
    print(f"  Lemma P: max N/bound = {float(worstP):.4f}")
    # per depth: N_k(r0)/P_k
    for k in range(1, K + 1):
        ev = defaultdict(int)
        un = defaultdict(int)
        for (i, r0, m), (N, S) in T.items():
            if i == k:
                (un if m < 0 else ev)[r0] += N
        tot = sum(ev.values()) + sum(un.values())
        T1 = len([1 for (i, r0, m) in T if i == 1])
        mx_e = max((Fr(v, P[k]) for v in ev.values()), default=Fr(0))
        mx_u = max((Fr(v, P[k]) for v in un.values()), default=Fr(0))
        print(f"  k={k:2d} T_k={tot} T_k/(T_1 P_k)={float(Fr(tot, T1 * P[k])):.5f} "
              f"max even N_k(r0)/P_k={float(mx_e):.5f} max unit={float(mx_u):.5f}")


for p in sys.argv[1:]:
    main(p)
