"""T7 (turn-2 Lemma 3, eqs. 10, 12-14): slow digits x (m = 4M, x even, x^3 = P m + 8t, 4 | P, t in {+-1,+-2}) in bases lo..hi:
true J(x) (low end, as in the C12 definition) and K(x) (high end). Report max J/m, K/m per class of M:
prime, 2*prime, power of 2, other (with its least odd prime factor); and the parity rule (14) for t = +-1."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
from collections import defaultdict
def spf(n):
    d = 2
    while d*d <= n:
        if n % d == 0: return d
        d += 1
    return n
def cls(M):
    if M & (M-1) == 0: return 'pow2'
    if spf(M) == M: return 'P'
    if M % 2 == 0 and spf(M//2) == M//2 and M//2 > 2: return '2P'
    o = M
    while o % 2 == 0: o //= 2
    return 'other(spf_odd=%d)' % (spf(o) if o > 1 else 1)
lo, hi = int(sys.argv[1]), int(sys.argv[2])
best = defaultdict(lambda: (0, None)); par = defaultdict(int); allrows = []
for b in range(lo, hi+1):
    m = b-1
    if m % 4 or b % 5 == 1: continue
    M = m//4; L = -(-b//5); c = cls(M); cg = c if not c.startswith('other') else 'other'
    for x in range(2, m, 2):
        X = x**3; P = (X + m//2)//m; tau = X - P*m
        if tau % 8 or abs(tau//8) not in (1, 2) or P % 4: continue
        t = tau//8; p = P//4
        for end, val in (('low', J(b, x, L)), ('high', K(b, x, L))):
            r = val/m
            key = (cg, abs(t))
            if r > best[key][0]: best[key] = (r, (b, x, end, t, c))
            if r >= 0.075:
                allrows.append((b, x, end, t, p % 2, M % 4, c, round(r, 4)))
                if abs(t) == 1: par[(M % 4 == 0 and p % 2 == 1) or (M % 4 == 2 and p % 2 == 0)] += 1
print("max run/m by (class of M, |t|):")
for k in sorted(best): print(" ", k, round(best[k][0], 4), best[k][1])
print("runs >= 0.075 m:", len(allrows), "by class:", dict(__import__('collections').Counter(r[6] if not r[6].startswith('other') else 'other' for r in allrows)))
print("t=+-1 runs >= 0.075m violating parity rule (14):", par[True], "obeying:", par[False])
for r in [r for r in allrows if r[6].startswith('other')][:10]: print("  other:", r)
