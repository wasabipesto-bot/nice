# Referee A, PR 304: own checks from the mathematics (standard library only).
# Exact parts: Fractions and the group ring Q[x]/(x^q - 1) (x = e(-1/q)).
# Numerical parts: Decimal at 70 digits; every evaluation error below 1e-50 (stated in the output).
import sys
from fractions import Fraction as Fr
from decimal import Decimal as Dm, getcontext
from itertools import product
from random import Random

getcontext().prec = 70
LIMIT = 80  # size limit: no mesh above 80 per axis
rng = Random(30431)

def nodes(n):
    return list(product(range(n), repeat=2))

def box(T):
    return list(product(range(-T, T + 1), repeat=2))

def height(k):
    return max(abs(k[0]), abs(k[1]))

# ---------- Decimal pi, cos, sin ----------
def dpi():
    getcontext().prec += 10
    def atan_inv(n):
        x = Dm(1) / n; x2 = x * x; s = x; t = x; k = 1
        while True:
            t = -t * x2; k += 2; d = t / k
            if abs(d) < Dm(10) ** (-85): break
            s += d
        return s
    p = 4 * (4 * atan_inv(5) - atan_inv(239))
    getcontext().prec -= 10
    return +p
PI = dpi()

_CS = {}
def cos_sin(fr):  # angle 2*pi*fr, fr a Fraction
    fr = fr - (fr.numerator // fr.denominator)
    if fr in _CS: return _CS[fr]
    _CS[fr] = _cos_sin(fr)
    return _CS[fr]

def _cos_sin(fr):
    fr = fr - (fr.numerator // fr.denominator)
    x = 2 * PI * Dm(fr.numerator) / Dm(fr.denominator)
    if x > PI: x -= 2 * PI
    c = Dm(1); s = Dm(0); t = Dm(1); n = 0
    while True:
        n += 1
        t = t * x / n
        if abs(t) < Dm(10) ** (-80): break
        r = n % 4
        if r == 1: s += t
        elif r == 2: c -= t
        elif r == 3: s -= t
        else: c += t
    return c, s

# ---------- group ring elements: dict exponent(mod q) -> Fraction ----------
def gr_add(a, b, q, sgn=1):
    out = dict(a)
    for e, v in b.items():
        out[e % q] = out.get(e % q, 0) + sgn * v
    return {e: v for e, v in out.items() if v != 0}

def gr_scale(a, c):
    return {e: v * c for e, v in a.items() if v * c != 0}

def gr_mul(a, b, q):
    out = {}
    for e1, v1 in a.items():
        for e2, v2 in b.items():
            e = (e1 + e2) % q
            out[e] = out.get(e, 0) + v1 * v2
    return {e: v for e, v in out.items() if v != 0}

def gr_abs2(a, q):  # |sum v x^e|^2 with x = e(-1/q), to 70 digits
    re = Dm(0); im = Dm(0)
    for e, v in a.items():
        c, s = cos_sin(Fr(-e, q))
        re += Dm(v.numerator) / Dm(v.denominator) * c
        im += Dm(v.numerator) / Dm(v.denominator) * s
    return re * re + im * im

# sampled q f k as a group-ring element (x = e(-1/q)): q^-2 sum f(v) x^{k.v}
def sampled(q, f, k):
    out = {}
    for v in nodes(q):
        e = (k[0] * v[0] + k[1] * v[1]) % q
        out[e] = out.get(e, 0) + f[v]
    return gr_scale({e: w for e, w in out.items() if w != 0}, Fr(1, q * q))

def tent(D, n):
    return Fr(max(D - abs(n), 0), D) if D > 0 else Fr(0)

def mult(D, k):
    return tent(D, k[0]) * tent(D, k[1])

def centered_data(P, L, flat=1):
    # random rational real data, constant on flat x flat blocks, sum zero on each parent
    f = {}
    for u in nodes(P):
        raw = {a: Fr(rng.randint(-6, 6), 3) for a in nodes(L // flat)}
        tot = sum(raw.values()) * flat * flat
        mean = tot / (L * L)
        for j in nodes(L):
            f[(j[0] + L * u[0], j[1] + L * u[1])] = raw[(j[0] // flat, j[1] // flat)] - mean
    m = max(abs(v) for v in f.values())
    if m > 2:
        f = {v: w * 2 / m for v, w in f.items()}
    return f

out = []
def say(s):
    out.append(s)

# ===== A. group, split_point =====
bad = 0; cases = 0
for P in range(1, 7):
    for L in range(1, 7):
        q = P * L
        seen = set()
        for u in nodes(P):
            for j in nodes(L):
                v = (j[0] + L * u[0], j[1] + L * u[1])
                cases += 1
                if v in seen or not (v[0] < q and v[1] < q): bad += 1
                seen.add(v)
                if (v[0] // L, v[1] // L) != u or (v[0] % L, v[1] % L) != j: bad += 1
                pt = (Fr(v[0], q), Fr(v[1], q))
                if pt != (Fr(u[0], P) + Fr(j[0], q), Fr(u[1], P) + Fr(j[1], q)): bad += 1
                # half-open parent: floor(P * coordinate) = u
                if (pt[0] * P).__floor__() != u[0] or (pt[1] * P).__floor__() != u[1]: bad += 1
                if not (Fr(j[0], q) < Fr(1, P)): bad += 1
        if len(seen) != q * q: bad += 1
say(f"A group/split_point: P,L in 1..6, {cases} (u,j) pairs, failures {bad} (exact)")

# ===== B. decompose: exact identity in Q[x]/(x^q-1) =====
def decompose_rhs(P, L, f, k):
    q = P * L
    tot = {}
    for j in nodes(L):
        hat = {}
        for u in nodes(P):
            e = (L * (k[0] * u[0] + k[1] * u[1])) % q   # e(-k.u/P) = x^{L k.u}
            hat[e] = hat.get(e, 0) + f[(j[0] + L * u[0], j[1] + L * u[1])]
        hat = gr_scale({e: w for e, w in hat.items() if w != 0}, Fr(1, P * P))
        d = gr_add({(k[0] * j[0] + k[1] * j[1]) % q: Fr(1)}, {0: Fr(1)}, q, -1)  # conj(char - 1)
        tot = gr_add(tot, gr_mul(hat, d, q), q)
    return gr_scale(tot, Fr(1, L * L))

dec_cases = 0; dec_bad = 0; nocent_bad = 0
for (P, L, T) in [(1, 2, 2), (1, 3, 1), (2, 2, 2), (2, 3, 2), (3, 2, 3), (4, 3, 2), (5, 1, 2), (3, 5, 1), (2, 5, 3)]:
    f = centered_data(P, L)
    fn = {v: w + Fr(1, 7) for v, w in f.items()}  # a non-centred control
    for k in box(T):
        dec_cases += 1
        if gr_add(sampled(P * L, f, k), decompose_rhs(P, L, f, k), P * L, -1): dec_bad += 1
        if gr_add(sampled(P * L, fn, k), decompose_rhs(P, L, fn, k), P * L, -1): nocent_bad += 1
say(f"B decompose: {dec_cases} (case,k) exact comparisons, failures {dec_bad}; "
    f"non-centred control (f+1/7) differs in {nocent_bad} of them (the identity needs Centered)")
# L = 1: Centered forces zero data
f1 = centered_data(3, 1)
say(f"B L=1: Centered data are all zero: {all(v == 0 for v in f1.values())}")

# ===== C. bounds, 70-digit evaluation =====
def run_bounds(P, L, D, f, Tmax):
    q = P * L
    inp = sum(Dm(v.numerator) ** 2 / Dm(v.denominator) ** 2 for v in f.values()) / (q * q)
    c2 = {}
    for k in box(min(Tmax, D)):
        s = sampled(q, f, k)
        c2[k] = gr_abs2(s, q) * (Dm(mult(D, k).numerator) / Dm(mult(D, k).denominator)) ** 2
    worst_ratio = Dm(0); viol = 0; ind_viol = 0; best_ind = Dm(0)
    for T in range(0, Tmax + 1):
        low = sum(v for k, v in c2.items() if height(k) <= T)
        bound = (4 * PI * T / P) ** 2 * inp
        if low > bound + Dm(10) ** (-50): viol += 1
        if T > 0 and inp > 0:
            r = low / ((Dm(T) / P) ** 2 * inp)
            if r > worst_ratio: worst_ratio = r
    for k, v in c2.items():
        if height(k) == 0:
            if v > Dm(10) ** (-50): ind_viol += 1
        else:
            r = v.sqrt() / (Dm(height(k)) / P)
            if r > best_ind: best_ind = r
            if v.sqrt() > 8 * PI * height(k) / P + Dm(10) ** (-50): ind_viol += 1
    return inp, c2, viol, ind_viol, worst_ratio, best_ind

say("C bounds (70 digits, error < 1e-50 per value): P, L, D, Tmax | low_energy violations | individual"
    " violations | max low/((T/P)^2 input) vs 16pi^2=157.91 | max |c|/(|k|/P) vs 8pi=25.13")
for (P, L, D, Tmax) in [(4, 2, 8, 4), (5, 3, 6, 4), (6, 2, 12, 3), (8, 2, 16, 3), (3, 3, 9, 4), (7, 2, 4, 5), (10, 2, 20, 2)]:
    if P * L > LIMIT: continue
    f = centered_data(P, L)
    inp, c2, viol, iv, wr, bi = run_bounds(P, L, D, f, Tmax)
    say(f"  P={P} L={L} D={D} T<= {Tmax}: {viol} | {iv} | {float(wr):.4f} | {float(bi):.4f}")

# digit meshes: P = b^(m-1), L = (2D+1) b, data flat on child blocks of 2D+1 nodes
def icbrt(n):
    t = 0
    while (t + 1) ** 3 <= n: t += 1
    return t
say("C digit_weighted on C4.85 meshes (weights w=1, and w random in [-3,1]); bound 64pi^2 b^(2-4m/3):")
for (b, m, D) in [(2, 1, 3), (3, 1, 2), (2, 2, 3), (2, 3, 3), (3, 2, 2), (2, 4, 2)]:
    P = b ** (m - 1); L = (2 * D + 1) * b; q = P * L
    if q > LIMIT: continue
    assert q == (2 * D + 1) * b ** m
    f = centered_data(P, L, flat=2 * D + 1)
    r = icbrt(b ** m)
    inp, c2, viol, iv, wr, bi = run_bounds(P, L, D, f, max(r, D))
    sel = [k for k in c2 if height(k) <= D and height(k) ** 3 <= b ** m]
    tot = sum(c2[k] for k in sel)
    wts = {k: Dm(rng.randint(-30, 10)) / 10 for k in sel}
    totw = sum(c2[k] * wts[k] for k in sel)
    bnd = 64 * PI ** 2 * Dm(b) ** (Dm(2) - Dm(4 * m) / 3)
    say(f"  b={b} m={m} D={D} q={q} radius={r} P={P}: sum={float(tot):.6g} weighted={float(totw):.6g} "
        f"bound={float(bnd):.6g} ok={tot <= bnd and totw <= bnd} | low_energy viol {viol} | indiv viol {iv}")

# ===== D. Bessel on the parent grid =====
# alias at P=2, T=1, g = (-1)^{u1}: exact (x = -1)
P = 2
g = {u: Fr((-1) ** u[0]) for u in nodes(P)}
tot = Fr(0)
for k in box(1):
    s = sum(g[u] * (-1) ** ((k[0] * u[0] + k[1] * u[1]) % 2) for u in nodes(P)) / Fr(P * P)
    tot += s * s
ms = sum(v * v for v in g.values()) / (P * P)
say(f"D alias P=2,T=1: sum |hat|^2 = {tot}, mean |g|^2 = {ms} (Bessel fails at 2T = P)")
# Bessel for 2T < P on random data, 70 digits
worst = Dm(0)
for P, T in [(3, 1), (5, 2), (7, 3), (4, 1), (6, 2)]:
    for trial in range(3):
        g = {u: Fr(rng.randint(-9, 9), 4) for u in nodes(P)}
        q = P
        s = Dm(0)
        for k in box(T):
            el = {}
            for u in nodes(P):
                e = (k[0] * u[0] + k[1] * u[1]) % P
                el[e] = el.get(e, 0) + g[u]
            s += gr_abs2({e: w / (P * P) for e, w in el.items()}, P)
        ms = sum(Dm(v.numerator) ** 2 / Dm(v.denominator) ** 2 for v in g.values()) / (P * P)
        if ms > 0 and s / ms > worst: worst = s / ms
say(f"D Bessel 2T<P on 15 random arrays: max ratio sum|hat|^2 / mean|g|^2 minus 1 = {worst-1:.3E} (must be <= 0 up to 1e-50; 0 when the box fills the grid, P=3,T=1)")

# ===== E. global mean zero only (notes: P=96, L=2, D=192, f=e(x)) exact =====
# sampled(1,0) of e(x) on q=192 nodes is exactly 1; multiplier tent(192,1)*tent(192,0)
c10 = mult(192, (1, 0)) * 1
say(f"E global-mean-only: |c(1,0)| = {c10} ; 4pi/96 = {float(4*PI/96):.6f}, 8pi/96 = {float(8*PI/96):.6f}")

# ===== F. constants, radius, size =====
okr = all(icbrt(b ** m) == max(t for t in range(0, 200) if t ** 3 <= b ** m) for b in range(2, 12) for m in range(1, 7))
say(f"F radius = integer cube root of b^m (b 2..11, m 1..6): {okr}; perfect cubes e.g. b=8,m=1 -> {icbrt(8)}, b=2,m=3 -> {icbrt(8)}")
# exponent: 2*(m/3 - (m-1)) = 2 - 4m/3, exact
say(f"F exponent check m=1..9: {all(2*(Fr(m,3)-(m-1)) == 2 - Fr(4*m,3) for m in range(1,10))}")
# minimal m with 64pi^2 b^(2-4m/3) < 4  <=>  b^(4m-6) > (16 pi^2)^3 = 4096 pi^6
pl, pu = Fr(314159265358979, 10**14), Fr(314159265358980, 10**14)
def below4(b, m):
    lhs = Fr(b) ** (4 * m - 6) if 4 * m - 6 >= 0 else Fr(1, b ** (6 - 4 * m))
    if lhs > 4096 * pu ** 6: return True
    if lhs <= 4096 * pl ** 6: return False
    return None
for b in [2, 3, 4, 5, 10, 100, 1984, 1985, 500010]:
    m = 1
    while below4(b, m) is not True and m < 60: m += 1
    say(f"  b={b}: total bound below 4 from m={m} (m-1 undecided? {below4(b, m-1) is None})")
# separation 2*radius < b^(m-1)
for b in [2, 3, 10]:
    m = 1
    while not (2 * icbrt(b ** m) < b ** (m - 1)): m += 1
    say(f"  b={b}: 2*radius < P from m={m}")
# record's sizes: m >= 10000, b >= 500010: log10 of bound
import math
lg = math.log10(64 * math.pi ** 2) + (2 - 4 * 10000 / 3) * math.log10(500010)
say(f"F at b=500010, m=10000: log10(64pi^2 b^(2-4m/3)) = {lg:.1f} (double precision, error < 0.1)")
# record's count vs 304: (2r+1)^2 modes times (8pi r/P)^2 over 64pi^2 b^(2-4m/3)
for b, m in [(10, 6), (10, 9), (2, 12)]:
    r = icbrt(b ** m)
    rec = (2 * r + 1) ** 2 * 64 * math.pi ** 2 * (r / b ** (m - 1)) ** 2
    pr = 64 * math.pi ** 2 * b ** (2 - 4 * m / 3)
    say(f"  b={b} m={m}: record count {(2*r+1)**2} modes x worst^2 = {rec:.4g}; 304 bound {pr:.4g}; ratio {rec/pr:.4g} (~4 b^(2m/3) = {4*b**(2*m/3):.4g})")

print("\n".join(out))
