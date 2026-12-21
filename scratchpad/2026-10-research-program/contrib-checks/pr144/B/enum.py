"""Referee B, PR 144: own enumeration of the ordinary keys and the old-row accounting.
Key of a row (h, Z, a, N, eps): (h, |Z|, s*A mod h, s*B mod h, gcd(e, h)), s = sign Z, with
A = a^2(x+2Z) + G e, B = -a^2(2x+Z)(x^2)^-1 + G a (mod h), G = h(h-1)/2, e = a(x^2+Zx+Z^2), x = Z + a N.
Enumerates BOTH signs of Z directly (no reflection argument) and both ends; a row of the old program is
(h, Z, a, N0 mod D h^2, eps) with gcd(N0, D) = 1 and gcd(x, h) = 1.
Usage: python3 enum.py keys_out.txt  -> prints totals; writes "h z A B g rows bits" per key.
"""
import sys
from math import gcd
from collections import defaultdict

w = defaultdict(lambda: [0, 0])
total = skip = outside = 0
for z in (1, 2):
    for h in (range(10, 101) if z == 1 else range(1, 65)):
        D = z * z
        for Z in (z, -z):
            if h == 1:
                # N0 mod 4 odd: 2 residues; a: the single convention; 2 ends
                outside += 2 * 2
                continue
            for a in range(1, h):
                if gcd(a, h) != 1:
                    continue
                for t in range(h):                 # t = N mod h
                    x = (Z + a * t) % h
                    if gcd(x, h) != 1:
                        continue
                    # lifts N0 mod D h^2 of t with gcd(N0, D) = 1
                    lifts = sum(1 for N0 in range(t, D * h * h, h) if gcd(N0, D) == 1)
                    if lifts == 0:
                        continue
                    for eps in (1, -1):
                        total += lifts
                        step = gcd(x + Z, h)
                        if step == h:
                            skip += lifts
                            continue
                        G = h * (h - 1) // 2
                        e = a * (x * x + Z * x + Z * Z) % h
                        A = (a * a * (x + 2 * Z) + G * e) % h
                        B = (-a * a * (2 * x + Z) * pow(x * x, -1, h) + G * a) % h
                        s = 1 if Z > 0 else -1
                        key = (h, z, s * A % h, s * B % h, gcd(e, h), eps)
                        w[key][0] += lifts
                        w[key][1] += lifts * (h // step)
print("rows", total + outside, "skip", skip, "outside(h=1,z=2)", outside, "keyed rows", total - skip,
      "bits", sum(v[1] for v in w.values()) + outside)
keys = sorted(set(k[:5] for k in w))
print("distinct keys", len(keys))
with open(sys.argv[1], "w") as f:
    for k in sorted(w):
        f.write(" ".join(map(str, k)) + " %d %d\n" % tuple(w[k]))
