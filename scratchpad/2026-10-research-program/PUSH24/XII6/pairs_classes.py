#!/usr/bin/env python3
"""End-passing pairs with their CLS4 classes.   python3 -I pairs_classes.py pairs.txt > pairs_classes.txt
Input lines 'P b a c K J'. Class of a digit x: (g, tau), g = gcd(x^2, m), tau = x^3 mod m centred, m = b - 1.
Writes each pair with both classes to stdout, then a '#' table of counts per (class(a), class(c))."""
import sys, math, collections
def cl(x, m):
    t = pow(x, 3, m); t = t - m if 2 * t > m else t
    return (math.gcd(x * x, m), t)
cnt = collections.Counter()
for ln in open(sys.argv[1]):
    t = ln.split()
    if not t or t[0] != 'P': continue
    b, a, c = int(t[1]), int(t[2]), int(t[3]); m = b - 1
    ka, kc = cl(a, m), cl(c, m); cnt[(ka, kc)] += 1
    print('%s  a:g=%d,tau=%d  c:g=%d,tau=%d' % (ln.strip(), *ka, *kc))
print('# pairs %d' % sum(cnt.values()))
for k, v in cnt.most_common(): print('# %6d  a:(g,tau)=%s  c:(g,tau)=%s' % (v, k[0], k[1]))
