# Referee B, PR 254: the law under a match, by full enumeration of permutations and schedules.
# Own program, written from C4.44 sec. 5 (not from the contribution). Exact integers and fractions.
import itertools, sys
from fractions import Fraction
from math import comb, factorial, perm
from collections import Counter

def ff(n, k):
    return perm(n, k) if 0 <= k <= n else 0

def run(b, d, z, E, a, V=None, verbose=True):
    l = b - z - d
    m = len(E)
    V = tuple(range(a)) if V is None else V          # labels of requested markers
    Erole_marker = set(V)                             # marker roles are 0..d-1 (ordered)
    Troles = set(range(d + z, b))
    C = [x for x in range(b) if x not in E]
    k = l - m + a
    scheds = list(itertools.combinations(range(m), a))
    total = 0
    match_by_S = Counter()
    joint = Counter()          # (S, W) -> count
    zjoint = Counter()         # (W, Zset) -> count
    TE_ok = True
    for sigma in itertools.permutations(range(b)):   # sigma[letter] = role
        for S in scheds:
            total += 1
            Sset = set(S)
            mroles = {sigma[E[j]] for j in S}
            if mroles != Erole_marker:
                continue
            if any(sigma[E[j]] not in Troles for j in range(m) if j not in Sset):
                continue
            match_by_S[S] += 1
            T = frozenset(x for x in range(b) if sigma[x] in Troles)
            W = frozenset(x for x in T if x not in E)
            Zs = frozenset(x for x in range(b) if d <= sigma[x] < d + z)
            joint[(S, W)] += 1
            zjoint[(W, Zs)] += 1
            if T & set(E) != {E[j] for j in range(m) if j not in Sset}:
                TE_ok = False
    nperm = factorial(b)
    pi_formula = Fraction(factorial(a) * ff(l, m - a), ff(b, m)) if ff(b, m) else None
    ok_pi = all(Fraction(match_by_S[S], nperm) == pi_formula for S in scheds)
    nmatch = sum(match_by_S.values())
    res = dict(b=b, d=d, z=z, l=l, m=m, a=a, E=tuple(E), k=k, pi=str(pi_formula), pi_ok=ok_pi, matches=nmatch)
    if nmatch:
        Ws = Counter()
        for (S, W), c in joint.items():
            Ws[W] += c
        # W uniform over k-subsets of C?
        expect_nW = comb(len(C), k)
        res['W_support'] = len(Ws)
        res['W_uniform'] = (len(Ws) == expect_nW and len(set(Ws.values())) == 1 and all(len(W) == k for W in Ws))
        # independence of S and W: joint count = (count S)(count W)/nmatch
        res['S_W_indep'] = all(joint[(S, W)] * nmatch == match_by_S[S] * Ws[W] for S in scheds for W in Ws)
        res['S_uniform'] = len(set(match_by_S[S] for S in scheds)) == 1
        # Z uniform z-subset of C minus W, given W
        zc = Counter()
        okz = True
        for W in Ws:
            sub = {Zs: c for (W2, Zs), c in zjoint.items() if W2 == W}
            if len(sub) != comb(len(C) - k, z) or len(set(sub.values())) != 1:
                okz = False
        res['Z_uniform_given_W'] = okz
        res['TcapE_is_complement_of_S'] = TE_ok
        res['P0inW'] = str(Fraction(sum(c for W, c in Ws.items() if 0 in W), nmatch)) if 0 not in E else 'n/a'
        res['P0inW_formula'] = str(Fraction(k, b - len(E))) if 0 not in E else 'n/a'
    if verbose:
        print(res)
    return res

if __name__ == '__main__':
    cases = [
        # b, d, z, E, a
        (7, 2, 2, (1, 3), 1),       # zero outside E, l = 3
        (7, 2, 2, (1, 3), 0),       # a = 0
        (7, 2, 2, (1, 3), 2),       # a = m
        (7, 2, 2, (0, 3), 1),       # zero IN E (not a good root; tests the count only)
        (7, 1, 3, (2, 5, 6), 1),    # m = 3, l = 3
        (7, 1, 4, (2, 5, 6), 0),    # l = 2 < m - a = 3: pi = 0
        (7, 0, 3, (1, 2), 0),       # no markers at all
        (8, 2, 2, (1, 4, 6), 1),    # b = 8, m = 3, l = 4
        (8, 2, 3, (3, 5, 7), 2),    # l = 3, m - a = 1
    ]
    for c in cases:
        run(*c)
