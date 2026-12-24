# Direct check of the best rectangle containing an (L)_p pair found by rect.py, at a small base:
# Y is listed from its local profile sets; then X' = {valid x : (C) holds with every y in Y} is computed DIRECTLY
# from the definition of (C) by scanning every valid x; reported |X'|, |Y|, whether some pair fails (S1)-(S3).
import sys, itertools
from common import params, factor, vp, cong
import rect

def prof_index(P, p, a, s, e, b, n, side):
    v = vp(n, p)
    for i, pr in enumerate(P):
        if side == 'y' and n == 0:
            if pr[0] is None:
                return i
            continue
        if pr[0] != v:
            continue
        if pr[1] is None:
            return i
        if side == 'x':
            k = a - 3 * v
        else:
            k = a - 3 * (v - a * s)
        m = p ** k
        r = (n // p ** v) % m
        if side == 'x':
            r = (pow(b // p ** a, s, m) * r) % m
        if r == pr[1]:
            return i
    raise ValueError

def S_ok(b, s, e, x, y):
    return (x ** 3) % (b ** e) == 0 and (3 * x * x * y) % (b ** (s + e)) == 0 and (3 * x * y * y) % (b ** (2 * s + e)) == 0

def main(b):
    L, s, e = params(b)
    U, B = b ** (s + e), b ** s
    f = factor(b); ps = sorted(f)
    loc = {p: rect.local(b, p, f[p], s, e, U, B) for p in ps}
    best = (0, None)
    for tup in itertools.product(*[loc[p][2] for p in ps]):
        tx = []; txS = []; ty = []
        for p, (A, S) in zip(ps, tup):
            XP, YP, _ = loc[p]
            tx.append(rect.terms(XP, A)); ty.append(rect.terms(YP, S))
            txS.append(rect.terms(XP, [i for i in A if XP[i][1] is None]))
        nx = rect.count(U // b, U, tx); ny = rect.count(0, B, ty)
        if nx >= 2 and ny >= 2 and nx - rect.count(U // b, U, txS) > 0 and nx * ny > best[0]:
            best = (nx * ny, (nx, ny, tup))
    nx, ny, tup = best[1]
    Y = []
    for y in range(B):
        if all(prof_index(loc[p][1], p, f[p], s, e, b, y, 'y') in set(S) for p, (A, S) in zip(ps, tup)):
            Y.append(y)
    X = [x for x in range(U // b, U) if all(cong(b, x, y) for y in Y)]
    nonS = sum(1 for x in X for y in Y if not S_ok(b, s, e, x, y))
    print('b=%d: profile count %d x %d; listed Y %s (%d); direct X\' = {x : (C) with all of Y}: %d; pairs failing (S1)-(S3): %d; first x %s'
          % (b, nx, ny, Y[:6], len(Y), len(X), nonS, X[:6]), flush=True)

if __name__ == '__main__':
    for a in sys.argv[1:]:
        main(int(a))
