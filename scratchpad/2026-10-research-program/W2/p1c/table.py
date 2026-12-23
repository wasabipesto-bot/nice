# table.py: from counts*.txt (lines "b k T") build the table of P1-COMPOSITE.md: for each base, the deepest k counted,
# T_k there, the bound B_k = T_1 prod_{1<=i<k}(b-2i), max over 2<=k of T_k/B_k, and max over i>=1 of T_{i+1}/((b-2i) T_i).
import sys
sys.path.insert(0, __import__("os").path.dirname(__import__("os").path.abspath(__file__)))
from ubound import factor, T1
d = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        b, k, t = map(int, line.split())
        if d.get((b, k), t) != t:
            print("DISAGREE", b, k, d[(b, k)], t)
        d[(b, k)] = t
bases = sorted({b for b, _ in d})
for b in bases:
    f = factor(b)
    kind = "prime" if len(f) == 1 and list(f.values())[0] == 1 else ("prime power" if len(f) == 1 else "composite")
    ks = sorted(k for bb, k in d if bb == b)
    if d[(b, 1)] != T1(b):
        print("T1 MISMATCH", b)
    worstB, worstR, kR = 0, 0, 0
    for k in ks:
        if k < 2 or 2 * k > b:
            continue
        B = T1(b)
        for i in range(1, k):
            B *= b - 2 * i
        worstB = max(worstB, d[(b, k)] / B)
        if d[(b, k - 1)] and b - 2 * (k - 1) > 0:
            r = d[(b, k)] / ((b - 2 * (k - 1)) * d[(b, k - 1)])
            if r > worstR:
                worstR, kR = r, k - 1
    K = max(k for k in ks if 2 * k <= b)
    print("%d %s T1=%d K=%d T_K=%d maxT/B=%.4f max_ratio=%.4f(i=%d)" % (b, kind, T1(b), K, d[(b, K)], worstB, worstR, kR))
