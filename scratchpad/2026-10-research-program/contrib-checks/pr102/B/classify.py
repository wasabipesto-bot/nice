# Referee B, PR 102: primitive relation (g, d, Q, t) of every digit in an E-line file (b x J|K len).
# For Q = 1..64: u = centred residue of Q*X/g mod m; first Q with |u| <= 300 and gcd(Q, A) = 1, A = (QX/g - u)/m.
import sys
from math import gcd
from collections import Counter
cnt = Counter(); hits = []
for line in open(sys.argv[1]):
    f = line.split()
    if f[0] != 'E': continue
    b, x, which, ln = int(f[1]), int(f[2]), f[3], int(f[4])
    m = b - 1
    if m % 5 == 0: continue
    g = gcd(m, x * x); X = x ** 3; d = gcd(m, X)
    rel = None
    for Q in range(1, 65):
        r = (Q * X // g) % m
        u = r if r <= m // 2 else r - m
        if abs(u) <= 300:
            A = (Q * X // g - u) // m
            if gcd(Q, A) == 1:
                rel = (Q, abs(u)); break
    key = (g, d) + (rel if rel else (None, None))
    cnt[key] += 1
    if rel and (g,) + rel in [(3, 1, 6), (4, 1, 6), (9, 4, 3)]:
        hits.append(line.strip())
for k, v in sorted(cnt.items(), key=lambda kv: -kv[1]): print(k, v)
print("residual-triple lines:", len(hits))
for h in hits[:50]: print(h)
