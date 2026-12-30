# Referee A: exhaustive check of Lemma 0 and of Lemma 2's joint identity, own program.
# Alphabet 0..n-1, low list E (distinct nonzero), C = complement (contains 0).
# Public permutation: positions 0..d-1 = ordered markers, d..d+z-1 = Z, rest = T.
# Requested markers = marker positions 0..a-1. Schedule = a-subset of the m slots.
# Match: letters in the scheduled slots are exactly the requested markers (as a set),
# every other slot letter lies in T.
import itertools, math, sys
from collections import Counter

def falling(x, k):
    r = 1
    for j in range(k):
        r *= (x - j)
    return r

def run(n, E, d, z):
    m = len(E); l = n - z - d
    C = [x for x in range(n) if x not in E]
    ok = True
    for a in range(0, d + 1):
        k = l - m + a
        if k < 0:
            continue
        scheds = list(itertools.combinations(range(m), a))
        per_sched = Counter(); joint = Counter(); VT = Counter()
        for perm in itertools.permutations(range(n)):  # perm[pos] = letter
            role = {}
            for pos, let in enumerate(perm):
                role[let] = 'M' if pos < d else ('Z' if pos < d + z else 'T')
            req = set(perm[:a])
            Tset = {let for let in range(n) if role[let] == 'T'}
            for S in scheds:
                Sl = {E[j] for j in S}
                if Sl != req:
                    continue
                if any(E[j] not in Tset for j in range(m) if j not in S):
                    continue
                per_sched[S] += 1
                Zs = frozenset(x for x in C if role[x] == 'Z')
                Us = frozenset(x for x in C if role[x] == 'M')
                T0 = frozenset(x for x in C if role[x] == 'T')
                joint[(frozenset(Sl), Zs, Us, T0)] += 1
                VT[(frozenset(Sl), T0)] += 1
        pred = falling(l, m - a) * math.factorial(a) * math.factorial(n - m)
        pi_ok = all(per_sched[S] == pred for S in scheds)
        exp_support = math.comb(m, a) * math.factorial(len(C)) // (
            math.factorial(z) * math.factorial(d - a) * math.factorial(k))
        uni = len(set(joint.values())) == 1 and len(joint) == exp_support
        vt_ok = len(VT) == math.comb(m, a) * math.comb(len(C), k) and len(set(VT.values())) == 1
        print(f"n={n} E={tuple(E)} d={d} z={z} l={l} a={a} k={k}: matches/schedule={sorted(set(per_sched.values()))}"
              f" predicted={pred} pi_ok={pi_ok} support={len(joint)}/{exp_support} uniform={uni}"
              f" (V,T0) support={len(VT)} uniform_product={vt_ok}")
        ok = ok and pi_ok and uni and vt_ok
    return ok

allok = True
allok &= run(7, [2, 5, 6], 2, 1)  # the report's own case (law.out, last block)
allok &= run(8, [2, 4, 5, 7], 2, 2)
allok &= run(8, [1, 3, 6], 3, 1)
print("ALL OK" if allok else "FAILURE")
