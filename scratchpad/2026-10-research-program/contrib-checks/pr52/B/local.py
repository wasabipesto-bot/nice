#!/usr/bin/env python3
"""Referee B, PR 52 §6: my own recomputation of the finite local table from (9), and the pair test."""
import math
m0 = 4 * 3 ** 19
def f(x):
    x = abs(x)
    return (2 - x + math.sin(math.pi * x) / math.pi) / 4 if x <= 2 else 0.0
def v3(n):
    n = abs(n); k = 0
    while n % 3 == 0: n //= 3; k += 1
    return k
def A(q, t):
    s = 0.0
    for i in range(1, 216):
        r = 4 // math.gcd(i, 4)
        N = i * r // 4
        # active: N/q + [r>1]/2 integral  <=> 2N + [r>1] q  divisible by 2q
        if (2 * N + (q if r > 1 else 0)) % (2 * q) != 0: continue
        C = {1: 1.0, 2: .708, 4: .5}[r]
        s += min(1.0, 2 * f(i / 108) + 2 / m0) * C * min(1.0, (7.18 * 4 * q / (i * t)) ** 2)
    return s
pairs = []; closest = 1.0; closest_at = None
for q in range(3, 431, 3):
    G = 3 ** v3(q)
    gqm = G * math.gcd(q // G, 4)   # gcd(q, m) for m = 4*3^j, j large
    for t in range(1, 340):
        if math.gcd(q, t) != gqm: continue
        if v3(t) != v3(q): continue
        a = A(q, t)
        if abs(a - .30) < closest: closest = abs(a - .30); closest_at = (q, t, a)
        if a >= .30: pairs.append((q, t))
print("pairs kept:", len(pairs), " closest |A-.30| =", closest, "at", closest_at)
print("max q kept", max(p[0] for p in pairs), "max t kept", max(p[1] for p in pairs))
S = set()
for q, t in pairs:
    G = 3 ** v3(q)
    inv = pow(q // G, -1, 6561)
    for sg in (1, -1):
        S.add((sg * (t // G) * inv) % 6561)
print("residues:", len(S))
roots = [x for x in range(2187) if x % 3 and pow(x, 3, 6561) in S]
roots_all = [x for x in range(2187) if pow(x, 3, 6561) in S]
print("roots A mod 2187 (prime to 3):", len(roots), " (all A):", len(roots_all))
P = [(a, c) for a in roots for c in roots if (a - c) % 3 == 0 and (a - c) % 9 != 0]
print("ordered pairs agree mod 3, differ mod 9:", len(P))
P1 = [(a, c) for a, c in P if ((3 * c - 2 * a) * a * a) % 6561 in S]
print("after (3C-2A)A^2:", len(P1))
P2 = [(a, c) for a, c in P1 if ((3 * a - 2 * c) * c * c) % 6561 in S]
print("after (3A-2C)C^2:", len(P2), P2[:5])
with open("S.txt", "w") as fh: fh.write(" ".join(map(str, sorted(S))) + "\n")
with open("pairs.txt", "w") as fh: fh.write("\n".join(f"{q} {t}" for q, t in pairs) + "\n")
with open("roots.txt", "w") as fh: fh.write(" ".join(map(str, roots)) + "\n")
