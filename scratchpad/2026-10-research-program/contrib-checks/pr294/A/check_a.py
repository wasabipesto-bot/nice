"""Referee A, pull request 294: own checks (standard library only).

Exact rationals everywhere except the trigonometric sums of part 5, which use
double precision with the error bound stated in the output.
Size limit: every loop is bounded by MAXWORK below (assertion before each run).
"""
import cmath
import math
import sys
from fractions import Fraction as Q
from itertools import product

MAXWORK = 3 * 10**8
PI2_LO = Q(98696044, 10**7)   # pi^2 = 9.86960440108... ; lower bound
PI2_HI = Q(98696045, 10**7)   # upper bound
assert PI2_LO < math.pi**2 < PI2_HI


def out(*a):
    print(*a)
    sys.stdout.flush()


def floor_q(x):
    return x.numerator // x.denominator


def frac(x):
    return x - floor_q(x)


def ceil_q(x):
    return -((-x.numerator) // x.denominator)


# ---------- part 1: length_bounds, H = floor(Y/8), Y >= 16 ----------
def part1():
    worst = Q(0)
    arg = None
    n = 0
    for den in (1, 2, 3, 7, 1000):
        for num in range(16 * den, 400 * den + 1):
            Y = Q(num, den)
            H = floor_q(Y / 8)
            assert H > 0 and Y <= 16 * H and 8 * H <= Y
            assert H <= Y   # used in strips for B*H <= B*Y
            r = Y / H
            if r > worst:
                worst, arg = r, Y
            n += 1
    # sharper fact: Y < 8H + 8 <= 12H once H >= 2
    out(f"part1: {n} rational Y in [16,400]: H>0, Y<=16H, 8H<=Y all hold; "
        f"max Y/H = {worst} ({float(worst):.6f}) at Y = {arg}; sup is 12 (Y -> 24-), never 16")


# ---------- part 2: simplify_bound with pi^2 factored out ----------
def part2():
    n = 0
    worst = Q(0)
    for S in (0, 1, 7, 100):
        for H in range(1, 40):
            for Y in [Q(k, 4) for k in range(1, 64 * H + 1, 5)]:
                if not (0 < Y <= 16 * H):
                    continue
                for e in (Q(0), Y**-1 / 3, Y**-1):
                    lhs = Q(1, 4 * H) * (S + 2 * (H * (S * e)))
                    mid = Q(S, 4) * (Q(1, H) + 2 * e)
                    rhs = Q(9, 2) * S / Y
                    assert lhs == mid and mid <= rhs
                    if S and lhs / rhs > worst:
                        worst = lhs / rhs
                    n += 1
    out(f"part2: {n} cases: (1/(4H))(S+2H*S*eps) == (S/4)(1/H+2eps) <= (9/2)S/Y "
        f"(pi^2 factored out); max lhs/rhs = {worst} (equality at Y = 16H, eps = 1/Y)")


# ---------- part 3: closeTo against circle distance ----------
def close_to(B, delta, x):
    # exists integer a with |x - a/B| <= delta; a within a safe range
    lo = floor_q((x - delta) * B) - 1
    hi = ceil_q((x + delta) * B) + 1
    return any(abs(x - Q(a, B)) <= delta for a in range(lo, hi + 1))


def circle_dist(B, x):
    # distance in R/Z from x to the subgroup (1/B)Z/Z
    y = frac(B * x)
    return min(y, 1 - y) / B


def part3():
    n = 0
    wrap = 0
    for B in range(1, 13):
        for k in range(0, 4 * B * 31 + 1):
            x = Q(k, 4 * B * 31)   # includes 0, a/B exactly, values near 1
            if x >= 1:
                continue
            for delta in (Q(0), Q(1, 4 * B * 31), Q(1, 8 * B), Q(1, 2 * B), Q(3, 5 * B)):
                a = close_to(B, delta, x)
                b = circle_dist(B, x) <= delta
                assert a == b, (B, x, delta)
                if a and x > 1 - delta:
                    wrap += 1
                # the same for the unreduced value x + 3 (invariance)
                assert close_to(B, delta, x + 3) == a
                n += 1
    out(f"part3: {n} cases (B=1..12, x in [0,1) on a rational mesh incl. exact a/B, "
        f"delta incl. 0 and exact ties): closeTo == circle distance <= delta; "
        f"{wrap} hits only through a = B (wrap-around)")


# ---------- part 4: generic strips on exact product samples (modes vanish) ----------
def part4():
    worst = Q(0)
    winfo = None
    cases = 0
    simult = 0
    for B, Y, wfac in product((1, 2, 3, 5), (Q(16), Q(20), Q(239, 10), Q(24), Q(33), Q(64)),
                              (Q(1), Q(1, 4))):
        L = ceil_q(B * Y)              # B*Y <= L
        n = L + 1                      # every nonzero k with |k|<=L has a component != 0 mod n
        delta = wfac * 4 / (B * Y)     # B*delta <= 4/Y (equality for wfac = 1)
        for al, be in ((Q(0), Q(0)), (delta, Q(1, 3)), (-delta, delta), (Q(1, 2 * n), Q(1, 7))):
            assert n * n <= MAXWORK
            xs = [frac(Q(u, n) + al) for u in range(n)]
            ys = [frac(Q(v, n) + be) for v in range(n)]
            hx = [close_to(B, delta, x) for x in xs]
            hy = [close_to(B, delta, y) for y in ys]
            cx, cy = sum(hx), sum(hy)
            union = n * n - (n - cx) * (n - cy)
            both = cx * cy
            simult += both > 0
            S = n * n
            # strips: union <= 9 pi^2 S / Y (use lower bound of pi^2: stronger test)
            assert union <= 9 * PI2_LO * S / Y
            # one coordinate alone is smaller than the union when the other hits
            assert union >= max(cx * n, cy * n)
            r = union * Y / (PI2_LO * S)
            if r > worst:
                worst, winfo = r, (B, Y, wfac, al, be)
            cases += 1
    out(f"part4: {cases} product samples (all nonzero modes in the box vanish exactly, eps=0): "
        f"union count <= 9 pi^2 #s/Y in every case; {simult} with simultaneous hits counted once; "
        f"largest count*Y/(pi^2 #s) = {float(worst):.4f} at (B,Y,width factor,shifts) = {winfo}")


# ---------- part 5: curve samples, modes computed in double precision ----------
def window(xi, N):
    return range(ceil_q(N / 2 - xi), ceil_q(3 * N / 4 - xi))


def part5():
    out("part5: curve samples z_j = ({R t^2}, {R t^3}), t = (j+xi)/N, window [1/2,3/4)")
    for R, N, xi, B, Y in ((Q(10007), Q(80000), Q(1, 3), 1, Q(16)),
                           (Q(10007), Q(80000), Q(-5, 7), 1, Q(16)),
                           (Q(65537, 3), Q(160001, 2), Q(2, 9), 1, Q(20)),
                           (Q(10007), Q(80000), Q(1, 3), 2, Q(16))):
        J = list(window(xi, N))
        S = len(J)
        L = ceil_q(B * Y)
        work = S * ((2 * L + 1) ** 2 + 4)
        assert work <= MAXWORK, work
        zs = []
        for j in J:
            t = (j + xi) / N
            zs.append((frac(R * t * t), frac(R * t * t * t)))
        # mode bound: max over nonzero |k|_inf <= L of |sum e(k.z)| / S
        e1 = [[cmath.exp(2j * math.pi * k * float(z[0])) for k in range(-L, L + 1)] for z in zs]
        e2 = [[cmath.exp(2j * math.pi * k * float(z[1])) for k in range(-L, L + 1)] for z in zs]
        eps = 0.0
        for a in range(2 * L + 1):
            for b in range(2 * L + 1):
                if a == L and b == L:
                    continue
                s = 0j
                for r1, r2 in zip(e1, e2):
                    s += r1[a] * r2[b]
                eps = max(eps, abs(s) / S)
        err = 4 * S * 1e-15        # bound on the double-precision error of each |sum|/S times S
        delta = 4 / (B * Y)        # the largest width strips allows: B*delta = 4/Y
        count = sum(1 for (x, y) in zs if close_to(B, delta, x) or close_to(B, delta, y))
        cx = sum(1 for (x, _) in zs if close_to(B, delta, x))
        cy = sum(1 for (_, y) in zs if close_to(B, delta, y))
        hyp = eps + err / S <= 1 / float(Y)
        bound = 9 * PI2_LO * S / Y
        ok = count <= bound
        out(f"  R={R} N={N} xi={xi} B={B} Y={Y} L={L}: #s={S}, eps={eps:.5f} "
            f"(error < {err / S:.1e}; hypothesis eps<=1/Y {'holds' if hyp else 'FAILS'}), "
            f"union={count} (x {cx}, y {cy}), 9pi^2#s/Y={float(bound):.1f}, "
            f"ratio count*Y/(pi^2#s)={float(count * Y / (PI2_LO * S)):.3f}, "
            f"{'bound holds' if ok else 'BOUND FAILS'}")
        assert ok


# ---------- part 6: record parameters at the smallest admissible size ----------
def part6():
    c = Q(1, 5)
    g = Q(100, 50001)
    assert 100 * g < min(c, 1 - 4 * c)
    T = ceil_q(100 / g)
    i = d = T
    b = 10 * d
    assert d <= b // 10
    m = floor_q(c * i)
    gi = g * i
    lb = math.log10(b)
    expN = (1 - c + 6 * g) * d
    out(f"part6: c=1/5, gamma=100/50001: 100*gamma={100 * g} < 1/5; T=ceil(100/gamma)={T}; "
        f"smallest i=d={i}, b={b}; m={m}; gamma*i={gi}")
    out(f"  fine: y=gamma*i/2={gi / 2} >= 4; B*delta = b^(-{gi / 2}) = 4/b^y / 4 (a quarter of the "
        f"permitted width); bound 9pi^2 b^(-{gi / 2}) ~ 10^({math.log10(9 * math.pi**2) - float(gi / 2) * lb:.1f})")
    out(f"  coarse: y=gamma*i={gi}; B*delta = 4 b^(-{gi}) = 4/b^y (the permitted width exactly); "
        f"bound ~ 10^({math.log10(9 * math.pi**2) - float(gi) * lb:.1f})")
    out(f"  sample: N >= b^({expN}) ~ 10^({float(expN) * lb:.0f}) (log10 in double precision, "
        f"relative error < 1e-12)")
    out(f"  gamma < 1/500 always, so ceil(100/gamma) >= 50001 and b >= 10*d >= 500010")
    # ceiling and cutoff: B*Y <= b^m * b^(gamma i) <= D <= 2D (exact in exponents)
    out(f"  cutoff: fine B*Y = b^(m+{gi / 2}) <= b^(m+{gi}) <= D = ceil(b^(m+gamma i)) <= 2D; "
        f"coarse B*Y = b^({gi}) <= b^(m+{gi}); eps = b^(-5 gamma i) = b^(-{5 * gi}) <= b^(-y)")


# ---------- part 7: product samples where the bound is below one (Y > 9 pi^2) ----------
def part7():
    worst = Q(0)
    winfo = None
    cases = 0
    for B, Y, wfac in product((1, 2, 3), (Q(89), Q(100), Q(128), Q(1001, 5), Q(400)), (Q(1), Q(1, 4))):
        L = ceil_q(B * Y)
        n = L + 1
        delta = wfac * 4 / (B * Y)
        for al, be in ((Q(0), Q(0)), (delta, Q(1, 3)), (-delta, delta), (Q(1, 2 * n), Q(1, 7))):
            assert 2 * n * 20 <= MAXWORK
            xs = [frac(Q(u, n) + al) for u in range(n)]
            ys = [frac(Q(v, n) + be) for v in range(n)]
            cx = sum(close_to(B, delta, x) for x in xs)
            cy = sum(close_to(B, delta, y) for y in ys)
            S = n * n
            union = S - (n - cx) * (n - cy)
            bound = 9 * PI2_LO * S / Y
            assert bound < S and union <= bound
            r = union * Y / (PI2_LO * S)
            if r > worst:
                worst, winfo = r, (B, Y, wfac, al, be)
            cases += 1
    out(f"part7: {cases} product samples with 9 pi^2/Y < 1 (Y = 89 to 400, eps = 0 exactly): "
        f"union <= 9 pi^2 #s/Y in every case; largest count*Y/(pi^2 #s) = {float(worst):.4f} "
        f"at {winfo}; the generic argument's own constant at these Y is (1/2)(Y/H + 2Y eps) <= 6 here")


if __name__ == "__main__":
    part1()
    part2()
    part3()
    part4()
    part6()
    if len(sys.argv) > 1 and sys.argv[1] == "curve":
        part5()
    if len(sys.argv) > 1 and sys.argv[1] == "large":
        part7()
