# rsum.py [C]: sums the R_i statistics (residual class X_{i,i/2-1}, even i) of tkfull2 outputs per base.
import sys, re
from collections import defaultdict
acc = defaultdict(lambda: defaultdict(lambda: [0]*5))
for fn in sys.argv[1:]:
    b = None
    for line in open(fn):
        m = re.match(r'b=(\d+) ', line)
        if m: b = int(m.group(1)); continue
        m = re.match(r'i=(\d+) .*R_i: nodes=(\d+) sum\(bound-ch\)=(-?\d+) failing=(\d+) at_r0star: nodes=(\d+) sum=(-?\d+)', line)
        if m:
            i = int(m.group(1)); a = acc[b][i]
            for k in range(5): a[k] += int(m.group(k + 2))
for b in sorted(acc):
    for i in sorted(acc[b]):
        n, s, f, ns, ss = acc[b][i]
        if n: print(f"b={b} q={b//2} i={i}: R_i nodes {n}, sum over R_i of (b-2i-ch) = {s}, failing in R_i {f}; at r0*: nodes {ns}, sum {ss}")
