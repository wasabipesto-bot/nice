# Referee C (pr104): summary of ends_all.out per base and digit category.
import sys
from collections import defaultdict
st = defaultdict(lambda: [0, 0.0, None, 0])  # count, max end/m, argmax, #ends >= E
long_any = []
for line in open(sys.argv[1]):
    p = line.split()
    m, x, J, K = int(p[0]), int(p[1]), int(p[2]), int(p[3])
    lab = " ".join(p[4:])
    cat = p[4]
    key = (m, cat if cat in ("U1", "U2", "USQ", "UR", "NR", "ROW") else " ".join(p[4:7]) if cat in ("CLS", "RES") else cat)
    E = -(-m // 10)
    W = -(-49 * m // 500)
    e = max(J, K)
    s = st[key]; s[0] += 1
    if e / m > s[1]: s[1] = e / m; s[2] = (x, J, K, lab)
    if J >= E or K >= E: s[3] += 1; long_any.append(line.strip())
    if cat in ("RES", "CLS") and (J > W - 1 or K > W + 5): long_any.append("BOUND " + line.strip())
for k in sorted(st):
    c, r, a, nl = st[k]
    print(k[0], k[1], "n=%d" % c, "max end/m=%.5f" % r, "long=%d" % nl, "at x=%d J=%d K=%d" % a[:3])
print("long ends or (L)-bound violations:", len(long_any))
for l in long_any: print(l)
