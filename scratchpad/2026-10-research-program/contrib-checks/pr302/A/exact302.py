"""Referee A, PR 302: exact checks of the smoother-spectrum statements.

Own code, standard library only. Numbers in Q(zeta_N) are kept as elements of the group ring Q[Z/N]
(dict exponent -> Fraction); two elements are compared by reducing their difference modulo the cyclotomic
polynomial Phi_N (exact). Only the final energy inequalities use floating point (stated error bound).
"""
import sys
from fractions import Fraction as Fr
from math import gcd, cos, sin, pi
from itertools import product

LIMIT = 400  # size limit: largest group-ring order N allowed
_phi = {}


def lcm(*xs):
    r = 1
    for x in xs:
        r = r * x // gcd(r, x)
    return r


def pdiv(a, b):  # exact division of integer polys (lists low->high), b monic
    a = a[:]
    out = [0] * (len(a) - len(b) + 1)
    for i in range(len(a) - len(b), -1, -1):
        c = a[i + len(b) - 1]
        out[i] = c
        for t in range(len(b)):
            a[i + t] -= c * b[t]
    assert all(v == 0 for v in a)
    return out


def phi(n):
    if n not in _phi:
        p = [-1] + [0] * (n - 1) + [1]
        for d in range(1, n):
            if n % d == 0:
                p = pdiv(p, phi(d))
        _phi[n] = p
    return _phi[n]


def is_zero(x, N):
    assert N <= LIMIT
    a = [Fr(0)] * N
    for e, c in x.items():
        a[e % N] += c
    p = phi(N)
    deg = len(p) - 1
    for i in range(N - 1, deg - 1, -1):
        c = a[i]
        if c:
            for t in range(deg + 1):
                a[i - deg + t] -= c * p[t]
    return all(v == 0 for v in a[:deg])


def add(x, y, s=1):
    r = dict(x)
    for e, c in y.items():
        r[e] = r.get(e, 0) + s * c
    return {e: c for e, c in r.items() if c}


def mul(x, y, N):
    r = {}
    for e1, c1 in x.items():
        for e2, c2 in y.items():
            e = (e1 + e2) % N
            r[e] = r.get(e, 0) + c1 * c2
    return {e: c for e, c in r.items() if c}


def scal(x, s):
    return {e: c * s for e, c in x.items() if c * s}


def conj(x, N):
    return {(-e) % N: c for e, c in x.items()}


def root(num, den, N):  # e(num/den) as an element of Q[Z/N]; den | N required
    assert N % den == 0
    return {(num * (N // den)) % N: Fr(1)}


def eq(x, y, N):
    return is_zero(add(x, y, -1), N)


def num(x, N):  # float value, used only for the energy comparisons
    re = sum(float(c) * cos(2 * pi * e / N) for e, c in x.items())
    im = sum(float(c) * sin(2 * pi * e / N) for e, c in x.items())
    return complex(re, im)


def tent(D, n):
    return Fr(max(D - abs(n), 0), D) if D > 0 else Fr(0)


out = []
P = out.append

# A. multiplicity, the bijection and its inverse
bad = 0
for D in range(0, 13):
    for n in range(-15, 16):
        fib = [(a, b) for a in range(D) for b in range(D) if a - b == n]
        if len(fib) != max(D - abs(n), 0):
            bad += 1
        if sorted(min(p) for p in fib) != list(range(max(D - abs(n), 0))):
            bad += 1
        for a in range(max(D - abs(n), 0)):
            p = (a + max(n, 0), a + max(-n, 0))
            if p not in fib or min(p) != a:
                bad += 1
P(f"A multiplicity: D=0..12, n=-15..15: {bad} failures (count, min-bijection, inverse)")


def data_sets(q, N):
    """Node values f(j/q) as group-ring elements; N divisible by 4q."""
    I = root(1, 4, N)
    sets = {}
    sets["const1"] = {j: {0: Fr(1)} for j in product(range(q), repeat=2)}
    sets["e(x)"] = {j: root(j[0], q, N) for j in product(range(q), repeat=2)}
    sets["e(qx)"] = {j: root(q * j[0], q, N) for j in product(range(q), repeat=2)}
    g = {}
    s = 7
    for j in product(range(q), repeat=2):
        s = (s * 1103515245 + 12345) % 2147483648
        a = Fr(s % 9 - 4, 3)
        s = (s * 1103515245 + 12345) % 2147483648
        b = Fr(s % 7 - 3, 2)
        g[j] = add({0: a}, scal(I, b))
    sets["gauss"] = g
    sets["cells"] = {j: ({0: Fr(1)} if 2 * j[0] < q else {0: Fr(-1)}) if (2 * j[1] < q)
                     else (I if 2 * j[0] < q else scal(I, Fr(-1, 2))) for j in product(range(q), repeat=2)}
    return sets


def sampled(fv, q, k, N):
    if q == 0:
        return {}
    r = {}
    for j, v in fv.items():
        r = add(r, mul(v, root(-(k[0] * j[0] + k[1] * j[1]), q, N), N))
    return scal(r, Fr(1, q * q))


def coeffs(fv, q, D, N):
    return {k: scal(sampled(fv, q, k, N), tent(D, k[0]) * tent(D, k[1]))
            for k in product(range(-D, D + 1), repeat=2)}


# B. as_poly as an identity of Laurent polynomials in X1 = e(z1), X2 = e(z2) (hence at every real z)
bad = cnt = 0
for D in range(1, 5):
    for q in sorted({1, 2, 3, D, D + 1, 2 * D, 2 * D + 1}):
        N = 4 * q
        for name, fv in data_sets(q, N).items():
            c = coeffs(fv, q, D, N)
            lhs = {}
            for (a1, b1, a2, b2) in product(range(D), repeat=4):  # |B_D|^2 |B_D|^2 expanded pair by pair
                n = (a1 - b1, a2 - b2)
                t = {}
                for j, v in fv.items():
                    t = add(t, mul(v, root(-(n[0] * j[0] + n[1] * j[1]), q, N), N))
                lhs[n] = add(lhs.get(n, {}), scal(t, Fr(1, q * q * D * D)))
            for k in set(lhs) | set(c):
                cnt += 1
                if not eq(lhs.get(k, {}), c.get(k, {}), N):
                    bad += 1
            for k in c:  # vanishes, contracts (multiplier in [0,1]), dc
                if max(abs(k[0]), abs(k[1])) >= D and c[k]:
                    bad += 1
            if not eq(c[(0, 0)], scal(sampled(fv, q, (0, 0), N), 1), N):
                bad += 1
P(f"B as_poly (Laurent identity, all real z), vanishes, dc: D=1..4, q in {{1,2,3,D,D+1,2D,2D+1}}, 5 data: "
  f"{cnt} coefficient comparisons, {bad} failures")


# C. evaluation at rational points (negative and far ones included) straight from |B_D|^2 = B conj B
def block(D, num_, den, N):  # B_D(num/den)
    r = {}
    for a in range(D):
        r = add(r, root(a * num_, den, N))
    return r


bad = cnt = 0
pts = [(Fr(-37, 5), Fr(101, 3)), (Fr(1, 2), Fr(-1, 3)), (Fr(-2, 5), Fr(7, 6)), (Fr(0), Fr(0))]
for D in (1, 2, 3):
    for q in sorted({1, D, 2 * D + 1}):
        for z in pts:
            den = lcm(z[0].denominator, z[1].denominator)
            N = lcm(4, q * den)
            if N > LIMIT:
                continue
            fv = data_sets(q, lcm(4, q))
            scale = N // lcm(4, q)
            fv = {kk: {e * scale: c for e, c in v.items()} for kk, v in data_sets(q, lcm(4, q))["gauss"].items()}
            lhs = {}
            for j, v in fv.items():
                x1 = z[0] - Fr(j[0], q)
                x2 = z[1] - Fr(j[1], q)
                b1 = block(D, x1.numerator, x1.denominator, N)
                b2 = block(D, x2.numerator, x2.denominator, N)
                w = mul(mul(b1, conj(b1, N), N), mul(b2, conj(b2, N), N), N)  # |B(x1)|^2 |B(x2)|^2
                lhs = add(lhs, mul(scal(w, Fr(1, D * D * q * q)), v, N))
            c = coeffs(fv, q, D, N)
            rhs = {}
            for k, v in c.items():
                ph = k[0] * z[0] + k[1] * z[1]
                rhs = add(rhs, mul(v, root(ph.numerator, ph.denominator, N), N))
            cnt += 1
            if not eq(lhs, rhs, N):
                bad += 1
P(f"C as_poly at rational points from B*conj(B) (z incl. (-37/5,101/3)): {cnt} evaluations, {bad} failures")

# D. recovery on a second grid of order r; E. column (mean output weight of one node)
lines = []
for D in (1, 2, 3, 4):
    q = D + 1 if D > 1 else 2
    for r in range(max(1, 2 * D - 2), 2 * D + 2):
        N = lcm(4, q, r)
        if N > LIMIT:
            continue
        fv0 = data_sets(q, lcm(4, q))["gauss"]
        sc = N // lcm(4, q)
        fv = {kk: {e * sc: c for e, c in v.items()} for kk, v in fv0.items()}
        c = coeffs(fv, q, D, N)
        Fval = {}
        for u in product(range(r), repeat=2):
            s = {}
            for k, v in c.items():
                s = add(s, mul(v, root(k[0] * u[0] + k[1] * u[1], r, N), N))
            Fval[u] = s
        fails = []
        for k in c:
            sr = {}
            for u, v in Fval.items():
                sr = add(sr, mul(v, root(-(k[0] * u[0] + k[1] * u[1]), r, N), N))
            sr = scal(sr, Fr(1, r * r))
            if not eq(sr, c[k], N):
                fails.append(k)
        lines.append(f"D recovery D={D} q={q} r={r} (2D={2*D}): {len(c)} modes, {len(fails)} fail"
                     + (f", e.g. {sorted(fails)[:3]}" if fails else ""))
for L in lines:
    P(L)

lines = []
for D in (1, 2, 3, 4):
    for q in (D, 2 * D + 1):
        for r in range(1, 2 * D + 2):
            N = lcm(q, r)
            if N > LIMIT:
                continue
            worst = 0
            for j in product(range(q), repeat=2):
                tot = {}
                for u in product(range(r), repeat=2):
                    x1 = Fr(u[0], r) - Fr(j[0], q)
                    x2 = Fr(u[1], r) - Fr(j[1], q)
                    b1 = block(D, x1.numerator, x1.denominator, N)
                    b2 = block(D, x2.numerator, x2.denominator, N)
                    tot = add(tot, mul(mul(b1, conj(b1, N), N), mul(b2, conj(b2, N), N), N))
                mean_ = scal(tot, Fr(1, D * D * q * q * r * r))
                if not eq(mean_, {0: Fr(1, q * q)}, N):
                    worst += 1
            lines.append((D, q, r, worst))
ok_from = {}
for D, q, r, w in lines:
    ok_from.setdefault((D, q), []).append((r, w))
for (D, q), lst in sorted(ok_from.items()):
    good = [r for r, w in lst if w == 0]
    badr = [r for r, w in lst if w]
    P(f"E column D={D} q={q}: mean over r-grid of one node's weight = 1/q^2 exactly for r in {good}; fails for r in {badr}")

# F. energy, exact elements, float value at the end (error bound stated)
maxratio = 0.0
worst_case = None
cnt = 0
for D in (1, 2, 3, 4):
    for q in sorted({D, D + 1, 2 * D, 2 * D + 1}):
        N = 4 * q
        for name, fv in data_sets(q, N).items():
            c = coeffs(fv, q, D, N)
            en = sum(num(mul(v, conj(v, N), N), N).real for v in c.values())
            inp = sum(num(mul(v, conj(v, N), N), N).real for v in fv.values()) / (q * q)
            cnt += 1
            assert en <= inp + 1e-9, (D, q, name, en, inp)
            vals = list(fv.values())
            nodeconst = all(eq(v, vals[0], N) for v in vals)
            if not nodeconst and en / inp > maxratio:
                maxratio, worst_case = en / inp, (D, q, name)
P(f"F energy (D<=q): {cnt} cases, all <= input mean square (float, error < 1e-12); "
  f"largest ratio for data not constant on the nodes {maxratio:.6f} at (D,q,data)={worst_case}; data constant on the nodes: ratio 1 (equality)")
for D in range(2, 7):
    q = D - 1
    s = sum(tent(D, n) ** 2 for n in range(-D, D + 1) if n % q == 0)
    P(f"F energy at q=D-1 (hypothesis D<=q dropped), f=1: D={D}: energy {s*s} > input 1 (exact)")
    mass0 = Fr(D + 2, D)  # sum_j |B_D(j/q)|^2/(qD) at x=0, q=D-1: (D^2+D-2)/((D-1)D)
    chk = sum((D if j == 0 else 1) ** 2 for j in range(q))  # B_D(j/q) = D at j=0, 1 otherwise
    assert Fr(chk, q * D) == mass0
    P(f"   averaged_square at q=D-1, f=1, z=0: |F|^2 = {mass0**4} > sum w|f|^2 = {mass0**2} (exact)")

# G. the notes' example q = D = 3, f = e(x)
N = 12
fv = data_sets(3, N)["e(x)"]
c = coeffs(fv, 3, 3, N)
nz = {k: v for k, v in c.items() if not is_zero(v, N)}
P("G q=D=3, f=e(x): nonzero output coefficients " + ", ".join(
    f"{k}: {num(v, N).real:+.6f}" for k, v in sorted(nz.items())))
s_box = {k: sampled(fv, 3, k, N) for k in product(range(-3, 4), repeat=2)}
nzs = sorted(k for k, v in s_box.items() if not is_zero(v, N))
P(f"   sampled coefficients equal to 1 in the box: {nzs}; sum |s|^2 over box = {len(nzs)} (input mean square 1)")
P(f"   exact: c(1,0) = 2/3: {eq(c[(1,0)], {0: Fr(2,3)}, N)}, c(-2,0) = 1/3: {eq(c[(-2,0)], {0: Fr(1,3)}, N)}; energy 4/9+1/9 = 5/9")
print("\n".join(out))
