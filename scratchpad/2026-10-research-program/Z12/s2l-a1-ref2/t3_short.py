# t3_short.py -- second referee of S2L-A1: Lemma 13 (short-block envelope) by enumeration at a toy size:
# the spacing claim (each cell of side b^-m holds <= 1 pair y = b^j0 x), the fibre claim, and the bound
#   sum_(theta, a) L(x) <= e^(2 sqrt2 G/b) 2^(r0/2) (4 + ln b)^(2m) b^(r*),
# with a mutant m -> m - 1 for the spacing. Own program, pure Python, exact rationals for the points.
import cmath, math, random, sys
from fractions import Fraction as Fr
from math import gcd

TAU = 2 * math.pi
random.seed(7)

def phi_abs(f, x):
    b = len(f)
    return abs(sum(f[z] * cmath.exp(-1j * TAU * x * z) for z in range(b))) / b

def run(b, w, G, Q, d, r0_positions, out, mode='random'):
    # masks for positions [w, G) of the two words: phased (random beta) except r0_positions (non-phased, random)
    masks = {}
    for j in (2, 3):
        for i in range(w, G):
            if (j, i) in r0_positions:
                masks[(j, i)] = [cmath.exp(1j * TAU * random.random()) * (0.3 + 0.7 * random.random()) for _ in range(b)]
            else:
                if mode == 'random':
                    be = random.random()
                elif mode == 'one':   # chi = 1 everywhere off T
                    be = 0.0
                else:                 # aligned with one point x* of the sum: L(x*) = 1 off T
                    be = None
                xi = cmath.exp(1j * TAU * random.random())
                masks[(j, i)] = (xi, be)
    r0 = len(r0_positions)
    qs0 = [q for q in range(Q, 2 * Q) if gcd(q, b) == 1]
    xstar = ((b ** w * Fr(1, qs0[0])) % 1, (b ** w * Fr(1, qs0[0]) + Fr(1, 2 ** d) * (d > 0)) % 1)
    for key, val in list(masks.items()):
        if isinstance(val, tuple):
            xi, be = val
            if be is None:
                j, i = key
                be = float((b ** (i - w) * xstar[0 if j == 2 else 1]) % 1)
            masks[key] = [xi * cmath.exp(1j * TAU * be * z) for z in range(b)]
    m = 0
    while b ** m < 8 * Q * Q * 2 ** d:
        m += 1
    assert m <= (G - w) / 2, (m, G, w)
    qs = [q for q in range(Q, 2 * Q) if gcd(q, b) == 1]
    thetas = []
    for q in qs:
        for U2 in range(q):
            for U3 in range(q):
                if gcd(gcd(U2, U3), q) == 1:
                    thetas.append((Fr(U2, q), Fr(U3, q)))
    D = 2 ** d
    pts = []
    for th in thetas:
        for a2 in range(D):
            for a3 in range(D):
                x2 = (b ** w * th[0] + Fr(a2, D)) % 1
                x3 = (b ** w * th[1] + Fr(a3, D)) % 1
                pts.append((th, x2, x3))
    # total sum of L
    cache = {}
    def fac(j, i, x):
        key = (j, i, x)
        if key not in cache:
            cache[key] = phi_abs(masks[(j, i)], float((b ** (i - w) * x) % 1))
        return cache[key]
    total = 0.0
    for th, x2, x3 in pts:
        v = 1.0
        for i in range(w, G):
            v *= fac(2, i, x2) * fac(3, i, x3)
        total += v
    # blocks and r*
    nblocks = (G - w) // m
    best = None
    for jb in range(nblocks):
        j0 = jb * m
        rs = sum(1 for (j, i) in r0_positions if w + j0 <= i < w + j0 + m)
        if best is None or rs < best[1]:
            best = (j0, rs)
    j0, rstar = best
    # spacing: cells of side b^-m for y = b^j0 x, and the mutant with m - 1
    def max_cell(mm):
        cells = {}
        for th, x2, x3 in pts:
            y2 = (b ** j0 * x2) % 1; y3 = (b ** j0 * x3) % 1
            key = (math.floor(y2 * b ** mm), math.floor(y3 * b ** mm))
            cells.setdefault(key, set()).add((y2, y3))
        return max(len(s) for s in cells.values())
    # y determines theta
    ymap = {}
    ok_theta = True
    for th, x2, x3 in pts:
        y = ((b ** j0 * x2) % 1, (b ** j0 * x3) % 1)
        if y in ymap and ymap[y] != th:
            ok_theta = False
        ymap[y] = th
    bound = math.exp(2 * math.sqrt(2) * G / b) * 2 ** (r0 / 2) * (4 + math.log(b)) ** (2 * m) * b ** rstar
    out.append(f"[{mode}] b={b} w={w} G={G} Q={Q} d={d} r0={r0}: #theta={len(thetas)} #points={len(pts)} m={m} blocks={nblocks} j0={j0} r*={rstar}; "
               f"sum L = {total:.4f}; bound = {bound:.1f}; ratio {total/bound:.2e}; max pairs per cell (m) = {max_cell(m)}; "
               f"(MUTANT m-1) = {max_cell(m-1)}; y determines theta: {ok_theta}")
    return total, bound

if __name__ == "__main__":
    out = []
    # b = 14 (l = 7), b = 22 (l = 11); w = 1
    run(14, 1, 9, 4, 0, set(), out)
    run(14, 1, 9, 4, 2, set(), out)
    run(14, 1, 9, 8, 2, {(2, 3)}, out)
    run(14, 1, 9, 8, 3, {(2, 3), (3, 6)}, out)
    run(14, 1, 11, 16, 3, {(3, 2)}, out)
    run(22, 1, 9, 8, 3, set(), out)
    run(22, 1, 9, 16, 2, {(2, 5), (3, 5)}, out)
    # worst-case non-phased everywhere in [w, G) (r0 = all): bound carries 2^(r0/2) b^(r*)
    run(14, 1, 9, 4, 2, {(j, i) for j in (2, 3) for i in range(1, 9)}, out)
    for mode in ('one', 'aligned'):
        run(14, 1, 9, 4, 2, set(), out, mode)
        run(14, 1, 9, 8, 3, {(2, 3), (3, 6)}, out, mode)
        run(14, 1, 11, 16, 3, {(3, 2)}, out, mode)
        run(22, 1, 9, 16, 2, {(2, 5), (3, 5)}, out, mode)
    print("\n".join(out))
