"""Note (iii): average over ordered partitions (D_1..D_k) of D with |D_j| = d_j of prod_j prod_{i in B_j} 1_{D_j}(z_i)
equals 1[block alphabets A_j disjoint] * prod_j (d_j)_{a_j} / (L)_{sum a_j}, a_j = |A_j|. Exhaustive check."""
import itertools, math
from fractions import Fraction
def ff(n, k): return math.perm(n, k)
def check(L, sizes):
    D = list(range(L)); blocks = []; s = 0
    for d in sizes: blocks.append(list(range(s, s + d))); s += d
    parts = []
    for perm in itertools.permutations(D):
        cut = []; s = 0
        for d in sizes: cut.append(frozenset(perm[s:s + d])); s += d
        parts.append(tuple(cut))
    parts = list(set(parts)); bad = 0; n = 0
    for z in itertools.product(D, repeat=L):
        avg = Fraction(sum(all(z[i] in P[j] for j, B in enumerate(blocks) for i in B) for P in parts), len(parts))
        A = [set(z[i] for i in B) for B in blocks]
        disj = sum(len(a) for a in A) == len(set().union(*A))
        a = [len(x) for x in A]
        pred = Fraction(math.prod(ff(d, aj) for d, aj in zip(sizes, a)), ff(L, sum(a))) if disj else 0
        n += 1; bad += avg != pred
    print(L, sizes, "words", n, "mismatches", bad)
check(4, (2, 2)); check(5, (2, 3)); check(6, (3, 3)); check(6, (2, 2, 2))
