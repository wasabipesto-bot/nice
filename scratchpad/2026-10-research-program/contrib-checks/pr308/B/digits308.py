"""Referee B, PR 308: high-precision checks (80 significant digits, Taylor series to 1e-90).

From the definitions only: F(z) = sum_{|k|inf<=D} a_k e(k.z); A(t,z) = H^-1 sum_{h<H} F(z + h beta (2t,3t^2));
pulse_k(t) = H^-1 sum_h e(h beta (2k1 t + 3k2 t^2)); diagonal(t) = sum_k |a_k|^2 |pulse_k(t)|^2.
Part 1: irrational beta, t (negative, outside [1/2,3/4)), z off the grid and outside the unit square.
Part 2: |A| <= 2 and |A|^2/4 <= 1 for certified Small F; mutants (bound 3, the 1/4 dropped).
Part 3: C4.81's `discrepancy` on small Grids for the family g_s = |A(tau_s, .)|^2/4, L = 2D, the mass
computed from its definition; the equal-weight target as a mutant.
Error statement: each e(x) is computed with |error| < 1e-75 (x reduced exactly or to 80 digits);
sums of at most 1e5 such terms: |error| < 1e-68. Tolerance for identities: 1e-60.
"""
import time, random
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as Fr
from math import floor, ceil

getcontext().prec = 80
PI = Dm("3.14159265358979323846264338327950288419716939937510582097494459230781640628620899862803482534211706798")
TWO_PI = 2 * PI
EPS = Dm("1e-90")
TOL = Dm("1e-60")
MAXSAMPLES = 5000   # size limit


def todec(x):
    if isinstance(x, Fr):
        return Dm(x.numerator) / Dm(x.denominator)
    return Dm(x)


def frac(x):
    if isinstance(x, Fr):
        return x - floor(x)
    return x - x.to_integral_value(rounding="ROUND_FLOOR")


def e(x):
    """exp(2 pi i x) as (re, im)."""
    r = todec(frac(x))           # in [0,1)
    if r > Dm("0.5"):
        r -= 1                   # in (-1/2, 1/2]
    th = TWO_PI * r              # |th| <= pi
    # cos, sin by Taylor
    th2 = th * th
    c, s = Dm(1), th
    term_c, term_s = Dm(1), th
    k = 1
    while True:
        term_c = -term_c * th2 / ((2 * k - 1) * (2 * k))
        term_s = -term_s * th2 / ((2 * k) * (2 * k + 1))
        c += term_c
        s += term_s
        if abs(term_c) < EPS and abs(term_s) < EPS:
            break
        k += 1
    return (c, s)


def cadd(a, b):
    return (a[0] + b[0], a[1] + b[1])


def csub(a, b):
    return (a[0] - b[0], a[1] - b[1])


def cmul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def cconj(a):
    return (a[0], -a[1])


def cabs2(a):
    return a[0] * a[0] + a[1] * a[1]


def cabs(a):
    return cabs2(a).sqrt()


def cscale(c, a):
    return (c * a[0], c * a[1])


Z = (Dm(0), Dm(0))


def box(L):
    return [(u, v) for u in range(-L, L + 1) for v in range(-L, L + 1)]


def F_at(a, z1, z2):
    v = Z
    for (k1, k2), c in a.items():
        v = cadd(v, cmul(c, e(k1 * z1 + k2 * z2)))
    return v


def A_direct(a, H, beta, t, z1, z2, P=None):
    if H == 0:
        return Z
    x = beta * 2 * t
    y = beta * 3 * t * t if P is None else P
    v = Z
    for h in range(H):
        v = cadd(v, F_at(a, z1 + h * x, z2 + h * y))
    return cscale(Dm(1) / H, v)


def pulse(H, beta, t, k):
    if H == 0:
        return Z
    s = beta * (2 * k[0] * t + 3 * k[1] * t * t)
    v = Z
    for h in range(H):
        v = cadd(v, e(h * s))
    return cscale(Dm(1) / H, v)


def coeffs(a, H, beta, t):
    c = {k: cmul(v, pulse(H, beta, t, k)) for k, v in a.items()}
    C = {}
    for u in c:
        for w in c:
            l = (u[0] - w[0], u[1] - w[1])
            C[l] = cadd(C.get(l, Z), cmul(c[u], cconj(c[w])))
    diag = sum((cabs2(a[k]) * cabs2(pulse(H, beta, t, k)) for k in a), Dm(0))
    return c, C, diag


def ev(cf, z1, z2):
    v = Z
    for (l1, l2), cl in cf.items():
        v = cadd(v, cmul(cl, e(l1 * z1 + l2 * z2)))
    return v


def rand_coeffs(rng, D, l1=None):
    a = {k: (Dm(rng.randint(-999, 999)) / 1000, Dm(rng.randint(-999, 999)) / 1000) for k in box(D)}
    if l1 is not None:
        tot = sum((cabs(v) for v in a.values()), Dm(0))
        a = {k: cscale(Dm(l1) / tot, v) for k, v in a.items()}
    return a


def part1(out, rng):
    sq2, sq3, sq5 = Dm(2).sqrt(), Dm(3).sqrt(), Dm(5).sqrt()
    params = [(sq2 / 7, -sq3 / 2), (-sq5 / 3, (sq2 + 1) / 4), (PI / 100, Dm("0.6180339887498948482045868343656381177203091798057628621354486227")),
              (sq3, Dm("1.7")), (Dm(0), sq2 / 2), (sq2 / 1000, Dm("-2.25"))]
    zs = [(Dm("-3.3"), Dm("12.71")), (sq2, -sq5), (Dm("0.123456789"), Dm("0.987654321")), (PI, -PI / 3)]
    maxres, n = Dm(0), 0
    grid_max, alias_seen, alias_tot = Dm(0), 0, 0
    for D in (0, 1, 2, 3):
        a = rand_coeffs(rng, D)
        for H in (1, 2, 4, 6):
            for beta, t in params:
                c, C, diag = coeffs(a, H, beta, t)
                r = abs(C[(0, 0)][0] - diag) + abs(C[(0, 0)][1])
                maxres = max(maxres, r); n += 1
                for z1, z2 in zs:
                    Ad = A_direct(a, H, beta, t, z1, z2)
                    Ae = ev(c, z1, z2)
                    maxres = max(maxres, cabs(csub(Ad, Ae))); n += 1
                    sq = cabs2(Ad)
                    Ce = ev(C, z1, z2)
                    maxres = max(maxres, abs(Ce[0] - sq) + abs(Ce[1])); n += 1
                if H in (1, 4) and D <= 2:
                    for q in (2 * D + 1, 2 * D + 2) + ((2 * D,) if D else ()):
                        tot = Dm(0)
                        for j1 in range(q):
                            for j2 in range(q):
                                tot += cabs2(A_direct(a, H, beta, t, todec(Fr(j1, q)), todec(Fr(j2, q))))
                        gm = tot / (q * q)
                        if q > 2 * D:
                            grid_max = max(grid_max, abs(gm - diag)); n += 1
                        else:
                            alias_tot += 1
                            if abs(gm - diag) > TOL:
                                alias_seen += 1
    out.append(f"part1: {n} comparisons (expansion, square, C0 = diagonal, grid means q = 2D+1, 2D+2), "
               f"irrational beta and t incl. negative t and t outside I, z outside the unit square: "
               f"max residual {float(maxres):.3g}, grid max {float(grid_max):.3g}; "
               f"q = 2D grid mean differs from the diagonal in {alias_seen} of {alias_tot} random cases")
    assert maxres < TOL and grid_max < TOL


def RS():
    # P = 1+x+x^2-x^3, Q = 1+x-x^2+x^3: |P|^2+|Q|^2 = 8 on |x| = 1, so |P(e(z1))Q(e(z2))|/4 <= 2
    P = {0: 1, 1: 1, 2: 1, 3: -1}
    Q = {0: 1, 1: 1, 2: -1, 3: 1}
    return {(i, j): (Dm(P[i] * Q[j]) / 4, Dm(0)) for i in P for j in Q}


def part2(out, rng):
    sq2 = Dm(2).sqrt()
    fams = [('RS product, l1 = 4', RS(), 3), ('random l1 = 2, D=2', rand_coeffs(rng, 2, 2), 2),
            ('random l1 = 2, D=1', rand_coeffs(rng, 1, 2), 1), ('2e(z1)', {(1, 0): (Dm(2), Dm(0))}, 1)]
    for name, a, D in fams:
        mx, mf = Dm(0), Dm(0)
        for _ in range(60):
            H = rng.randint(1, 6)
            beta = Dm(rng.randint(-5000, 5000)) / 7919
            t = Dm(rng.randint(-3000, 3000)) / 1000
            z1 = Dm(rng.randint(-10**6, 10**6)) / 10**5
            z2 = Dm(rng.randint(-10**6, 10**6)) / 10**5
            Ad = A_direct(a, H, beta, t, z1, z2)
            mx = max(mx, cabs2(Ad) / 4)
            mf = max(mf, cabs(F_at(a, z1, z2)))
        out.append(f"part2 {name}: 60 random (H, beta, t, z): max |F| {float(mf):.6f}, max |A|^2/4 {float(mx):.6f}")
        assert mx <= 1 + TOL
    # equality case: 2e(z1) at an exact resonance (beta*2t integer): |A|^2/4 = 1
    a = {(1, 0): (Dm(2), Dm(0))}
    v = cabs2(A_direct(a, 3, Fr(1, 2), Fr(1), Fr(1, 7), Fr(2, 9))) / 4
    out.append(f"part2 equality: F = 2e(z1), H = 3, beta*2t = 1: |A|^2/4 = {float(v):.15f}")
    # mutant: Small with bound 3 (F = 3e(z1)): |A|^2/4 = 9/4 > 1 at a resonance
    a3 = {(1, 0): (Dm(3), Dm(0))}
    v3 = cabs2(A_direct(a3, 2, Fr(1, 2), Fr(1), Fr(1, 3), Fr(0))) / 4
    out.append(f"part2 mutant Small-with-3: |A|^2/4 = {float(v3)} (> 1: Bounded fails)")
    # mutant: the 1/4 dropped: F = 2e(z1), H = 1: |A|^2 = 4 > 1
    v4 = cabs2(A_direct(a, 1, Fr(0), Fr(0), Fr(1, 5), Fr(0)))
    out.append(f"part2 mutant quarter dropped: |A|^2 = {float(v4)} (> 1: Bounded fails)")
    # H = 1: pulse = 1, diagonal = sum |a|^2
    ar = rand_coeffs(rng, 2)
    _, _, dg = coeffs(ar, 1, Dm("0.377"), Dm("-1.21"))
    s = sum((cabs2(v) for v in ar.values()), Dm(0))
    out.append(f"part2 H = 1: |diagonal - sum|a|^2| = {float(abs(dg - s)):.3g}")


def grid_samples(N, xi):
    # integers j with 1/2 <= (j+xi)/N < 3/4, exact
    lo = ceil(Fr(1, 2) * N - xi)
    js = []
    j = lo
    while (j + xi) / N < Fr(3, 4):
        if (j + xi) / N >= Fr(1, 2):
            js.append(j)
        j += 1
        assert len(js) <= MAXSAMPLES
    return js


def part3(out, rng):
    cases, fails, eqfails, maxratio, eqmaxratio, ident = 0, 0, 0, Dm(0), Dm(0), Dm(0)
    unequal = 0
    changed = 0
    configs = []
    for M in (1, 2, 3, 5):
        for (N, xi, R) in [(Fr(161, 3), Fr(2, 7), Fr(5)), (Fr(403, 2), Fr(-5, 3), Fr(37, 2)),
                           (Fr(1201, 3), Fr(1, 3), Fr(250)), (Fr(97, 1), Fr(0), Fr(97)), (Fr(2001, 5), Fr(7, 2), Fr(3, 2))]:
            w = Fr(1, 4 * M)
            if N * w < 2 or not (0 < R <= N):
                continue
            configs.append((M, N, xi, R, w))
    for (M, N, xi, R, w) in configs:
        js = grid_samples(N, xi)
        ts = [(j + xi) / N for j in js]
        cells = [floor((t - Fr(1, 2)) / w) for t in ts]
        assert all(0 <= s < M for s in cells)
        zs = [(frac(R * t * t), frac(R * t ** 3)) for t in ts]
        cnt = [cells.count(s) for s in range(M)]
        Pw = [Fr(cnt[s], len(ts)) for s in range(M)]
        if len(set(cnt)) > 1:
            unequal += 1
        for D in (1, 2):
            L = 2 * D
            # S_s(k) and the mass, from the definitions
            S = {}
            for s in range(M):
                idx = [i for i in range(len(ts)) if cells[i] == s]
                for k in box(L):
                    v = Z
                    for i in idx:
                        v = cadd(v, e(k[0] * zs[i][0] + k[1] * zs[i][1]))
                    S[s, k] = cscale(Dm(1) / len(idx), v)
            mass = sum((todec(Pw[s]) * cabs2(S[s, k]) for s in range(M) for k in box(L) if k != (0, 0)), Dm(0))
            for fam in range(3):
                if fam == 0:
                    a = rand_coeffs(rng, D, 2)
                elif fam == 1:
                    a = {(1, 0): (Dm(2), Dm(0))}       # single mode: |A|^2 constant in z
                else:
                    a = {(1, 0): (Dm(1), Dm(0)), (0, -1): (Dm(0), Dm(1))}
                H = rng.randint(1, 4) if fam != 1 else 2
                beta = Fr(1, 4)
                # tau_s arbitrary reals, not tied to the cells (some negative, some outside I)
                taus = [Fr(rng.randint(-2000, 2000), 997) for _ in range(M)]
                if fam == 1:
                    taus = [Fr(0) if s % 2 == 0 else Fr(1) for s in range(M)]  # pulse 1 and 0
                coefs = [coeffs(a, H, beta, taus[s]) for s in range(M)]
                obs = Dm(0)
                for i in range(len(ts)):
                    s = cells[i]
                    obs += cabs2(A_direct(a, H, beta, taus[s], zs[i][0], zs[i][1])) / 4
                obs /= len(ts)
                target = sum((todec(Pw[s]) * coefs[s][2] / 4 for s in range(M)), Dm(0))
                eqtarget = sum((coefs[s][2] / 4 / M for s in range(M)), Dm(0))
                # exact identity: obs - target = sum_s P_s sum_{l != 0} C_l(s)/4 * S_s(l)
                rhs = Z
                for s in range(M):
                    for l, cl in coefs[s][1].items():
                        if l != (0, 0):
                            rhs = cadd(rhs, cscale(todec(Pw[s]) / 4, cmul(cl, S[s, l])))
                ident = max(ident, abs(rhs[0] - (obs - target)) + abs(rhs[1]))
                cases += 1
                lhs = (obs - target) ** 2
                if lhs > mass + TOL:
                    fails += 1
                if mass > 0:
                    maxratio = max(maxratio, lhs / mass)
                el = (obs - eqtarget) ** 2
                if abs(eqtarget - target) > TOL:
                    changed += 1
                if el > mass + TOL:
                    eqfails += 1
                if mass > 0:
                    eqmaxratio = max(eqmaxratio, el / mass)
                if fam == 1 and M >= 2:
                    out.append(f"part3 single mode M={M} N={N} xi={xi} R={R} counts={cnt}: "
                               f"obs-target {float(obs - target):.3g}, obs-equal-weight target {float(obs - eqtarget):.6g}, "
                               f"sqrt(mass) {float(mass.sqrt()):.4g}")
    out.append(f"part3: {len(configs)} grids ({unequal} with unequal cell counts), {cases} families; identity "
               f"obs - target = sum P_s sum_(l!=0) C_l S_s(l)/4 within {float(ident):.3g}; "
               f"discrepancy |obs-target|^2 <= mass fails in {fails}; largest ratio {float(maxratio):.4g}")
    out.append(f"part3 mutant equal weights 1/M: target changed in {changed} families; "
               f"|obs - target'|^2 <= mass fails in {eqfails}; largest ratio {float(eqmaxratio):.4g}")


def main():
    t0 = time.time()
    rng = random.Random(30802)
    out = []
    part1(out, rng)
    part2(out, rng)
    part3(out, rng)
    out.append(f"elapsed {time.time() - t0:.1f} s")
    print("\n".join(out))


if __name__ == '__main__':
    main()
