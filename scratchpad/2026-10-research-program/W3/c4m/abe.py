# abe.py (brief C4M): Lemma AB per column for general e, on every pair and every collinear triple of prefixes that share
# a window at y (all y), from the pinned definitions.  Claim: Lam = M (H(x)-H(x0))/(x-x0) integer, Lam == 3 M y^2 (mod B),
# |Lam| R < U.  Mutant: Lam == 3 M y^2 (mod U) (fails when e >= 1).   Usage: python3 abe.py b s e
import sys
from math import gcd
from fractions import Fraction
from collections import defaultdict
b, s, e = map(int, sys.argv[1:4])
B = b ** s; U = b ** (s + e); N = B * U; MM = B * N
st = dict(pairs=0, triples=0, fail=0, mut=0)
for y in range(B):
    gr = defaultdict(list)
    for x in range(U // b, U):
        Zv = (x * B + y) ** 3 % MM
        gr[Zv // N].append((x, (Zv - y ** 3) // B))
    for g_ in gr.values():
        m = len(g_)
        for i in range(m):
            for j in range(i + 1, m):
                sets = [[g_[i], g_[j]]] + [[g_[i], g_[j], g_[l]] for l in range(j + 1, m)]
                for S in sets:
                    (x0, H0), (x1, H1) = S[0], S[1]
                    lam = Fraction(H1 - H0, x1 - x0)
                    if any(H - H0 != lam * (x - x0) for x, H in S): continue
                    M = 0
                    for x, _ in S[1:]: M = gcd(M, x - x0)
                    R = (S[-1][0] - x0) // M
                    Lam = lam * M
                    st['pairs' if len(S) == 2 else 'triples'] += 1
                    if not (Lam.denominator == 1 and (int(Lam) - 3 * M * y * y) % B == 0 and abs(Lam) * R < U): st['fail'] += 1
                    if Lam.denominator != 1 or (int(Lam) - 3 * M * y * y) % U != 0: st['mut'] += 1
print(f"b={b} s={s} e={e}: {st}")
