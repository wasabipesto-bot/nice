# Independent brute force for (W*) and (W): every subset Y of [0, B) with |Y| >= 2 (so only tiny parameters);
# X = the largest class of valid x with equal window vectors on Y (W*), resp. equal to the window of x = 0 (W).
import sys
from itertools import combinations
def run(b, s, e):
    L = 2 * s + e; U = b ** (s + e); B = b ** s
    def w(x, y):
        return ((x * B + y) ** 3 // b ** L) % B
    xs = range(U // b, U)
    tab = {x: [w(x, y) for y in range(B)] for x in xs}
    P = b ** (L + s)
    cub = {x: [((x * B + y) ** 3) % P for y in range(B)] for x in xs}
    w0 = [w(0, y) for y in range(B)]
    bs = bw = bc = bp = 0
    for k in range(2, B + 1):
        for Y in combinations(range(B), k):
            cl = {}
            cc = {}
            pc = {}
            nw = 0
            for x in xs:
                key = tuple(tab[x][y] for y in Y)
                cl[key] = cl.get(key, 0) + 1
                k2 = tuple(cub[x][y] for y in Y)
                cc[k2] = cc.get(k2, 0) + 1
                pc.setdefault(key, set()).add(k2)
                if all(tab[x][y] == w0[y] for y in Y):
                    nw += 1
            m = max(cl.values())
            if m >= 2: bs = max(bs, m * k)
            m2 = max(cc.values())
            mp = max(len(v) for v in pc.values())
            if mp >= 2: bp = max(bp, mp * k)
            if m2 >= 2: bc = max(bc, m2 * k)
            if nw >= 2: bw = max(bw, nw * k)
    print('b=%d s=%d e=%d: (W*) best %d, (W) best %d, (C*) best %d, pure-carry best %d' % (b, s, e, bs, bw, bc, bp), flush=True)
for a in sys.argv[1:]:
    b, s, e = map(int, a.split(','))
    run(b, s, e)
