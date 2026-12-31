# Referee B, PR 302: own checks of the finite product smoother's Fourier form.
# Written from the definitions (C4.84/C4.85 weight, tensor, smooth; C4.81 poly, box, nodes, point),
# not from the contributed check.py. Standard library only. Exact arithmetic in Q(zeta_N) for rational
# points; 80-digit Decimal for irrational points and for the inequalities.
import sys
from fractions import Fraction as Fr
from math import gcd
from decimal import Decimal as Dc, getcontext

getcontext().prec = 80
MAXQ, MAXD, MAXN = 16, 8, 3000  # size limits
ZT = [0, 0]  # zero tests: exact, numeric (80 digits, |x| < 1e-60)


def lcm(*a):
    r = 1
    for x in a:
        r = r * x // gcd(r, x)
    return r


# ---------- exact cyclotomic arithmetic: dict exponent (mod N) -> Fraction ----------
class Cyc:
    __slots__ = ("N", "c")

    def __init__(self, N, c=None):
        assert 0 < N <= MAXN
        self.N = N
        self.c = {} if c is None else {e % N: v for e, v in c.items() if v != 0}

    @staticmethod
    def const(N, v):
        return Cyc(N, {0: Fr(v)})

    @staticmethod
    def e(N, t):  # e(t) for rational t with N*t integral
        t = Fr(t)
        x = t * N
        assert x.denominator == 1, (t, N)
        return Cyc(N, {int(x): Fr(1)})

    def __add__(s, o):
        if not isinstance(o, Cyc):
            o = Cyc.const(s.N, o)
        assert s.N == o.N
        r = dict(s.c)
        for e, v in o.c.items():
            r[e] = r.get(e, 0) + v
        return Cyc(s.N, r)

    __radd__ = __add__

    def __neg__(s):
        return Cyc(s.N, {e: -v for e, v in s.c.items()})

    def __sub__(s, o):
        return s + (-o)

    def __mul__(s, o):
        if not isinstance(o, Cyc):
            o = Fr(o)
            return Cyc(s.N, {e: v * o for e, v in s.c.items()})
        assert s.N == o.N
        r = {}
        N = s.N
        for e1, v1 in s.c.items():
            for e2, v2 in o.c.items():
                k = (e1 + e2) % N
                r[k] = r.get(k, 0) + v1 * v2
        return Cyc(N, r)

    __rmul__ = __mul__

    def conj(s):
        return Cyc(s.N, {-e: v for e, v in s.c.items()})

    def is_zero(s):
        if s.N <= 600:
            ZT[0] += 1
            return reduce_phi(s) == []
        ZT[1] += 1
        return cabs2(s.num()) < Dc(10) ** -120

    def num(s):
        t = trig(s.N)
        re = im = Dc(0)
        for e, v in s.c.items():
            cv = Dc(v.numerator) / Dc(v.denominator)
            re += cv * t[e][0]
            im += cv * t[e][1]
        return (re, im)


_phi = {}


def polydiv_exact(a, b):  # integer polys, low degree first; b monic
    a = list(a)
    q = [0] * (len(a) - len(b) + 1)
    for i in range(len(a) - len(b), -1, -1):
        c = a[i + len(b) - 1]
        q[i] = c
        if c:
            for j, bj in enumerate(b):
                a[i + j] -= c * bj
    assert all(x == 0 for x in a[: len(b) - 1])
    return q


def phi(n):
    if n not in _phi:
        p = [-1] + [0] * (n - 1) + [1]
        for d in range(1, n):
            if n % d == 0:
                p = polydiv_exact(p, phi(d))
        _phi[n] = p
    return _phi[n]


def reduce_phi(x):
    p = phi(x.N)
    deg = len(p) - 1
    a = [Fr(0)] * x.N
    for e, v in x.c.items():
        a[e] += v
    for i in range(len(a) - 1, deg - 1, -1):
        c = a[i]
        if c:
            for j in range(deg + 1):
                a[i - deg + j] -= c * p[j]
    a = a[:deg]
    while a and a[-1] == 0:
        a.pop()
    return a


# ---------- 80-digit trigonometry ----------
def pi_dec():
    def atan_inv(n):
        x = Dc(1) / n
        x2 = x * x
        s, t, k = Dc(0), x, 0
        while True:
            term = t / (2 * k + 1)
            if abs(term) < Dc(10) ** -85:
                break
            s += term if k % 2 == 0 else -term
            t *= x2
            k += 1
        return s
    return 16 * atan_inv(5) - 4 * atan_inv(239)


PI = pi_dec()


def cos_sin(a):  # a Decimal
    two = 2 * PI
    a = a - two * int(a / two)
    if a < 0:
        a += two
    c, s, t, k = Dc(0), Dc(0), Dc(1), 0
    while True:
        if abs(t) < Dc(10) ** -85 and k > 4:
            break
        if k % 4 == 0:
            c += t
        elif k % 4 == 1:
            s += t
        elif k % 4 == 2:
            c -= t
        else:
            s -= t
        k += 1
        t = t * a / k
    return c, s


_trig = {}


def trig(N):
    if N not in _trig:
        _trig[N] = [cos_sin(2 * PI * e / N) for e in range(N)]
    return _trig[N]


def cmul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def cabs2(a):
    return a[0] * a[0] + a[1] * a[1]


def ce(t):  # e(t) numerically, t Decimal
    return cos_sin(2 * PI * t)


# ---------- the objects, from their definitions ----------
def block(N, D, x):  # sum_{a<D} e(a x)
    s = Cyc(N)
    for a in range(D):
        s = s + Cyc.e(N, a * x)
    return s


def weight(N, q, D, x, j):  # |block D (x - j/q)|^2 / D / q, Lean x/0 = 0
    if D == 0 or q == 0:
        return Cyc(N)
    b = block(N, D, Fr(x) - Fr(j, q))
    return (b * b.conj()) * Fr(1, D * q)


def nodes(q):
    return [(a, b) for a in range(q) for b in range(q)]


def smooth_direct(N, q, D, f, z):  # sum over nodes of tensor * f(node)
    s = Cyc(N)
    for j in nodes(q):
        t = weight(N, q, D, z[0], j[0]) * weight(N, q, D, z[1], j[1])
        s = s + t * f[j]
    return s


def tent(D, n, mut=None):
    if mut == "D+1":
        return Fr(max(D + 1 - abs(n), 0), D + 1)
    if mut == "over_q":
        return ("q", max(D - abs(n), 0))
    if D == 0:
        return Fr(0)
    return Fr(max(D - abs(n), 0), D)


def box(L):  # Lean box (L+1): |k|inf <= L
    return [(a, b) for a in range(-L, L + 1) for b in range(-L, L + 1)]


def sampled(N, q, f, k, sign=-1):
    if q == 0:
        return Cyc(N)
    s = Cyc(N)
    for j in nodes(q):
        s = s + f[j] * Cyc.e(N, sign * Fr(k[0] * j[0] + k[1] * j[1], q))
    return s * Fr(1, q * q)


def mult(D, k, q=None, mut=None):
    if mut == "over_q":
        return Fr(max(D - abs(k[0]), 0), q) * Fr(max(D - abs(k[1]), 0), q)
    return tent(D, k[0], mut) * tent(D, k[1], mut)


def coeffs(N, q, D, f, sign=-1, mut=None, L=None):
    L = D if L is None else L
    return {k: sampled(N, q, f, k, sign) * mult(D, k, q, mut) for k in box(L)}


def poly_eval(N, c, z, sign=1):
    s = Cyc(N)
    for k, v in c.items():
        s = s + v * Cyc.e(N, sign * (k[0] * Fr(z[0]) + k[1] * Fr(z[1])))
    return s


# ---------- data on the nodes ----------
def data(name, q, N, D):
    I = Cyc.e(N, Fr(1, 4))
    f = {}
    seed = 12345
    for j in nodes(q):
        x, y = Fr(j[0], q), Fr(j[1], q)
        if name == "const1":
            v = Cyc.const(N, 1)
        elif name == "const2i":
            v = I * 2
        elif name.startswith("char"):
            a, b = name[4:].split(",")
            a = q if a == "q" else int(a)
            b = int(b)
            v = Cyc.e(N, a * x + b * y)
        elif name == "step":
            v = Cyc.const(N, 1 if x < Fr(1, 2) else -1) + I * (1 if y < Fr(1, 2) else Fr(-1, 2))
        elif name == "gauss":
            seed = (seed * 1103515245 + 12345) % (2 ** 31)
            a = (seed >> 8) % 3 - 1
            seed = (seed * 1103515245 + 12345) % (2 ** 31)
            b = (seed >> 8) % 3 - 1
            v = Cyc.const(N, a) + I * b
        elif name == "mix":
            v = Cyc.const(N, 1) + Cyc.e(N, x) * Fr(1, 2)
        elif name == "edge":  # top frequency of the box
            v = Cyc.e(N, (D - 1) * (x - y))
        else:
            raise ValueError(name)
        f[j] = v
    return f


def input_ms(f, q):  # exact: |f_j|^2 rational for these data? compute numerically and exactly-real
    s = Dc(0)
    for v in f.values():
        s += cabs2(v.num())
    return s / (q * q)


DATA = ["const1", "const2i", "char1,0", "char0,1", "char1,-1", "charq,0", "step", "gauss", "mix", "edge"]
out = []


def log(*a):
    print(" ".join(str(x) for x in a), flush=True)


def main():
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    stats = {"pts": 0, "coef": 0}
    worst_ratio = (Dc(0), None)
    worst_ratio_nc = (Dc(0), None)
    # ---------------- as_poly at nodes, off grid, outside the square; q<D included ----------------
    if which in ("all", "poly"):
        fails = 0
        offpts = [(Fr(1, 7), Fr(-2, 5)), (Fr(-711, 100), Fr(1203, 100)), (Fr(37, 5), Fr(-113, 7)),
                  (Fr(1000003, 3), Fr(-999, 11))]
        for D in range(0, 6):
            for q in sorted({0, 1, 2, max(D - 1, 1), D, D + 1, 2 * D, 2 * D + 1}):
                if q > MAXQ:
                    continue
                for dn in DATA:
                    nd = [(Fr(a, max(q, 1)), Fr(b, max(q, 1))) for (a, b) in nodes(q)][:6]
                    groups = [nd + offpts[:1]] + [[z] for z in offpts[1:]]
                    for grp in groups:
                      N = lcm(4, max(q, 1), *[t.denominator for z in grp for t in z])
                      assert N <= MAXN
                      f = data(dn, q, N, D)
                      c = coeffs(N, q, D, f)
                      for z in grp:
                        d1 = smooth_direct(N, q, D, f, z)
                        p1 = poly_eval(N, c, z)
                        stats["pts"] += 1
                        if not (d1 - p1).is_zero():
                            fails += 1
                            log("AS_POLY FAIL", D, q, dn, z)
        log("as_poly exact: points", stats["pts"], "failures", fails)
        # irrational point, 80 digits
        sq2 = Dc(2).sqrt()
        zs = [(sq2, -10 * PI), (Dc(-123456789) / 1000 + sq2, PI)]
        worst = Dc(0)
        cnt = 0
        for D in (1, 2, 3, 4):
            for q in (1, D, 2 * D + 1):
                for dn in DATA:
                    N = lcm(4, q)
                    f = data(dn, q, N, D)
                    fn = {j: v.num() for j, v in f.items()}
                    c = {k: v.num() for k, v in coeffs(N, q, D, f).items()}
                    for z in zs:
                        # direct, numerically
                        def wnum(x, j):
                            b = (Dc(0), Dc(0))
                            for a in range(D):
                                cs = ce(a * (x - Dc(j) / q))
                                b = (b[0] + cs[0], b[1] + cs[1])
                            return cabs2(b) / (D * q)
                        w1 = [wnum(z[0], j) for j in range(q)]
                        w2 = [wnum(z[1], j) for j in range(q)]
                        dr = (Dc(0), Dc(0))
                        for j in nodes(q):
                            t = w1[j[0]] * w2[j[1]]
                            dr = (dr[0] + t * fn[j][0], dr[1] + t * fn[j][1])
                        pr = (Dc(0), Dc(0))
                        for k, v in c.items():
                            cs = ce(k[0] * z[0] + k[1] * z[1])
                            m = cmul(v, cs)
                            pr = (pr[0] + m[0], pr[1] + m[1])
                        e = cabs2((dr[0] - pr[0], dr[1] - pr[1])).sqrt()
                        worst = max(worst, e)
                        cnt += 1
        log("as_poly irrational points (80 digits):", cnt, "comparisons, max |direct - poly| =", "%.3E" % worst)
        # mutants: sign reversed, tent (D+1), tent over q
        for mut in ("both_signs", "sign", "D+1", "over_q"):
            tot = bad = 0
            maxd = Dc(0)
            for D in (1, 2, 3, 4):
                for q in (D, D + 1, 2 * D + 1):
                    for dn in DATA:
                        z = (Fr(1, 7), Fr(-2, 5))
                        N = lcm(4, q, 35)
                        f = data(dn, q, N, D)
                        if mut == "both_signs":  # e(-k.z) at z and e(+k.j/q) at the node: k -> -k, an identity
                            c = coeffs(N, q, D, f, sign=+1)
                            p1 = poly_eval(N, c, z, sign=-1)
                        elif mut == "sign":  # node character not conjugated (one sign reversed)
                            c = coeffs(N, q, D, f, sign=+1)
                            p1 = poly_eval(N, c, z, sign=+1)
                        else:
                            c = coeffs(N, q, D, f, mut=mut)
                            p1 = poly_eval(N, c, z)
                        d1 = smooth_direct(N, q, D, f, z)
                        tot += 1
                        df = d1 - p1
                        if not df.is_zero():
                            bad += 1
                            maxd = max(maxd, cabs2(df.num()).sqrt())
                        elif mut != "both_signs":
                            log("  mutant", mut, "survives at D q data", D, q, dn)
            log("mutant", mut, ": cases", tot, "differing from direct", bad, "max |diff| %.6f" % maxd)
    # ---------------- recovery, column, mean on a second grid ----------------
    if which in ("all", "grid"):
        for D in (1, 2, 3, 4):
            for q in (1, D, D + 1, 2 * D + 1):
                for r in (2 * D - 2, 2 * D - 1, 2 * D, 2 * D + 1):
                    if r <= 0:
                        continue
                    N = lcm(4, q, r)
                    rec_bad = []
                    for dn in ("gauss", "step", "edge", "char1,0", "const1"):
                        f = data(dn, q, N, D)
                        c = coeffs(N, q, D, f)
                        Fv = {u: smooth_direct(N, q, D, f, (Fr(u[0], r), Fr(u[1], r))) for u in nodes(r)}
                        for k in box(D):
                            sr = sampled(N, r, Fv, k)
                            stats["coef"] += 1
                            if not (sr - c[k]).is_zero():
                                rec_bad.append((dn, k))
                        # mean: quadrature over r grid vs s_q(0)
                        if r > 2 * D:
                            qm = sampled(N, r, Fv, (0, 0))
                            assert (qm - sampled(N, q, f, (0, 0))).is_zero()
                    # column: mean over r grid of tensor(point r u, j) == 1/q^2
                    col_bad = 0
                    for j in nodes(q):
                        s = Cyc(N)
                        for u in nodes(r):
                            s = s + weight(N, q, D, Fr(u[0], r), j[0]) * weight(N, q, D, Fr(u[1], r), j[1])
                        if not (s * Fr(1, r * r) - Fr(1, q * q)).is_zero():
                            col_bad += 1
                    ks = sorted({k for _, k in rec_bad})
                    inner = [k for k in ks if max(abs(k[0]), abs(k[1])) < D]
                    log("grid D=%d q=%d r=%d: recovery failures %d at %d distinct k, of which interior (|k|<D): %d; column failures %d of %d"
                        % (D, q, r, len(rec_bad), len(ks), len(inner), col_bad, q * q))
        # column below r = D
        for D in (2, 3, 4):
            q = D
            r = D - 1
            N = lcm(4, q, r)
            s = Cyc(N)
            for u in nodes(r):
                s = s + weight(N, q, D, Fr(u[0], r), 0) * weight(N, q, D, Fr(u[1], r), 0)
            v = (s * Fr(1, r * r)).num()
            log("column at r=D-1: D=q=%d node (0,0): mean %.6f against 1/q^2 = %.6f" % (D, v[0], 1 / q / q))
        log("coefficients compared:", stats["coef"])
    # ---------------- energy ----------------
    if which in ("all", "energy"):
        minmargin = None
        for D in range(1, 6):
            for q in sorted({D, D + 1, 2 * D - 1, 2 * D, 2 * D + 1, 3 * D}):
                if q < 1 or q < D:
                    continue
                N = lcm(4, q)
                for dn in DATA + ["charq,1", "char%d,0" % (q - 1)]:
                    f = data(dn, q, N, D)
                    c = coeffs(N, q, D, f)
                    en = sum(cabs2(v.num()) for v in c.values())
                    ms = input_ms(f, q)
                    if ms == 0:
                        log("  (data zero on the nodes, skipped:", D, q, dn, ")")
                        continue
                    rat = en / ms
                    margin = ms - en
                    if minmargin is None or margin < minmargin[0]:
                        minmargin = (margin, D, q, dn)
                    nonconst = len({tuple(sorted(v.c.items())) for v in f.values()}) > 1
                    if rat > worst_ratio[0]:
                        worst_ratio = (rat, (D, q, dn))
                    if nonconst and rat > worst_ratio_nc[0]:
                        worst_ratio_nc = (rat, (D, q, dn))
                    if en > ms + Dc(10) ** -60:
                        log("ENERGY FAIL", D, q, dn, en, ms)
                    if en > 4 + Dc(10) ** -60 and max(cabs2(v.num()) for v in f.values()) <= 4:
                        log("ENERGY_FOUR FAIL", D, q, dn)
                    # sampled without multiplier
                    sn = sum((cabs2(sampled(N, q, f, k).num()) for k in box(D)), Dc(0))
                    if dn in ("const1", "char1,0", "gauss") and q <= 2 * D:
                        log("  no-multiplier mutant D=%d q=%d %s: sum|s|^2/input = %.6f" % (D, q, dn, sn / ms))
                    if D == q == 3 and dn == "char1,0":
                        log("  notes' example q=D=3 e(x): s(1,0)=%s s(-2,0)=%s c(1,0)=%s c(-2,0)=%s energy=%.10f"
                            % (reduce_phi(sampled(N, q, f, (1, 0))), reduce_phi(sampled(N, q, f, (-2, 0))),
                               reduce_phi(c[(1, 0)]), reduce_phi(c[(-2, 0)]), en))
                # exact operator norm: max over residues of M(rho)
                def m1(rho):
                    return sum((tent(D, n) ** 2 for n in range(-D + 1, D) if (n - rho) % q == 0), Fr(0))
                Ms = {(a, b): m1(a) * m1(b) for a in range(q) for b in range(q)}
                top = max(v for k, v in Ms.items() if k != (0, 0)) if q > 1 else None
                log("energy D=%d q=%d: exact max_{rho!=0} M(rho) = %s, M(0) = %s" % (D, q, top, Ms[(0, 0)]))
        log("energy: min margin (input ms - energy) = %.3E at %s" % (minmargin[0], minmargin[1:]))
        log("largest ratio energy/input ms, all data: %.30f at %s" % worst_ratio)
        log("largest ratio, non-constant data: %.30f at %s" % worst_ratio_nc)
        # q = D-1 mutant
        for D in (2, 3, 4, 5):
            q = D - 1
            N = lcm(4, q)
            f = data("const1", q, N, D)
            c = coeffs(N, q, D, f)
            en = sum(cabs2(v.num()) for v in c.values())
            log("q=D-1 mutant D=%d q=%d const 1: energy %.10f (predicted (1+2/D^2)^2 = %.10f) input ms 1"
                % (D, q, en, (1 + 2 / D / D) ** 2))
        # Small bound 3
        D, q = 2, 2
        N = 4
        f = {j: Cyc.const(N, 3) for j in nodes(q)}
        c = coeffs(N, q, D, f)
        log("Small-3 mutant D=q=2 f=3: energy", sum(cabs2(v.num()) for v in c.values()), "> 4")
    if which == "controls":  # the contributed controls, recomputed exactly with this file's objects
        q, D = 7, 3
        z = (Fr(1, 7), Fr(-2, 13))
        N = lcm(4, 7, 13)
        f = data("char1,0", q, N, D)
        F = smooth_direct(N, q, D, f, z)
        log("control 1 (q=7, D=3, e(x), z=(1/7,-2/13)): F == (2/3)e(1/7):", (F - Cyc.e(N, Fr(1, 7)) * Fr(2, 3)).is_zero(),
            "; |F - (2/3)e(-1/7)| = %.12f" % cabs2((F - Cyc.e(N, Fr(-1, 7)) * Fr(2, 3)).num()).sqrt())
        q, D = 3, 3
        N = lcm(4, 3, 100)
        f = data("charq,0", q, N, D)
        log("control 2 (q=D=3, e(3x)): s(0,0) == 1:", (sampled(N, q, f, (0, 0)) - 1).is_zero(),
            "; F(11/100,31/100) == 1:", (smooth_direct(N, q, D, f, (Fr(11, 100), Fr(31, 100))) - 1).is_zero())
        N = lcm(4, 3, 7)
        f = data("char1,0", q, N, D)
        Fv = {u: smooth_direct(N, q, D, f, (Fr(u[0], 7), Fr(u[1], 7))) for u in nodes(7)}
        log("control 3 (q=D=3, e(x), output grid 7): s(1,0)==1:", (sampled(N, q, f, (1, 0)) - 1).is_zero(),
            "s(-2,0)==1:", (sampled(N, q, f, (-2, 0)) - 1).is_zero(),
            "out(1,0)==2/3:", (sampled(N, 7, Fv, (1, 0)) - Fr(2, 3)).is_zero(),
            "out(-2,0)==1/3:", (sampled(N, 7, Fv, (-2, 0)) - Fr(1, 3)).is_zero())
        cnt = sum(4 * (q * q + 3) for d in range(1, 5) for q in (d, 2 * d, 2 * (2 * d + 1)))
        rec = sum(4 * 3 * (2 * d + 1) ** 2 for d in range(1, 5))
        log("control 4: cases", 4 * 3 * 4, "point comparisons", cnt, "coefficient checks", rec)
    log("zero tests: exact", ZT[0], "numeric", ZT[1])



main()
