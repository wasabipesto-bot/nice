# Element-level maximal rectangles, independent of the classification (only the definitions).
# mode C: edge (x, y) iff (C): (b^s x + y)^3 == y^3 mod b^(L+s).
# mode W: edge (x, y) iff the pinned window of (x, y) equals the window of (0, y)
#         (digits L .. L+s-1 of n^3, n = x b^s + y); "special" pairs are then those where (C) FAILS.
# In mode C "special" pairs are those failing (S1)-(S3) (outside every separated family).
# Every maximal rectangle (X, Y) has Y = intersection of N(x) over X; all closed Y-sets are generated as
# intersections of neighbourhoods. Reported: the largest |X||Y| with |X|, |Y| >= 2; the same among rectangles
# containing a special pair; for mode C also the largest |X||Y| with X nonempty and Y containing a nonzero suffix.
import sys
from common import params

def S_ok(b, s, e, x, y):
    return (x ** 3) % (b ** e) == 0 and (3 * x * x * y) % (b ** (s + e)) == 0 and (3 * x * y * y) % (b ** (2 * s + e)) == 0

def run(b, mode, limit):
    L, s, e = params(b)
    U, B = b ** (s + e), b ** s
    mod = b ** (L + s)
    bound = b ** (s + e / 3)
    win0 = {}
    if mode == 'W':
        for y in range(B):
            win0[y] = (y ** 3 // b ** L) % B
    nb = {}          # x -> bitmask of y
    spec = {}        # x -> bitmask of special y
    for x in range(U // b, U):
        z = x * B
        m = 0
        sp = 0
        for y in range(B):
            n = z + y
            if mode == 'C':
                ok = (n ** 3 - y ** 3) % mod == 0
                if ok:
                    m |= 1 << y
                    if not S_ok(b, s, e, x, y):
                        sp |= 1 << y
            else:
                ok = (n ** 3 // b ** L) % B == win0[y]
                if ok:
                    m |= 1 << y
                    if (n ** 3 - y ** 3) % mod != 0:
                        sp |= 1 << y
        if m:
            nb[x] = m
            spec[x] = sp
    # group x by neighbourhood
    groups = {}
    for x, m in nb.items():
        groups.setdefault(m, []).append(x)
    masks = list(groups)
    closed = set(masks)
    frontier = list(masks)
    while frontier:
        new = []
        for S in frontier:
            for m in masks:
                t = S & m
                if t and t not in closed:
                    closed.add(t)
                    new.append(t)
        frontier = new
        if len(closed) > limit:
            print('b=%d mode=%s: closed sets exceed %d, stopped' % (b, mode, limit), flush=True)
            return
    best = (0, None); bestsp = (0, None); bestnz = (0, None)
    for S in closed:
        ny = bin(S).count('1')
        X = [x for m in masks if m & S == S for x in groups[m]]
        nx = len(X)
        prod = nx * ny
        if nx >= 2 and ny >= 2 and prod > best[0]:
            best = (prod, (nx, ny, X[:3], [y for y in range(B) if S >> y & 1][:4]))
        if nx >= 2 and ny >= 2 and prod > bestsp[0]:
            if any(spec[x] & S for x in X):
                bestsp = (prod, (nx, ny, X[:3], [y for y in range(B) if S >> y & 1][:4]))
        if mode == 'C' and S & ~1 and prod > bestnz[0]:
            bestnz = (prod, (nx, ny))
    print('b=%d s=%d e=%d mode=%s: closed Y-sets %d; max |X||Y| (both>=2) %d ratio %.4f %s; with special pair %d ratio %.4f %s; %s'
          % (b, s, e, mode, len(closed), best[0], best[0] / bound, best[1], bestsp[0], bestsp[0] / bound, bestsp[1],
             ('max with a nonzero suffix %d ratio %.4f %s' % (bestnz[0], bestnz[0] / bound, bestnz[1])) if mode == 'C' else ''),
          flush=True)

if __name__ == '__main__':
    mode = sys.argv[1]
    limit = int(sys.argv[4]) if len(sys.argv) > 4 else 2000000
    for b in range(int(sys.argv[2]), int(sys.argv[3]) + 1):
        run(b, mode, limit)
