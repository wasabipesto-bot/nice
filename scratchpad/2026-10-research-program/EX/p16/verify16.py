"""P16 verification of Proposition S's two algebraic facts (exhaustive, tiny parameters).

(1) Sign identity with avoided list A and arbitrary target counts sigma on R:
    1[o+w in G^sigma] = sum_{s <= sigma} 2^(N) mean_eps T_o^s(eps) T_w^{sigma-s}(eps),
    N = |o| + |w| - |sigma|  (number of non-R letters).
(2) Exact projection: replacing T_w^{sigma-s}(eps) by its average over uniform iid completion of the
    last `tail` letters of w, the same sum equals 1[o+w_head in G^{sigma'}] * K(sigma' -> sigma),
    sigma' = R-counts of o+w_head, K the model completion probability
    K = [n'!/((n'-|sigma-sigma'|)! prod (sigma-sigma')(x)!)] * (F)_(n'-|sigma-sigma'|) / b^n',
    F = b - |R| - |A| - (#non-R letters used in o+w_head).
Run:  python3 -I verify16.py
"""
import itertools
from fractions import Fraction
from math import factorial


def ff(a, k):
    r = 1
    for t in range(k):
        r *= (a - t)
    return r


def good(word, R, A, sigma):
    """word in G^sigma: R-counts = sigma, non-R letters distinct and not in A."""
    for x in R:
        if word.count(x) != sigma[x]:
            return False
    rest = [y for y in word if y not in R]
    return len(set(rest)) == len(rest) and not any(y in A for y in rest)


def T(word, R, A, target, eps, sign):
    for x in R:
        if word.count(x) != target[x]:
            return 0
    rest = [y for y in word if y not in R]
    if len(set(rest)) != len(rest) or any(y in A for y in rest):
        return 0
    return 1 if all(eps[y] == sign for y in rest) else 0


def splits(R, sigma):
    for vals in itertools.product(*[range(sigma[x] + 1) for x in R]):
        yield dict(zip(R, vals))


def check(b, lo, lw, tail, R, A, sigma):
    others = [y for y in range(b) if y not in R]
    signs = list(itertools.product([1, -1], repeat=len(others)))
    nR = sum(sigma.values())
    mism1 = mism2 = cases = 0
    for o in itertools.product(range(b), repeat=lo):
        for w in itertools.product(range(b), repeat=lw):
            N = lo + lw - nR
            if N < 0:
                continue
            tot = Fraction(0)
            for s in splits(R, sigma):
                ws = {x: sigma[x] - s[x] for x in R}
                acc = 0
                for sg in signs:
                    eps = dict(zip(others, sg))
                    acc += T(o, R, A, s, eps, 1) * T(w, R, A, ws, eps, -1)
                tot += Fraction(acc, len(signs))
            lhs = 1 if good(list(o) + list(w), R, A, sigma) else 0
            cases += 1
            if tot * 2 ** N != lhs:
                mism1 += 1
            # (2) projection: only depends on w_head; check once per (o, w_head) with tail letters = first w
            if tail and all(c == 0 for c in w[lw - tail:]):
                head = list(w[:lw - tail])
                tot2 = Fraction(0)
                for s in splits(R, sigma):
                    ws = {x: sigma[x] - s[x] for x in R}
                    acc = Fraction(0)
                    for sg in signs:
                        eps = dict(zip(others, sg))
                        to = T(o, R, A, s, eps, 1)
                        if not to:
                            continue
                        comp = 0
                        for t in itertools.product(range(b), repeat=tail):
                            comp += T(head + list(t), R, A, ws, eps, -1)
                        acc += Fraction(comp, b ** tail)
                    tot2 += acc / len(signs)
                lhs2 = tot2 * 2 ** N
                pre = list(o) + head
                sig1 = {x: pre.count(x) for x in R}
                if all(sig1[x] <= sigma[x] for x in R) and good(pre, R, A, sig1):
                    need = {x: sigma[x] - sig1[x] for x in R}
                    nn = sum(need.values())
                    used = len([y for y in pre if y not in R])
                    F = b - len(R) - len(A) - used
                    arr = Fraction(factorial(tail), factorial(tail - nn)) if nn <= tail else 0
                    for x in R:
                        arr /= factorial(need[x])
                    rhs2 = arr * ff(F, tail - nn) / Fraction(b ** tail) if nn <= tail else 0
                else:
                    rhs2 = 0
                if lhs2 != rhs2:
                    mism2 += 1
    return cases, mism1, mism2


if __name__ == "__main__":
    tests = [
        (4, 2, 2, 1, [0], [3], {0: 2}),
        (4, 2, 2, 1, [0], [], {0: 1}),
        (5, 2, 2, 2, [0, 1], [4], {0: 2, 1: 1}),
        (5, 1, 3, 2, [2], [0, 1], {2: 2}),
        (5, 2, 2, 1, [1, 3], [], {1: 2, 3: 2}),
        (4, 2, 3, 2, [0], [], {0: 0}),
    ]
    for (b, lo, lw, tail, R, A, sigma) in tests:
        c, m1, m2 = check(b, lo, lw, tail, R, A, sigma)
        print(f"b={b} |o|={lo} |w|={lw} tail={tail} R={R} A={A} sigma={sigma}: "
              f"{c} word pairs, sign-identity mismatches {m1}, projection mismatches {m2}")
