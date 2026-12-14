#!/usr/bin/env python3
"""Referee A, PR 12: exact check of PROOF.md section 1 and the X values used in section 5.

For words n = [a]^u [c]^v of length L = ceil(b/5) (and some other lengths), checks:
  * m n = a b^L + (c-a) b^v - c;
  * sum_e Z_e b^e = (mn)^p with junction set {iL + jv : i+j <= p};
  * formula (1): at retained positions (k >= lower junction + p + 1) with nonzero phase the model
    label floor(b {F_p/m}) equals the true digit of the padded power; at zero phase the digit is 0 or m;
  * squares: F_2 mod m = N_k + beta with beta = {X/m}, N_{k+1} - N_k = -X (mod m), label = N + lambda(N);
  * cubes: second difference of P is X; if m | qX with q <= interval/3, each class k mod q is linear;
  * end coefficients a^2, -c^2, a^3, c^3; X_1 = c^2(3a-2c) on [v, min(2v,L)); X_7 = a^2(3c-2a)
    on [max(2L, L+2v), 2L+v); section 5.1 group sums x^3, -2x^3, x^3; |coefficients| sum <= 64.
Standard library only; exact integers and Fractions.
"""
import sys, random
from fractions import Fraction
from math import comb, gcd, floor


def digits(x, b, length):
    out = []
    for _ in range(length):
        x, r = divmod(x, b)
        out.append(r)
    assert x == 0
    return out


def expand(p, a, c, u, v, L):
    Z = {}
    for i in range(p + 1):
        for j in range(p + 1 - i):
            k = p - i - j
            coef = comb(p, i) * comb(p - i, j) * a**i * (c - a)**j * (-c)**k
            e = i * L + j * v
            Z[e] = Z.get(e, 0) + coef
    return Z


def junctions(p, L, v):
    return sorted({i * L + j * v for i in range(p + 1) for j in range(p + 1 - i)})


def frac(x):
    return x - floor(x)


def check_word(b, a, c, u, v, stats, poly_coeffs=False):
    m = b - 1
    L = u + v
    n = a * (b**u - 1) // m * b**v + c * (b**v - 1) // m
    assert m * n == a * b**L + (c - a) * b**v - c
    for p in (2, 3):
        Z = expand(p, a, c, u, v, L)
        assert sum(z * b**e for e, z in Z.items()) == (m * n)**p
        assert sum(Z.values()) == 0
        J = junctions(p, L, v)
        assert J[-1] == p * L
        dig = digits(n**p, b, p * L)
        omitted = 0
        for lo, hi in zip(J, J[1:]):
            if hi == lo:
                continue
            above = [e for e in Z if e > lo]  # index set fixed on [lo, hi)
            X = sum(Z[e] for e in above)
            U = sum(e * Z[e] for e in above)
            omitted += min(p + 1, hi - lo)
            prevN = None
            Pvals = []
            for k in range(lo, hi):
                Pk = sum(Z[e] * comb(e - k - 1, 2) if e - k - 1 >= 2 else 0 for e in above)
                # binom(x,2) for x in {0,1} is 0, for negative x it is x(x-1)/2: e-k-1 >= 0 here
                Pvals.append(Pk)
                if k < lo + p + 1:
                    continue
                if p == 2:
                    F = Fraction(X, m) + U - (k + 1) * X
                else:
                    F = Pk + Fraction(U - (k + 1) * X, m) + Fraction(X, m * m)
                ph = frac(F / m)
                lab = floor(b * ph)
                stats['pos'] += 1
                if ph != 0:
                    if lab != dig[k]:
                        stats['fail_label'] += 1
                        print('LABEL FAIL', b, a, c, u, v, p, k, lab, dig[k])
                else:
                    stats['zero_phase'] += 1
                    if dig[k] not in (0, m) or lab != 0:
                        stats['fail_zero'] += 1
                        print('ZERO FAIL', b, a, c, u, v, p, k, dig[k])
                if p == 2:
                    Fm = F % m
                    N = floor(Fm)
                    beta = Fm - N
                    if beta != frac(Fraction(X, m)):
                        stats['fail_lin'] += 1
                    if prevN is not None and (N - prevN + X) % m != 0:
                        stats['fail_lin'] += 1
                    lam = floor(beta + Fraction(N, m) + beta / m)
                    if lam not in (0, 1) or N + lam != lab:
                        stats['fail_lin'] += 1
                    prevN = N
            # second difference of P equals X (frozen index set)
            for t in range(len(Pvals) - 2):
                if Pvals[t + 2] - 2 * Pvals[t + 1] + Pvals[t] != X:
                    stats['fail_d2'] += 1
            if p == 3:
                g = gcd(X, m)
                q = m // g
                if 3 * q <= hi - lo - (p + 1):
                    stats['split_tested'] += 1
                    for r0 in range(q):
                        ks = [k for k in range(lo + p + 1, hi) if (k - lo) % q == r0]
                        Ns, betas = [], set()
                        for k in ks:
                            F = Pvals[k - lo] + Fraction(U - (k + 1) * X, m) + Fraction(X, m * m)
                            Fm = F % m
                            Ns.append(floor(Fm))
                            betas.add(Fm - floor(Fm))
                        if len(betas) > 1:
                            stats['fail_split'] += 1
                        if len(Ns) >= 2:
                            s = (Ns[1] - Ns[0]) % m
                            if any((Ns[t + 1] - Ns[t]) % m != s for t in range(len(Ns) - 1)):
                                stats['fail_split'] += 1
        stats['omitted_max'] = max(stats['omitted_max'], omitted)
        # end coefficients
        if p == 2:
            Xhi = Z[2 * L]
            Xlo = -Z[0]
            assert Xhi == a * a and Xlo == -c * c
        else:
            assert Z[3 * L] == a**3 and -Z[0] == c**3
            # X_1 on [v, min(2v, L)) : sum over e > v of Z_e = -(Z_0 + Z_v)
            X1 = sum(z for e, z in Z.items() if e > v)
            assert min(2 * v, L) == min(e for e in J if e > v)
            if X1 != c * c * (3 * a - 2 * c):
                stats['fail_X17'] += 1
            top = 2 * L + v
            X7 = sum(z for e, z in Z.items() if e >= top)
            assert max(2 * L, L + 2 * v) == max(e for e in J if e < top)
            if X7 != a * a * (3 * c - 2 * a):
                stats['fail_X17'] += 1
            # 5.1 grouping (only meaningful when 3w is small relative to L)
            w = min(u, v)
            if v == w and 3 * v < L:
                groups = {}
                for e, z in Z.items():
                    groups[e // L] = groups.get(e // L, 0) + z  # i index: e in [iL, iL+3v]
                x = a
                if [groups.get(i, 0) for i in range(4)] != [-x**3, 3 * x**3, -3 * x**3, x**3]:
                    stats['fail_group'] += 1
                stats['group_tested'] += 1
            if u == w and 2 * u < v:
                groups = {}
                for i in range(4):
                    for j in range(4 - i):
                        k = 3 - i - j
                        coef = comb(3, i) * comb(3 - i, j) * a**i * (c - a)**j * (-c)**k
                        groups[i + j] = groups.get(i + j, 0) + coef
                # groups are separated in exponent order: span of group s is [s v, s v + s u]
                for s_ in range(3):
                    assert s_ * v + s_ * u < (s_ + 1) * v
                x = c
                if [groups.get(s, 0) for s in range(4)] != [-x**3, 3 * x**3, -3 * x**3, x**3]:
                    stats['fail_group'] += 1
                stats['group_tested'] += 1


def coeff_l1_bound():
    # every partial sum X of the cube coefficients, as a form in a^3, a^2c, ac^2, c^3,
    # has absolute coefficient sum <= 64: check symbolically on generic (L, v) junction orders
    from itertools import product
    worst = 0
    for (L, v) in [(10, 3), (10, 7), (10, 5), (10, 1), (10, 9)]:
        terms = {}
        for i in range(4):
            for j in range(4 - i):
                k = 3 - i - j
                # (aY + cW - aW - c)^3, collect monomials a^s c^(3-s) by exponent e
                # expand (c - a)^j and (-c)^k
                for t in range(j + 1):  # choose t copies of (-a) from (c-a)^j
                    coef = comb(3, i) * comb(3 - i, j) * comb(j, t) * (-1)**t * (-1)**k
                    s = i + t
                    e = i * L + j * v
                    terms.setdefault(e, {}).setdefault(s, 0)
                    terms[e][s] += coef
        es = sorted(terms)
        for cut in es:
            form = {}
            for e in es:
                if e > cut:
                    for s, cf in terms[e].items():
                        form[s] = form.get(s, 0) + cf
            worst = max(worst, sum(abs(x) for x in form.values()))
    return worst


def main():
    rnd = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 12)
    stats = dict(pos=0, zero_phase=0, fail_label=0, fail_zero=0, fail_lin=0, fail_d2=0,
                 fail_split=0, split_tested=0, fail_X17=0, fail_group=0, group_tested=0,
                 omitted_max=0, words=0)
    bases = list(range(11, 80)) + [97, 101, 121, 128, 150, 211, 256, 301]
    for b in bases:
        m = b - 1
        L = -(-b // 5)
        cases = set()
        for a in (1, m, 2):
            for c in (0, a, m, 1):
                for u in (1, L - 1, L // 2):
                    if 1 <= u <= L - 1:
                        cases.add((a, c, u))
        for _ in range(12):
            u = rnd.randint(1, L - 1) if L >= 2 else 1
            cases.add((rnd.randint(1, m), rnd.randint(0, m), u))
        for (a, c, u) in cases:
            if L < 2:
                continue
            check_word(b, a, c, u, L - u, stats)
            stats['words'] += 1
    # words with a long run (for the 5.1 grouping) at larger lengths than ceil(b/5)
    for _ in range(300):
        b = rnd.randint(11, 60)
        m = b - 1
        L = rnd.randint(12, 40)
        w = rnd.randint(1, 3)
        u = w if rnd.random() < 0.5 else L - w
        check_word(b, rnd.randint(1, m), rnd.randint(0, m), u, L - u, stats)
        stats['words'] += 1
    stats['coef_l1_max'] = coeff_l1_bound()
    for k, v in stats.items():
        print(k, v)


if __name__ == '__main__':
    main()
