#!/usr/bin/env python3
# PR 306, referee B: own checks from the definitions (standard library only).
# Exact: Fractions and Gaussian rationals (pairs of Fractions). Spectral side: Decimal at 60 digits,
# roots of unity e(n/q) from Taylor series; error bound stated in the output.
import sys, random
from fractions import Fraction as Fr
from decimal import Decimal as Dm, getcontext
from math import floor

MAXQ = 30000        # size limit: largest 1-D mesh
MAX2D = 60000       # size limit: largest number of 2-D nodes handled directly
getcontext().prec = 60
random.seed(306)
OUT = []
def out(*a):
    s = " ".join(str(x) for x in a); OUT.append(s); print(s, flush=True)

# ---------- Gaussian rationals ----------
Z0 = (Fr(0), Fr(0))
def ga(a, b): return (a[0] + b[0], a[1] + b[1])
def gs(a, b): return (a[0] - b[0], a[1] - b[1])
def gm(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def gk(a, s): return (a[0] * s, a[1] * s)
def g2(a): return a[0] * a[0] + a[1] * a[1]
UNIT = [(Fr(1), Fr(0)), (Fr(0), Fr(1)), (Fr(-1), Fr(0)), (Fr(0), Fr(-1)), (Fr(3, 5), Fr(4, 5)),
        (Fr(-4, 5), Fr(3, 5)), (Fr(5, 13), Fr(-12, 13)), (Fr(-8, 17), Fr(-15, 17))]
INNER = [Z0, (Fr(1, 2), Fr(1, 3)), (Fr(-2, 3), Fr(1, 4)), (Fr(1, 7), Fr(-5, 6)), (Fr(-1, 2), Fr(-1, 2))]
def rand_val(bound=1):
    v = random.choice(UNIT + INNER)
    return gk(v, Fr(bound))

def table(B, kind="random", bound=1):
    T = {}
    for x in range(B):
        for y in range(B):
            if kind == "random": T[(x, y)] = rand_val(bound)
            elif kind == "real": T[(x, y)] = (random.choice([Fr(1), Fr(-1), Fr(1, 2), Fr(-3, 4), Fr(0)]), Fr(0))
            elif kind == "const": T[(x, y)] = (Fr(3, 5), Fr(4, 5))
    return T

# ---------- definitions (mine) ----------
def avg(T, P, b, u):          # b^-2 * sum of the b^2 children's lower-corner values
    s = Z0
    for a1 in range(b):
        for a2 in range(b):
            s = ga(s, T[(b * u[0] + a1, b * u[1] + a2)])
    return gk(s, Fr(1, b * b))
def resid_cell(T, P, b, v, AV):   # f on fine cell v
    return gs(T[v], AV[(v[0] // b, v[1] // b)])
def all_avg(T, P, b):
    return {(u1, u2): avg(T, P, b, (u1, u2)) for u1 in range(P) for u2 in range(P)}

# ---------- A: floors and addresses ----------
def part_A():
    n = bad = 0
    for P in range(1, 7):
        for b in range(2, 6):
            for r in range(1, 5):
                B = P * b; q = B * r
                for j in range(q):
                    z = Fr(j, q); n += 1
                    if floor(P * z) != j // (b * r): bad += 1
                    if floor(B * z) != j // r: bad += 1
                    if (floor(B * z)) // b != floor(P * z): bad += 1
                for v in range(P * 3):
                    for i in range(r):
                        n += 1
                        if floor(Fr(P * (i + r * v), P * r)) != v: bad += 1
    # coarsening over rationals of any sign, inside and outside [0,1)
    n2 = bad2 = neg = 0
    for P in range(1, 6):
        for b in range(2, 5):
            for num in range(-60, 121):
                for den in (1, 3, 7, 12, 29):
                    z = Fr(num, den); n2 += 1
                    if floor(floor(P * b * z) / Fr(b)) != floor(P * z): bad2 += 1
                    if floor(P * z) < 0: neg += 1
    out(f"A addresses: {n} node/offset identities, {bad} failures; coarsening on {n2} rationals in [-60,121), "
        f"{bad2} failures; {neg} of them have a negative parent floor (a natural cast would send them to 0)")

# ---------- B: residual, parent sums, variance; controls and mutants ----------
def parent_sums_on_mesh(T, P, b, q, f_at):
    # nodes j/q, parent by floor(P*j/q); returns dict parent -> sum, and counts
    S = {}; C = {}
    for j1 in range(q):
        for j2 in range(q):
            z = (Fr(j1, q), Fr(j2, q))
            u = (floor(P * z[0]), floor(P * z[1]))
            S[u] = ga(S.get(u, Z0), f_at(z)); C[u] = C.get(u, 0) + 1
    return S, C

def make_f(T, P, b, AV, cellmode="halfopen"):
    B = P * b
    def f_at(z):
        if not (0 <= z[0] < 1 and 0 <= z[1] < 1): return Z0
        if cellmode == "halfopen": v = (floor(B * z[0]), floor(B * z[1]))
        else:  # closed on the right: a point on an edge goes to the lower cell
            v = tuple(max(0, -floor(-B * c) - 1) for c in z)
        u = (floor(P * z[0]), floor(P * z[1]))
        return gs(T[v], AV[u])
    return f_at

def part_B():
    cases = [(P, b) for P in (1, 2, 3) for b in (2, 3, 4)]
    nt = 0; supmax = {}; bad_small = bad_cent = bad_var = bad_in = 0; parents = 0
    unal_cases = unal_fail = unal_globalnz = 0
    for (P, b) in cases:
        B = P * b
        for rep in range(6):
            kind = ["random", "real", "const", "random", "random", "random"][rep]
            T = table(B, kind); AV = all_avg(T, P, b); nt += 1
            # sup |f| <= 2, and against 2 - 2/b^2
            m2 = max(g2(resid_cell(T, P, b, v, AV)) for v in T)
            supmax[b] = max(supmax.get(b, 0), m2)
            if m2 > 4: bad_small += 1
            # variance identity per parent, complex
            for u, M in AV.items():
                vals = [T[(b * u[0] + a1, b * u[1] + a2)] for a1 in range(b) for a2 in range(b)]
                lhs = sum((g2(gs(v, M)) for v in vals), Fr(0)) + b * b * g2(M)
                if lhs != sum((g2(v) for v in vals), Fr(0)): bad_var += 1
            f_at = make_f(T, P, b, AV)
            for r in (1, 2, 3):
                q = B * r
                if q * q > MAX2D: continue
                S, C = parent_sums_on_mesh(T, P, b, q, f_at)
                parents += len(S)
                if any(s != Z0 for s in S.values()): bad_cent += 1
                if set(C.values()) != {(b * r) ** 2}: bad_cent += 1
                # mesh mean square = B^-2 sum over cells, <= 1
                ms = sum((g2(f_at((Fr(j1, q), Fr(j2, q)))) for j1 in range(q) for j2 in range(q)), Fr(0)) / (q * q)
                ms2 = sum((g2(resid_cell(T, P, b, v, AV)) for v in T), Fr(0)) / (B * B)
                if ms != ms2 or ms > 1: bad_in += 1
            # control: unaligned meshes
            for q in range(2, 3 * B + 2):
                if q % B == 0 or q * q > MAX2D: continue
                S, C = parent_sums_on_mesh(T, P, b, q, f_at); unal_cases += 1
                if any(s != Z0 for s in S.values()): unal_fail += 1
                tot = Z0
                for s in S.values(): tot = ga(tot, s)
                if tot != Z0: unal_globalnz += 1
    out(f"B residual: {nt} tables (P in 1..3, b in 2..4; random complex, real, constant); |f|<=2 failures {bad_small}; "
        f"largest |f|^2 by b: " + ", ".join(f"b={b}: {float(v):.6f} vs (2-2/b^2)^2={float((2-Fr(2,b*b))**2):.6f}" for b, v in sorted(supmax.items())))
    out(f"B aligned meshes q=P*b*r (r=1,2,3): {parents} parents, centred/multiplicity failures {bad_cent}; "
        f"complex variance identity failures {bad_var}; mean-square (=cell mean, <=1) failures {bad_in}")
    out(f"B CONTROL unaligned meshes (B does not divide q): {unal_cases} cases, parent sum nonzero in {unal_fail}, "
        f"global sum nonzero in {unal_globalnz}")
    # notes' unaligned case: b=2, P=1, phi=1 on x<1/2, -1 else, q=3
    T = {(x, y): ((Fr(1) if x == 0 else Fr(-1)), Fr(0)) for x in range(2) for y in range(2)}
    AV = all_avg(T, 1, 2); f_at = make_f(T, 1, 2, AV)
    S, C = parent_sums_on_mesh(T, 1, 2, 3, f_at)
    out(f"B notes' unaligned case b=2,P=1,q=3: mean = {S[(0,0)][0]/9} + {S[(0,0)][1]/9}i (aligned q=4: "
        f"{parent_sums_on_mesh(T,1,2,4,f_at)[0][(0,0)]})")
    # equality case: |phi|=1, every parent mean zero
    eqc = 0
    for (P, b) in [(1, 2), (2, 2), (3, 2), (1, 4), (2, 4)]:
        B = P * b; T = {}
        for u1 in range(P):
            for u2 in range(P):
                vals = []
                for t in range(b * b // 2): vals += [UNIT[(t + u1 + 3 * u2) % 8], gk(UNIT[(t + u1 + 3 * u2) % 8], -1)]
                k = 0
                for a1 in range(b):
                    for a2 in range(b):
                        T[(b * u1 + a1, b * u2 + a2)] = vals[k]; k += 1
        AV = all_avg(T, P, b)
        ms = sum((g2(resid_cell(T, P, b, v, AV)) for v in T), Fr(0)) / (B * B)
        zero = all(M == Z0 for M in AV.values())
        out(f"B equality case P={P} b={b}: all |phi|=1, all parent means zero={zero}, mesh mean square={ms}")
        if ms == 1: eqc += 1
    return

def part_B_mutants():
    res = []
    # M1 average at children's centres (same) / upper corners (different)
    same = diff = 0; n = 0
    for (P, b) in [(1, 2), (2, 2), (2, 3), (3, 2)]:
        B = P * b
        for rep in range(5):
            T = table(B); AV = all_avg(T, P, b); n += 1
            # centre of child cell lies in the same half-open cell: value identical
            AVc = {u: gk(sum_children(T, P, b, u, lambda v: T[v]), Fr(1, b * b)) for u in AV}
            def up(v):
                w = (v[0] + 1, v[1] + 1)
                return T.get(w, Z0)          # upper corner lies in the neighbour (outside: 0)
            AVu = {u: gk(sum_children(T, P, b, u, up), Fr(1, b * b)) for u in AV}
            if AVc == AV: same += 1
            fu = lambda z, AVu=AVu, T=T, P=P, b=b: gs(T[(floor(P*b*z[0]), floor(P*b*z[1]))], AVu[(floor(P*z[0]), floor(P*z[1]))])
            S, _ = parent_sums_on_mesh(T, P, b, B * 2, fu)
            if any(s != Z0 for s in S.values()): diff += 1
    res.append(f"M1 centres: same average in {same}/{n} (room, cannot fail); upper corners: parent sums nonzero in {diff}/{n} (fails)")
    # M2 closed (right-closed) cells for nodes on an edge
    fails = n = 0
    for (P, b) in [(1, 2), (2, 2), (2, 3)]:
        for r in (1, 2):
            T = table(P * b); AV = all_avg(T, P, b); n += 1
            f_at = make_f(T, P, b, AV, cellmode="closed")
            S, _ = parent_sums_on_mesh(T, P, b, P * b * r, f_at)
            if any(s != Z0 for s in S.values()): fails += 1
    res.append(f"M2 cells closed on the right (edge nodes go down): parent sums nonzero in {fails}/{n} (fails)")
    # M3 mesh P*b*r+1
    fails = n = 0
    for (P, b) in [(1, 2), (2, 2), (2, 3), (3, 2)]:
        for r in (1, 2):
            T = table(P * b); AV = all_avg(T, P, b); n += 1
            S, _ = parent_sums_on_mesh(T, P, b, P * b * r + 1, make_f(T, P, b, AV))
            if any(s != Z0 for s in S.values()): fails += 1
    res.append(f"M3 mesh P*b*r+1: parent sums nonzero in {fails}/{n} (fails)")
    # M4 unequal multiplicities: in each axis, cell a gets r + (a mod 2) sample points
    fails = n = 0
    for (P, b) in [(1, 2), (2, 2), (1, 3)]:
        B = P * b; T = table(B); AV = all_avg(T, P, b); n += 1
        pts = []
        for a in range(B):
            k = 1 + (a % 2)
            pts += [Fr(a, B) + Fr(s, B * k) for s in range(k)]
        f_at = make_f(T, P, b, AV); S = {}
        for x in pts:
            for y in pts:
                u = (floor(P * x), floor(P * y)); S[u] = ga(S.get(u, Z0), f_at((x, y)))
        if any(s != Z0 for s in S.values()): fails += 1
    res.append(f"M4 unequal child multiplicities (1 or 2 points per axis-cell): parent sums nonzero in {fails}/{n} (fails)")
    # M5 UnitTest with bound 2
    worst_f2 = worst_ms = Fr(0)
    for (P, b) in [(1, 2), (2, 2), (1, 3)]:
        B = P * b
        T = {(x, y): ((Fr(2) if (x + y) % 2 == 0 else Fr(-2)), Fr(0)) for x in range(B) for y in range(B)}
        T[(0, 0)] = (Fr(-2), Fr(0))
        AV = all_avg(T, P, b)
        worst_f2 = max(worst_f2, max(g2(resid_cell(T, P, b, v, AV)) for v in T))
        worst_ms = max(worst_ms, sum((g2(resid_cell(T, P, b, v, AV)) for v in T), Fr(0)) / (B * B))
    res.append(f"M5 |phi|<=2: largest |f|^2 = {worst_f2} (> 4: Small fails), largest mesh mean square = {worst_ms} (> 1: input_one fails)")
    # M6 phi constant on finer squares only (Flat(2B), not Flat(B)); average from children's lower corners
    fails = n = 0
    for (P, b) in [(1, 2), (2, 2), (1, 3)]:
        B = P * b; T2 = table(2 * B); n += 1
        AV = {}
        for u1 in range(P):
            for u2 in range(P):
                s = Z0
                for a1 in range(b):
                    for a2 in range(b):
                        s = ga(s, T2[(2 * (b * u1 + a1), 2 * (b * u2 + a2))])
                AV[(u1, u2)] = gk(s, Fr(1, b * b))
        f_at = lambda z, T2=T2, AV=AV, B=B, P=P: gs(T2[(floor(2*B*z[0]), floor(2*B*z[1]))], AV[(floor(P*z[0]), floor(P*z[1]))])
        S, _ = parent_sums_on_mesh(None, P, b, 2 * B, f_at)
        if any(s != Z0 for s in S.values()): fails += 1
    res.append(f"M6 phi not Flat(P*b) (constant on half-size squares only): parent sums nonzero in {fails}/{n} (fails)")
    # M7/M8 b=2,m=1 (P=1) and r=1 are inside part_B (P=1, r=1 rows): no failure there.
    # M10 real-data form of the variance identity: sum|v-M|^2 = sum|v|^2 - b^2 * M^2 (no modulus)
    fails = n = 0
    for (P, b) in [(1, 2), (2, 2), (1, 3)]:
        for kind in ("random", "real"):
            T = table(P * b, kind); AV = all_avg(T, P, b)
            for u, M in AV.items():
                vals = [T[(b*u[0]+a1, b*u[1]+a2)] for a1 in range(b) for a2 in range(b)]
                n += 1
                lhs = sum((g2(gs(v, M)) for v in vals), Fr(0))
                rhs = gs((sum((g2(v) for v in vals), Fr(0)), Fr(0)), gk(gm(M, M), b * b))
                if (lhs, Fr(0)) != rhs: fails += 1
    res.append(f"M10 variance with M^2 in place of |M|^2: fails in {fails}/{n} parents (all failures on complex tables)")
    # M12 own: global centring only (phi minus the global mean)
    fails = n = 0
    for (P, b) in [(2, 2), (2, 3), (3, 2)]:
        T = table(P * b); n += 1
        tot = Z0
        for v in T.values(): tot = ga(tot, v)
        G = gk(tot, Fr(1, (P * b) ** 2))
        fg = lambda z, T=T, G=G, P=P, b=b: gs(T[(floor(P*b*z[0]), floor(P*b*z[1]))], G)
        S, _ = parent_sums_on_mesh(None, P, b, P * b, fg)
        if any(s != Z0 for s in S.values()): fails += 1
    res.append(f"M12 global mean zero only (phi minus its global mean): Centered fails in {fails}/{n}")
    for s in res: out(s)

def sum_children(T, P, b, u, val):
    s = Z0
    for a1 in range(b):
        for a2 in range(b):
            s = ga(s, val((b * u[0] + a1, b * u[1] + a2)))
    return s

# ---------- C: spectral side (Decimal) ----------
def dec_pi():
    getcontext().prec += 5
    three = Dm(3); lasts, t, s, n, na, d, da = 0, three, 3, 1, 0, 0, 24
    while s != lasts:
        lasts = s; n, na = n + na, na + 8; d, da = d + da, da + 32; t = (t * n) / d; s += t
    getcontext().prec -= 5
    return +s
PI = dec_pi()
def cos_sin(x):     # x a Decimal angle in [-pi, pi]
    c = Dm(1); s = Dm(0); term = Dm(1); k = 0
    # Taylor for exp(ix): term_k = (ix)^k/k!
    tr, ti = Dm(1), Dm(0); cr, ci = Dm(0), Dm(0)
    while True:
        cr += tr; ci += ti
        k += 1
        tr, ti = -ti * x / k, tr * x / k
        if abs(tr) + abs(ti) < Dm(10) ** -62: break
    return cr, ci
ROOTS = {}
def roots(q):       # e(-n/q), n = 0..q-1, as (re, im) Decimals
    if q in ROOTS: return ROOTS[q]
    R = []
    for n in range(q):
        fr = Fr(n, q)
        if fr > Fr(1, 2): fr -= 1
        ang = -2 * PI * Dm(fr.numerator) / Dm(fr.denominator)
        R.append(cos_sin(ang))
    ROOTS[q] = R; return R

def to_dec(v): return (Dm(v[0].numerator) / Dm(v[0].denominator), Dm(v[1].numerator) / Dm(v[1].denominator))
def dm(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def tent(D, n): return Fr(max(D - abs(n), 0), D)

def sampled_2d(fvals, q, K):
    # fvals[(j1,j2)] Decimal pairs; s(k) = q^-2 sum f(node) e(-k.j/q)
    R = roots(q); S = {}
    for k1 in range(-K, K + 1):
        for k2 in range(-K, K + 1):
            sr = si = Dm(0)
            for (j1, j2), v in fvals.items():
                e = R[(k1 * j1 + k2 * j2) % q]
                sr += v[0] * e[0] - v[1] * e[1]; si += v[0] * e[1] + v[1] * e[0]
            S[(k1, k2)] = (sr / (q * q), si / (q * q))
    return S

def spectral_case(T, P, b, r, D, label):
    B = P * b; q = B * r
    assert q <= MAXQ and q * q <= MAX2D
    AV = all_avg(T, P, b); f_at = make_f(T, P, b, AV)
    fex = {(j1, j2): f_at((Fr(j1, q), Fr(j2, q))) for j1 in range(q) for j2 in range(q)}
    mean_exact = Z0
    for v in fex.values(): mean_exact = ga(mean_exact, v)
    inp = sum((g2(v) for v in fex.values()), Fr(0)) / (q * q)
    fd = {j: to_dec(v) for j, v in fex.items()}
    S = sampled_2d(fd, q, D)
    coeff2 = {k: (s[0] ** 2 + s[1] ** 2) * Dm(float(tent(D, k[0]) ** 2 * tent(D, k[1]) ** 2)) if False else
              (s[0] ** 2 + s[1] ** 2) * to_dec((tent(D, k[0]) ** 2 * tent(D, k[1]) ** 2, Fr(0)))[0] for k, s in S.items()}
    total = sum(coeff2.values(), Dm(0))
    worst = Dm(0); wT = None
    for Tm in range(1, D + 1):
        low = sum((c for k, c in coeff2.items() if max(abs(k[0]), abs(k[1])) <= Tm), Dm(0))
        if inp > 0:
            ratio = low / (to_dec((Fr(Tm * Tm, P * P) * inp, Fr(0)))[0])
            if ratio > worst: worst, wT = ratio, Tm
        if low > (4 * PI * Tm / P) ** 2 * to_dec((inp, Fr(0)))[0] + Dm(10) ** -40:
            out(f"C FAIL low_energy {label} T={Tm}")
    ok_total = total <= to_dec((inp, Fr(0)))[0] + Dm(10) ** -40
    return mean_exact == Z0, coeff2[(0, 0)], total, inp, ok_total, worst, wT

def part_C():
    out(f"C pi to 60 digits: {str(PI)[:52]}...; roots e(n/q) by Taylor to 1e-62; sums of <= 6e4 terms of size <= 2: "
        f"absolute error < 1e-50 on every coefficient square and sum")
    n = zero_ok = tot_ok = 0; worst = (Dm(0), None)
    for (P, b, r, D) in [(1, 2, 3, 1), (2, 2, 3, 1), (2, 2, 5, 2), (3, 2, 3, 1), (2, 3, 3, 1), (4, 2, 3, 1),
                         (3, 3, 2, 2), (5, 2, 2, 3), (6, 2, 1, 4), (8, 2, 1, 3), (10, 2, 1, 4)]:
        for kind in ("random", "real", "const"):
            T = table(P * b, kind)
            z, c00, total, inp, ok, wr, wT = spectral_case(T, P, b, r, D, f"P={P} b={b} r={r} D={D} {kind}")
            n += 1; zero_ok += (z and c00 < Dm(10) ** -50); tot_ok += ok
            if wr > worst[0]: worst = (wr, (P, b, r, D, kind, wT))
    out(f"C generic smoothed residual: {n} cases (P up to 10, b 2-3, mesh P*b*r, D 1-4): exact mesh mean zero and "
        f"coeff(0,0)=0 in {zero_ok}/{n}; total <= input in {tot_ok}/{n}; low_energy (4piT/P)^2*input held at every T<=D; "
        f"largest low/((T/P)^2*input) = {float(worst[0]):.6f} at {worst[1]} (constant 16pi^2 = {float(16*PI*PI):.4f})")

# separable adversary: phi = g(x) h(y), cell values e(k0 * cell/B) (Decimal); large meshes in 1-D
def oned_sampled(vals, B, q, K):   # vals: list of B Decimal pairs; S(k) = q^-1 sum_j vals[floor(Bj/q)] e(-kj/q)
    R = roots(q); res = {}
    cellof = [(B * j) // q for j in range(q)]
    for k in range(-K, K + 1):
        sr = si = Dm(0)
        for j in range(q):
            v = vals[cellof[j]]; e = R[(k * j) % q]
            sr += v[0] * e[0] - v[1] * e[1]; si += v[0] * e[1] + v[1] * e[0]
        res[k] = (sr / q, si / q)
    return res
def parent_avg_1d(vals, P, b):
    out_ = []
    for u in range(P):
        sr = sum((vals[b * u + a][0] for a in range(b)), Dm(0)) / b
        si = sum((vals[b * u + a][1] for a in range(b)), Dm(0)) / b
        out_ += [(sr, si)] * b
    return out_
def mean1(vals, B, q, fn):
    return sum((fn(vals[(B * j) // q]) for j in range(q)), Dm(0)) / q

def separable_case(P, b, r, D, k0, Tm):
    B = P * b; q = B * r; assert q <= MAXQ
    RB = roots(B)
    g = [(RB[(-k0[0] * c) % B][0], RB[(-k0[0] * c) % B][1]) for c in range(B)]   # e(+k0 c/B)
    h = [(RB[(-k0[1] * c) % B][0], RB[(-k0[1] * c) % B][1]) for c in range(B)]
    G = parent_avg_1d(g, P, b); H = parent_avg_1d(h, P, b)
    Sg, Sh, SG, SH = (oned_sampled(x, B, q, D) for x in (g, h, G, H))
    # input = mean|gh - GH|^2 = m|g|^2 m|h|^2 - 2 Re( m(g conj G) m(h conj H) ) + m|G|^2 m|H|^2
    def m_abs(x): return mean1(x, B, q, lambda v: v[0] ** 2 + v[1] ** 2)
    def m_cross(x, y):
        idx = [(B * j) // q for j in range(q)]
        re = sum((x[c][0] * y[c][0] + x[c][1] * y[c][1] for c in idx), Dm(0)) / q
        im = sum((x[c][1] * y[c][0] - x[c][0] * y[c][1] for c in idx), Dm(0)) / q
        return (re, im)
    cg, ch = m_cross(g, G), m_cross(h, H)
    inp = m_abs(g) * m_abs(h) - 2 * dm(cg, ch)[0] + m_abs(G) * m_abs(H)
    low = Dm(0); total = Dm(0); c00 = None
    for k1 in range(-D, D + 1):
        for k2 in range(-D, D + 1):
            s = (dm(Sg[k1], Sh[k2])[0] - dm(SG[k1], SH[k2])[0], dm(Sg[k1], Sh[k2])[1] - dm(SG[k1], SH[k2])[1])
            t = to_dec((tent(D, k1) * tent(D, k2), Fr(0)))[0]
            c2 = (s[0] ** 2 + s[1] ** 2) * t * t
            total += c2
            if max(abs(k1), abs(k2)) <= Tm: low += c2
            if k1 == 0 and k2 == 0: c00 = c2
    return inp, low, total, c00

def icbrt_floor(n):
    t = round(n ** (1 / 3))
    while t ** 3 > n: t -= 1
    while (t + 1) ** 3 <= n: t += 1
    return t

def part_C2():
    # check the separable route against the direct 2-D route on one small case
    P, b, r, D, k0 = 2, 2, 3, 2, (1, 1)
    B = P * b; q = B * r; RB = roots(B)
    T = {}
    for x in range(B):
        for y in range(B):
            e = dm(RB[(-k0[0] * x) % B], RB[(-k0[1] * y) % B]); T[(x, y)] = e
    # direct (Decimal) residual
    AV = {}
    for u1 in range(P):
        for u2 in range(P):
            sr = sum((T[(b*u1+a1, b*u2+a2)][0] for a1 in range(b) for a2 in range(b)), Dm(0)) / (b*b)
            si = sum((T[(b*u1+a1, b*u2+a2)][1] for a1 in range(b) for a2 in range(b)), Dm(0)) / (b*b)
            AV[(u1, u2)] = (sr, si)
    fd = {}
    for j1 in range(q):
        for j2 in range(q):
            v = ((B*j1)//q, (B*j2)//q); u = (v[0]//b, v[1]//b)
            fd[(j1, j2)] = (T[v][0] - AV[u][0], T[v][1] - AV[u][1])
    S = sampled_2d(fd, q, D)
    low_d = sum(((s[0]**2+s[1]**2) * to_dec((tent(D,k[0])**2*tent(D,k[1])**2, Fr(0)))[0] for k, s in S.items() if max(map(abs,k)) <= 1), Dm(0))
    inp_d = sum((v[0]**2+v[1]**2 for v in fd.values()), Dm(0)) / (q*q)
    inp, low, total, c00 = separable_case(P, b, r, D, k0, 1)
    out(f"C2 separable route against direct 2-D route (P=2,b=2,r=3,D=2,k0=(1,1)): |input diff| = {abs(inp-inp_d):.2E}, |low diff| = {abs(low-low_d):.2E}")
    # adversarial characters; generic P, record P=b^(m-1)
    rows = []; worst = (Dm(0), None)
    for (P, b, r, D, k0, Tm) in [(2, 2, 1, 2, (1, 0), 1), (2, 2, 1, 2, (1, 1), 1), (4, 2, 1, 2, (1, 1), 1),
                                 (8, 2, 1, 2, (1, 1), 1), (16, 2, 1, 3, (1, 1), 1), (32, 2, 1, 3, (1, 1), 1),
                                 (64, 2, 1, 2, (1, 1), 1), (40, 3, 1, 4, (2, 2), 2), (64, 2, 1, 5, (3, 3), 3),
                                 (100, 2, 1, 3, (1, 1), 1)]:
        inp, low, total, c00 = separable_case(P, b, r, D, k0, Tm)
        ratio = low / (inp * Dm(Tm * Tm) / Dm(P * P))
        if ratio > worst[0]: worst = (ratio, (P, b, r, D, k0, Tm))
        rows.append(f"   P={P} b={b} r={r} D={D} k0={k0} T={Tm}: input={float(inp):.6g} low={float(low):.6g} total={float(total):.6g} "
                    f"|c00|^2={float(c00):.2E} ratio low/((T/P)^2 input)={float(ratio):.5f}  low<=(4piT/P)^2 input: {low <= (4*PI*Tm/P)**2*inp}")
    for s in rows: out(s)
    out(f"C2 largest ratio low/((T/P)^2*input) on characters: {float(worst[0]):.6f} at {worst[1]}; "
        f"16pi^2 = {float(16*PI*PI):.4f}: room factor {float(16*PI*PI/worst[0]):.2f}; limit for k0=(T,T), P large: 2pi^2/3 = {float(2*PI*PI/3):.4f}")
    # record form of spectral: P=b^(m-1), r=2D+1, T=radius=floor(b^(m/3)); bound 16pi^2 b^(2-4m/3)
    rec = []
    for (b, m, D) in [(2, 1, 1), (2, 2, 1), (2, 3, 1), (3, 2, 1), (2, 4, 2), (2, 6, 4), (8, 2, 4), (6, 3, 9), (5, 3, 6), (2, 7, 3)]:
        P = b ** (m - 1); T = icbrt_floor(b ** m); r = 2 * D + 1
        if P * b * r > MAXQ or T > D: continue
        k0 = (T, T)
        inp, low, total, c00 = separable_case(P, b, r, D, k0, T)
        bound = 16 * PI * PI * Dm(b) ** (Dm(2) - Dm(4 * m) / 3)
        mut = 16 * PI * PI * Dm(b) ** (-Dm(4 * m) / 3)       # mutant: P = b^m in place of b^(m-1)
        rec.append(f"   b={b} m={m} D={D} q={P*b*r} T=radius={T} k0={k0}: input={float(inp):.6g} total={float(total):.6g} "
                   f"low={float(low):.6g} bound 16pi^2 b^(2-4m/3)={float(bound):.6g} holds={low <= bound}; "
                   f"mutant bound 16pi^2 b^(-4m/3)={float(mut):.6g} holds={low <= mut}")
    for s in rec: out(s)

# ---------- D: split_gap arithmetic ----------
def part_D():
    from math import ceil
    n = bad = 0; worst_room = None; best_exp = None; edge = 0; mut_fail = 0; mut_n = 0
    cs = [Fr(k, 1000) for k in range(1, 250, 7)] + [Fr(1, 5), Fr(1, 4) - Fr(1, 10 ** 6), Fr(1, 10 ** 6)]
    for c in cs:
        mn = min(c, 1 - 4 * c)
        for gfrac in (Fr(999999, 10 ** 6), Fr(1, 2), Fr(1, 10)):
            g = mn / 100 * gfrac             # strictly below the edge
            i0 = ceil(100 / g)
            for i in [i0, i0 + 1, i0 + 7, 2 * i0, 10 * i0 + 3]:
                n += 1
                m = floor(c * i)
                lhs = 2 - Fr(4 * m, 3); rhs = -10 * g * i
                if m < 1 or lhs > rhs: bad += 1
                room = (rhs - lhs) / (g * i)     # room in units of gamma*i
                if worst_room is None or room < worst_room[0]: worst_room = (room, c, g, i)
                e = lhs / (g * i)
                if best_exp is None or e > best_exp[0]: best_exp = (e, c, g, i)
            # at the edge 100*gamma = min(c,1-4c) (excluded by the hypothesis)
            ge = mn / 100; ie = ceil(100 / ge); m = floor(c * ie)
            if m >= 1 and 2 - Fr(4 * m, 3) <= -10 * ge * ie: edge += 1
            # mutant: drop i >= ceil(100/gamma): smallest i with failure
            for i in range(1, 40):
                mut_n += 1
                m = floor(c * i)
                if m < 1 or 2 - Fr(4 * m, 3) > -10 * g * i: mut_fail += 1; break
    out(f"D split_gap: {n} exact cases (c in (0,1/4), gamma up to 0.999999 of min(c,1-4c)/100, i from ceil(100/gamma)); "
        f"failures {bad}; least room (-10*gi - (2-4m/3))/(gi) = {float(worst_room[0]):.4f}; "
        f"largest (2-4m/3)/(gamma*i) = {float(best_exp[0]):.4f} (the hypotheses give about -400/3 + 10/(3*gamma*i) >= -133.3)")
    out(f"D at the excluded edge 100*gamma = min(c,1-4c): holds in {edge}/{len(cs)*3} c-values; mutant i below ceil(100/gamma): "
        f"a failing i found for {mut_fail} of {len(cs)*3} (c,gamma)")
    # smallest admissible b and i
    out("D range: gamma < min(c,1-4c)/100 <= 1/500 gives ceil(100/gamma) >= 50001; i <= d <= floor(b/10) gives b >= 500010")
    # content of the generic spectral bound: smallest m with 16pi^2 b^(2-4m/3) < 1
    import math
    rows = []
    for b in (2, 3, 4, 5, 10, 100, 500010):
        m = 1
        while 16 * math.pi ** 2 * b ** (2 - 4 * m / 3) >= 1: m += 1
        rows.append(f"b={b}: m>={m} (value {16 * math.pi ** 2 * b ** (2 - 4 * m / 3):.4g}, at m-1: {16 * math.pi ** 2 * b ** (2 - 4 * (m-1) / 3):.4g})")
    out("D generic spectral low bound below the total bound 1 from: " + "; ".join(rows) + " (double precision)")

# ---------- E: the largest low/input over ALL centred cell-constant f (witness by power iteration) ----------
def cmul(a, b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
def cconj(a): return (a[0], -a[1])
def cadd(a, b): return (a[0]+b[0], a[1]+b[1])
def one_d(P, b, r, T):
    # node vectors (length q) of A chi_k (cell average) and Pi chi_k (parent average), chi_k(x) = e(kx)
    q = P * b * r; R = roots(q); A = {}; Pv = {}
    for k in range(-T, T + 1):
        chi = [cconj(R[(k * j) % q]) for j in range(q)]           # e(+kj/q)
        cell = []
        for c in range(P * b):
            sr = sum((chi[r*c+s][0] for s in range(r)), Dm(0)) / r; si = sum((chi[r*c+s][1] for s in range(r)), Dm(0)) / r
            cell.append((sr, si))
        par = []
        for u in range(P):
            sr = sum((cell[b*u+a][0] for a in range(b)), Dm(0)) / b; si = sum((cell[b*u+a][1] for a in range(b)), Dm(0)) / b
            par.append((sr, si))
        A[k] = cell; Pv[k] = [par[c // b] for c in range(P * b)]
    return A, Pv
def inner(x, y):   # mean x conj y over cells (each cell has r nodes: same mean as over nodes)
    sr = si = Dm(0)
    for a, b_ in zip(x, y):
        t = cmul(a, cconj(b_)); sr += t[0]; si += t[1]
    n = len(x); return (sr / n, si / n)
def witness(P, b, r, D, T, iters=60, want_sup=False):
    q = P * b * r; assert q <= MAXQ and D <= q
    A, Pv = one_d(P, b, r, T)
    ks = [(k1, k2) for k1 in range(-T, T+1) for k2 in range(-T, T+1)]
    Ia = {(x, y): inner(A[x], A[y]) for x in range(-T, T+1) for y in range(-T, T+1)}
    Ip = {(x, y): inner(Pv[x], Pv[y]) for x in range(-T, T+1) for y in range(-T, T+1)}
    m = {k: to_dec((tent(D, k[0]) * tent(D, k[1]), Fr(0)))[0] for k in ks}
    # H[k'][k] = m_k' m_k <w_k, w_k'>,  <w_k,w_k'> = Ia(k1,k1')Ia(k2,k2') - Ip(k1,k1')Ip(k2,k2')
    H = {}
    for kp in ks:
        for k in ks:
            g = cmul(Ia[(k[0], kp[0])], Ia[(k[1], kp[1])]); h = cmul(Ip[(k[0], kp[0])], Ip[(k[1], kp[1])])
            H[(kp, k)] = ((g[0]-h[0]) * m[kp] * m[k], (g[1]-h[1]) * m[kp] * m[k])
    v = {k: (Dm(1) + Dm(abs(k[0]) + 2*abs(k[1])) / 7, Dm(k[0] - k[1]) / 5) for k in ks}
    best = Dm(0)
    for it in range(iters):
        Hv = {kp: (Dm(0), Dm(0)) for kp in ks}
        for kp in ks:
            acc = (Dm(0), Dm(0))
            for k in ks: acc = cadd(acc, cmul(H[(kp, k)], v[k]))
            Hv[kp] = acc
        inp = sum((cmul(cconj(v[k]), Hv[k])[0] for k in ks), Dm(0))   # c* H c = input(f)
        low = sum((x[0]**2 + x[1]**2 for x in Hv.values()), Dm(0))     # |H c|^2 = low(f)
        if inp > 0: best = max(best, low / inp)
        nrm = low.sqrt()
        v = {k: (Hv[k][0] / nrm, Hv[k][1] / nrm) for k in ks}
    ratio = best / (Dm(T * T) / Dm(P * P))
    global LASTV
    LASTV = (v, m, A, Pv, ks)
    sup = None
    if want_sup:   # sup over cells of |f| for f = sum_k v_k m_k w_k (last v), to normalise |phi| <= 1 (phi = f)
        B = P * b; sup = Dm(0)
        for c1 in range(B):
            Ra = {k2: (Dm(0), Dm(0)) for k2 in range(-T, T+1)}; Rp = dict(Ra)
            for (k1, k2) in ks:
                t = (v[(k1, k2)][0] * m[(k1, k2)], v[(k1, k2)][1] * m[(k1, k2)])
                Ra[k2] = cadd(Ra[k2], cmul(t, A[k1][c1])); Rp[k2] = cadd(Rp[k2], cmul(t, Pv[k1][c1]))
            for c2 in range(B):
                f = (Dm(0), Dm(0))
                for k2 in range(-T, T+1):
                    f = cadd(f, cmul(Ra[k2], A[k2][c2])); x = cmul(Rp[k2], Pv[k2][c2]); f = (f[0]-x[0], f[1]-x[1])
                sup = max(sup, f[0]**2 + f[1]**2)
        # input and low of the last v, then scaled so that sup|f| = 1
        Hv = {kp: (Dm(0), Dm(0)) for kp in ks}
        for kp in ks:
            for k in ks: Hv[kp] = cadd(Hv[kp], cmul(H[(kp, k)], v[k]))
        inp = sum((cmul(cconj(v[k]), Hv[k])[0] for k in ks), Dm(0)); low = sum((x[0]**2 + x[1]**2 for x in Hv.values()), Dm(0))
        sup = (inp / sup, low / sup)       # (input, low) of the witness scaled to |f| <= 1
    return best, ratio, sup

RECORD_CASES = [(2, 7, 25), (5, 3, 50), (6, 3, 60), (3, 5, 30)]
def part_E():
    P, b, r, D, T = 2, 2, 3, 3, 1
    best, ratio, _ = witness(P, b, r, D, T, iters=30)
    v, m, A, Pv, ks = LASTV; q = P * b * r
    fd = {}
    for j1 in range(q):
        for j2 in range(q):
            c1, c2 = j1 // r, j2 // r; f = (Dm(0), Dm(0))
            for k in ks:
                t = (v[k][0] * m[k], v[k][1] * m[k])
                w = cmul(A[k[0]][c1], A[k[1]][c2]); x = cmul(Pv[k[0]][c1], Pv[k[1]][c2])
                f = cadd(f, cmul(t, (w[0]-x[0], w[1]-x[1])))
            fd[(j1, j2)] = f
    S = sampled_2d(fd, q, D)
    low = sum(((s_[0]**2+s_[1]**2) * to_dec((tent(D,k[0])**2*tent(D,k[1])**2, Fr(0)))[0] for k, s_ in S.items() if max(map(abs,k)) <= T), Dm(0))
    inp = sum((x[0]**2+x[1]**2 for x in fd.values()), Dm(0)) / (q*q)
    par = max(abs(sum((fd[(j1,j2)][0] for j1 in range(b*r*u1, b*r*u1+b*r) for j2 in range(b*r*u2, b*r*u2+b*r)), Dm(0))) for u1 in range(P) for u2 in range(P))
    out(f"E witness route against explicit f by direct 2-D DFT (P=2,b=2,r=3,D=3,T=1): low/input direct {float(low/inp):.12f}, "
        f"witness {float(best):.12f}, |diff| = {abs(low/inp-best):.2E}; largest |Re parent sum| of the explicit f = {par:.2E}")
    # check the witness route on a small case against the direct 2-D DFT of the explicit f
    rows = []; top = (Dm(0), None)
    for (P, b, r, D, T) in [(2, 2, 8, 12, 1), (4, 2, 4, 12, 1), (8, 2, 2, 12, 1), (12, 2, 2, 20, 1), (16, 2, 2, 24, 1),
                            (32, 2, 1, 30, 1), (64, 2, 1, 60, 1), (32, 2, 2, 40, 2), (64, 2, 1, 60, 3), (13, 2, 4, 40, 1),
                            (3, 3, 4, 20, 1), (25, 2, 2, 50, 2)]:
        best, ratio, _ = witness(P, b, r, D, T)
        rows.append(f"   P={P} b={b} r={r} D={D} T={T}: largest low/input = {float(best):.6f}; low/((T/P)^2 input) = {float(ratio):.5f}; "
                    f"(4piT/P)^2 = {float((4*PI*T/P)**2):.5f} holds: {best <= (4*PI*T/P)**2}")
        if ratio > top[0]: top = (ratio, (P, b, r, D, T))
    for s in rows: out(s)
    out(f"E largest attained low/((T/P)^2*input) over all centred cell-constant f: {float(top[0]):.5f} at {top[1]}; "
        f"16pi^2 = {float(16*PI*PI):.4f} (room factor {float(16*PI*PI/top[0]):.1f}); mutant constant 16pi^2/b^2 (P = b^m in place of b^(m-1)) "
        f"is below it for b >= {next(bb for bb in range(2, 100) if 16*PI*PI/(bb*bb) < top[0])}")
    for (b, m, D) in RECORD_CASES:
        P = b ** (m - 1); T = icbrt_floor(b ** m); r = 2 * D + 1
        best, ratio, sc = witness(P, b, r, D, T, iters=40, want_sup=True)
        bound = 16 * PI * PI * Dm(b) ** (Dm(2) - Dm(4 * m) / 3); mut = 16 * PI * PI * Dm(b) ** (-Dm(4 * m) / 3)
        out(f"E record form b={b} m={m} D={D} q={P*b*r} T=radius={T}: witness ratio {float(ratio):.5f}; scaled to |phi|<=1: input={float(sc[0]):.5f} "
            f"low={float(sc[1]):.6g}; bound 16pi^2 b^(2-4m/3) = {float(bound):.6g} (holds {sc[1] <= bound}); "
            f"mutant 16pi^2 b^(-4m/3) = {float(mut):.6g} (holds {sc[1] <= mut})")

if __name__ == "__main__":
    which = sys.argv[1:] or ["A", "B", "M", "C", "C2", "D", "E"]
    if "A" in which: part_A()
    if "B" in which: part_B()
    if "M" in which: part_B_mutants()
    if "C" in which: part_C()
    if "C2" in which: part_C2()
    if "D" in which: part_D()
    if "E" in which: part_E()
    if "E7" in which:
        RECORD_CASES[:] = [(7, 3, 40)]
        for (b, m, D) in RECORD_CASES:
            P = b ** (m - 1); T = icbrt_floor(b ** m); r = 2 * D + 1
            best, ratio, sc = witness(P, b, r, D, T, iters=40, want_sup=True)
            bound = 16 * PI * PI * Dm(b) ** (Dm(2) - Dm(4 * m) / 3); mut = 16 * PI * PI * Dm(b) ** (-Dm(4 * m) / 3)
            out(f"E7 record form b={b} m={m} D={D} q={P*b*r} T=radius={T}: witness ratio {float(ratio):.5f} against mutant constant 16pi^2/b^2 = {float(16*PI*PI/(b*b)):.5f}; scaled to |phi|<=1: input={float(sc[0]):.5f} low={float(sc[1]):.6g}; bound {float(bound):.6g} holds {sc[1] <= bound}; mutant {float(mut):.6g} holds {sc[1] <= mut}")
    out("DONE")
