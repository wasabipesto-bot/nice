# reading B, T2: classify every long end of the data file
import sys
from math import gcd
from collections import Counter

CLASSES = {(2,1,8),(2,4,4),(3,1,9),(4,1,8),(4,1,16),(4,2,16),(5,1,25),(6,1,36),(7,1,49),(8,1,64),
           (9,1,27),(9,1,54),(9,2,27),(9,2,54),(9,3,27)}

def sols(x, m, g, bar=10, Qmax=6):
    """all (Q, tau) with Q x^3 = g m A + tau, gcd(Q,A)=1, tau != 0, 2Q+|tau|/g <= bar"""
    X = x ** 3; out = []
    gm = g * m
    for Q in range(1, Qmax + 1):
        r = (Q * X) % gm
        for tau in (r, r - gm):
            if tau == 0: continue
            if 2 * Q + abs(tau) / g > bar: continue
            A = (Q * X - tau) // gm
            if gcd(Q, A) != 1: continue
            out.append((Q, abs(tau), tau))
    return out

if __name__ == '__main__':
    fn = sys.argv[1]
    col = sys.argv[2] if len(sys.argv) > 2 else 'b'
    cnt = Counter(); bad = []; unit = []; byg = Counter(); g10 = []
    for line in open(fn):
        p = line.split()
        if p[0] != 'E': continue
        b = int(p[1]); x = int(p[2]); side = p[3]; e = int(p[4])
        m = b - 1 if col == 'b' else b
        g = gcd(x * x, m)
        byg[g] += 1
        if g == 1:
            unit.append((m, x, side, e)); continue
        if g >= 10:
            g10.append((m, x, side, e, g)); continue
        s = sols(x, m, g)
        cl = sorted({(g, Q, t) for (Q, t, _) in s})
        inT = [c for c in cl if c in CLASSES]
        if not s:
            bad.append((m, x, side, e, g, 'noS'))
        elif not inT:
            bad.append((m, x, side, e, g, 'S-not-in-15', cl))
        for c in inT[:1]:
            cnt[c] += 1
    print('lines by g:', sorted(byg.items()))
    print('g>=10:', len(g10), g10[:20])
    print('unit-digit long ends:', len(unit), unit[:40])
    print('non-unit not satisfying (S)+15:', len(bad))
    for r in bad: print('  ', r)
    print('class counts (first class in table order):')
    for c in sorted(CLASSES): print('  ', c, cnt[c])
