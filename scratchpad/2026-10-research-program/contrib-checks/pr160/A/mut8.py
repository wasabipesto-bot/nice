"""Referee A, PR 160: mutation test of the (8) check — with a wrong normalisation ((K)_{2j} replaced by (K)_{2j-1}·(K-2j))
the exact equality must fail, and with the right one it must hold."""
import itertools, random
from fractions import Fraction as Fr
random.seed(8)
def digits(x, b, d): return [(x // b**i) % b for i in range(d)]
def Vj(b, j, A):
    res = []
    for v in range(b**j):
        L = digits(v * v, b, j) + digits(v**3, b, j)
        if len(set(L)) == 2 * j and not (set(L) & A): res.append(frozenset(L))
    return res
def ff(K, r):
    p = 1
    for i in range(r): p *= (K - i)
    return p
ok = mut_fail = tot = 0
for b in (10, 14):
    q = b // 2
    for trial in range(10):
        j = random.randint(1, 3); n = random.randint(1, 3)
        if j + n > q: continue
        A = frozenset(random.sample(range(b), random.randint(0, q - j - n)))
        K = b - len(A)
        psi = {}
        def P(z):
            if z not in psi: psi[z] = Fr(random.randint(0, 9), random.randint(1, 5))
            return psi[z]
        raw = Fr(0)
        for U in Vj(b, j, A):
            S = [x for x in range(b) if x not in A and x not in U]
            zs = list(itertools.permutations(S, n))
            raw += sum((P(z) for z in zs), Fr(0)) / len(zs)
        outside = [x for x in range(b) if x not in A]
        zs = list(itertools.permutations(outside, n))
        rhs = sum((P(z) * Fr(len(Vj(b, j, A | frozenset(z))) * b**j, ff(b - len(A) - n, 2 * j)) for z in zs), Fr(0)) / len(zs)
        good = raw * b**j / ff(K, 2 * j)
        bad = raw * b**j / (ff(K, 2 * j - 1) * (K - 2 * j))
        tot += 1; ok += (good == rhs); mut_fail += (bad != rhs)
print(f'(8) right normalisation equal in {ok}/{tot}; mutated normalisation differs in {mut_fail}/{tot}')
