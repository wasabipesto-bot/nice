# Referee B: local (p-adic, p | g) feasibility of each in-table quadruple outside the eleven and the residuals,
# versus quadruples for which the sample found a real digit. Feasible locally: some v = v_p(m) in 1..6 and x mod p^(v+3)
# with min(v_p(x^2), v) = v_p(g), min(v_p(x^3), v) = v_p(d), Q x^3/g = u mod p^v for u = +-t, and, if p | Q,
# A = (Q x^3/g - u)/m prime to p for some unit cofactor of m (i.e. (Q x^3/g - u) has p-valuation exactly v).
# Also parity: if Q even (u must make A odd) or g odd with u odd forcing m odd: checked by the 2-adic case when 2 | Q.
import sys
sys.path.insert(0, '.')
from gen import TABLE, CLASSES, RESID
from math import gcd
def vp(n, p):
    if n == 0: return 99
    c = 0
    while n % p == 0: n //= p; c += 1
    return c
seen = set()
for fn in sys.argv[1:]:
    for l in open(fn):
        f = l.split()
        if f[11] == '1': seen.add(tuple(int(w) for w in f[5:9]))
quads = sorted(q for q in TABLE if (q[0], q[2], q[3]) not in CLASSES and (q[0], q[2], q[3]) not in RESID)
def feasible(g, d, Q, t):
    p = {3: 3, 4: 2, 7: 7, 8: 2, 9: 3}[g]
    jg, jd = vp(g, p), vp(d, p)
    for v in range(1, 7):
        mod = p ** (v + 4)
        for x in range(0, mod, 1):
            if min(2 * vp(x, p), v) != jg or min(3 * vp(x, p), v) != jd: continue
            for u in (t, -t):
                val = Q * x ** 3 // g - u
                # m = p^v * w, w unit; need p^v | val (val mod p^v depends on x mod p^(v+jg), fine)
                if vp(val % mod, p) < v and val % mod != 0: continue
                if Q % p == 0:
                    # A = val/m must be prime to p: v_p(val) == v exactly (val known mod p^(v+4))
                    if vp(val % mod, p) != v: continue
                return True
        # also 2-adic parity when g odd: if 2 | Q then A odd requires v2(QX/g - u) = v2(m)
    return False
infeas = [q for q in quads if not feasible(*q)]
print("in-table quadruples outside eleven+residuals:", len(quads))
print("locally infeasible at the prime of g:", len(infeas))
print("feasible:", len(quads) - len(infeas), "of which sampled with a real digit:", len([q for q in quads if q in seen and q not in infeas]))
print("feasible but not sampled:", [q for q in quads if q not in infeas and q not in seen])
print("sampled but called infeasible (would be a bug):", [q for q in infeas if q in seen])
