"""every digit of the small wd bases (m <= 4e4): Law B' and [W-D]-corollary (Law B, any q <= 12) against exact ends,
for every digit whose end exceeds 2*sqrt(m) (the bounds are larger than every shorter end)."""
import sys, math, json
from collections import Counter
exec(open('lawb2.py').read().split("if __name__")[0])
src = open('analyse.py').read().replace('\nmain()\n', '\n'); sys.argv = ['x', 'x']; exec(src)
nb = Counter(); viol = []; viol1 = []; mx = {}; ntest = 0
for ln in open('allx_ends.out'):
    w = ln.split()
    if w[0] != 'X': continue
    b, x, J, K = map(int, w[1:]); m = b - 1; e = max(J, K)
    nb[b] += 1
    if e <= 2 * math.sqrt(m): continue
    ntest += 1
    bb = lawB2(m, x)
    if bb and e > bb[0]: viol.append((m, x, e, bb))
    c = classify(m, x)
    lb = lawB(m, x, c, qlist=range(1, 13))
    if lb and e > lb[0]: viol1.append((m, x, e, lb))
    mx[m] = max(mx.get(m, 0), e / m)
print(f"bases {len(nb)}, digits {sum(nb.values())}, digits with end > 2√m: {ntest}")
print(f"Law B' violations: {len(viol)} {viol[:5]}")
print(f"Law B (W-D corollary, q<=12) violations: {len(viol1)} {viol1[:5]}")
print("max e/m per base:", ' '.join(f"{m}:{v:.4f}" for m, v in sorted(mx.items())))
