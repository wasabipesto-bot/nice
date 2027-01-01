# Referee A, PR 318: own exact checks (standard library only; exact rationals throughout).
# (b) corner mean (Lean's differenceTest, C4.88) against the area average over the parent square;
# (e) the obstruction with a multiplier that reads a fine digit; mutants; own reproduction of the
# contributed control counts.  Size limit: every loop below is bounded by the explicit constants.
from fractions import Fraction as Q
from itertools import product
from math import floor, ceil
import random

MAXCELLS = 4000          # size limit: no test grid with more than this many cells is built

def cx(a, b=0): return (Q(a), Q(b))
def add(x, y): return (x[0]+y[0], x[1]+y[1])
def sub(x, y): return (x[0]-y[0], x[1]-y[1])
def mul(x, y): return (x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0])
def sc(q, x): return (q*x[0], q*x[1])
ZERO = cx(0)
ROOTS = (cx(1), cx(0, 1), cx(-1), cx(0, -1))

def fract(x): return x - floor(x)

# ---- Lean's objects, written from the printed definitions ----
def window(xi, N):                      # Ico ceil(N*1/2 - xi) ceil(N*(1/2+1/4) - xi)
    return range(ceil(N*Q(1, 2)-xi), ceil(N*Q(3, 4)-xi))
def sample(xi, N, j): return (j+xi)/N
def curve(R, t): return (R*t**2, R*t**3)
def digits(R, t): c = curve(R, t); return (floor(c[0]), floor(c[1]))
def torus(z): return (fract(z[0]), fract(z[1]))
def insquare(z): return 0 <= z[0] < 1 and 0 <= z[1] < 1
def address(P, z): return (max(floor(P*z[0]), 0), max(floor(P*z[1]), 0))   # .toNat
def differenceTest(b, m, phi, z):
    P = b**max(m-1, 0)                  # natural subtraction m - 1
    if not insquare(z): return ZERO
    u = address(P, z)
    s = ZERO
    for a in product(range(b), repeat=2):
        s = add(s, phi(((a[0]+b*u[0])/Q(P*b), (a[1]+b*u[1])/Q(P*b))))
    return sub(phi(z), sc(Q(1, b*b), s))
def empirical(N, xi, g):
    W = list(window(xi, N))
    s = ZERO
    for j in W: s = add(s, g(sample(xi, N, j)))
    return sc(Q(1, len(W)), s), len(W)

# ---- independent area average: exact integral of a step function over the parent square ----
def area_avg_step(cellval, B, lo, side):
    """cellval(k1,k2): value on the half-open cell [k/B,(k+1)/B)^2.  Integrate over the square
    [lo1, lo1+side) x [lo2, lo2+side) by exact interval intersection, divide by side^2."""
    tot = ZERO
    for k1 in range(B):
        ov1 = min(lo[0]+side, Q(k1+1, B)) - max(lo[0], Q(k1, B))
        if ov1 <= 0: continue
        for k2 in range(B):
            ov2 = min(lo[1]+side, Q(k2+1, B)) - max(lo[1], Q(k2, B))
            if ov2 <= 0: continue
            tot = add(tot, sc(ov1*ov2, cellval(k1, k2)))
    return sc(1/(side*side), tot)

def parent_of(z, side):
    """Lower-left corner of the half-open parent square of the given side containing z,
    found by search, not by floor."""
    n = int(round(1/side))
    c = [None, None]
    for ax in (0, 1):
        for k in range(n):
            if k*side <= z[ax] < (k+1)*side: c[ax] = k*side
    return tuple(c)

rng = random.Random(318)
VALS = [cx(1), cx(-1), cx(0, 1), cx(0, -1), cx(0), cx(Q(1, 2), Q(-1, 2)), cx(Q(-3, 5), Q(4, 5))]

def part_b(out):
    out.append("== (b) corner mean versus area average ==")
    nflat = npts = 0
    for b, m in [(2, 1), (2, 2), (2, 3), (3, 1), (3, 2), (4, 1), (4, 2), (5, 1), (5, 2), (7, 1), (6, 2)]:
        B = b**m
        if B*B > MAXCELLS: continue
        for trial in range(3):
            table = {(k1, k2): rng.choice(VALS) for k1 in range(B) for k2 in range(B)}
            phi = lambda z, t=table, B=B: t[(floor(B*z[0]), floor(B*z[1]))] if insquare(z) else cx(99)
            side = Q(1, b**(m-1))
            P = b**(m-1)
            # every parent: Lean's average at a point of that parent vs exact area average
            for u in product(range(P), repeat=2):
                lo = (u[0]*side, u[1]*side)
                z = lo                                     # the parent's own corner (boundary point)
                lean_avg = sub(phi(z), differenceTest(b, m, phi, z))
                area = area_avg_step(lambda k1, k2: table[(k1, k2)], B, lo, side)
                assert lean_avg == area, (b, m, u)
                nflat += 1
            # special points: grid lines, cell corners, just below 1, zero
            pts = [(Q(0), Q(0)), (Q(B-1, B), Q(B-1, B)), (1-Q(1, B*B*7), Q(1, B)), (Q(1, b), Q(1, B)),
                   (Q(2, B) if B > 2 else Q(1, 2), Q(1, 3)), (Q(1, 2), Q(1, 2))]
            for _ in range(20):
                pts.append((Q(rng.randrange(0, B*B*3), B*B*3), Q(rng.randrange(0, B*B*3), B*B*3)))
            for z in pts:
                lo = parent_of(z, side)
                area = area_avg_step(lambda k1, k2: table[(k1, k2)], B, lo, side)
                assert differenceTest(b, m, phi, z) == sub(phi(z), area), (b, m, z)
                npts += 1
    out.append(f"flat tests: {nflat} parents and {npts} points (boundary, corners, 0, just below 1): corner mean == area average, all exact")

    # tests that are NOT flat at b^-m: they differ
    b, m = 3, 2; B = b**m; P = b**(m-1); side = Q(1, P)
    lin = lambda z: cx(z[0])
    z = (Q(4, 9), Q(1, 2)); lo = parent_of(z, side)
    lean_avg = sub(lin(z), differenceTest(b, m, lin, z))
    area = (lo[0]+side/2, Q(0))
    out.append(f"phi = z1 (not flat), b=3 m=2 z={z}: corner mean {lean_avg[0]} vs area mean {area[0]}; difference {area[0]-lean_avg[0]} = 1/(2b^m) = {Q(1, 2*B)}")
    assert area[0]-lean_avg[0] == Q(1, 2*B)
    # flat at b^(m+1) only: sign of the finer digit, even b
    b, m = 2, 2; B = b**m; P = b**(m-1); side = Q(1, P)
    fine = lambda z: cx((-1)**floor(b*B*z[0]))
    z = (Q(1, 16), Q(0)); lo = parent_of(z, side)
    lean_avg = sub(fine(z), differenceTest(b, m, fine, z))
    area = area_avg_step(lambda k1, k2: cx((-1)**k1), b*B, lo, side)
    out.append(f"phi = (-1)^floor(b^(m+1) z1) (flat at b^(m+1) only), b=2 m=2: corner mean {lean_avg} vs area mean {area}")
    assert lean_avg != area
    # other half-open convention: constant on (k/B,(k+1)/B]  (ceiling - 1)
    b, m = 3, 2; B = 9; side = Q(1, 3)
    table = {(k1, k2): cx(0) for k1 in range(B) for k2 in range(B)}
    table[(2, 2)] = cx(1)                      # a cell of the parent (0,0), next to the corner of parent (1,1)
    upper = lambda z: table[(ceil(B*z[0])-1, ceil(B*z[1])-1)]
    z = (Q(1, 2), Q(1, 2))                     # parent (1,1) = [1/3,2/3)^2
    lean_avg = sub(upper(z), differenceTest(b, m, upper, z))
    area = area_avg_step(lambda k1, k2: table[(k1, k2)], B, (Q(1, 3), Q(1, 3)), side)
    out.append(f"phi constant on upper-right-closed cells (b=3, m=2, parent (1,1)): corner mean {lean_avg} vs area mean {area} -> {'equal' if lean_avg == area else 'DIFFER'}")
    # m = 0 (natural subtraction): parent of side b covers the torus; Lean's corners are a/b
    b = 3
    const = lambda z: cx(Q(2, 7))
    out.append(f"m = 0, b=3, flat (hence constant) phi: differenceTest = {differenceTest(b, 0, const, (Q(1, 2), Q(1, 5)))} (degenerate, consistent); m>=1 in the range by split_gap")
    # a test constant on parents: f vanishes identically
    b, m = 3, 2; P = b**(m-1)
    tabp = {(u1, u2): rng.choice(VALS) for u1 in range(P) for u2 in range(P)}
    par = lambda z: tabp[(floor(P*z[0]), floor(P*z[1]))]
    allzero = all(differenceTest(b, m, par, (Q(x, 27), Q(y, 27))) == ZERO for x in range(27) for y in range(27))
    out.append(f"mutant 'test constant on parents' (b=3,m=2, 729 points): differenceTest identically zero: {allzero} (left side 0: the mutant cannot fail; room, not a pass)")

def part_e(out):
    out.append("== (e) the obstruction: a multiplier reading the first fine digit ==")
    for b, m, r, N, xi in [(2, 1, 1, Q(64), Q(0)), (2, 2, 2, Q(257, 2), Q(-1, 3)), (4, 1, 1, Q(200), Q(1, 7)),
                           (4, 2, 1, Q(301), Q(-3)), (6, 1, 2, Q(150), Q(1, 2)), (10, 1, 1, Q(128), Q(-1)),
                           (3, 1, 1, Q(200), Q(0)), (5, 1, 1, Q(200), Q(1, 3)), (3, 2, 1, Q(243), Q(0))]:
        B = b**m; R = b**r
        phi = lambda z: cx((-1)**floor(B*z[0]))
        def g(t):
            z = torus(curve(R, t))
            Ufine = cx((-1)**floor(B*z[0]))          # reads a digit below the prefix: not a function of k
            return mul(Ufine, differenceTest(b, m, phi, z))
        val, n = empirical(N, xi, g)
        # is U a function of k on this sample?
        seen = {}; notfun = False
        for j in window(xi, N):
            t = sample(xi, N, j); k = digits(R, t); s = (-1)**floor(B*torus(curve(R, t))[0])
            if k in seen and seen[k] != s: notfun = True
            seen[k] = s
        # best admissible multiplier: U(k) = conj sign of the class sum (|U| <= 1 on realized pairs)
        cls = {}
        for j in window(xi, N):
            t = sample(xi, N, j); z = torus(curve(R, t)); k = digits(R, t)
            cls[k] = add(cls.get(k, ZERO), differenceTest(b, m, phi, z))
        best = sum((abs(complex(float(v[0]), float(v[1]))) for v in cls.values()))/n
        out.append(f"b={b} m={m} r={r} N={N} xi={xi}: #W={n}, E[U_fine * f] = {val[0]}{'+'+str(val[1])+'i' if val[1] else ''}"
                   f" (float {float(val[0]):.4f}); U_fine not a function of k: {notfun}; best |E U(k) f| over admissible U: {best:.4f}; classes {len(cls)}")

def part_mutants(out):
    out.append("== mutant 'Flat dropped': phi = indicator of the sample points that are not child corners ==")
    for b, m, r, N, xi in [(2, 2, 2, Q(101), Q(1, 3)), (3, 1, 2, Q(97), Q(2, 5)), (4, 2, 1, Q(89), Q(0))]:
        B = b**m; R = b**r
        pts = set(torus(curve(R, sample(xi, N, j))) for j in window(xi, N))
        corner = lambda z: (B*z[0]).denominator == 1 and (B*z[1]).denominator == 1
        S = {z for z in pts if not corner(z)}
        phi = lambda z: cx(1) if z in S else ZERO
        val, n = empirical(N, xi, lambda t: differenceTest(b, m, phi, torus(curve(R, t))))
        out.append(f"b={b} m={m} r={r} N={N} xi={xi}: #W={n}, corner points {len(pts)-len(S)}, left side with U=1: {val[0]}")
    out.append("== mutant 'bounded dropped': a flat phi and U(k)=1 with nonzero left side (then U=M*1 scales it) ==")
    for b, m, r, N, xi in [(2, 2, 2, Q(101), Q(1, 3)), (3, 1, 2, Q(97), Q(2, 5))]:
        B = b**m; R = b**r
        tab = {(k1, k2): rng.choice(VALS) for k1 in range(B) for k2 in range(B)}
        phi = lambda z: tab[(floor(B*z[0]), floor(B*z[1]))]
        val, n = empirical(N, xi, lambda t: differenceTest(b, m, phi, torus(curve(R, t))))
        out.append(f"b={b} m={m} r={r} N={N}: left side {val} != 0: {val != ZERO}")

def part_controls(out):
    out.append("== own reproduction of the contributed control counts (check.py read, not run) ==")
    fine = coarse = vary = nonreal = cases = 0
    for b, m, r, N, xi, const in product((2, 3, 4), (1, 2), (0, 2, 3), (Q(32), Q(113, 2)), (Q(0), Q(-1, 4), Q(-3)), (True, False)):
        B = b**m; R = b**r
        f = (lambda k1, k2: cx(0, 1)) if const else (lambda k1, k2: ROOTS[(k1+2*k2+k1*k2) % 4])
        phi = lambda z: f(floor(B*z[0]), floor(B*z[1]))
        Us = set(); fh = ch = 0
        def g(t):
            nonlocal fh, ch
            k = digits(R, t); z = torus(curve(R, t))
            Us.add(ROOTS[(3*k[0]+k[1]) % 4])
            fh += int((B*z[0]).denominator == 1 or (B*z[1]).denominator == 1)
            ch += int(z[0] == 0 or z[1] == 0)
            return mul(ROOTS[(3*k[0]+k[1]) % 4], differenceTest(b, m, phi, z))
        val, n = empirical(N, xi, g)
        if const: assert val == ZERO
        cases += 1; fine += fh; coarse += ch; vary += int(len(Us) > 1); nonreal += int(val[1] != 0)
    out.append(f"{cases} cases; fine hits {fine}, coarse hits {coarse}, varying multipliers {vary}, nonreal sums {nonreal}; constant tests give 0")
    nchk = 0
    for b, x, h, off in product((2, 7, 29), (2, 4), (1, 7), (-1, 0, 1)):
        G = Q(b)**x; R = Q(b)**(3*x); N = Q(3*h*G*R+off, 3)
        H = floor((1/G)/(R/N))
        assert H == h-(1 if off < 0 else 0) and H*R/N <= 1/G < (H+1)*R/N
        nchk += 1
    out.append(f"steps = floor(G^-1/beta) checks: {nchk} passed (H = h - [offset<0], H*beta <= 1/G < (H+1)*beta)")

if __name__ == "__main__":
    out = []
    part_b(out); part_e(out); part_mutants(out); part_controls(out)
    print("\n".join(out))

# (e2) which digit the notes' multiplier reads: for even b, floor(b^m z1) mod 2 is the parity of the LAST
# (i-th) digit of t^2, not of the first digit after the prefix (they coincide only for m = 1).  A multiplier
# reading only the first fine digit (m >= 2) is constant on parents and does not give the value one.
def part_e2():
    out = ["== (e2) multiplier reading the first fine digit only (m >= 2) =="]
    for b, m, r, N, xi in [(2, 2, 2, Q(257, 2), Q(-1, 3)), (4, 2, 1, Q(301), Q(-3)), (2, 3, 1, Q(401), Q(1, 5))]:
        B = b**m; R = b**r
        phi = lambda z: cx((-1)**floor(B*z[0]))
        def g(t):
            z = torus(curve(R, t))
            first = floor(b*z[0])                      # digit r+1 of t^2
            return mul(cx((-1)**first), differenceTest(b, m, phi, z))
        val, n = empirical(N, xi, g)
        out.append(f"b={b} m={m} r={r} N={N}: E[(-1)^(digit r+1) * f] = {val[0]} (float {float(val[0]):.4f}), #W={n}")
    return out

if __name__ == "__main__":
    print("\n".join(part_e2()))
