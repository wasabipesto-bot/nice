#!/usr/bin/env python3
# Referee B, PR 316: own check of the sample-shift comparison, written from the definitions.
# Times, floors, strips, displacements: exact Fractions.  Exponentials e(q) = exp(2 pi i q) have
# rational q throughout; in mode "exact" they are evaluated with Decimal at 70 significant digits
# (error per value below 1e-65; sums of at most 2e5 values: error below 1e-58, reported as < 1e-50).
# Mode "search" uses double precision only to locate cases; every verdict case is redone exactly.
import sys, random, cmath, math
from fractions import Fraction as Q
from decimal import Decimal, getcontext
from math import floor, ceil

getcontext().prec = 70
MAXW, MAXH, MAXD = 6000, 400, 8          # size limits

def _pi():
    # Machin: pi = 16 atan(1/5) - 4 atan(1/239)
    def atan_inv(x):
        x = Decimal(x); s = t = 1 / x; x2 = x * x; n = 1; sign = 1
        eps = Decimal(10) ** (-getcontext().prec - 2)
        while abs(t) > eps:
            t = t / x2; n += 2; sign = -sign; s += sign * t / n
        return s
    return 16 * atan_inv(5) - 4 * atan_inv(239)
PI = _pi()
EPS = Decimal(10) ** -68

def e_exact(q):
    r = q - floor(q)
    n = floor(4 * r); f = r - Q(n, 4)
    x = 2 * PI * Decimal(f.numerator) / Decimal(f.denominator)
    c = Decimal(1); s = Decimal(0); term = Decimal(1); k = 0
    while True:
        k += 1; term = term * x / k
        if k % 4 == 1: s += term
        elif k % 4 == 2: c -= term
        elif k % 4 == 3: s -= term
        else: c += term
        if abs(term) < EPS: break
    return [(c, s), (-s, c), (-c, -s), (s, -c)][n]

class Num:
    """complex arithmetic, exact (Decimal pairs) or float"""
    def __init__(self, exact): self.exact = exact
    def e(self, q):
        if self.exact: return e_exact(q)
        return cmath.exp(2j * math.pi * float(q - floor(q)))
    def one(self): return (Decimal(1), Decimal(0)) if self.exact else 1 + 0j
    def zero(self): return (Decimal(0), Decimal(0)) if self.exact else 0j
    def mul(self, a, b):
        if self.exact: return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
        return a * b
    def add(self, a, b):
        if self.exact: return (a[0] + b[0], a[1] + b[1])
        return a + b
    def sub(self, a, b):
        if self.exact: return (a[0] - b[0], a[1] - b[1])
        return a - b
    def scal(self, a, x):  # x Fraction or float
        if self.exact:
            d = Decimal(x.numerator) / Decimal(x.denominator) if isinstance(x, Q) else Decimal(x)
            return (a[0] * d, a[1] * d)
        return a * float(x)
    def conj(self, a): return (a[0], -a[1]) if self.exact else a.conjugate()
    def absv(self, a):
        if self.exact: return (a[0] * a[0] + a[1] * a[1]).sqrt()
        return abs(a)
    def pw(self, a, k):
        r = self.one(); b = a if k >= 0 else self.conj(a)
        for _ in range(abs(k)): r = self.mul(r, b)
        return r
    def cplx(self, z):  # python complex -> num
        if self.exact: return (Decimal(repr(z.real)), Decimal(repr(z.imag)))
        return complex(z)

def frac(x): return x - floor(x)
def dist_int(x): f = frac(x); return min(f, 1 - f)

def window(N, xi, lo=Q(1, 2), hi=Q(3, 4)):
    a = ceil(N * lo - xi); b = ceil(N * hi - xi)
    W = list(range(a, b))
    assert all(lo <= (j + xi) / N < hi for j in W)
    assert (a - 1 + xi) / N < lo and not ((b + xi) / N < hi)
    return W

def digits(R, t): return (floor(R * t * t), floor(R * t ** 3))

def box(D): return [(u, v) for u in range(-D, D + 1) for v in range(-D, D + 1)]

class Case:
    """one parameter set: R, N integers or Fractions, xi Fraction, H int, D int, eps Fraction"""
    def __init__(s, R, N, xi, H, D, eps=None, finer=1, width=4, closed=True, lo=Q(1, 2), hi=Q(3, 4)):
        s.R, s.N, s.xi, s.H, s.D = Q(R), Q(N), Q(xi), H, D
        s.eps = Q(eps) if eps is not None else s.R * H / s.N
        assert s.R > 0 and s.N > 0 and H >= 0 and D <= MAXD and H <= MAXH
        assert s.R * H / s.N <= s.eps
        s.W = window(s.N, s.xi, lo, hi); assert len(s.W) <= MAXW
        s.t = [(j + s.xi) / s.N for j in s.W]
        s.beta = s.R / s.N
        s.d = [digits(s.R * finer, t) for t in s.t]     # multiplier's pair (finer: mutant)
        s.Z = [(frac(s.R * t * t), frac(s.R * t ** 3)) for t in s.t]
        w = width * s.eps
        s.risk = [(dist_int(z1) <= w or dist_int(z2) <= w) if closed else (dist_int(z1) < w or dist_int(z2) < w)
                  for (z1, z2) in s.Z]
        s.p = Q(sum(s.risk), len(s.W)) if s.W else Q(0)
        s.end = Q(4 * H, len(s.W)) if s.W else Q(0)
        s.cost = 40 * math.pi * D * float(s.R) * float(Q(H) / s.N) ** 2     # 40 pi D R (H/N)^2
        s.costQ = (D, s.R * (Q(H) / s.N) ** 2)                                # exact: 40*pi*D*costQ[1]
        s.loss = float(s.end) + s.cost + 4 * float(s.p)

    def chars(s, num):
        """per point: e(Z1), e(Z2), e(beta 2t), e(beta 3t^2)"""
        out = []
        for t, (z1, z2) in zip(s.t, s.Z):
            out.append((num.e(z1), num.e(z2), num.e(s.beta * 2 * t), num.e(s.beta * 3 * t * t)))
        return out

    def terms(s, num, ch, k):
        """for character k: list over points of (e(k.Z_j), e(k.Z_j)*p_k(t_j)), p_k = H^-1 sum_h e(h k.(2bt,3bt^2))"""
        u, v = k; res = []
        for (a1, a2, b1, b2) in ch:
            if not num.exact:
                ez = a1 ** u * a2 ** v; w = b1 ** u * b2 ** v
                if abs(1 - w) > 1e-6: pk = (1 - w ** s.H) / (s.H * (1 - w)) if s.H > 0 else 0j
                else: pk = sum(w ** h for h in range(s.H)) / s.H if s.H > 0 else 0j
                res.append((ez, ez * pk)); continue
            ez = num.mul(num.pw(a1, u), num.pw(a2, v))
            w = num.mul(num.pw(b1, u), num.pw(b2, v))
            acc = num.zero(); cur = num.one()
            for _ in range(s.H):
                acc = num.add(acc, cur); cur = num.mul(cur, w)
            pk = num.scal(acc, Q(1, s.H)) if s.H > 0 else num.zero()
            res.append((ez, num.mul(ez, pk)))
        return res

    def worst(s, num, ch, ks=None):
        """max over |U|<=1 on realized pairs and over F = 2 e(k.z), k != 0 in box(D):
        2 * sum_cells |sum_{j in cell} (e(kZ) - e(kZ) p_k)| / #W.  Returns (value, k)."""
        best = (0, None)
        for k in (ks or box(s.D)):
            if k == (0, 0): continue
            cells = {}
            for dj, (x, y) in zip(s.d, s.terms(num, ch, k)):
                cells[dj] = num.add(cells.get(dj, num.zero()), num.sub(x, y))
            val = sum(num.absv(c) for c in cells.values())
            val = 2 * (float(val) if not num.exact else val) / len(s.W)
            if (val if not num.exact else float(val)) > (best[0] if not num.exact else float(best[0])):
                best = (val, k)
        return best

    def direct(s, num, ch, a, U):
        """S1 - S2 for F = sum a_k e(k.z) (a: dict k->complex) and U: dict pair->complex (realized pairs)"""
        S1 = num.zero(); S2 = num.zero()
        tk = {k: s.terms(num, ch, k) for k in a}
        for idx, dj in enumerate(s.d):
            Uj = num.cplx(U[dj])
            f1 = num.zero(); f2 = num.zero()
            for k, ak in a.items():
                x, y = tk[k][idx]; A = num.cplx(ak)
                f1 = num.add(f1, num.mul(A, x)); f2 = num.add(f2, num.mul(A, y))
            S1 = num.add(S1, num.mul(Uj, f1)); S2 = num.add(S2, num.mul(Uj, f2))
        diff = num.scal(num.sub(S1, S2), Q(1, len(s.W)))
        return num.absv(diff)

def random_poly(D, rng, mode="l1"):
    """coefficients on box(D) with sum |a_k| = 2 (so |F| <= 2 and the l1-Lipschitz constant
    2 pi sum|a_k| |k|_inf <= 4 pi D <= 8 pi D, both rigorous)."""
    a = {k: complex(rng.gauss(0, 1), rng.gauss(0, 1)) for k in box(D)}
    if mode == "top":   # weight on the top degree
        a = {k: (z if max(abs(k[0]), abs(k[1])) == D else 0.1 * z) for k, z in a.items()}
    tot = sum(abs(z) for z in a.values())
    a = {k: 2 * z / tot for k, z in a.items()}
    tot = sum(abs(z) for z in a.values())
    lip = 2 * math.pi * sum(abs(z) * max(abs(k[0]), abs(k[1])) for k, z in a.items())
    assert tot <= 2 + 1e-12 and lip <= 8 * math.pi * D + 1e-9
    a = {k: z * (1 - 1e-12) for k, z in a.items()}    # strict margin against float rounding of the input
    return a, tot, lip

# ---------------------------------------------------------------- lemma level, exact rationals
def lemmas(out):
    # advance / taylor extremes over a rational grid, and their mutants
    best_mv = Q(0); best_tay = Q(0); arg_mv = arg_tay = None
    fail_s = None; fail_t = None
    for a in range(0, 61):
        t = Q(3 * a, 240)                     # t in [0, 3/4]
        for c in range(1, 61):
            s = Q(c, 240)                     # s in (0, 1/4]
            m1 = (t + s) ** 2 - t * t; m2 = (t + s) ** 3 - t ** 3      # per unit R
            mv = max(m1, m2) / s
            if mv > best_mv: best_mv, arg_mv = mv, (t, s)
            r1 = (t + s) ** 2 - (t * t + s * 2 * t); r2 = (t + s) ** 3 - (t ** 3 + s * 3 * t * t)
            assert r1 >= 0 and r2 >= 0
            tay = (r1 + r2) / (s * s)
            if tay > best_tay: best_tay, arg_tay = tay, (t, s)
    out.append(f"advance: max move/(R s) over t in [0,3/4], s in (0,1/4] = {best_mv} = {float(best_mv):.6f} at t,s = {arg_mv} (claim: <= 4)")
    out.append(f"taylor: max (Rs^2 + Rs^2(3t+s))/(R s^2) = {best_tay} at t,s = {arg_tay} (claim: <= 5)")
    # mutant H/N > 1/4: smallest s at t = 3/4 with move/(Rs) > 4 (bisection on exact rationals)
    t = Q(3, 4); lo, hi = Q(1, 4), Q(1)
    for _ in range(40):
        mid = (lo + hi) / 2
        if ((t + mid) ** 3 - t ** 3) / mid > 4: hi = mid
        else: lo = mid
    out.append(f"mutant s>1/4: advance first fails at t=3/4 for s ~ {float(hi):.6f} (so H/N <= 1/4 has room up to ~0.7666)")
    s = Q(1, 4); lo, hi = Q(3, 4), Q(2)
    for _ in range(40):
        mid = (lo + hi) / 2
        if ((mid + s) ** 3 - mid ** 3) / s > 4: hi = mid
        else: lo = mid
    out.append(f"mutant t up to 1: advance at s=1/4 first fails for t ~ {float(hi):.6f}; taylor (1+3t+s<=5) fails for t > {float((Q(5) - 1 - s) / 3):.4f}; t = 1 passes both (room)")
    t = Q(1); assert ((t + s) ** 3 - t ** 3) / s <= 4 and 1 + 3 * t + s <= 5
    # mutant strip width: at t = 3/4 - 1/N-ish, s = 1/4, the largest move/(Rs) is 37/16 (t=3/4 excluded from the window)
    out.append(f"strip width: sup move/(Rs) on t<3/4, s<=1/4 is 37/16 = {37/16}; any closed width >= 37/16*eps is enough for keep")
    # end_loss exact: f = +2 on [l, r), -2 elsewhere: difference 4 min(h, n); and over random bounded integer sequences
    rng = random.Random(1)
    worst = Q(0); count = 0
    for n in range(0, 9):
        for h in range(0, 3 * n + 4):
            f = lambda j: 2 if 0 <= j < n else -2
            dlt = abs(sum(f(j) for j in range(n)) - sum(f(j + h) for j in range(n)))
            assert dlt == 4 * min(h, n); count += 1
            if h > 0: worst = max(worst, Q(dlt, 4 * h))
            # constant-2 mutant (loss 2h for values bounded by two) fails whenever min(h, n) > 0
            if min(h, n) > 0: assert dlt > 2 * h or h > n
            # values bounded by one with constant 2 (the scaled statement) holds: delta/2 <= 2h
            assert Q(dlt, 2) <= 2 * h
            for _ in range(5):
                vals = {j: complex(rng.uniform(-1.4, 1.4), rng.uniform(-1.4, 1.4)) for j in range(-5, n + 3 * n + 10)}
                vals = {j: (z if abs(z) <= 2 else 2 * z / abs(z)) for j, z in vals.items()}
                g = lambda j: vals.get(j, 0)
                dd = abs(sum(g(j) for j in range(n)) - sum(g(j + h) for j in range(n)))
                assert dd <= 4 * h + 1e-12
    out.append(f"end_loss: {count} exact (n,h) cases incl. n=0, n=1, h>n: difference = 4 min(h,n) for the +-2 step (sharp when h<=n); "
               f"random complex |f|<=2: all <= 4h; constant-2 mutant with values bounded by two FAILS (e.g. n=h=1: 4 > 2); "
               f"values bounded by one with constant 2: holds (room, it is the same statement scaled)")
    # stable / keep: exhaustive on a rational grid, closed strip of width 4 eps, moves from advance
    fails = 0; chk = 0; openfail = 0; changes = 0; narrow = {Q(2): 0, Q(3, 2): 0, Q(1): 0, Q(1, 2): 0}
    for R in (1, 2, 3, 5, 8, 13):
        for N in (40, 97, 160):
            for xi in (Q(0), Q(-3, 7), Q(1, 2), Q(5, 3)):
                W = window(Q(N), xi)
                for H in (1, 2, 3, N // 8, N // 4):
                    if H < 1 or Q(H, N) > Q(1, 4): continue
                    eps = Q(R * H, N)
                    for j in W:
                        t = (j + xi) / N
                        z = (R * t * t, R * t ** 3)
                        rk = dist_int(z[0]) <= 4 * eps or dist_int(z[1]) <= 4 * eps
                        rko = dist_int(z[0]) < 4 * eps or dist_int(z[1]) < 4 * eps
                        for h in range(H):
                            chk += 1
                            ch = digits(R, t + Q(h, N)) != digits(R, t)
                            changes += ch
                            if ch and not rk: fails += 1
                            if ch and not rko: openfail += 1
                            for wd in narrow:
                                if ch and not (dist_int(z[0]) <= wd * eps or dist_int(z[1]) <= wd * eps): narrow[wd] += 1
    out.append(f"keep: {chk} (point, shift) pairs, {changes} floor changes, changes outside the closed 4eps strip: {fails}; outside the OPEN strip: {openfail} (open-strip mutant cannot fail: moves <= 37/16 eps < 4 eps); changes outside narrower closed strips (width: count) { {str(k): v for k, v in narrow.items()} }")
    # notes' control: R = 5, t = 63/100, s = 1/100
    R, t, s = 5, Q(63, 100), Q(1, 100)
    d0, d1 = digits(R, t), digits(R, t + s)
    out.append(f"notes' control R=5 t=63/100 s=1/100: 5t^2 = {R*t*t} -> floor {d0[0]}, 5(t+s)^2 = {R*(t+s)**2} -> floor {d1[0]}; "
               f"second floors {d0[1]},{d1[1]}; (-1)^floor changes by 2; 40 pi R s^2 = {40*math.pi*R*float(s*s):.5f} < 2; "
               f"dist of 5t^2 to Z = {dist_int(R*t*t)} = {float(dist_int(R*t*t))} vs 4Rs = {4*R*s} -> in the strip: {dist_int(R*t*t) <= 4*R*s}")
    # integer coordinate: R=4, t=1/2 -> R t^2 = 1 exactly; moving up keeps floor; point counts as strip point
    out.append(f"integer coordinate: R=4,t=1/2: 4t^2={4*Q(1,4)}, floor after +s=1/100: {digits(4, Q(1,2)+Q(1,100))[0]} (unchanged = 1); dist 0 <= 4eps: strip point (charged 4, not needed)")
    return out

# ---------------------------------------------------------------- per point / per shift / end checks
def Fval(num, a, e1, e2):
    acc = num.zero()
    for (u, v), ak in a.items():
        acc = num.add(acc, num.mul(num.cplx(ak), num.mul(num.pw(e1, u), num.pw(e2, v))))
    return acc

def chain(cs, num, a, U):
    """checks `at_index`, `end_avg`, `one_shift`, `average_linear` and `compare` on one case.
    U: dict on realized pairs (|U|<=1); off the realized pairs U is 3 (capped to 0) or a unit value."""
    def capU(p):
        if p in U: val = U[p]
        else: val = 3 if (p[0] + p[1]) % 2 == 0 else complex(0.6, 0.8)
        return val if abs(val) <= 1 else 0
    N, R, H = cs.N, cs.R, cs.H
    nW = len(cs.W); tol = Decimal(10) ** -50 if num.exact else 1e-9
    def orig(t):
        e1 = num.e(frac(R * t * t)); e2 = num.e(frac(R * t ** 3))
        return num.mul(num.cplx(capU(digits(R, t))), Fval(num, a, e1, e2))
    def lin(h, t):
        z1 = frac(R * t * t) + h * cs.beta * 2 * t; z2 = frac(R * t ** 3) + h * cs.beta * 3 * t * t
        return num.mul(num.cplx(capU(digits(R, t))), Fval(num, a, num.e(z1), num.e(z2)))
    f = {}
    def fo(j):
        if j not in f: f[j] = orig((j + cs.xi) / N)
        return f[j]
    costD = Decimal(repr(cs.cost)) if num.exact else cs.cost
    worst_pt = 0.0; worst_one = 0.0; worst_end = 0.0; lin_avg = num.zero()
    E0 = num.zero()
    for j in cs.W: E0 = num.add(E0, fo(j))
    E0 = num.scal(E0, Q(1, nW))
    lossD = Decimal(repr(cs.loss)) if num.exact else cs.loss
    for h in range(H):
        El = num.zero(); Es = num.zero()
        for idx, j in enumerate(cs.W):
            t = cs.t[idx]
            L = lin(h, t); El = num.add(El, L); Es = num.add(Es, fo(j + h))
            d = num.absv(num.sub(fo(j + h), L))
            bound = costD + (4 if cs.risk[idx] else 0)
            worst_pt = max(worst_pt, float(d) / float(bound) if float(bound) > 0 else (0.0 if d <= tol else float('inf')))
            assert d <= bound + tol, ("at_index fails", j, h)
        El = num.scal(El, Q(1, nW)); Es = num.scal(Es, Q(1, nW))
        de = num.absv(num.sub(E0, Es))
        if h > 0: worst_end = max(worst_end, float(de) / (4 * h / nW))
        else: assert de <= tol
        assert de <= Decimal(4 * h) / nW + tol if num.exact else de <= 4 * h / nW + tol
        do = num.absv(num.sub(E0, El))
        worst_one = max(worst_one, float(do) / cs.loss)
        assert do <= lossD + tol, ("one_shift fails", h)
        lin_avg = num.add(lin_avg, El)
    lin_avg = num.scal(lin_avg, Q(1, H))
    # compare, with the uncapped U on W and A computed as meanShift
    direct = cs.direct(num, cs.chars(num), a, U)
    # average_linear: mean over h of linear means equals the W-mean of U * A
    S1 = E0
    dd = num.absv(num.sub(S1, lin_avg))
    assert abs(float(dd) - float(direct)) < 1e-40 if num.exact else abs(dd - direct) < 1e-9
    assert direct <= lossD + tol
    return dict(pt=worst_pt, end=worst_end, one=worst_one, cmp=float(direct) / cs.loss, diff=float(direct))

def Urandom0(cs, rng, kind):
    pairs = sorted(set(cs.d))
    if kind == "unit": return {p: cmath.exp(2j * math.pi * rng.random()) for p in pairs}
    if kind == "struct": return {p: cmath.exp(2j * math.pi * ((3 * p[0] + 5 * p[1]) % 7) / 7) for p in pairs}
    if kind == "sign": return {p: (-1) ** p[0] for p in pairs}
    if kind == "disk": return {p: rng.random() * cmath.exp(2j * math.pi * rng.random()) for p in pairs}
    if kind == "one": return {p: 1 for p in pairs}
    raise ValueError(kind)

def Usafe(U): return {p: z * (1 - 1e-12) for p, z in U.items()}

def Urandom(cs, rng, kind): return Usafe(Urandom0(cs, rng, kind))

# ---------------------------------------------------------------- drivers
def suite(out, rng):
    num = Num(True)
    cases = []
    for R in (1, 2, 5, 8, 13):
        for (N, xi) in ((Q(40), Q(0)), (Q(97), Q(-3, 7)), (Q(385, 3), Q(5, 3)), (Q(64), Q(-11)), (Q(50), Q(1, 2))):
            for H in (1, 2, 5, int(N // 8)):
                if H < 1 or Q(H) / N > Q(1, 4): continue
                cases.append((R, N, xi, H, 1 + (R + H) % 3, None, "generic"))
    # degenerate cases
    cases.append((4, Q(40), Q(0), 3, 2, None, "integer coordinate t=1/2, R t^2 = 1"))
    cases.append((8, Q(40), Q(0), 3, 2, None, "integer coordinate t=1/2, R t^3 = 1"))
    cases.append((3, Q(4), Q(0), 1, 2, None, "window of one point"))
    cases.append((5, Q(5), Q(1, 3), 1, 1, None, "window of one point, xi=1/3"))
    cases.append((20, Q(80), Q(0), 20, 2, None, "H = N/4 (largest allowed)"))
    # exact strip boundary: eps chosen so that one point is at distance exactly 4 eps
    R, N, xi, H = 5, Q(60), Q(-2, 9), 2
    W = window(N, xi); ds = sorted(dist_int(R * ((j + xi) / N) ** 2) for j in W)
    e0 = max(Q(R * H) / N, ds[len(ds) // 3] / 4)
    cases.append((R, N, xi, H, 2, e0, "a point exactly on the strip boundary (closed strip)"))
    out.append("suite (exact, 70 digits): columns = R N xi H D eps #W p | max at_index ratio, max end_avg ratio (over h>0), "
               "max one_shift ratio, compare ratio for 3 polynomials x 4 multipliers | worst-U worst-character value V and V/loss")
    gmax = dict(pt=0, end=0, one=0, cmp=0, worst=0)
    for (R, N, xi, H, D, eps, label) in cases:
        cs = Case(R, N, xi, H, D, eps)
        res = []
        for pk in range(3):
            a, tot, lip = random_poly(D, rng, "top" if pk == 2 else "l1")
            for kind in ("unit", "struct", "sign", "disk"):
                U = Urandom(cs, rng, kind)
                res.append(chain(cs, num, a, U))
                fl = chain(cs, Num(False), a, U)
                gmax["float_vs_exact"] = max(gmax.get("float_vs_exact", 0), abs(fl["diff"] - res[-1]["diff"]))
        ch = cs.chars(num)
        V, k = cs.worst(num, ch)
        r = dict(pt=max(x["pt"] for x in res), end=max(x["end"] for x in res), one=max(x["one"] for x in res),
                 cmp=max(x["cmp"] for x in res), worst=float(V) / cs.loss)
        for key in r: gmax[key] = max(gmax[key], r[key])
        assert float(V) <= cs.loss
        out.append(f"{label:52s} R={R} N={N} xi={xi} H={H} D={D} eps={cs.eps} #W={len(cs.W)} p={cs.p} | "
                   f"pt {r['pt']:.3f} end {r['end']:.3f} one {r['one']:.3f} cmp {r['cmp']:.4f} | V={float(V):.6f} k={k} V/loss={r['worst']:.4f}")
    out.append(f"suite maxima over {len(cases)} cases x 12 (polynomial, multiplier) pairs: {gmax} (all <= 1 means no failure)")
    return out

def search(out, rng, n, profile="mixed", top=8):
    """float search over random parameters; worst U and worst character."""
    num = Num(False); rows = []
    for it in range(n):
        if profile == "taylor":      # p = 0 region (R <= 1, 4 eps < 1/8), large degree
            R = rng.choice([Q(1, 4), Q(1, 2), Q(3, 4), Q(1)])
            N = rng.choice([800, 1600, 3000, 5000])
            H = rng.choice([4, 8, 16, 32, 64, 100, 150])
            D = rng.choice([4, 6, 8]); finer = 1
        elif profile == "finer":
            R = rng.choice([1, 2, 3, 5, 8, 13, 20]); N = rng.choice([1600, 3000, 5000])
            H = rng.choice([1, 2, 3, 4, 6]); D = rng.choice([1, 2, 4]); finer = rng.choice([10, 50, 100])
        else:
            R = rng.choice([1, 2, 3, 5, 8, 13, 20, 32, 50, 80])
            N = rng.choice([200, 400, 800, 1600, 3000, 5000])
            H = rng.choice([1, 2, 3, 4, 6, 10, 20, 40, 80])
            D = rng.choice([1, 2, 3, 4, 6]); finer = 1
        xi = Q(rng.randint(-50, 50), rng.randint(1, 13))
        if Q(H, N) > Q(1, 4) or Q(R) * H / N >= Q(1, 8): continue
        cs = Case(R, N, xi, H, D, None, finer=finer)
        ch = cs.chars(num)
        V, k = cs.worst(num, ch)
        e, c, p4 = float(cs.end), cs.cost, 4 * float(cs.p)
        rows.append(dict(R=str(R), N=N, xi=str(xi), H=H, D=D, finer=finer, k=k, V=V, end=e, cost=c, p4=p4,
                         all=V / (e + c + p4), noend=V / max(c + p4, 1e-300), nocost=V / (e + p4), nostrip=V / (e + c)))
    out.append(f"search [{profile}]: {len(rows)} admissible random cases (float, worst U per cell, worst single character 2e(k.z))")
    keys = (("all", lambda r: r["finer"] == 1), ("noend", lambda r: r["finer"] == 1),
            ("nocost", lambda r: r["finer"] == 1), ("nostrip", lambda r: r["finer"] == 1))
    if profile == "finer": keys = (("all", lambda r: r["finer"] > 1),)
    for key, filt in keys:
        sel = sorted([r for r in rows if filt(r)], key=lambda r: -r[key])[:top]
        tag = key + (" [finer-digit multiplier mutant]" if key == "all" and sel and sel[0]["finer"] > 1 else "")
        out.append(f"  top by V/({tag}): " + ("none" if not sel else ""))
        for r in sel:
            out.append(f"    {r[key]:.4f}  R={r['R']} N={r['N']} xi={r['xi']} H={r['H']} D={r['D']} finer={r['finer']} k={r['k']} "
                       f"V={r['V']:.5f} end={r['end']:.5f} cost={r['cost']:.5f} 4p={r['p4']:.5f}")
    return rows

def verify(out, params):
    """exact recomputation of selected cases: (R, N, xi, H, D, finer, k)"""
    num = Num(True)
    for (R, N, xi, H, D, finer, k, what) in params:
        cs = Case(Q(R), N, Q(xi), H, D, None, finer=finer)
        V, kk = cs.worst(num, cs.chars(num), ks=[k])
        e, c, p4 = cs.end, cs.cost, 4 * cs.p
        lhs = float(V)
        out.append(f"  exact {what}: R={R} N={N} xi={xi} H={H} D={D} finer={finer} k={k}: V={V:.12e} | end={float(e):.6f} "
                   f"cost={c:.6f} 4p={float(p4):.6f} loss={cs.loss:.6f} | V/loss={lhs/cs.loss:.4f} V/(end+cost)={lhs/(float(e)+c):.4f} "
                   f"V/(end+4p)={lhs/(float(e+p4)):.4f} V/(cost+4p)={lhs/max(c+float(p4),1e-300):.4f}")

if __name__ == "__main__":
    mode = sys.argv[1]; out = []
    rng = random.Random(int(sys.argv[2]) if len(sys.argv) > 2 else 316)
    if mode == "lemmas": lemmas(out)
    elif mode == "suite": suite(out, rng)
    elif mode == "search": search(out, rng, int(sys.argv[3]), sys.argv[4] if len(sys.argv) > 4 else "mixed")
    elif mode == "h0":
        num = Num(True)
        cs = Case(1, Q(400), Q(0), 0, 1, Q(0))
        V, k = cs.worst(num, cs.chars(num), ks=[(1, 0)])
        out.append(f"mutant H = 0 (hH dropped): R=1 N=400 xi=0 D=1 eps=0, F=2e(z1): Lean meanShift = 0, |S1 - S2| = |S1| = {V:.15e}; loss = 4H/#W + cost + 4p = {cs.loss} (p = {cs.p}): FAILS")
    elif mode == "verify":
        import ast
        verify(out, ast.literal_eval(sys.argv[3]))
    print("\n".join(out))
