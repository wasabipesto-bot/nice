# Referee B: classify the digits of listed_M.txt and compare their exact ends with the bars of the theorems.
import sys, glob
from math import gcd
sys.path.insert(0, '.')
from myclass import lists
LIST = {}
for M0 in (3700000, 7875024, 44184955):
    E3, E1, o3, o1 = lists(M0)
    LIST[M0] = (set(o3), {(q, t) for q in o1 for t in o1[q]})
def cen(a, n):
    a %= n
    return a - n if a > n // 2 else a
def classes(x, M):
    m = 3 * M
    out = []
    if x % 3 == 0:
        y = 3 * pow(x // 3, 3, M) % M
        for q in range(1, 6):
            t = cen(q * y, M)
            if abs(t) <= 6 and gcd(q, abs(t)) == 1: out.append((q, abs(t)))
    else:
        X0 = pow(x, 3, m)
        for q in (1, 2, 4, 5):
            t = cen(q * X0, m)
            if abs(t) <= 160 and gcd(q, abs(t)) == 1 and t % 3: out.append((q, abs(t)))
    return out
for f in sorted(glob.glob('eventeo_out/listed_*.txt'), key=lambda s: int(s.split('_')[-1][:-4])):
    M = int(f.split('_')[-1][:-4]); m = 3 * M; b = m + 1; L = -(-b // 5)
    E = -(-7 * m // 100); U = -(-13 * m // 100)
    M0 = 44184955 if M >= 44184955 else (7875024 if M >= 7875024 else 3700000)
    l3, l1 = LIST[M0]
    rows = [tuple(map(int, ln.split())) for ln in open(f)]
    worst = {}
    nlisted = 0; bad = []
    for x, J, K in rows:
        cl = classes(x, M)
        e = max(J, K)
        inS = x % 3 == 0 and any(q == 1 for q, t in cl)
        inK3 = x % 3 == 0 and (1, 1) in cl
        listed = any((c in l3) if x % 3 == 0 else (c in l1) for c in cl)
        nlisted += listed
        key = 'K3' if inK3 else ('S' if inS else ('3|x' if x % 3 == 0 else '3!|x'))
        if e > worst.get(key, (0,))[0]: worst[key] = (e, x, cl)
        # checks
        if inK3:
            if e > L - E: bad.append(('H fails', x, J, K))
        elif inS:
            if e > U - 1 and x not in (3, m - 3) and M >= 2276752: bad.append(('S1', x, J, K, cl))
        else:
            if e >= E: bad.append(('outside S with end >= E', x, J, K, cl, 'listed' if listed else 'NOT LISTED'))
    print(f"M={M} m={m} E={E} U={U} L-E={L-E} digits={len(rows)} listed={nlisted} "
          + " ".join(f"{k}:max {v[0]} ({v[0]/m:.4f}m) x={v[1]} {v[2]}" for k, v in sorted(worst.items())))
    for r in bad: print("   ", r)
