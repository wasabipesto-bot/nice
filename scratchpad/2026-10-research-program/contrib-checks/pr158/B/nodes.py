#!/usr/bin/env python3
# Referee B, PR 158: children of single nodes (b, depth i, r) and of their valuation group.
def dig(x, b, m): return [(x // b ** j) % b for j in range(m)]
def ok(b, n, k):
    w = dig(n * n, b, k) + dig(n ** 3, b, k); return len(set(w)) == 2 * k
def children(b, i, r): return [r + t * b ** i for t in range(b) if ok(b, r + t * b ** i, i + 1)]
for b, i, r in [(16, 1, 6), (10, 2, 82)]:
    print("node b=%d depth=%d r=%d alive=%s children=%d limit b-2i=%d" % (b, i, r, ok(b, r, i), len(children(b, i, r)), b - 2 * i))
    from math import gcd
    g = gcd(r % b, b)
    grp = [n for n in range(b ** i) if gcd(n % b, b) == g and ok(b, n, i)]
    ch = [len(children(b, i, n)) for n in grp]
    print("  group gcd(r mod b, b)=%d: %d nodes, %d children, limit %d; per node: %s" % (g, len(grp), sum(ch), (b - 2 * i) * len(grp), sorted(ch)))
    # the new square labels of r's children with their cube labels
    print("  children of r (square digit, cube digit):", [(dig(c * c, b, i + 1)[i], dig(c ** 3, b, i + 1)[i]) for c in children(b, i, r)])
    print("  used labels of r:", dig(r * r, b, i), dig(r ** 3, b, i))
