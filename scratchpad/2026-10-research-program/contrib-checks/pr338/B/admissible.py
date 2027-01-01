# Referee B, pull request 338: how many eta are admissible (C4.41 Pick.lean: eta < p^s, p coprime to 3 eta^2,
# low list without repeat, cap: every bin mod Q holds at most p//2 of its digits) at small (p, Q), and whether
# p = 1 can ever be admissible (cap with p//2 = 0 needs an empty low set, impossible for s > 0).
import sys
from math import gcd
sys.path.insert(0, '.')
from own_rows import low
for p, Q in [(1, 10), (1, 20), (1, 30), (2, 5), (2, 15), (3, 10), (2, 25), (3, 20), (2, 35), (7, 10)]:
    b = p*Q; s = b // 10; n = 0
    for eta in range(p**s):
        L = low(b, Q**s*eta, s); E = set(L)
        cap = all(sum(1 for d in E if d % Q == c) <= p // 2 for c in range(Q))
        if gcd(p, 3*eta*eta) == 1 and len(E) == len(L) and cap: n += 1
    print((p, Q), 'b', b, 's', s, 'coprime(p,Q)', gcd(p, Q) == 1, 'admissible eta', n, 'of', p**s)
