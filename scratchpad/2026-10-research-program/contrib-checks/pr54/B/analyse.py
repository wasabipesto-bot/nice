import sys, math
from math import gcd
for i in range(2, 19):
    m = 9 << i; b = m + 1; L = -(-b // 5); E = -(-888 * m // 10000)
    longJ = []; longK = []; maxby = {}
    for ln in open(f"c_{i}.txt"):
        x, j, k = map(int, ln.split())
        g = gcd(x * x, m)
        cls = 'g%d' % g if g <= 36 else 'big'
        for w, val in (('J', j), ('K', k)):
            key = (cls, w)
            if val > maxby.get(key, (0, 0))[0]: maxby[key] = (val, x)
            if val >= E: (longJ if w == 'J' else longK).append((x, val))
    pairs = [(a, c) for a, ka in longK for c, jc in longJ]  # placeholder
    print(f"i={i} m={m} L={L} E={E} #longJ={len(longJ)} #longK={len(longK)}")
    def desc(lst):
        out = []
        for x, v in lst[:12]:
            out.append(f"{x}(g{gcd(x*x,m)},x%6={x%6},{v/m:.4f}m)")
        return ' '.join(out) + (' ...' if len(lst) > 12 else '')
    print("  longJ:", desc(longJ)); print("  longK:", desc(longK))
    print("  max by class:", ' '.join(f"{c}{w}={v/m:.4f}m@{x}" for (c, w), (v, x) in sorted(maxby.items()) if c in ('g1','g4','g9')))
    # classes of long ends
    cl = {}
    for x, v in longJ + longK:
        g = gcd(x * x, m); cl[g] = cl.get(g, 0) + 1
    print("  long-end g classes:", cl)
