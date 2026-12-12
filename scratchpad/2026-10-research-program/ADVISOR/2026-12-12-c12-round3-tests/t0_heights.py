"""T0 (round 3, before sending): for every digit x of sampled bases with an end (J or K, C12 definitions) >= c*m,
the least 'height' of a slow-digit law: over q = 1..Qmax, tau = q*x^3 centred mod m; report the best (q, tau)
minimising q*|tau| (and |tau| alone).  Prints the worst such digit per base and the overall distribution."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import J, K
from collections import Counter
lo, hi, st, c = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), float(sys.argv[4]); Qmax = 64
worst = []; cnt = Counter(); nd = 0
for b in range(lo, hi+1, st):
    m = b-1
    if b % 5 == 1: continue
    L = -(-b//5)
    for x in range(1, m):
        e = max(J(b, x, L), K(b, x, L))
        if e < c*m: continue
        nd += 1; X = pow(x, 3, m); best = None
        for q in range(1, Qmax+1):
            t = q*X % m; t = t - m if t > m//2 else t
            key = (q*abs(t), q, t)
            if t != 0 and (best is None or key < best): best = key
        cnt[(best[1], best[2])] += 1
        worst.append((best[0], b, x, round(e/m, 4), best[1], best[2]))
worst.sort(reverse=True)
print(f"bases {lo}-{hi} step {st}, c={c}: digits with an end >= c*m: {nd}")
print("largest q*|tau| needed (q*|tau|, b, x, end/m, q, tau):"); [print("  ", w) for w in worst[:12]]
print("most common (q, tau):", cnt.most_common(25))
