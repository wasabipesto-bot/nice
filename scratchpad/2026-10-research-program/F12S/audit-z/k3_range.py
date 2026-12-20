# C12.15 Theorem E against the Lean ends on every prime 600 <= M < 1000 with class digits (role Z).
import sys
sys.path.insert(0, '.')
from defs_probe import J, K
def isprime(n):
    return n > 1 and all(n % p for p in range(2, int(n ** .5) + 1))
for M in range(600, 1000):
    if not isprime(M): continue
    m = 3 * M; b = m + 1; U = (13 * m + 99) // 100
    ends = [(max(J(b, 3 * xp), K(b, 3 * xp)), xp) for xp in range(1, M)
            if (3 * xp ** 3 - 1) % M == 0 or (3 * xp ** 3 + 1) % M == 0]
    if ends:
        top = max(ends)
        print(M, 'U', U, 'digits', len(ends), 'max end', top, 'VIOLATION' if top[0] >= U else 'ok')
