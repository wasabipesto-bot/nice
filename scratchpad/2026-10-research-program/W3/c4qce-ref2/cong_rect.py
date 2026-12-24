# Rectangles on which the CONCLUSION of Lemma S (n^3 = y^3 mod b^(L+s)) holds for every pair, but which
# contain a pair violating (S1)-(S3), hence lie in no separated family (Lemma T0's gloss read literally).
# For each base given: all valid x, all y in [0, B); for each violating congruent pair (x0, y0) the greedy
# maximal rectangles X = {x : cong(x, y0)}, Y = {y : cong(x, y) for all x in X} and the dual.
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pinned import params, join_window

def S_ok(b, s, e, x, y):
    return (x ** 3) % (b ** e) == 0 and (3 * x * x * y) % (b ** (s + e)) == 0 and (3 * x * y * y) % (b ** (2 * s + e)) == 0

for b in [int(a) for a in sys.argv[1:]]:
    L, s, e = params(b)
    U, B = b ** (s + e), b ** s
    mod = b ** (L + s)
    cy = {}
    for x in range(U // b, U):
        n0 = x * B
        cy[x] = frozenset(y for y in range(B) if ((n0 + y) ** 3 - y ** 3) % mod == 0)
    cx = {}
    for x, ys in cy.items():
        for y in ys:
            cx.setdefault(y, set()).add(x)
    bad = [(x, y) for x, ys in cy.items() for y in ys if not S_ok(b, s, e, x, y)]
    best = (0, None); best2 = (0, None)
    for (x0, y0) in bad:
        X = cx[y0]
        Y = frozenset.intersection(*[cy[x] for x in X])
        if len(X) * len(Y) > best[0]:
            best = (len(X) * len(Y), ('X=cong(.,y0)', len(X), len(Y), x0, y0))
        Y2 = cy[x0]
        X2 = set.intersection(*[cx[y] for y in Y2])
        if len(X2) * len(Y2) > best[0]:
            best = (len(X2) * len(Y2), ('Y=cong(x0,.)', len(X2), len(Y2), x0, y0))
        # two-column rectangles through (x0, y0)
        for y1 in cy[x0]:
            if y1 != y0:
                X3 = cx[y0] & cx[y1]
                if len(X3) > best2[0]:
                    best2 = (len(X3), (x0, y0, y1))
    xs = sorted(set(x for x, _ in bad)); ys = sorted(set(y for _, y in bad))
    # do the windows agree on the violating pairs (they must, by the congruence)?
    wok = all(join_window(b, x, y) == join_window(b, 0, y) for (x, y) in bad[:200])
    print('b=%d s=%d e=%d: violating congruent pairs %d, distinct x %d, distinct y %d; first x %s; first y %s; windows equal on them: %s; largest rectangle through one: %s; largest two-column one: %s rows %s'
          % (b, s, e, len(bad), len(xs), len(ys), xs[:6], ys[:6], wok, best, best2[0], best2[1]), flush=True)
