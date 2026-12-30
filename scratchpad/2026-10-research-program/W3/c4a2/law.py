# C4A2 item 4 (a): the exact conditional law under a match, by full enumeration of permutations and schedules.
# Alphabet {0..n-1}; fixed ordered low list E of m distinct nonzero letters; a permutation sigma gives
# ordered markers M = sigma[0:d], Z = sigma[d:d+z], T = sigma[d+z:]. The vector V is the first a marker indices.
# A schedule is an a-subset of the m slots. Match: the letters at the scheduled slots are exactly {M_v : v < a}
# and every other slot holds a letter of T.
# Claim tested: given a match, (scheduled letter set, (Z, unused markers, T0 = T minus E)) has the law
# "uniform a-subset of E" x "uniform ordered partition of C = alphabet minus E into sizes (z, d-a, l-m+a)",
# and Pr[match] = a!(l)_(m-a)/(n)_m for every schedule. Exhaustive. Exact integers and Fractions.
import itertools, math, sys
from fractions import Fraction
from collections import Counter

def ff(x, k):
    r = 1
    for j in range(k):
        r *= x - j
    return r

def run(n, E, d, z):
    m = len(E); l = n - d - z
    C = sorted(set(range(n)) - set(E))
    out = []
    for a in range(0, d + 1):
        perms = 0
        law = Counter(); match_per_sched = Counter()
        scheds = list(itertools.combinations(range(m), a))
        for sigma in itertools.permutations(range(n)):
            perms += 1
            M = sigma[:d]; Z = frozenset(sigma[d:d + z]); T = frozenset(sigma[d + z:])
            want = frozenset(M[:a])
            for S in scheds:
                letters = frozenset(E[j] for j in S)
                if letters != want:
                    continue
                if not all(E[j] in T for j in range(m) if j not in S):
                    continue
                match_per_sched[S] += 1
                unused = frozenset(M[a:]); T0 = T - frozenset(E)
                law[(letters, Z, unused, T0)] += 1
        k = l - m + a
        tot = sum(law.values())
        ok_pi = all(Fraction(match_per_sched[S], perms) == Fraction(math.factorial(a) * ff(l, m - a), ff(n, m))
                    for S in scheds)
        # expected support: every a-subset of E times every ordered partition of C
        n_sub = math.comb(m, a)
        n_part = math.comb(len(C), z) * math.comb(len(C) - z, d - a) if k >= 0 else 0
        counts = set(law.values())
        ok_support = (len(law) == n_sub * n_part) if tot else (k < 0 or n_part == 0)
        ok_uniform = len(counts) <= 1
        ok_sets = all(V <= frozenset(E) and len(V) == a and Zs | U | T0 == frozenset(C) and len(Zs) == z
                      and len(U) == d - a and len(T0) == k for (V, Zs, U, T0) in law)
        out.append((a, perms, len(scheds), tot, len(law), n_sub * n_part, sorted(counts), ok_pi, ok_support,
                    ok_uniform, ok_sets))
    return out

if __name__ == "__main__":
    cases = [(8, (1, 2, 3, 4), 2, 2), (8, (3, 5, 6, 7), 2, 1), (9, (1, 4, 6, 8), 2, 2), (7, (2, 5, 6), 2, 1)]
    allok = True
    for (n, E, d, z) in cases:
        print(f"n={n} E={E} d={d} z={z} l={n-d-z} C={sorted(set(range(n))-set(E))}")
        for row in run(n, E, d, z):
            a, perms, ns, tot, sup, exp_sup, counts, ok_pi, ok_sup, ok_u, ok_sets = row
            allok &= ok_pi and ok_sup and ok_u and ok_sets
            print(f"  a={a}: perms={perms} schedules={ns} matched(perm,schedule)={tot} support={sup} "
                  f"expected={exp_sup} multiplicities={counts} pi_ok={ok_pi} support_ok={ok_sup} "
                  f"uniform={ok_u} sizes_ok={ok_sets}")
    print("ALL OK" if allok else "FAILURE")
