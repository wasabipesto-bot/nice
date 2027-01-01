"""Referee B, PR 336: own exact checks of the area/corner identification (standard library, exact rationals).

Objects rebuilt from the recorded Lean definitions (PTOrtho nodes/point, PCGrid combine, DCAddress address,
DCResidual average/residual, DCMesh differenceTest, PSCells Flat/InSquare) and the contributed definitions
(side = [j/P,(j+1)/P), tile = side x side, mean = set integral / area). The integral is computed independently
of the children: on a refinement of level L = lcm(P, Q)*K with K = 3, each fine cell lies in one Q-cell of the
test, its value is read at the cell's midpoint, times the exact cell area 1/L^2.
"""
import sys
from fractions import Fraction as Fr
from math import floor, lcm

LIMIT = 400_000  # size limit: fine cells per call
K = 3


def val(Q, i, j):
    """A nonconstant complex test flat at level Q; 'wild' (huge, index-dependent) off the square."""
    if not (0 <= i < Q and 0 <= j < Q):
        return (10**9 + 7 * i, -10**9 + 11 * j)
    return ((3 * i + 7 * j + i * j) % 17 - 8, (5 * i * i + 2 * j) % 13 - 6)


def phi(Q, z):
    return val(Q, floor(Q * z[0]), floor(Q * z[1]))


def cadd(x, y):
    return (x[0] + y[0], x[1] + y[1])


def cscale(x, s):
    return (x[0] * s, x[1] * s)


def average(P, b, Q, u):
    """DCResidual.average P b phi u: sum over a in nodes b of phi(point (P*b) (combine b u a)), over b^2."""
    if b == 0:
        return (Fr(0), Fr(0))
    s = (0, 0)
    for a1 in range(b):
        for a2 in range(b):
            z = (Fr(a1 + b * u[0], P * b), Fr(a2 + b * u[1], P * b))
            s = cadd(s, phi(Q, z))
    return cscale(s, Fr(1, b * b))


def area_mean(P, Q, u, norm_power=2):
    """(integral over tile P u of phi) / area; norm_power=1 is the mutant 'divide by 1/P'."""
    L = lcm(P, Q) * K
    r = L // P
    assert r * r <= LIMIT
    s = (0, 0)
    for f1 in range(u[0] * r, (u[0] + 1) * r):
        for f2 in range(u[1] * r, (u[1] + 1) * r):
            # midpoint (2f+1)/(2L); floor(Q*mid) = (Q*(2f+1))//(2L)
            s = cadd(s, val(Q, (Q * (2 * f1 + 1)) // (2 * L), (Q * (2 * f2 + 1)) // (2 * L)))
    integral = cscale(s, Fr(1, L * L))
    return cscale(integral, Fr(P ** norm_power))


def address(P, z):
    return (max(floor(P * z[0]), 0), max(floor(P * z[1]), 0))  # Int.toNat


def in_square(z):
    return 0 <= z[0] < 1 and 0 <= z[1] < 1


def residual(P, b, Q, z):
    if not in_square(z):
        return (Fr(0), Fr(0))
    a = average(P, b, Q, address(P, z))
    p = phi(Q, z)
    return (p[0] - a[0], p[1] - a[1])


def frac(x):
    return x - floor(x)


def main():
    out = []
    # 1. identification at the notes' sizes b = 2..5, m = 1..3, P = b^(m-1), test flat at P*b.
    parents = corners = fails = 0
    wrongnorm = 0
    for b in range(2, 6):
        for m in range(1, 4):
            P = b ** (m - 1)
            for u1 in range(P):
                for u2 in range(P):
                    A = average(P, b, b ** m, (u1, u2))
                    M = area_mean(P, b ** m, (u1, u2))
                    parents += 1
                    corners += b * b
                    fails += (A != M)
                    # the notes' negative control: divide by the child area 1/(Pb)^2
                    Mchild = cscale(M, Fr(b * b))
                    wrongnorm += (Mchild != A)
    out.append(f"1 identification, b=2..5, m=1..3: parents {parents}, corners {corners}, failures {fails}; "
               f"divide-by-child-area differs on {wrongnorm} of {parents}")
    # 2. general P (not a power of b), b = 1..4, P = 1..6, every node (zero and final addresses included)
    tot = bad = 0
    for b in range(1, 5):
        for P in range(1, 7):
            for u1 in range(P):
                for u2 in range(P):
                    tot += 1
                    bad += (average(P, b, P * b, (u1, u2)) != area_mean(P, P * b, (u1, u2)))
    out.append(f"2 identification, b=1..4, P=1..6, all nodes: {tot} parents, failures {bad} (b = 1 included)")
    # 3. mutants
    # 3a normalisation 1/P in place of 1/P^2
    n = nf = nfP1 = 0
    for b in range(2, 5):
        for P in range(1, 6):
            for u1 in range(P):
                for u2 in range(P):
                    A = average(P, b, P * b, (u1, u2))
                    M1 = area_mean(P, P * b, (u1, u2), norm_power=1)
                    n += 1
                    if M1 != A:
                        nf += 1
                    elif P == 1:
                        nfP1 += 1
    out.append(f"3a mean with 1/P: differs on {nf} of {n}; equal on {nfP1} (all at P = 1, i.e. m = 1)")
    # 3b neighbouring parent u + (1, 0)
    n = nf = wild = 0
    for b in range(2, 5):
        for P in range(1, 6):
            for u1 in range(P):
                for u2 in range(P):
                    A = average(P, b, P * b, (u1, u2))
                    Mn = area_mean(P, P * b, (u1 + 1, u2))
                    n += 1
                    nf += (Mn != A)
                    wild += (u1 + 1 == P)
    out.append(f"3b neighbouring parent: differs on {nf} of {n} ({wild} of them leave the square: test unconstrained)")
    # 3c test flat only at a level Q that P*b does not divide into (Q not a divisor of P*b)
    n = nf = 0
    for b in range(2, 5):
        for P in range(1, 5):
            for Q in (P * b + 1, 2 * P * b, P * b * b):
                for u1 in range(P):
                    for u2 in range(P):
                        n += 1
                        nf += (average(P, b, Q, (u1, u2)) != area_mean(P, Q, (u1, u2)))
    out.append(f"3c flat only at Q in {{Pb+1, 2Pb, Pb^2}}: corner mean differs from area mean on {nf} of {n} parents")
    # 3d closed tiles: a point on an internal child line lies in two closed children; floor membership breaks
    P, b = 3, 2
    x = Fr(1, P * b)  # first internal child line
    closed_members = [j for j in range(P * b) if Fr(j, P * b) <= x <= Fr(j + 1, P * b)]
    half_open = [j for j in range(P * b) if Fr(j, P * b) <= x < Fr(j + 1, P * b)]
    out.append(f"3d closed sides at P*b=6, x=1/6: in closed sides {closed_members}, in half-open sides {half_open}, "
               f"floor(6x)={floor(6 * x)}")
    # area of a closed tile equals that of the half-open one (boundary null): the integral is unchanged, but the
    # parent assigned to a point on a parent line changes. Count on samples below.
    # 3e m = 0 in at_torus: Flat(b^0) = constant test; differenceTest b 0 = residual(1, b, .)
    okm0 = 0
    for b in range(2, 5):
        for zz in [(Fr(0), Fr(0)), (Fr(1, 3), Fr(5, 7)), (Fr(999, 1000), Fr(1, 2))]:
            r = residual(1, b, 1, zz)
            M = area_mean(1, 1, (0, 0))
            p = phi(1, zz)
            okm0 += (r == (p[0] - M[0], p[1] - M[1]))
            # flat at b only (the level (b^(0-1))*b = b): still the identity at P = 1
            r2 = residual(1, b, b, zz)
            M2 = area_mean(1, b, (0, 0))
            p2 = phi(b, zz)
            okm0 += (r2 == (p2[0] - M2[0], p2[1] - M2[1]))
    out.append(f"3e m = 0 (P = b^(0-1) = 1): identity holds in {okm0} of 18 cases (flat at 1 and flat at b)")
    # 4. sample identity (at_torus / five integrand) on small shifted grids: residual form = area form pointwise
    samp = diff = childline = parentline = 0
    wrong_parent = 0
    for (b, m, i) in [(2, 1, 3), (3, 2, 4), (4, 2, 3), (2, 3, 5), (3, 1, 2)]:
        P = b ** (m - 1)
        R = b ** (i - m)
        for N in (40, 64, 81):
            for xi in (Fr(0), Fr(1, 3), Fr(1, 7), Fr(1, 2)):
                j0 = floor(Fr(N, 2) - xi) - 1
                for j in range(j0, j0 + N):
                    t = (j + xi) / N
                    if not (Fr(1, 2) <= t < Fr(3, 4)):
                        continue
                    z = (frac(R * t * t), frac(R * t ** 3))
                    samp += 1
                    rform = residual(P, b, b ** m, z)
                    u = address(P, z)
                    M = area_mean(P, b ** m, u)
                    p = phi(b ** m, z)
                    aform = (p[0] - M[0], p[1] - M[1])
                    diff += (rform != aform)
                    onc = any((c * P * b).denominator == 1 for c in z)
                    onp = any((c * P).denominator == 1 and c != 0 for c in z)
                    childline += onc
                    parentline += onp
                    if onp:
                        # closed-tile / left-lower convention: the parent to the left or below
                        u2 = tuple(a - 1 if ((c * P).denominator == 1 and c != 0) else a for a, c in zip(u, z))
                        M2 = area_mean(P, b ** m, u2)
                        wrong_parent += (M2 != M)
    out.append(f"4 sample points {samp}: residual form != area form at {diff}; on a child line {childline}, "
               f"on an internal parent line {parentline}; left/lower parent gives another mean at {wrong_parent}")
    # 5. every point of the half-step lattice (lines, corners, zero and final addresses, top/right limits)
    pts = bad = oncorner = 0
    for (b, m) in [(3, 2), (2, 3), (4, 2)]:
        P, Q = b ** (m - 1), b ** m
        for x in range(2 * Q):
            for y in range(2 * Q):
                z = (Fr(x, 2 * Q), Fr(y, 2 * Q))
                pts += 1
                oncorner += (x % (2 * b) == 0 and y % (2 * b) == 0)
                rform = residual(P, b, Q, z)
                M = area_mean(P, Q, address(P, z))
                p = phi(Q, z)
                bad += (rform != (p[0] - M[0], p[1] - M[1]))
        # just below and at the right edge of the last parent: the point 1 - eps lies in the final parent
        e = Fr(1, 10 ** 6)
        assert address(P, (1 - e, 1 - e)) == (P - 1, P - 1)
    out.append(f"5 lattice points {pts} (parent corners {oncorner}): residual form != area form at {bad}")
    print("\n".join(out))


if __name__ == "__main__":
    sys.setrecursionlimit(1000)
    main()
