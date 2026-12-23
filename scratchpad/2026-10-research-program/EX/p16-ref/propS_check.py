# Referee check of P16's Proposition S, kernel formula, Chapman-Kolmogorov, posterior stochasticity and
# Lemma F's kernel ratio.  Written independently of EX/p16/verify16.py (not read).
# Everything exact (fractions).  Usage: python3 -I propS_check.py
import itertools
from fractions import Fraction as Fr
from math import factorial, prod


def ff(x, k):
    if k < 0:
        return 0
    r = 1
    for i in range(k):
        r *= (x - i)
    return r


def in_G(word, R, A, sig):
    """word in G^sig(A): count of each x in R equals sig[x]; letters outside R distinct and not in A."""
    for i, x in enumerate(R):
        if word.count(x) != sig[i]:
            return False
    rest = [y for y in word if y not in R]
    return len(set(rest)) == len(rest) and not any(y in A for y in rest)


def K_closed(b, R, A, n, sp, sig, nn):
    """model kernel: word of length n in G^sp(A), nn further iid letters, prob extended word in G^sig(A)."""
    d = [s - t for s, t in zip(sig, sp)]
    if any(x < 0 for x in d):
        return Fr(0)
    dd = sum(d)
    if dd > nn:
        return Fr(0)
    F = b - len(R) - len(A) - (n - sum(sp))
    mult = Fr(factorial(nn), factorial(nn - dd) * prod(factorial(x) for x in d))
    return mult * Fr(ff(F, nn - dd), b ** nn)


def K_brute(b, R, A, word, sig, nn):
    tot = 0
    for c in itertools.product(range(b), repeat=nn):
        if in_G(list(word) + list(c), R, A, sig):
            tot += 1
    return Fr(tot, b ** nn)


def sign_test(word, R, A, cnt, eps, sgn, nonR):
    """T^cnt(eps): R-counts equal cnt, non-R letters distinct, not in A, every one with sign sgn."""
    for i, x in enumerate(R):
        if word.count(x) != cnt[i]:
            return 0
    rest = [y for y in word if y not in R]
    if len(set(rest)) != len(rest):
        return 0
    for y in rest:
        if y in A or eps[nonR.index(y)] != sgn:
            return 0
    return 1


def targets(r):
    return list(itertools.product(range(3), repeat=r))


def check_case(b, R, A, lo, lw, k, out):
    r = len(R)
    nonR = [x for x in range(b) if x not in R]
    epsall = list(itertools.product((1, -1), repeat=len(nonR)))
    nn = lw - k
    mism_a = mism_c = mism_K = 0
    npairs = 0
    for sig in targets(r):
        Ssum = sum(sig)
        if Ssum > lo + lw:
            continue
        N = lo + lw - Ssum
        subs = [s for s in itertools.product(*[range(t + 1) for t in sig])]
        for o in itertools.product(range(b), repeat=lo):
            for wk in itertools.product(range(b), repeat=k):
                npairs += 1
                # completion sets and projected sign tests, computed by enumeration
                comps = list(itertools.product(range(b), repeat=nn))
                lhs = Fr(0)
                for s in subs:
                    t = tuple(si - x for si, x in zip(sig, s))
                    acc = 0
                    for eps in epsall:
                        To = sign_test(list(o), R, A, s, eps, 1, nonR)
                        if not To:
                            continue
                        acc += sum(sign_test(list(wk) + list(c), R, A, t, eps, -1, nonR) for c in comps)
                    lhs += Fr(2 ** N * acc, len(epsall) * b ** nn)
                full = list(o) + list(wk)
                sp = tuple(full.count(x) for x in R)
                if all(x <= 2 for x in sp) and in_G(full, R, A, sp):
                    rhs = K_closed(b, R, A, len(full), sp, sig, nn)
                    kb = K_brute(b, R, A, full, sig, nn)
                    if kb != rhs:
                        mism_K += 1
                else:
                    rhs = Fr(0)
                if lhs != rhs:
                    if nn == 0:
                        mism_a += 1
                    else:
                        mism_c += 1
    out.append((b, tuple(R), tuple(A), lo, lw, k, npairs, mism_a, mism_c, mism_K))


def check_CK_posterior(b, R, A, n1, n2, n3):
    """Chapman-Kolmogorov K_{n1->n3} = K_{n2->n3} o K_{n1->n2}; P_n^sig closed form vs brute; posterior stochastic."""
    r = len(R)
    bad = 0
    def P(n, sig):
        return K_closed(b, R, A, 0, tuple([0] * r), sig, n)
    for sig in targets(r):
        for sp in targets(r):
            direct = K_closed(b, R, A, n1, sp, sig, n3 - n1)
            via = sum(K_closed(b, R, A, n1, sp, mid, n2 - n1) * K_closed(b, R, A, n2, mid, sig, n3 - n2)
                      for mid in targets(r))
            if direct != via:
                bad += 1
        # P_n brute
        cnt = sum(1 for w in itertools.product(range(b), repeat=n3) if in_G(list(w), R, A, sig))
        if Fr(cnt, b ** n3) != P(n3, sig):
            bad += 1
        Pn3 = P(n3, sig)
        if Pn3 > 0:
            tot = sum(P(n1, sp) * K_closed(b, R, A, n1, sp, sig, n3 - n1) for sp in targets(r)) / Pn3
            if tot != 1:
                bad += 1
    return bad


def lemmaF_ratio(b, R, A, s0, Nf):
    """K(sp->sig)/K(0->sig) against the closed form [prod sig!/prod (sig-sp)!] (F0+delta)_delta/(N+delta)_delta."""
    r = len(R)
    bad = 0
    F0 = b - r - len(A) - s0
    for sig in targets(r):
        N = Nf - s0 - sum(sig)
        if N < 0:
            continue
        k0 = K_closed(b, R, A, s0, tuple([0] * r), sig, Nf - s0)
        if k0 == 0:
            continue
        for sp in targets(r):
            if any(x > y for x, y in zip(sp, sig)) or sum(sp) > s0:
                continue
            dl = sum(sp)
            lhs = K_closed(b, R, A, s0, sp, sig, Nf - s0) / k0
            rhs = Fr(prod(factorial(x) for x in sig), prod(factorial(x - y) for x, y in zip(sig, sp))) \
                * Fr(ff(F0 + dl, dl), ff(N + dl, dl))
            if lhs != rhs:
                bad += 1
    return bad


if __name__ == "__main__":
    out = []
    cases = [
        (4, [0], [], 2, 2, 0), (4, [0], [], 2, 2, 1), (4, [0], [3], 2, 3, 1), (4, [1], [], 3, 2, 2),
        (5, [0], [4], 2, 2, 1), (5, [0, 3], [], 2, 2, 0), (5, [0, 3], [], 2, 2, 1), (5, [2, 4], [1], 2, 3, 1),
        (5, [1], [0, 4], 1, 3, 1), (6, [0, 5], [2], 2, 2, 1), (6, [3], [], 2, 3, 1), (4, [0, 1], [], 1, 3, 1),
    ]
    for c in cases:
        check_case(*c, out)
    print("Proposition S: (b, R, A, |o|, |w|, k retained, (o,w_k) pairs x targets, mism(a) [k=|w|], mism(c), mism K-closed vs brute)")
    for row in out:
        print(row)
    print("total pairs", sum(r[6] for r in out), "mismatches", sum(r[7] + r[8] + r[9] for r in out))
    ck = [(4, [0], [], 1, 2, 4), (5, [0, 3], [1], 1, 3, 5), (5, [2], [0, 4], 2, 3, 5), (6, [0, 5], [], 0, 2, 4)]
    print("Chapman-Kolmogorov / P_n brute / posterior stochastic:",
          [(c, check_CK_posterior(*c)) for c in ck])
    lf = [(16, [0], [5], 3, 9), (20, [0, 7], [1, 2], 4, 12), (12, [3, 4], [], 2, 8)]
    print("Lemma F kernel ratio identity:", [(c, lemmaF_ratio(*c)) for c in lf])
