# Referee B, PR 134: which digits x (1 <= x < m = 2^e) with g = gcd(m, x^2) = 4 satisfy a class relation
# Q x^3 = 4 m A + tau with (4, Q, |tau|) in ElevenT or ResidT, i.e. Q x^3 = +-T (mod 4m)?  (No gcd(Q, A) = 1
# condition: a superset of what the fields give.)  Exhaustive over x = 2 (mod 4).  Also: g over all x.
import sys
from math import gcd
e = int(sys.argv[1]); m = 2 ** e; M4 = 4 * m
classes = [(1, 8), (1, 16), (2, 16), (1, 24)]
hits = {c: [] for c in classes}
for x in range(2, m, 4):
    c3 = x * x * x % M4
    for (Q, T) in classes:
        r = Q * c3 % M4
        if r == T or r == M4 - T:
            hits[(Q, T)].append(x)
print('e', e, {c: hits[c] for c in classes})
# g values: x odd -> 1; x = 2 mod 4 -> 4; 4 | x -> >= 16 (spot check)
assert all(gcd(m, x * x) == 4 for x in range(2, 20000, 4)) and all(gcd(m, x * x) >= 16 for x in range(4, 20000, 4))
print('expected four digits', [2, m - 2, m // 2 + 2, m // 2 - 2])
