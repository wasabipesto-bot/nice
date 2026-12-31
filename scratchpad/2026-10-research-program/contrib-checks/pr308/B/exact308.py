"""Referee B, PR 308: exact checks in the cyclotomic integers Z[zeta_n].

Written from the definitions only:
  F(z) = sum_{|k|inf<=D} a_k e(k.z),  e(x) = exp(2 pi i x)
  A(t,z) = H^-1 sum_{h<H} F(z + h*beta*(2t, 3t^2))   (H = 0: A = 0, as Lean's 0^-1 = 0)
beta, t, z rational, so every phase is an n-th root of unity. Coefficients a_k = p/7 + i q/5
(i = zeta^(n/4)). Every quantity is multiplied by a stated integer scale (35*H, or its square)
so that it lies in Z[zeta_n]; elements are sparse integer vectors on zeta^0..zeta^(n-1)
(group ring), and a difference is declared zero only if its reduction modulo the n-th
cyclotomic polynomial is zero: that is equality of complex numbers, exactly.
"""
import time, random
from fractions import Fraction as Fr
from math import gcd
from collections import Counter

MAXN = 2000      # size limit on the field order
MAXCONF = 600    # size limit on the number of configurations


def lcm(a, b):
    return a * b // gcd(a, b)


_cyc = {}


def cyclo(n):
    if n in _cyc:
        return _cyc[n]
    num = [-1] + [0] * (n - 1) + [1]
    for d in range(1, n):
        if n % d == 0:
            den = cyclo(d)
            q = [0] * (len(num) - len(den) + 1)
            for i in range(len(num) - len(den), -1, -1):
                c = num[i + len(den) - 1]  # den monic
                q[i] = c
                for j, dd in enumerate(den):
                    num[i + j] -= c * dd
            assert all(v == 0 for v in num)
            num = q
    _cyc[n] = num
    return num


def is_zero(x, n):
    """x: dict exp->int, exps mod n. True iff sum x_e zeta_n^e == 0."""
    P = cyclo(n)
    f = len(P) - 1
    v = [0] * n
    for e, c in x.items():
        v[e % n] += c
    for i in range(n - 1, f - 1, -1):
        c = v[i]
        if c:
            for j in range(f + 1):
                v[i - f + j] -= c * P[j]
    return all(c == 0 for c in v[:f])


def add(x, y, s=1):
    z = dict(x)
    for e, c in y.items():
        z[e] = z.get(e, 0) + s * c
    return z


def mulc(x, c):
    return {e: c * v for e, v in x.items()}


def mul(x, y, n):
    z = {}
    for e1, c1 in x.items():
        if c1:
            for e2, c2 in y.items():
                if c2:
                    e = (e1 + e2) % n
                    z[e] = z.get(e, 0) + c1 * c2
    return z


def conj(x, n):
    return {(-e) % n: c for e, c in x.items()}


def root(r, n):
    e = r * n
    assert e.denominator == 1
    return {int(e) % n: 1}


def box(L):
    return [(u, v) for u in range(-L, L + 1) for v in range(-L, L + 1)]


def gauss35(re, im, n):   # 35*(re + i im) as an element; re = p/7, im = q/5
    a, b = re * 35, im * 35
    assert a.denominator == 1 and b.denominator == 1
    x = {}
    if a:
        x[0] = int(a)
    if b:
        x[n // 4] = x.get(n // 4, 0) + int(b)
    return x


OFFGRID = [(Fr(1, 3), Fr(-5, 2)), (Fr(7, 4), Fr(9, 5)), (Fr(-2, 3), Fr(1, 6)), (Fr(13, 6), Fr(-11, 4))]


def run_config(D, H, beta, t, a, label, out, st):
    x = beta * 2 * t
    y = beta * 3 * t * t
    ym = beta * 3 * t                 # mutant P' = (2t, 3t)
    qs = [2 * D + 1, 2 * D + 2, 2 * D + 3] + ([2 * D] if D >= 1 else [])
    for qi, q in enumerate(qs):
        first = (qi == 0)
        n = 4
        rs = [x, y, ym, Fr(1, q)] + ([c for p in OFFGRID for c in p] if first else [])
        for r in rs:
            n = lcm(n, r.denominator)
        if n > MAXN:
            out.append(f"skip {label} q={q}: n={n}")
            st['skipped'] += 1
            continue
        st['maxn'] = max(st['maxn'], n)
        S = 35 * max(H, 1)           # scale of A
        coef = {k: gauss35(re, im, n) for k, (re, im) in a.items()}   # 35 a_k

        def F35(z1, z2, cf=coef):    # 35*F(z)
            v = {}
            for (k1, k2), c in cf.items():
                v = add(v, mul(c, root(k1 * z1 + k2 * z2, n), n))
            return v

        def A_direct(z1, z2, xx=x, yy=y):   # S*A = 35*sum_h F(z + h move) (H>=1); 0 for H=0
            v = {}
            for h in range(H):
                v = add(v, F35(z1 + h * xx, z2 + h * yy))
            return v

        # H*pulse_k = sum_h e(h*beta*slope_k)
        Hpulse = {}
        for k in coef:
            s = k[0] * x + k[1] * y
            v = {}
            for h in range(H):
                v = add(v, root(h * s, n))
            Hpulse[k] = v
            # closed form: (H pulse)(e(s)-1) == e(Hs)-1
            lhs = mul(v, add(root(s, n), {0: 1}, -1), n)
            rhs = add(root(H * s, n), {0: 1}, -1)
            st['checks'] += 1
            if not is_zero(add(lhs, rhs, -1), n):
                st['fail'] += 1; out.append(f"FAIL closed form {label} k={k}")
            if s.denominator == 1 and H > 0:
                st['resonant'] += 1; st['checks'] += 1
                if not is_zero(add(v, {0: H}, -1), n):
                    st['fail'] += 1; out.append(f"FAIL resonance {label} k={k}")
        c = {k: mul(coef[k], Hpulse[k], n) for k in coef}      # S * c_k  (S = 35H)
        cc = {k: conj(c[k], n) for k in c}
        C, Cm = {}, {}
        for u in c:
            for v in c:
                l = (u[0] - v[0], u[1] - v[1])
                C[l] = add(C.get(l, {}), mul(c[u], cc[v], n))            # S^2 C_l
                Cm[l] = add(Cm.get(l, {}), mul(conj(c[u], n), c[v], n))  # mutant
        assert all(max(abs(l[0]), abs(l[1])) <= 2 * D for l in C)
        diag = {}
        for k in coef:
            diag = add(diag, mul(mul(coef[k], conj(coef[k], n), n),
                                 mul(Hpulse[k], conj(Hpulse[k], n), n), n))   # S^2 * diagonal
        st['checks'] += 1
        if not is_zero(add(C.get((0, 0), {}), diag, -1), n):
            st['fail'] += 1; out.append(f"FAIL C0 != diagonal {label}")

        def ev(cf, z1, z2):
            v = {}
            for (l1, l2), cl in cf.items():
                v = add(v, mul(cl, root(l1 * z1 + l2 * z2, n), n))
            return v

        pts = [(Fr(j1, q), Fr(j2, q)) for j1 in range(q) for j2 in range(q)]
        gridsum = {}
        for (z1, z2) in pts + (OFFGRID if first else []):
            ongrid = (z1, z2) in pts and z1.denominator <= q and 0 <= z1 < 1 and 0 <= z2 < 1
            Ad = A_direct(z1, z2)
            Ae = ev(c, z1, z2)
            st['checks'] += 1
            if not is_zero(add(Ad, Ae, -1), n):
                st['fail'] += 1; out.append(f"FAIL expansion {label} q={q} z=({z1},{z2})")
            sq = mul(Ad, conj(Ad, n), n)                 # S^2 |A|^2
            st['checks'] += 1
            if not is_zero(add(sq, ev(C, z1, z2), -1), n):
                st['fail'] += 1; out.append(f"FAIL square {label} q={q} z=({z1},{z2})")
            if ongrid:
                gridsum = add(gridsum, sq)
            if first and H >= 1:
                # (m1) square before averaging: 35^2 H sum_h |F_h|^2 vs S^2|A|^2
                ms = {}
                for h in range(H):
                    Fv = F35(z1 + h * x, z2 + h * y)
                    ms = add(ms, mul(Fv, conj(Fv, n), n))
                st['mut_sq_tot'] += 1
                if not is_zero(add(mulc(ms, H), sq, -1), n):
                    st['mut_sq_fail'] += 1
                # (m2) conjugate on the other factor
                st['mut_conj_tot'] += 1
                if not is_zero(add(sq, ev(Cm, z1, z2), -1), n):
                    st['mut_conj_fail'] += 1
                # (m3) degree box 2D-1
                if D >= 1:
                    Cb = {l: v for l, v in C.items() if max(abs(l[0]), abs(l[1])) <= 2 * D - 1}
                    st['mut_box_tot'] += 1
                    if not is_zero(add(sq, ev(Cb, z1, z2), -1), n):
                        st['mut_box_fail'] += 1
                # (m4) P' = (2t, 3t) in the translates, against the true coefficients
                st['mut_P_tot'] += 1
                if not is_zero(add(A_direct(z1, z2, x, ym), Ae, -1), n):
                    st['mut_P_fail'] += 1
                # (m5) pulse normalised by 1/H^2
                if H >= 2:
                    st['mut_H2_tot'] += 1
                    if not is_zero(add(mulc(Ad, H), Ae, -1), n):
                        st['mut_H2_fail'] += 1
                # (m6) opposite phase sign in the pulse
                neg = {}
                for k in coef:
                    s = k[0] * x + k[1] * y
                    pv = {}
                    for h in range(H):
                        pv = add(pv, root(-h * s, n))
                    neg = add(neg, mul(mul(coef[k], pv, n), root(k[0] * z1 + k[1] * z2, n), n))
                st['mut_sign_tot'] += 1
                if not is_zero(add(Ad, neg, -1), n):
                    st['mut_sign_fail'] += 1
        alias = {}
        for l, cl in C.items():
            if l != (0, 0) and l[0] % q == 0 and l[1] % q == 0:
                alias = add(alias, cl)
        st['checks'] += 1
        # grid sum = q^2 (diag + alias)
        if not is_zero(add(gridsum, mulc(add(diag, alias), q * q), -1), n):
            st['fail'] += 1; out.append(f"FAIL grid = diag + alias {label} q={q}")
        exact = is_zero(add(gridsum, mulc(diag, q * q), -1), n)
        if q > 2 * D:
            st['grid_checks'] += 1; st['checks'] += 1
            if not exact:
                st['fail'] += 1; out.append(f"FAIL grid mean {label} q={q}")
        else:
            st['q2D_tot'] += 1
            if not exact:
                st['q2D_fail'] += 1
        st['fields'] += 1


def main():
    t0 = time.time()
    rng = random.Random(30801)
    out = []
    st = Counter()
    bt = [(Fr(1, 5), Fr(2, 3)), (Fr(-2, 7), Fr(-1, 2)), (Fr(0), Fr(2, 3)), (Fr(1, 2), Fr(1, 2)),
          (Fr(3), Fr(5, 4)), (Fr(1, 4), Fr(0)), (Fr(1, 3), Fr(-3, 2))]
    confs = 0
    for D in (0, 1, 2):
        arrays = [('random', {k: (Fr(rng.randint(-9, 9), 7), Fr(rng.randint(-9, 9), 5)) for k in box(D)})]
        if D == 0:
            arrays.append(('const', {(0, 0): (Fr(0), Fr(2))}))
        if D >= 1:
            arrays.append(('corners', {(D, -D): (Fr(0), Fr(1)), (-D, D): (Fr(1), Fr(0))}))
            arrays.append(('repdiff', {(-1, 0): (Fr(1), Fr(0)), (0, 0): (Fr(1), Fr(0)), (1, 0): (Fr(-1), Fr(0)),
                                       (0, 1): (Fr(0), Fr(1)), (1, 1): (Fr(1, 7), Fr(-2, 5))}))
        if D == 2:
            arrays.append(('alias', {(2, 0): (Fr(1), Fr(0)), (-2, 0): (Fr(1), Fr(0))}))
        for name, a in arrays:
            for H in (0, 1, 2, 3, 5):
                for beta, t in bt:
                    if confs >= MAXCONF:
                        break
                    run_config(D, H, beta, t, a, f"D={D} {name} H={H} beta={beta} t={t}", out, st)
                    confs += 1
    # named controls
    n = 20
    # the notes' alias: unit modes at +-(2,0), H=1: order-4 grid mean 4, order-5 grid mean 2
    for q, want in ((4, 4), (5, 2)):
        tot = 0
        for j1 in range(q):
            for j2 in range(q):
                z = Fr(j1, q)
                A = add(root(2 * z, n), root(-2 * z, n))
                s = mul(A, conj(A, n), n)
                tot = add(tot if tot else {}, s)
        ok = is_zero(add(tot, {0: want * q * q}, -1), n)
        out.append(f"control alias +-(2,0) order {q}: mean {want}: {'holds' if ok else 'FAILS'}")
    # unit wave, H=2, half-period step: A = 0 while the mean of |F|^2 over translates is 1
    z = Fr(3, 20)
    A = add(root(z, n), root(z + Fr(1, 2), n))
    out.append(f"control unit wave H=2 half step: A == 0: {is_zero(A, n)}")
    out.append(f"configs {confs}; fields {st['fields']} (skipped {st['skipped']}); largest field order {st['maxn']}; "
               f"exact checks {st['checks']}, failures {st['fail']}; exact resonances {st['resonant']}; "
               f"grid-mean exactness checks (q>2D) {st['grid_checks']}")
    for m in ('sq', 'conj', 'box', 'P', 'H2', 'sign'):
        out.append(f"mutant {m}: fails at {st['mut_' + m + '_fail']} of {st['mut_' + m + '_tot']} points")
    out.append(f"mutant q=2D: grid mean differs from diagonal in {st['q2D_fail']} of {st['q2D_tot']} cases")
    out.append(f"elapsed {time.time() - t0:.1f} s")
    print("\n".join(out))


if __name__ == '__main__':
    main()
