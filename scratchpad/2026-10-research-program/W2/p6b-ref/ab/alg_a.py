# Referee's check of the Part A polynomial pairs (own code). usage: python3 -I alg_a.py LAMMAX
import sys
from collections import Counter

def mul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        if a:
            for j, c in enumerate(q):
                r[i + j] += a * c
    return r

def co(p): return Counter(x for x in p if x)

def vec(R, Rp):
    k = Counter(co(mul(mul(R, R), R))); k.subtract(co(mul(mul(Rp, Rp), Rp)))
    v = Counter()
    for c, x in k.items():
        if x: v[c] += x; v[0] -= x
    return {a: x for a, x in sorted(v.items()) if x}

def ok_vec(v, t):
    return (sum(v.values()) == 0 and sum(d * x for d, x in v.items()) == 0 and max(v) == t and v[t] == 1
            and v.get(2, 0) == 0 and v.get(5, 0) == 0 and sum(x for d, x in v.items() if d % 3 == 1) == 0
            and sum(x for d, x in v.items() if d % 3 == 2) == 0)

SMALL = {6: ("11011", "101101"), 9: ("110102", "1101002"), 12: ("110202", "1102002"),
         15: ("100112", "1000112"), 18: ("100122", "1002012"), 21: ("1011012", "11011002"),
         24: ("100212", "1000212"), 27: ("12012", "102102")}
for t, (a, c) in SMALL.items():
    R, Rp = [int(x) for x in a], [int(x) for x in c]
    sq = max(mul(R, R) + mul(Rp, Rp)); cu = max(mul(mul(R, R), R) + mul(mul(Rp, Rp), Rp))
    v = vec(R, Rp)
    nonc = [c for c, x in (Counter(co(mul(mul(R, R), R))) - Counter(co(mul(mul(Rp, Rp), Rp)))).items()] + \
           [c for c, x in (Counter(co(mul(mul(Rp, Rp), Rp))) - Counter(co(mul(mul(R, R), R)))).items()]
    print(f"small t={t}: co equal {co(R) == co(Rp)}, squares equal {co(mul(R, R)) == co(mul(Rp, Rp))}, "
          f"deg {max(len(R), len(Rp)) - 1}, max coeff {max(R + Rp)}, max square {sq}, max cube {cu}, "
          f"max non-cancelling cube {max(nonc)}, R(1)={sum(R)}={sum(Rp)}, vector {v}, ok {ok_vec(v, t)}")
L = int(sys.argv[1]); bad = 0
for lam in range(1, L + 1):
    for c1, base in ((1, 1), (2, 8), (3, 27)):
        R, Rp = [1, c1, 0, lam], [1, c1, 0, 0, lam]
        t = base + 3 * lam
        if c1 == 3 and t < 30: continue
        if c1 == 2 and t < 11: continue
        v = vec(R, Rp)
        exp = Counter({t: 1, 0: 1}); exp[base] -= 1; exp[3 * lam] -= 1
        exp = {a: x for a, x in sorted(exp.items()) if x}
        if not (co(mul(R, R)) == co(mul(Rp, Rp)) and v == exp and ok_vec(v, t)):
            bad += 1; print("FAIL", c1, lam, v, exp)
print(f"families F1, F2, F0' for lambda = 1..{L}: failures {bad}")
# Lambda_T(8) basis from the new pairs: v4 (F1, lam 1), v6 (small), v7 (F1, lam 2): unitriangular on (4, 6, 7)
v4 = vec([1, 1, 0, 1], [1, 1, 0, 0, 1]); v7 = vec([1, 1, 0, 2], [1, 1, 0, 0, 2])
v6 = vec([int(x) for x in SMALL[6][0]], [int(x) for x in SMALL[6][1]])
print("v4", v4, "v6", v6, "v7", v7, "restriction to (4,6,7):", [[v.get(c, 0) for c in (4, 6, 7)] for v in (v4, v6, v7)])
