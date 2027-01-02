"""Referee B, PR 356: (1) the controls of check.py with my own exact evaluator; (2) changes that must fail,
each with an exact instance of the abstract hypotheses `Model`; (3) random exact models for the unchanged
`comparison` and for the two changes expected to hold (e <= 1/20 dropped; e up to 1/2).
All arithmetic in Fractions; sqrt only through exact sign tests.
"""
import random
from fractions import Fraction as C
from math import floor


def d(a):
    return C(31, 100) + C(3, 10) / a


def acc(a, u, z):
    return u <= 1 - a * d(a) + z or u >= 1 - a * (1 - d(a)) - z


def sgn(v):
    return (v > 0) - (v < 0)


def sign_lin_sqrt(alpha, beta, sigma):
    if sigma == 0 or beta == 0:
        return sgn(alpha)
    if alpha == 0 or sgn(alpha) == sgn(beta):
        return sgn(beta) if alpha == 0 else sgn(alpha)
    l, r = alpha * alpha, beta * beta * sigma
    return 0 if l == r else (sgn(alpha) if l > r else sgn(beta))


# ---------- (1) quadratic model Y = u + a t + h t^2/2, F = a + h t (u in [0,1)), my own evaluator ----------
def hit_quad(a, h, u):
    c0 = u + a * d(a) + h * d(a) ** 2 / 2 <= 1          # r = 0 : Y(d(a)) <= 1
    if u + a + h / 2 < 1:                                # no crossing in [0,1]
        return c0, False
    # phi(t) = t + d(a+ht) - 1, increasing on [0,1] since |h| <= 1/20 and a+ht >= 2/3
    phi = lambda t: t + d(a + h * t) - 1
    if phi(0) > 0:
        return c0, False
    if phi(1) <= 0:
        return c0, True
    # root t* in (0,1) of h t^2 + (a - 0.69h) t + 0.3 - 0.69a = 0 ; condition r <= t*  <=>  Y(t*) >= 1
    if h == 0:
        ts = C(69, 100) - C(3, 10) / a
        return c0, u + a * ts >= 1
    B = a - C(69, 100) * h
    D = B * B - 4 * h * (C(3, 10) - C(69, 100) * a)
    cands = []
    for sg in (1, -1):
        p, qq = -B / (2 * h), C(sg) / (2 * h)            # t = p + qq sqrt(D)
        if sign_lin_sqrt(p, qq, D) > 0 and sign_lin_sqrt(p - 1, qq, D) < 0:
            cands.append((p, qq))
    assert len(cands) == 1
    p, qq = cands[0]
    # Y(t) - 1 = u - 1 + a t + h t^2/2 with t^2 = p^2 + qq^2 D + 2 p qq sqrt(D)
    al = u - 1 + a * p + h * (p * p + qq * qq * D) / 2
    be = a * qq + h * p * qq
    return c0, sign_lin_sqrt(al, be, D) >= 0


def controls():
    cases = changed = 0
    bad = 0
    for j in range(40, 61):
        a = C(j, 60)
        for k in range(-3, 4):
            h = C(k, 60)
            if not C(2, 3) <= a + h <= 1:
                continue
            dd = d(a)
            us = {1 - a * dd, 1 - a * (1 - dd), 1 - a - h / 2, 1 - a * dd - h * dd * dd / 2}
            us |= {C(i, 100) for i in range(100)}
            for u in us:
                f, s = hit_quad(a, h, u)
                hit = f or s
                if f and s:
                    bad += 1
                e = abs(h)
                if not (acc(a, u, -2 * e) <= hit <= acc(a, u, 2 * e)):
                    bad += 1
                changed += hit != acc(a, u, 0)
                cases += 1
    print(f"[controls] quadratic cases {cases}, hit != accept(0): {changed}, failures of the 2e comparison: {bad}")
    a, h = C(3, 4), C(1, 40)
    u = 1 - a * d(a)
    print(f"[controls] shortcut example a=3/4 h=1/40 u={u}: accept(0)={acc(a,u,0)} hit={any(hit_quad(a,h,u))}")
    # the crossing time there: solve u + a r + h r^2/2 = 1 -> report bounds by bisection
    lo, hi = C(0), C(1)
    for _ in range(60):
        mid = (lo + hi) / 2
        if u + a * mid + h * mid * mid / 2 >= 1:
            hi = mid
        else:
            lo = mid
    print(f"[controls]   crossing in [{float(lo):.6f},{float(hi):.6f}], first cell shorter than d(a)={float(d(a)):.4f}")


# ---------- (2) piecewise linear models ----------
class PL:
    """Y piecewise linear through (t_k, y_k), t_0 = 0 < ... < t_K = 1, extended linearly beyond [0,1];
    F piecewise constant: F(t) = fv[k] on [t_k, t_(k+1)) and F(1) = fv[-1]."""

    def __init__(self, ts, ys, fv):
        self.ts, self.ys, self.fv = ts, ys, fv

    def Y(self, t):
        ts, ys = self.ts, self.ys
        if t <= ts[0]:
            k = 0
        elif t >= ts[-1]:
            k = len(ts) - 2
        else:
            k = max(i for i in range(len(ts) - 1) if ts[i] <= t)
        return ys[k] + (ys[k + 1] - ys[k]) * (t - ts[k]) / (ts[k + 1] - ts[k])

    def F(self, t):
        if t >= 1:
            return self.fv[-1]
        k = max(i for i in range(len(self.ts) - 1) if self.ts[i] <= t)
        return self.fv[k]

    def model(self, a, e, lo=C(2, 3)):
        ts, ys = self.ts, self.ys
        ok = all(ys[i + 1] > ys[i] for i in range(len(ys) - 1))          # continuous, strictly increasing
        ok &= ys[-1] <= ys[0] + 1                                          # span
        ok &= all(lo <= f <= 1 for f in self.fv) and lo <= a <= 1          # slopes, ref
        ok &= all(abs(f - a) <= e for f in self.fv)                        # drift
        ok &= all(abs(y - (ys[0] + a * t)) <= e for t, y in zip(ts, ys))   # affine (max at breakpoints)
        return ok

    def crossings(self):
        out = []
        ts, ys = self.ts, self.ys
        for k in range(len(ts) - 1):
            for m in range(floor(ys[k]), floor(ys[k + 1]) + 1):
                if ys[k] <= m <= ys[k + 1]:
                    t = ts[k] + (m - ys[k]) * (ts[k + 1] - ts[k]) / (ys[k + 1] - ys[k])
                    out.append(t)
        return sorted(set(out))

    def long(self, variant="lean"):
        cands = [C(0)] + [r for r in self.crossings() if r > 0]
        for r in cands:
            D = d(self.F(r))
            end = {"strict": r + D < 1, "noend": True}.get(variant, r + D <= 1)
            lvl = floor(self.Y(r)) + 1
            fl = self.Y(r + D) < lvl if variant == "icc" else self.Y(r + D) <= lvl
            if end and fl:
                return True
        return False


def line(u, a, e=C(0), f=None):
    return PL([C(0), C(1)], [u, u + a], [a if f is None else f])


def mutants():
    print("[mutants] each: Model holds exactly; the changed statement is evaluated")
    # M1: shift e instead of 2e in the lower bound
    a, f, e = C(7, 10), C(17, 25), C(1, 50)
    eta = C(1, 1000)
    u = C(46, 100)
    m1 = PL([C(0), eta, C(1)], [u, u + a * eta + e, u + a + e], [f, f])
    print(f"  M1 shift e (not 2e): Model={m1.model(a, e)} accept(-e)={acc(a,u,-e)} hit={m1.long()} "
          f"accept(-2e)={acc(a,u,-2*e)}  -> changed statement fails" if acc(a, u, -e) and not m1.long() else "  M1 ??")
    # M2: closed interval [r, r+d] in Long (tie u = 1 - a d(a), straight line, e = 0)
    for a in (C(2, 3), C(3, 4), C(1)):
        u = 1 - a * d(a)
        L = line(u, a)
        print(f"  M2 Icc, a={a}: Model={L.model(a, 0)} accept(0)={acc(a,u,0)} hit(Ico)={L.long()} hit(Icc)={L.long('icc')}")
    # M3: r + d < 1 strict (tie u = 1 - a(1-d))
    for a in (C(2, 3), C(3, 4), C(1)):
        u = 1 - a * (1 - d(a))
        L = line(u, a)
        print(f"  M3 strict end, a={a}: accept(0)={acc(a,u,0)} hit(<=)={L.long()} hit(<)={L.long('strict')}")
    # M4: r + d <= 1 dropped (Y continued linearly beyond the unit)
    a = C(3, 4)
    u = 1 - a * (1 - d(a)) - C(1, 100)
    L = line(u, a)
    print(f"  M4 end condition dropped, a={a}, u=right-1/100: accept(0)={acc(a,u,0)} hit={L.long()} hit(noend)={L.long('noend')}")
    # M5: slope floor 2/3 lowered to 2/5 (F = a = 2/5, u = 0)
    a = C(2, 5)
    L = line(C(0), a)
    print(f"  M5 slopes >= 2/5: Model(lo=2/5)={L.model(a, 0, C(2,5))} accept(0)={acc(a,C(0),0)} hit={L.long()} d(a)={d(a)}")
    # M5b: the floor below which r = 0 can never succeed: d(a) <= 1 iff a >= 10/23
    print(f"  M5b d(10/23)={d(C(10,23))} (=1): for a < 10/23 the lower bound fails at u=0 as in M5")
    # M6: drift constant 16/b lowered to 3/b: q = 2/3, x = b/8, b = 1000: |F(1)-F(0)| > 3/b ?
    b, x = 1000, 125
    # F(t) = (2/3)((x+t)/b)^(-1/3); F(0) = 4/3 exactly; F(1) = (2/3)(b/(x+1))^(1/3)
    # F(0) - F(1) > 3/b  <=>  (b/(x+1))^(1/3) < 2 - 9/(2b)  <=>  b/(x+1) < (2 - 9/(2b))^3
    lhs, rhs = C(b, x + 1), (2 - C(9, 2 * b)) ** 3
    print(f"  M6 drift 3/b at q=2/3, b=1000, x=125: b/(x+1)={float(lhs):.6f} < (2-9/(2b))^3={float(rhs):.6f}: {lhs < rhs}"
          " -> Model(...)(3/b) fails (drift exceeds 3/b)")
    # same with 32/(9b) (my constant): F(0)-F(1) <= 32/(9b) <=> b/(x+1) >= (2 - 16/(3b))^3
    print(f"  M6b drift 32/(9b) there: holds = {C(b, x+1) >= (2 - C(16, 3*b))**3}")


def random_models(N, emax, seed, variant="lean", lo=C(2, 3)):
    rnd = random.Random(seed)
    fails = tested = 0
    worst = None
    while tested < N:
        a = C(rnd.randint(2000, 3000), 3000)
        e = C(rnd.randint(0, int(emax * 1000)), 1000)
        K = rnd.randint(1, 5)
        ts = sorted({C(0), C(1)} | {C(rnd.randint(1, 999), 1000) for _ in range(K)})
        u = C(rnd.randint(0, 999), 1000) + rnd.randint(-2, 2)
        ys = [u] + [u + a * t + C(rnd.randint(-1000, 1000), 1000) * e for t in ts[1:]]
        flo, fhi = max(lo, a - e), min(C(1), a + e)
        fv = [flo + (fhi - flo) * C(rnd.randint(0, 100), 100) for _ in ts[:-1]]
        M = PL(ts, ys, fv)
        if not M.model(a, e, lo):
            continue
        tested += 1
        uu = ys[0] - floor(ys[0])
        h = M.long(variant)
        if not (acc(a, uu, -2 * e) <= h <= acc(a, uu, 2 * e)):
            fails += 1
            worst = (a, e, ts, ys, fv)
    return tested, fails, worst


if __name__ == "__main__":
    controls()
    mutants()
    for emax, note in ((C(1, 20), "e <= 1/20 (the statement)"), (C(1, 2), "e up to 1/2 (e <= 1/20 dropped)")):
        t, f, w = random_models(20000, emax, 356, "lean")
        print(f"[random] {note}: models {t}, failures of comparison {f}")
    # adversarial one-parameter family for the factor 2: the M1 construction over a grid of (a, f, e, u)
    worst = C(0)
    for ai in range(0, 21):
        a = C(2, 3) + C(ai, 60)
        for ei in range(1, 11):
            e = C(ei, 200)
            f = max(C(2, 3), a - e)
            for ui in range(0, 1001):
                u = C(ui, 1000)
                eta = C(1, 10 ** 6)
                M = PL([C(0), eta, C(1)], [u, u + a * eta + e, u + a + e], [f, f])
                if not M.model(a, e):
                    continue
                if not M.long():
                    # how far inside the test is u: needed shift (left side only)
                    need = (1 - a * d(a) - u) / e
                    worst = max(worst, need)
    print(f"[adversarial M1 family] largest (left(a) - u)/e with hit = 0: {float(worst):.4f} (must be < 2)")
