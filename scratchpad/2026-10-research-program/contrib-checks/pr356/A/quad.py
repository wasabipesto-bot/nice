"""Referee A, PR 356: exact checks of the local comparison (own code, exact rationals only).

Part 1: the quadratic family Y = u + a t + h t^2/2, F = a + h t (the controls of check.py), decided by the
record's definition (an intersection whose fast length is at least d(slope at its left end)), with the
crossing s = (-a + sqrt(D))/h handled as alpha + beta*sqrt(D) exactly.
Part 2: mutants that must fail, each with an exact instance.
"""
from fractions import Fraction as Q


def d(a):
    return Q(31, 100) + Q(3, 10) / a


def left(a):
    return 1 - a * d(a)


def right(a):
    return 1 - a * (1 - d(a))


def accept(a, u, z):
    return u <= left(a) + z or u >= right(a) - z


def sign_sqrt(alpha, beta, D):
    """sign of alpha + beta*sqrt(D), D >= 0, exact."""
    if beta == 0:
        return (alpha > 0) - (alpha < 0)
    # compare alpha with -beta*sqrt(D)
    if beta > 0:
        if alpha >= 0:
            return 1 if (alpha > 0 or D > 0) else 0
        # alpha<0: sign of beta^2 D - alpha^2
        t = beta * beta * D - alpha * alpha
        return (t > 0) - (t < 0)
    if alpha <= 0:
        return -1 if (alpha < 0 or D > 0) else 0
    t = alpha * alpha - beta * beta * D
    return (t > 0) - (t < 0)


def long_quad(a, h, u):
    """returns (long1, long2) by the record's definition, exact."""
    def Y(t):
        return u + a * t + h * t * t / 2
    # first intersection [0, min(s1,1)); s1 >= d(a) iff Y(d(a)) <= 1 (Y increasing on [0,1])
    long1 = Y(d(a)) <= 1
    if not Y(1) > 1:          # no crossing in [0,1) (a crossing at t = 1 ends the unit)
        return long1, False
    # crossing s1 in (0,1): h s^2/2 + a s - (1-u) = 0; condition phi(s1) >= 0 with
    # phi(s) = (69/100 - s)(a + h s) - 3/10  ( <=> 1 - s >= d(F(s)) since F(s) > 0 )
    c = Q(69, 100)
    if h == 0:
        s = (1 - u) / a
        phi = (c - s) * (a + h * s) - Q(3, 10)
        return long1, phi >= 0
    D = a * a + 2 * h * (1 - u)
    P, R = -a / h, 1 / h          # s = P + R sqrt(D)
    # phi(s) = -h s^2 + (c h - a) s + c a - 3/10
    alpha = -h * (P * P + R * R * D) + (c * h - a) * P + c * a - Q(3, 10)
    beta = -h * 2 * P * R + (c * h - a) * R
    return long1, sign_sqrt(alpha, beta, D) >= 0


def part1():
    cases = changed = 0
    for j in range(40, 61):
        a = Q(j, 60)
        for k in range(-3, 4):
            h = Q(k, 60)
            if not (Q(2, 3) <= a + h <= 1):
                continue
            eps = abs(h)
            us = {left(a), right(a), 1 - a - h / 2, 1 - a * d(a) - h * d(a) ** 2 / 2}
            us |= {Q(i, 100) for i in range(100)}
            for u in us:
                assert 0 <= u < 1
                l1, l2 = long_quad(a, h, u)
                assert not (l1 and l2)
                hit = l1 or l2
                assert accept(a, u, -2 * eps) <= hit <= accept(a, u, 2 * eps), (a, h, u)
                changed += hit != accept(a, u, 0)
                cases += 1
    print("part1: quadratic cases", cases, "changed from zero-margin tangent test", changed)
    # the notes' zero-margin failure
    a, h = Q(3, 4), Q(1, 40)
    u = left(a)
    l1, l2 = long_quad(a, h, u)
    print("zero-margin example: u =", u, "accept(0) =", accept(a, u, 0), "long =", (l1, l2))
    # crossing time bracket for that example: Y(39/100) vs 1
    Y = lambda t: u + a * t + h * t * t / 2
    print("  Y(39/100) =", Y(Q(39, 100)), "< 1:", Y(Q(39, 100)) < 1, "; Y(2/5) > 1:", Y(Q(2, 5)) > 1)
    # degenerate cases by hand, h = 0
    for a in (Q(2, 3), Q(1)):
        print("  a =", a, ": u=left", long_quad(a, 0, left(a)), "u=right", long_quad(a, 0, right(a)),
              "u=1-a (crossing at t=1)", long_quad(a, 0, 1 - a), "u=0", long_quad(a, 0, Q(0)))


def piecewise_long(u, a, eps, lead, F, delta, closed=False, strict=False):
    """Y(t) = u + a t + lead*eps*min(1, t/delta) (lead = +-1), F constant. Record definition, exact.
    closed: cell taken closed [r, r+d] (mutant); strict: r + d < 1 required (mutant)."""
    def Y(t):
        return u + a * t + lead * eps * min(Q(1), t / delta)

    def cross(level):  # the t in [0,1] with Y(t) = level, or None; Y strictly increasing
        if Y(Q(0)) > level or Y(Q(1)) < level:
            return None
        t1 = (level - u - lead * eps) / a
        if t1 >= delta:
            return t1
        return (level - u) / (a + lead * eps / delta)
    dd = d(F)
    res = []
    for r in [Q(0)] + [x for x in [cross(Q(1))] if x is not None and x > 0]:
        m = 0 if r == 0 else 1
        if strict:
            room = r + dd < 1
        else:
            room = r + dd <= 1
        if not room:
            res.append(False)
            continue
        end = Y(r + dd)
        res.append(end < m + 1 if closed else end <= m + 1)
    return any(res)


def part2():
    # M1: margin eps instead of 2 eps, general Model (F is not tied to Y'): a = 2/3, eps = 1/20, F = a + eps
    a, eps = Q(2, 3), Q(1, 20)
    F = a + eps
    delta = Q(1, 10)
    assert a - eps / delta > 0  # strictly increasing for lead = -1
    bad = []
    for lead in (1, -1):
        for i in range(0, 2000):
            u = Q(i, 2000)
            hit = piecewise_long(u, a, eps, lead, F, delta)
            ok2 = accept(a, u, -2 * eps) <= hit <= accept(a, u, 2 * eps)
            assert ok2, ("2eps fails", lead, u)
            if not (accept(a, u, -eps) <= hit <= accept(a, u, eps)):
                bad.append((lead, u, hit))
    print("M1 (margin eps): violations", len(bad), "first", bad[:1], "last", bad[-1:])
    # M2: closed cell (Icc) at eps = 0, linear Y, u = left(a)
    for a in (Q(2, 3), Q(3, 4), Q(1)):
        u = left(a)
        print("M2 closed cell, a =", a, "u = left: accept(0) =", accept(a, u, 0),
              "Long(Ico) =", piecewise_long(u, a, Q(0), 1, a, Q(1)),
              "Long(Icc) =", piecewise_long(u, a, Q(0), 1, a, Q(1), closed=True))
    # M3: strict room r + d < 1 at u = right(a), eps = 0
    for a in (Q(2, 3), Q(3, 4), Q(1)):
        u = right(a)
        print("M3 strict room, a =", a, "u = right: accept(0) =", accept(a, u, 0),
              "Long(<=) =", piecewise_long(u, a, Q(0), 1, a, Q(1)),
              "Long(<) =", piecewise_long(u, a, Q(0), 1, a, Q(1), strict=True))
    # M4: eps <= 1/20 dropped: second sufficient case is vacuous once right(a) + 2 eps > 1
    worst = max((1 - right(Q(j, 600))) / 2 for j in range(400, 601))
    print("M4: right(a)+2eps > 1 for every a in [2/3,1] once eps >", worst,
          "; t = 1-d-eps in [0,1] needs eps <=", 1 - Q(19, 25))
    # exact margins of the comparison (paper): first test 1 + (3/10)/F0 <= 29/20 ... report worst factors
    # necessity needs eps + a|d(F)-d(a)| <= eps (1 + (3/10)/F) <= eps (1 + (3/10)/(2/3)) on both tests
    print("necessity margin factor (times eps) at most", 1 + Q(3, 10) / Q(2, 3), "(Lean uses 2)")


if __name__ == "__main__":
    part1()
    part2()
