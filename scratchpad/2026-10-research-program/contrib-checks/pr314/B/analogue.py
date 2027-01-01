"""PR 314 referee B: small analogues (outside the record's range) of the objects of translated_square.

Own code from the definitions: phi flat on the b^m cells, f = phi - equal-weight mean of the b^2 child lower-corner
values on each parent (C4.88 `differenceTest`), F = finite node sum with product Fejer weights on the mesh
q = (2D+1) b^m (C4.85 `smooth`), its coefficients a_k = (1-|k1|/D)(1-|k2|/D) * sampled coefficient (computed here
from the kernel expansion, then checked against F pointwise), sample t_j = (j+xi)/N in [1/2,3/4) (exact Fractions,
exact window), Z_j = ({R t^2}, {R t^3}), A(t,z) = H^-1 sum_{h<H} F(z + h beta (2t, 3t^2)) evaluated from the NODE SUM
(not from the coefficients), rho_k = sample mean of |p_k(t_j)|^2 by direct sums and by the closed Fejer form.
Phases are reduced modulo 1 in exact rationals before conversion to double; all trig in double precision.
"""
from fractions import Fraction as Q
from math import floor, ceil, pi, sin, cos
import cmath, random

random.seed(31415)
MAXQ = 130  # size limit on the mesh


def e(x):  # x a Fraction or float; reduce mod 1 first when exact
    if isinstance(x, Q):
        x = x - floor(x)
    return cmath.exp(2j * pi * float(x))


def kernel(D, x):  # Fejer: |sum_{a<D} e(a x)|^2 / D, x float
    s = sum(cmath.exp(2j * pi * a * x) for a in range(D))
    return abs(s) ** 2 / D


def build(b, m, D):
    q = (2 * D + 1) * b ** m
    assert q <= MAXQ
    B = b ** m
    P = b ** (m - 1)
    phi = [[cmath.rect(random.random() ** 0.3, 2 * pi * random.random()) for _ in range(B)] for _ in range(B)]
    # a large low mode: add a slowly varying component (still |phi| <= 1 after scaling)
    for x in range(B):
        for y in range(B):
            phi[x][y] = 0.5 * phi[x][y] + 0.5 * cmath.exp(2j * pi * (x / B))
    avg = [[sum(phi[b * u + a1][b * v + a2] for a1 in range(b) for a2 in range(b)) / b ** 2 for v in range(P)]
           for u in range(P)]
    # node values f(j/q): cell = floor(B j / q) = j // (2D+1); parent = floor(P j / q)
    fn = [[phi[j1 // (2 * D + 1)][j2 // (2 * D + 1)] - avg[(P * j1) // q][(P * j2) // q] for j2 in range(q)]
          for j1 in range(q)]
    return q, fn


def node_eval(q, D, fn, z):
    w1 = [kernel(D, z[0] - j / q) / q for j in range(q)]
    w2 = [kernel(D, z[1] - j / q) / q for j in range(q)]
    return sum(w1[j1] * sum(w2[j2] * fn[j1][j2] for j2 in range(q)) for j1 in range(q))


def coeffs(q, D, fn):
    a = {}
    for k1 in range(-D, D + 1):
        for k2 in range(-D, D + 1):
            tri = max(0, 1 - abs(k1) / D) * max(0, 1 - abs(k2) / D)
            if tri == 0:
                a[(k1, k2)] = 0j
                continue
            s = sum(fn[j1][j2] * e(Q(-(k1 * j1 + k2 * j2), q)) for j1 in range(q) for j2 in range(q))
            a[(k1, k2)] = tri * s / q ** 2
    return a


def poly_eval(a, z):
    return sum(c * cmath.exp(2j * pi * (k[0] * z[0] + k[1] * z[1])) for k, c in a.items())


def fejer_closed(H, x):  # |H^-1 sum_{h<H} e(h x)|^2
    x = x - floor(x)
    s = sin(pi * float(x))
    if abs(s) < 1e-300:
        return 1.0
    return (sin(pi * H * float(x)) / (H * s)) ** 2


def run(b, m, D, N, xi, r, G):
    q, fn = build(b, m, D)
    a = coeffs(q, D, fn)
    R = b ** r
    beta = Q(R) / N
    H = floor(1 / (G * beta))
    assert H >= 1
    lo, hi = ceil(N / 2 - xi), ceil(3 * N / 4 - xi)
    W = list(range(lo, hi))
    ts = [(j + xi) / N for j in W]
    assert all(Q(1, 2) <= t < Q(3, 4) for t in ts)
    # I1: node sum = poly
    pts = [(random.random(), random.random()) for _ in range(12)] + \
          [((R * t * t) % 1, (R * t ** 3) % 1) for t in ts[:6]]
    err_poly = max(abs(node_eval(q, D, fn, (float(z[0]), float(z[1]))) - poly_eval(a, (float(z[0]), float(z[1]))))
                   for z in pts)
    # rho_k: direct and closed
    def pk(t, k, HH):
        return sum(e(h * beta * (2 * k[0] * t + 3 * k[1] * t * t)) for h in range(HH)) / HH
    rho = {}
    err_closed = 0.0
    for k in a:
        vals = [abs(pk(t, k, H)) ** 2 for t in ts]
        rho[k] = sum(vals) / len(ts)
        cl = sum(fejer_closed(H, beta * (2 * k[0] * t + 3 * k[1] * t * t)) for t in ts) / len(ts)
        err_closed = max(err_closed, abs(cl - rho[k]))
    spectrum = sum(abs(c) ** 2 * rho[k] for k, c in a.items())
    diag_mean = sum(sum(abs(c) ** 2 * abs(pk(t, k, H)) ** 2 for k, c in a.items()) for t in ts) / len(ts)
    # A from the node sum, at the curve points and on the grid of order 2D+1 (grid_mean) at three times
    def A(t, z, HH):
        return sum(node_eval(q, D, fn, ((z[0] + h * beta * 2 * t) % 1, (z[1] + h * beta * 3 * t * t) % 1))
                   for h in range(HH)) / HH
    Avals = [A(t, (float((R * t * t) % 1), float((R * t ** 3) % 1)), H) for t in ts]
    msq = sum(abs(v) ** 2 for v in Avals) / len(ts)
    Qg = 2 * D + 1
    err_grid = 0.0
    for t in (ts[:2] if H <= 20 else ts[:1] if H <= 40 else []):  # grid_mean only where affordable
        gm = sum(abs(A(t, (x / Qg, y / Qg), H)) ** 2 for x in range(Qg) for y in range(Qg)) / Qg ** 2
        dg = sum(abs(c) ** 2 * abs(pk(t, k, H)) ** 2 for k, c in a.items())
        err_grid = max(err_grid, abs(gm - dg))
    # split at the radius floor(b^(m/3)) (exact integer cube root)
    radius = max(x for x in range(0, 50) if x ** 3 <= b ** m)
    cube = radius ** 3 == b ** m
    low = [k for k in a if max(abs(k[0]), abs(k[1])) <= radius]
    high = [k for k in a if max(abs(k[0]), abs(k[1])) > radius]
    L = sum(abs(a[k]) ** 2 for k in low)
    Bobs = max((rho[k] for k in high), default=0.0)
    total = sum(abs(c) ** 2 for c in a.values())
    split_ok = spectrum <= L + Bobs + 1e-12
    mut_nolow = spectrum <= Bobs + 1e-12
    at_boundary = sum(1 for k in a if max(abs(k[0]), abs(k[1])) == radius)
    # bounded_test with three multipliers
    bt = []
    for U in ([1.0] * len(ts), [v.conjugate() / abs(v) if abs(v) > 0 else 1 for v in Avals],
              [cmath.exp(2j * pi * random.random()) for _ in ts]):
        lhs = abs(sum(u * v for u, v in zip(U, Avals)) / len(ts)) ** 2
        bt.append(lhs <= msq + 1e-12)
    print(f"b={b} m={m} D={D} q={q} N={N} xi={xi} R={R} beta={beta} G={G} H={H} #W={len(W)}"
          f" radius={radius} (b^(m/3) integer: {cube}; modes at |k|=radius: {at_boundary})")
    print(f"   total energy={total:.6f} a(0,0)={abs(a[(0,0)]):.2e} low energy L={L:.6f} max high rho={Bobs:.6f}")
    print(f"   |node sum - poly| max={err_poly:.2e}; |closed - direct rho| max={err_closed:.2e};"
          f" |E_j diag - spectrum|={abs(diag_mean-spectrum):.2e}; grid_mean residual={err_grid:.2e}")
    print(f"   spectrum={spectrum:.6f}  translated mean square at the curve={msq:.6f}  difference={msq-spectrum:+.3e}")
    print(f"   split spectrum<=L+B: {split_ok}; MUTANT low set dropped spectrum<=B: {mut_nolow}"
          f" (gap {spectrum-Bobs:+.4f}); bounded_test (1, aligned, random): {bt}")
    return dict(err=max(err_poly, err_closed, abs(diag_mean - spectrum), err_grid), split=split_ok,
                nolow=mut_nolow, bt=all(bt))


if __name__ == '__main__':
    # version 2: D well above the radius so that the high set carries energy; G < 1 allowed (outside the range)
    # so that H*beta*K is large at the first high frequency and the high responses are small.
    cases = [
        (2, 3, 6, Q(120), Q(0), 2, Q(1, 3)),          # b^(m/3)=2 exact; high set 3..6
        (2, 3, 6, Q(361, 3), Q(-5, 7), 3, Q(1, 4)),   # negative shift, rational N
        (3, 2, 6, Q(120), Q(2, 3), 2, Q(1, 3)),       # 3^(2/3) not an integer, radius 2
        (8, 1, 6, Q(128), Q(-2), 1, Q(1, 5)),         # 8^(1/3)=2 exact
        (2, 3, 6, Q(60), Q(0), 3, Q(2)),              # H*beta*K of order one: large high responses
    ]
    res = [run(*c) for c in cases]
    # generic polynomial with a large low mode and complex data (the claim's control), A from the polynomial
    gen = []
    for (N, xi, beta, H, D, rad) in [(Q(150), Q(-3, 2), Q(2, 5), 7, 5, 1), (Q(401, 3), Q(1, 9), Q(3, 7), 9, 4, 2)]:
        a = {(k1, k2): complex(random.gauss(0, 1), random.gauss(0, 1)) for k1 in range(-D, D + 1) for k2 in range(-D, D + 1)}
        a[(1, 0)] = 6 + 4j                                  # large low mode
        s = sum(abs(c) ** 2 for c in a.values()) ** 0.5
        a = {k: c / s for k, c in a.items()}
        ts = [(j + xi) / N for j in range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi))]
        rho = {k: sum(fejer_closed(H, beta * (2 * k[0] * t + 3 * k[1] * t * t)) for t in ts) / len(ts) for k in a}
        spec = sum(abs(c) ** 2 * rho[k] for k, c in a.items())
        low = [k for k in a if max(map(abs, k)) <= rad]
        L = sum(abs(a[k]) ** 2 for k in low)
        Bh = max(rho[k] for k in a if max(map(abs, k)) > rad)
        R = 5
        msq = sum(abs(sum(poly_eval(a, (float((R * t * t + h * beta * 2 * t) % 1), float((R * t ** 3 + h * beta * 3 * t * t) % 1)))
                          for h in range(H)) / H) ** 2 for t in ts) / len(ts)
        # the boundary frequency moved to the other set: split with U = box(rad-1) and box(rad+1)
        alt = []
        for r2 in (rad - 1, rad + 1):
            L2 = sum(abs(a[k]) ** 2 for k in a if max(map(abs, k)) <= r2)
            B2 = max(rho[k] for k in a if max(map(abs, k)) > r2)
            alt.append(spec <= L2 + B2 + 1e-12)
        gen.append((spec <= L + Bh + 1e-12, spec <= Bh + 1e-12, alt))
        print(f"generic: N={N} xi={xi} beta={beta} H={H} D={D} radius={rad} #W={len(ts)}: low energy={L:.4f}"
              f" max high rho={Bh:.4f} spectrum={spec:.4f} (curve mean square {msq:.4f}); split {gen[-1][0]};"
              f" MUTANT low dropped {gen[-1][1]}; boundary moved (rad-1, rad+1) {alt}")
    print(f"\nSUMMARY: cases={len(res)} max float residual={max(r['err'] for r in res):.2e};"
          f" split held in {sum(r['split'] for r in res)}/{len(res)}; low-set-dropped mutant held in"
          f" {sum(r['nolow'] for r in res)}/{len(res)}; bounded_test held in {sum(r['bt'] for r in res)}/{len(res)}")
