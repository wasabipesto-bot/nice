"""Referee B, pull request 364: own checks of the slow-unit phase test, written from C4.38 §2.1.
Standard library only. Exact rationals for lines and abstract controls; Decimal at 90 digits for
the true power graphs (decisions closer than 1e-60 to a tie are counted and reported separately).
Usage: python3 tests.py [section ...]   sections: lines mutants curves record controls thresholds"""
import sys
from fractions import Fraction as Q
from math import floor
from decimal import Decimal as D, getcontext

getcontext().prec = 90
TIE = D(10) ** -60


def depth_h(h):           # d(1/h) = 31/100 + 3h/10 (Lean: depth (1/h), width_formula)
    return Q(31, 100) + Q(3, 10) * h


def LR(h, e, cl=Q(3, 10), cr=Q(13, 10)):
    return 1 - depth_h(h) + cl * e, 1 + depth_h(h) - h - cr * e


def fract(x):
    return x - floor(x)


# ---------- straight lines and abstract controls (exact) ----------
def pieces(y0, span):
    """fast spans of the cells of [y0, y0+span] cut at integers, with the left end of each"""
    out, k = [], floor(y0)
    while k < y0 + span:
        lo, hi = max(y0, k), min(y0 + span, k + 1)
        if hi > lo or (hi == lo and lo == y0):
            out.append((lo, hi - lo))
        k += 1
    return out


def supports_line(y0, beta, Hval, strict=False):
    """Supports for Y(s) = y0 + beta*s on [0,1], H constant = Hval: best witness per cell is its left end."""
    thr = depth_h(Hval)
    for lo, ln in pieces(y0, beta):
        if (ln > thr) if strict else (ln >= thr):
            return True
    return False


def lines():
    n = ties = 0
    for i in range(51):
        h = 1 + Q(i, 100)
        L, R = LR(h, 0)
        assert 0 <= L < R <= 1 and 1 - (R - L) == Q(19, 50) + Q(2, 5) * h
        for x in [L, R] + [Q(k, 200) for k in range(200)]:
            assert supports_line(x, h, h) == (x <= L or x >= R), (h, x)
            n += 1
        ties += 2
    print(f"lines: {n} exact line tests (h = 1 + i/100, i <= 50; phases k/200, L, R), {ties} endpoint ties: "
          "Supports <=> x <= L or x >= R (eps = 0), all hold")
    # pointwise lemma on lines with eps > 0, slope beta anywhere in [h - e, h + e] (H = beta)
    cnt = 0
    worst = None
    for i in range(0, 51, 5):
        h = 1 + Q(i, 100)
        for e in (Q(0), Q(1, 400), Q(1, 200), Q(1, 100)):
            L, R = LR(h, e)
            assert 0 <= L < R <= 1
            for bj in range(5):
                beta = h - e + 2 * e * Q(bj, 4)
                for k in range(400):
                    for x in (Q(k, 400), L, R, L + Q(1, 10**9), R - Q(1, 10**9)):
                        if supports_line(x, beta, beta):
                            assert x <= L or x >= R, (h, e, beta, x)
                            m = min(abs(x - L) if x <= L else 9, abs(x - R) if x >= R else 9)
                            worst = m if worst is None else min(worst, m)
                        cnt += 1
    print(f"lines: {cnt} tests of the pointwise lemma (h in [1,3/2], e in {{0,1/400,1/200,1/100}}, "
          f"slope beta in [h-e,h+e]): no supporting line with phase in the open gap; closest phase to an edge {worst}")
    # ends of the hypothesis ranges of `edges`
    for h in (Q(1), Q(3, 2)):
        for e in (Q(0), Q(1, 100)):
            L, R = LR(h, e)
            print(f"edges at h={h}, e={e}: L={L}, R={R}, R-L={R - L}, 1-(R-L)={1 - (R - L)}, "
                  f"p_a/a+8e/5={Q(19, 50) + Q(2, 5) * h + Q(8, 5) * e}")


def mutants():
    print("mutants (each must fail; an instance is printed, or room is reported):")
    # M1: drop the slope margin (e = 0 in L, R) while the actual slope is h + 1/100
    h, e = Q(6, 5), Q(1, 100)
    L0, R0 = LR(h, 0)
    found = None
    for k in range(1, 20000):
        x = L0 + (R0 - L0) * Q(k, 20000)
        beta = h + e
        if supports_line(x, beta, beta):
            found = (x, beta)
            break
    print(f"  M1 margin dropped: h={h}, beta={found[1]}, phase {found[0]} in (L0,R0)=({L0},{R0}) and supported: FAILS")
    # M2: drop the second branch (only x <= L)
    h = Q(1)
    L, R = LR(h, 0)
    x = R
    assert supports_line(x, h, h) and not x <= L
    cells = pieces(x, h)
    print(f"  M2 later-cell branch dropped: h=1, x=R={R}, cells {[(str(a), str(b)) for a, b in cells]}, "
          f"second cell has span {cells[1][1]} = d = {depth_h(h)}: supported, x > L: FAILS")
    # M3: strict signs (x < L or x > R) at eps = 0: tie at L
    h = Q(5, 4)
    L, R = LR(h, 0)
    assert supports_line(L, h, h) and supports_line(R, h, h)
    print(f"  M3 strict edges: h=5/4, x=L={L} and x=R={R} are supported (ties, span exactly d): FAILS; "
          f"with a strict span test in Supports the tie is not supported: {supports_line(L, h, h, strict=True)}")
    # M4: 13/10 -> 12/10 in R; abstract control Y = y0 + (h+e)s, H = h - e (Control only asks H >= h - e)
    for h in (Q(1), Q(3, 2)):
        e = Q(1, 100)
        L, R = LR(h, e)
        L2, R2 = LR(h, e, cr=Q(12, 10))
        x = R           # at R the second cell has span exactly d(1/(h-e))
        cells = pieces(x, h + e)
        ok = supports_line(x, h + e, h - e)
        assert ok and L2 < x < R2
        print(f"  M4 R with 12/10: h={h}, e=1/100, Y=x+(h+e)s, H=h-e, x=R(13/10)={x}: supported, lies in the "
              f"mutated gap ({L2},{R2}): FAILS for `phase` as stated on Control")
    # M5: 3/10 -> 2/10 in L; Y = x + h s, H = h - e, s = 0
    h, e = Q(1), Q(1, 100)
    L, R = LR(h, e)
    L2, R2 = LR(h, e, cl=Q(2, 10))
    x = L
    assert supports_line(x, h, h - e) and L2 < x < R2
    print(f"  M5 L with 2/10: h=1, e=1/100, Y=x+s, H=h-e, x=L(3/10)={x}: supported, in ({L2},{R2}): FAILS")
    # M6: eps bound 1/100 -> 1/50 in `edges`
    h, e = Q(3, 2), Q(1, 50)
    L, R = LR(h, e)
    print(f"  M6 eps <= 1/50: h=3/2, e=1/50: L={L}, R={R}, L<R is {L < R}: `edges` FAILS (largest e is below 1/80)")
    # M7: slope range widened to h <= 8/5 (a >= 5/8)
    h = Q(8, 5)
    L, R = LR(h, 0)
    print(f"  M7 h <= 8/5: h=8/5, e=0: L={L}, R={R}, L<R is {L < R}: FAILS")
    # M8: 128/5 -> 127/5 in the last step: (8/5)(16/B) W <= 128/5 with W = b = B (w = 1, u = 0, v = b)
    for B in (1600, 10**6):
        lhs = Q(8, 5) * Q(16, B) * B
        print(f"  M8 128/5 -> 127/5: B=b={B}, W=b: (8/5)(16/B)W = {lhs} > 127/5: the step FAILS exactly; "
              "for the end statement not decided (needs the C4.109 error attained at the same time)")
    # M9: threshold at the reference slope instead of the unit's own (d(1/h) for every unit) with e = 0
    # gives no failure (weaker test); report as room
    print("  M9 (room) H replaced by h in Supports: the lemma only gets easier (H >= h - e is then exact)")


# ---------- true power graphs (Decimal) ----------
def rpow(y, q):
    if q == Q(3, 2):
        return y * y.sqrt()
    c = cbrt(y)
    return c * c


def cbrt(y):
    x = D(repr(float(y) ** (1.0 / 3)))
    for _ in range(12):
        x = x - (x * x * x - y) / (3 * x * x)
    return x


def slope(q, x):          # q x^(q-1)
    if q == Q(3, 2):
        return D(3) / 2 * x.sqrt()
    return D(2) / 3 / cbrt(x)


def inv(q, y):            # x with x^q = y
    if q == Q(3, 2):
        c = cbrt(y)
        return c * c
    return y * y.sqrt()


def depthD(H):
    return D(31) / 100 + D(3) / 10 * H


def unit_flag(q, m, k):
    """Supports for the slow unit [k, k+1] (k real Decimal): Y(s) = m((k+s)/m)^q, H(s) = q((k+s)/m)^(q-1).
    Witness per cell at its left end (optimal: the span falls at rate H ~ 1, the threshold moves at rate
    0.3|H'| = O(1/m)). Returns (flag, near_tie, Y0)."""
    Y = lambda s: m * rpow((k + s) / m, q)
    Yinv = lambda y: m * inv(q, y / m) - k
    Hs = lambda s: slope(q, (k + s) / m)
    Y0, Y1 = Y(D(0)), Y(D(1))
    s, near, flag = D(0), False, False
    N = Y0.to_integral_value(rounding="ROUND_FLOOR")
    while s < 1:
        top = N + 1
        t = min(D(1), Yinv(top)) if top <= Y1 + TIE else D(1)
        ys = Y0 if s == 0 else N
        span = min(top, Y1) - ys
        thr = depthD(Hs(s))
        if abs(span - thr) < TIE:
            near = True
        if span >= thr:
            flag = True
        if top > Y1:
            break
        s, N = Yinv(top), top
        if s >= 1:
            break
    return flag, near, Y0


def missD(L, R, y):
    f = (y - L) - (y - L).to_integral_value(rounding="ROUND_FLOOR")
    return 1 if (0 < f < R - L) else 0


def curves():
    cfgs = [(Q(3, 2), 1600, 1600, None), (Q(2, 3), 1600, 1600, None), (Q(3, 2), 40, 2000, None),
            (Q(2, 3), 40, 2000, None), (Q(3, 2), 2000, 2000, Q(1, 3)), (Q(2, 3), 2000, 2000, Q(1, 3))]
    for q, b, B, frac in cfgs:
        m = D(b) * D(B)
        e = D(16) / D(B)
        # parents: those whose slopes meet [1, 3/2] somewhere; both ends of the allowed range of A
        A0 = Q(B, 8) + (frac or 0)
        npar = int(B - A0)
        js = sorted(set([0, 1, npar - 1] + list(range(0, npar, max(1, npar // 60)))))
        tested = supp = nearties = viol = 0
        mins = []
        for j in js:
            P = A0 + j
            if P + 1 > B:
                continue
            zs = [D(P.numerator) / D(P.denominator) / B, (D(P.numerator) / D(P.denominator) + D(1) / 2) / B,
                  (D(P.numerator) / D(P.denominator) + 1) / B]
            refs = [(z, slope(q, z)) for z in zs]
            refs = [(z, h) for z, h in refs if 1 <= h <= D(3) / 2]
            if not refs:
                continue
            Pd = D(P.numerator) / D(P.denominator)
            for r in range(b):
                k = D(b) * Pd + r
                fl, near, Y0 = unit_flag(q, m, k)
                nearties += near
                tested += 1
                if not fl:
                    continue
                supp += 1
                for z, h in refs:
                    L = 1 - depthD(h) + D(3) / 10 * e
                    R = 1 + depthD(h) - h - D(13) / 10 * e
                    x = Y0 - Y0.to_integral_value(rounding="ROUND_FLOOR")
                    if missD(L, R, Y0):
                        viol += 1
                    else:
                        mins.append(min(abs(x - L) if x <= L + TIE else D(9), abs(x - R) if x >= R - TIE else D(9)))
        mn = min(mins) if mins else D(-1)
        print(f"curves q={q} b={b} B={B} A=B/8+{frac or 0}: {len(js)} parents sampled, {tested} slow units, "
              f"{supp} supporting, violations of flag <= 1 - miss: {viol}, near ties {nearties}, "
              f"closest supported phase to a gap edge {mn:.3e}")


def record():
    """Independent object check: cells of the record (t picture, both grids, threshold d(a(t_J)) at the
    cell's left end t_J, a(t) = min(3t/2, 2/(3t))) against the slow-side Supports built from Lean's Y, H."""
    for (name, eF, eS, q, tlo, thi) in (("left", 2, 3, Q(2, 3), D(1) / 2, D(2) / 3),
                                        ("right", 3, 2, Q(3, 2), D(2) / 3, D(199) / 200)):
        for b in (40, 300):
            m = D(b) * D(b)
            root = (lambda y: y.sqrt()) if eS == 2 else cbrt
            rootF = (lambda y: y.sqrt()) if eF == 2 else cbrt
            kmin = int((m * tlo ** eS).to_integral_value(rounding="ROUND_CEILING"))
            kmax = int((m * thi ** eS).to_integral_value(rounding="ROUND_FLOOR")) - 1
            agree = dis = wrong_power = total = longs = 0
            for k in range(kmin, kmax + 1):
                if k < b * b // 8 + 1:
                    continue
                t0, t1 = root(D(k) / m), root(D(k + 1) / m)
                # fast breakpoints inside
                N0 = int((m * t0 ** eF).to_integral_value(rounding="ROUND_FLOOR"))
                pts = [t0]
                N = N0 + 1
                while True:
                    tN = rootF(D(N) / m)
                    if tN >= t1:
                        break
                    pts.append(tN)
                    N += 1
                pts.append(t1)
                rec = False
                for i in range(len(pts) - 1):
                    tl, tr = pts[i], pts[i + 1]
                    span = m * (tr ** eF - tl ** eF)
                    a = min(D(3) * tl / 2, D(2) / (3 * tl))
                    if span >= D(3) / 10 * (1 + 1 / a) + D(1) / 100:
                        rec = True
                fl, near, _ = unit_flag(q, m, D(k))
                flw, _, _ = unit_flag(Q(3, 2) if q == Q(2, 3) else Q(2, 3), m, D(k))
                total += 1
                longs += rec
                agree += (fl == rec)
                dis += (fl != rec)
                wrong_power += (flw != rec)
            print(f"record {name} piece, b={b}, m=b^2: {total} slow units, {longs} with a long cell of the record; "
                  f"Lean-side Supports agrees on {agree}, disagrees on {dis}; mutant M10 (other power q): "
                  f"disagrees on {wrong_power}")


def controls():
    """check.py's curved controls, rewritten: t = i/b (fast coordinate integral at m = b^2), the portion of
    length d(H(t)) from that fast left end stays in its slow unit; parent A = floor(k/b) with b/8 <= A <= b-1."""
    b = 6000
    m = D(b) * b
    for (eF, eS, lo_ok) in ((2, 3, lambda t: t < Q(2, 3)), (3, 2, lambda t: Q(2, 3) <= t < Q(199, 200))):
        succ = later = 0
        q = Q(eF, eS)
        for i in range(b // 2, b):
            t = Q(i, b)
            if not lo_ok(t):
                continue
            x = Q(i) ** eF / Q(b) ** (eF - 2)
            y = Q(i) ** eS / Q(b) ** (eS - 2)
            k = floor(y)
            A = k // b
            if A < Q(b, 8) or A + 1 > b:
                continue
            H = Q(eF, eS) * t ** (eF - eS) if eF > eS else Q(eF, eS) / t ** (eS - eF)
            end = x + depth_h(H)
            if end > floor(x) + 1:
                continue
            # slow coordinate at fast coordinate `end`: m * (end/m)^(eS/eF) <= k+1  <=>  end^eS <= m^(eS-eF) (k+1)^eF
            lhs = end ** eS
            rhs = Q(b * b) ** (eS - eF) * Q(k + 1) ** eF
            if lhs > rhs:
                continue
            succ += 1
            # start phase of the slow unit: fast coordinate at slow k, compared with floor(x)
            Yk = m * rpow(D(k) / m, q)
            if Yk.to_integral_value(rounding="ROUND_FLOOR") != floor(x):
                later += 1
        print(f"controls (check.py curved) q={eF}/{eS}, b=6000: {succ} witnesses, {later} in a later fast cell")


def thresholds():
    for T in (13, 55, 601):
        print(f"T={T}: (32T^4)^5 = {(32 * T ** 4) ** 5:.4e}")
    for a in (Q(1), Q(2, 3)):
        g = 1 - (Q(2, 5) + Q(19, 50) * a) / a
        T = 1
        while not (g > Q(12, T)):
            T += 1
        print(f"a={a}: 1 - p_a/a = {g}; bound below the trivial W (W = b) needs 12/T < {g}: T >= {T}, "
              f"b >= (32T^4)^5 = {(32 * T ** 4) ** 5:.4e}; and (g - 12/T) b > 128/5 there: "
              f"{(g - Q(12, T)) * (32 * T ** 4) ** 5 > Q(128, 5)}")
    # drift constant: max |d/dx q x^(q-1)| on [1/8, 1]
    print(f"drift: q=3/2: (3/4)(1/8)^(-1/2) = {0.75 * 8 ** 0.5:.6f}; q=2/3: (2/9)(1/8)^(-4/3) = {Q(2, 9) * 16} "
          f"(<= 16 of signed_gap: room)")


def counts():
    """The weighted step at small sizes: per parent, cost <= W - sum w*miss (from the pointwise lemma) and the
    deficit (R-L)W - sum w*miss that C4.109 must absorb (12b/T in the statement). w = 1 and w = 1_D with
    D = {r : r mod 10 in {0, 3, 7}} (3b/10 digits), cut [0, b) and [b/4, 3b/4), z the parent's left end."""
    for q, b, B in ((Q(3, 2), 1600, 1600), (Q(2, 3), 1600, 1600)):
        m = D(b) * D(B)
        e = D(16) / D(B)
        A0 = Q(B, 8)
        npar = int(B - A0)
        worst = {}
        nparents = 0
        for j in range(0, npar, max(1, npar // 40)):
            P = A0 + j
            z = D(P.numerator) / D(P.denominator) / B
            h = slope(q, z)
            if not (1 <= h <= D(3) / 2):
                continue
            nparents += 1
            L = 1 - depthD(h) + D(3) / 10 * e
            R = 1 + depthD(h) - h - D(13) / 10 * e
            fl, ms = [], []
            for r in range(b):
                f, _, Y0 = unit_flag(q, m, D(b) * D(P.numerator) / D(P.denominator) + r)
                fl.append(1 if f else 0)
                ms.append(missD(L, R, Y0))
            for wname, w in (("w=1", [1] * b), ("w=1_D", [1 if r % 10 in (0, 3, 7) else 0 for r in range(b)])):
                for (u, v) in ((0, b), (b // 4, 3 * b // 4)):
                    W = sum(w[u:v])
                    cost = sum(w[r] * fl[r] for r in range(u, v))
                    miss = sum(w[r] * ms[r] for r in range(u, v))
                    assert cost <= W - miss
                    deficit = (R - L) * W - miss
                    need = cost - (1 - (R - L)) * W
                    key = (wname, u, v)
                    cur = worst.get(key, (D(-10**9), D(-10**9)))
                    worst[key] = (max(cur[0], abs(deficit) / b), max(cur[1], need / b))
        for key, (dv, nd) in sorted(worst.items()):
            print(f"counts q={q} b=B={b}, {nparents} parents, {key[0]}, cut [{key[1]},{key[2]}): cost <= W - sum w miss "
                  f"holds; max |deficit|/b = {dv:.4f}; max (cost - (p_a/a + 8e/5)W)/b = {nd:.4f} "
                  f"(12b/T with T = 1 is 12b)")


if __name__ == "__main__":
    secs = sys.argv[1:] or ["lines", "mutants", "thresholds", "curves", "record", "controls", "counts"]
    for s in secs:
        globals()[s]()
