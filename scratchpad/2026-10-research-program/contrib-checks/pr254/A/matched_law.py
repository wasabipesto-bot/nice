# Referee A, PR 254: the conditional law under a match, by full enumeration (exact).
# Alphabet {0..n-1}; ordered list E of m distinct letters; d ordered markers, Z of size z, T of size l = n-z-d.
# Requested markers: the first a marker indices (labels). A schedule is an a-subset of the m slots.
# Match: the letters of E in marker slots are exactly the requested markers' letters (any order),
#        and every other slot letter lies in T.
# Checks: pi = a!(l)_{m-a}/(n)_m for every schedule; given match, schedule uniform; W = T \ E a uniform
# k-subset of C = alphabet \ E with k = l-m+a, independent of the schedule; V-letters = marker-slot letters.
import itertools, math, sys
from fractions import Fraction
from collections import Counter

def ff(x, k):
    r = 1
    for i in range(k):
        r *= (x - i)
    return r

def run(n, E, d, z, a):
    m = len(E); l = n - z - d
    letters = list(range(n))
    C = [x for x in letters if x not in E]
    k = l - m + a
    total = 0; per_sched = Counter(); Wdist = Counter(); joint = Counter(); vok = True
    scheds = list(itertools.combinations(range(m), a))
    nroles = 0
    for mk in itertools.permutations(letters, d):          # ordered markers
        rest = [x for x in letters if x not in mk]
        for Zs in itertools.combinations(rest, z):
            T = frozenset(x for x in rest if x not in Zs)
            nroles += 1
            req = set(mk[:a])
            for sc in scheds:
                total += 1
                slots = set(sc)
                ok = set(E[j] for j in sc) == req and all(E[j] in T for j in range(m) if j not in slots)
                if ok:
                    per_sched[sc] += 1
                    W = frozenset(T - set(E))
                    Wdist[W] += 1; joint[(sc, W)] += 1
                    if set(E[j] for j in sc) != req: vok = False
    res = {}
    pi_formula = Fraction(math.factorial(a) * ff(l, m - a), ff(n, m))
    res['pi_each_sched'] = all(Fraction(per_sched[sc], nroles) == pi_formula for sc in scheds)
    nm = sum(per_sched.values())
    res['matches'] = nm
    if nm:
        res['sched_uniform'] = len(set(per_sched[sc] for sc in scheds)) == 1
        ksets = list(itertools.combinations(C, k)) if 0 <= k <= len(C) else []
        res['W_support_is_all_k_subsets'] = set(Wdist) == set(frozenset(s) for s in ksets)
        res['W_uniform'] = len(set(Wdist.values())) == 1
        res['W_indep_sched'] = all(joint[(sc, W)] * nm == per_sched[sc] * Wdist[W] for sc in scheds for W in Wdist)
    else:
        res['pi_formula_zero'] = (pi_formula == 0)
    res['V_letters_are_slot_letters'] = vok
    return n, E, d, z, l, a, k, nroles, total, pi_formula, res

cases = [
    (7, [1, 2, 3], 2, 2, 0), (7, [1, 2, 3], 2, 2, 1), (7, [1, 2, 3], 2, 2, 2),
    (7, [0, 2, 3], 2, 2, 1),          # zero inside E (outside the application: E is nonzero)
    (7, [3, 1, 5], 1, 2, 1),          # unequal order
    (7, [1, 2, 3, 4], 2, 3, 0),       # l = 2 < m - a = 4: pi = 0
    (7, [1, 2, 3, 4], 2, 3, 2),       # l = 2 = m - a: matches exist, k = 0
    (8, [1, 2, 3], 2, 2, 1), (8, [2, 5, 7], 3, 2, 2), (8, [1, 2], 0, 3, 0),
]
for c in cases:
    n, E, d, z, l, a, k, nroles, total, pi, res = run(*c)
    print(f"n={n} E={E} d={d} z={z} l={l} a={a} k={k} roles={nroles} (role,schedule)={total} pi={pi} {res}")
