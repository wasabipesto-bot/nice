# oddtable.py (W2/P1T level 5): the class bounds of Theorem F (odd level i, b = 2q, parent flip) for every parent class
# (type, w, x, y) and the theta-pair sums; prints for each odd i the least q0 such that every pair sum is >= 0 for every
# q >= q0 (each pair sum is affine in q with slope >= 0, checked), and the binding class.
# type: 'plain' (ord_q(3s) >= i-1), 'special' (3s = 1), or d in 2..i-2 (ord_q(3s) = d).
import sys
from fractions import Fraction as Fr
def Lb(i, o, pat, typ):
    e = 2*i - o
    if pat == 'mix': return 2*max(e, o)
    u = e if pat == '00' else o
    if u >= 3:
        if typ != 'special' and typ != 'plain' and (u - 1) % typ == 0: return 2*u
        return 2*(u + 1)
    if u == 2: return 6
    if u == 1: return 4 if typ == 'special' else 2
    return 0 if typ == 'special' else 2
def F(i, typ, w, x, y, q):
    ev = 2*(i - 1) - w
    E = (ev if x == 0 else w) + (ev if y == 0 else w) + (1 if (x == y and typ != 'special') else 0)
    o = w + x + y
    v = {p: Lb(i, o, p, typ) - 2*i for p in ('00', '11', 'mix')}
    bad = min(v['00'], v['11'])
    A = Fr(q + 1, 2)
    g = min(v['mix'], max(v['00'], v['11']))
    assert g >= 0
    # sum = v_bad*m_bad + (others) >= g*N - (g - v_bad)*m_bad >= g*(q - E) - max(0, g - v_bad)*A
    val = g*(q - E) - max(0, g - bad)*A
    if typ == 'special' and x == y: val = min(val, Fr(0))
    return val
def pairs(i, typ, q):
    out = []
    for w in range(0, 2*i - 3):
        for y in (0, 1):
            out.append(((w, y), F(i, typ, w, 0, y, q) + F(i, typ, w, 1, y, q)))
    return out
def q0(i):
    # every F is affine in q with slope >= 0, or min(affine, 0); so each pair sum is nondecreasing in q once its slope
    # is >= 0 (checked at large q); the least q with sum >= 0 is found by bisection.
    types = ['plain', 'special'] + list(range(2, 2*i))
    worst = (0, None); failing = []
    for typ in types:
        classes = [c for c, _ in pairs(i, typ, 10)]
        for k, cls in enumerate(classes):
            f = lambda q: pairs(i, typ, q)[k][1]
            big = 10**6
            if f(big) < 0 or f(big + 1) < f(big):
                failing.append((typ, cls)); continue
            lo, hi = 5, big
            while lo < hi:
                mid = (lo + hi) // 2
                if f(mid) >= 0: hi = mid
                else: lo = mid + 1
            if lo > worst[0]: worst = (lo, (typ, cls))
    return worst, failing
if __name__ == '__main__':
  for i in map(int, sys.argv[1:]):
    (qq, cls), failing = q0(i)
    ftypes = sorted(set(t for t, _ in failing), key=str)
    print(f"i={i}: q0 = {qq} (binding class {cls}) for all types except those failing for every q: {ftypes}; 12i^2-10i+1 = {12*i*i - 10*i + 1}")
