#!/usr/bin/env python3
"""rangeA: dump the 158 classes (3 !| x) listed at M0 = 3,700,000 two ways (lib13.table1 of the author; the checker's
own recomputation check2/mylists.py), assert equality, print "q0 tau" lines to stdout."""
import sys, os, io, contextlib
sys.dont_write_bytecode = True
X = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, X)
import lib13 as L
thr, t1 = L.table1(3700000, L.ALPHA)
a = sorted((q, t) for q, t, s in t1)
src = open(os.path.join(X, 'check2', 'mylists.py')).read().split('for M0 in (3700000')[0]
ns = {}; exec(src, ns)
E3, E1, L3, L1 = ns['lists'](3700000)
b = sorted(L1)
assert a == b, 'lists differ'
assert sorted(L3) == [(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(2,1),(2,3),(2,5),(3,1),(3,2),(3,4)], L3
from collections import Counter
print('#', len(a), dict(Counter(q for q, t in a)), file=sys.stderr)
for q, t in a: print(q, t)
