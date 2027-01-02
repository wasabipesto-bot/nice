"""Referee B, pull request 372: mutants that must fail, the controls of check.py re-counted with own
code, descendant (child portion) checks at 80 digits, constants.  Uses the exact predicates of
lp_geometry.py (loaded by path)."""
import importlib.util
import os
import random
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as Fr
from math import floor, ceil

here = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("g", os.path.join(here, "lp_geometry.py"))
g = importlib.util.module_from_spec(spec)
spec.loader.exec_module(g)
THREE2, TWO3 = g.THREE2, g.TWO3
random.seed(3721)
getcontext().prec = 80
out = []
pr = out.append


def find(pred, gen, tries=20000):
    for _ in range(tries):
        c = gen()
        if c is not None and pred(c):
            return c
    return None


def gen_portion(q, B, tie_b=None, tight=False):
    return lambda: g.rand_portion(q, B, tie_b=tie_b, tight=tight, tries=50)


# ---------------------------------------------------------------- mutants
pr("== Mutants (each: an exact instance where the changed statement fails, or 'room') ==")
for q in (THREE2, TWO3):
    B = 20000
    # M1: b = 1 (hypothesis 4 <= b dropped): u <= v fails
    c = find(lambda c: g.trim_uv(1, c[0], c[2], c[3])[0] > g.trim_uv(1, c[0], c[2], c[3])[1], gen_portion(q, B))
    pr(f"M1 q={q} b=1, u<=v: " + (f"FAILS at P={c[0]} lo={c[2]} hi={c[3]} u,v={g.trim_uv(1, c[0], c[2], c[3])}" if c else "no instance"))
    for b in (2, 3):
        bad = 0
        for _ in range(3000):
            c = g.rand_portion(q, B, tie_b=b if random.random() < .5 else None, tries=50)
            if c and g.trim_ok(q, B, b, c[0], c[2], c[3], *g.trim_uv(b, c[0], c[2], c[3])):
                bad += 1
        pr(f"M1' q={q} b={b} (below the hypothesis 4<=b): Trim failures in 3000 portions: {bad}  (room: v-u > 0.61b-2 > -1 for b>=2)")
    b = 50
    # M2: length constant 2 -> 1
    def m2(c):
        u, v = g.trim_uv(b, c[0], c[2], c[3])
        return "length" in g.trim_ok(q, B, b, c[0], c[2], c[3], u, v, slack=1)
    c = find(m2, gen_portion(q, B, tight=True))
    pr(f"M2 q={q} b={b}, b*d(a)-1 <= v-u: " + (f"FAILS at lo={c[2]} hi={c[3]} u,v={g.trim_uv(b, c[0], c[2], c[3])}" if c else "no instance"))
    # M2': length made strict  (b*d-2 < v-u): expected room
    cnt = 0
    for _ in range(3000):
        c = g.rand_portion(q, B, tie_b=b if random.random() < .5 else None, tries=50)
        if c:
            u, v = g.trim_uv(b, c[0], c[2], c[3])
            if g.depth_sign(q, Fr(c[2]) / B, Fr(v - u + 2, b)) >= 0:
                cnt += 1
    pr(f"M2' q={q} strict length b*d-2 < v-u: failures in 3000: {cnt} (room: each end loses < 1)")
    # M3: outward rounding
    def m3(c):
        u, v = g.trim_uv(b, c[0], c[2], c[3], outward=True)
        f = g.trim_ok(q, B, b, c[0], c[2], c[3], u, v)
        return "left" in f or "right" in f
    c = find(m3, gen_portion(q, B))
    pr(f"M3 q={q} outward rounding (floor, ceil): " + (f"FAILS containment at P={c[0]} lo={c[2]} hi={c[3]}" if c else "no instance"))
    # M4: Portion.top dropped -> Cover.high fails
    def gen4():
        P0 = random.randint(int(B * Fr(16, 81)) + 1, int(B * Fr(4, 9)) - 2) if q == THREE2 else random.randint(int(B * Fr(8, 27)) + 1, B - 2)
        lo = P0 + Fr(random.randint(0, 100), 1000)
        hi = lo + Fr(random.randint(760, 880), 1000)
        Q = g.h_floor(q, B, lo)
        if g.is_portion(q, B, P0, Q, lo, hi, drop=("top",)) and not g.is_portion(q, B, P0, Q, lo, hi):
            return (P0, Q, lo, hi)
        return None
    def m4(c):
        u, v = g.trim_uv(b, c[0], c[2], c[3])
        return "high" in g.cover_ok(q, B, b, c[0], c[1], u, v)
    c = find(m4, gen4)
    pr(f"M4 q={q} Portion.top dropped: " + (f"Cover.high FAILS at P={c[0]} Q={c[1]} lo={c[2]} hi={c[3]}" if c else "no instance"))
    # M5: wide weakened to hi-lo >= 1/2
    def gen5():
        P0 = random.randint(int(B * Fr(16, 81)) + 1, int(B * Fr(4, 9)) - 2) if q == THREE2 else random.randint(int(B * Fr(8, 27)) + 1, B - 2)
        lo = P0 + Fr(random.randint(0, 400), 1000)
        hi = lo + Fr(random.randint(500, 600), 1000)
        Q = g.h_floor(q, B, lo)
        if g.is_portion(q, B, P0, Q, lo, hi, drop=("wide",)):
            return (P0, Q, lo, hi)
        return None
    def m5(c):
        u, v = g.trim_uv(b, c[0], c[2], c[3])
        return "length" in g.trim_ok(q, B, b, c[0], c[2], c[3], u, v)
    c = find(m5, gen5)
    pr(f"M5 q={q} wide weakened to hi-lo>=1/2: " + (f"Trim.length FAILS at lo={c[2]} hi={c[3]}" if c else "no instance"))
    # M6: slopes only at lo -> Block fails
    def gen6():
        if q == THREE2:
            P0 = floor(B * Fr(4, 9)) - 1
        else:
            P0 = floor(B * Fr(8, 27))
        lo = P0 + Fr(random.randint(0, 300), 1000)
        hi = lo + Fr(random.randint(700, 990), 1000)
        if hi > P0 + 1:
            return None
        Q = g.h_floor(q, B, lo)
        if g.is_portion(q, B, P0, Q, lo, hi, drop=("slopes",)) and not g.is_portion(q, B, P0, Q, lo, hi):
            return (P0, Q, lo, hi)
        return None
    def m6(c):
        u, v = g.trim_uv(b, c[0], c[2], c[3])
        return "slopes" in g.cover_ok(q, B, b, c[0], c[1], u, v)
    c = find(m6, gen6)
    pr(f"M6 q={q} slope band only at lo: " + (f"Cover.slopes FAILS at P={c[0]} lo={c[2]} hi={c[3]}" if c else "no instance (slope band rarely left inside one unit)"))
    # M7: closed index range [u,v] instead of Ico u v
    c = g.rand_portion(q, B, tries=200)
    u, v = g.trim_uv(b, c[0], c[2], c[3])
    pr(f"M7 q={q} closed range: unit v=[bP+v,bP+v+1] within [b lo,b hi]? {b*c[0]+v+1 <= b*c[3]} (FAILS containment: v+1 > b(hi-P) always)")
    # M8: Portion.right dropped -> Trim.stop (v<=b) fails
    def gen8():
        P0 = random.randint(int(B * Fr(16, 81)) + 1, int(B * Fr(4, 9)) - 3) if q == THREE2 else random.randint(int(B * Fr(8, 27)) + 1, B - 3)
        lo = P0 + Fr(random.randint(600, 900), 1000)
        hi = lo + Fr(random.randint(760, 900), 1000)
        Q = g.h_floor(q, B, lo)
        if g.is_portion(q, B, P0, Q, lo, hi, drop=("right",)):
            return (P0, Q, lo, hi)
        return None
    def m8(c):
        u, v = g.trim_uv(b, c[0], c[2], c[3])
        return "stop" in g.trim_ok(q, B, b, c[0], c[2], c[3], u, v)
    c = find(m8, gen8)
    pr(f"M8 q={q} Portion.right dropped: " + (f"Trim.stop FAILS at P={c[0]} lo={c[2]} hi={c[3]} v={g.trim_uv(b, c[0], c[2], c[3])[1]}" if c else "no instance"))

# M9: the K-hypothesis without the drift 16/B (K*a <= K-1 at the reference only): Away (370) fails
pr("M9 K*a <= K-1 at the reference point only (16/B dropped), q=3/2, Away over the cut:")
B, b = 20000, 50
for K in (4, 5, 10, 100):
    t = Fr(2 * (K - 1), 3 * K)          # slope 3t/2 = 1-1/K exactly at lo/B = t^2
    lo = B * t * t
    P = floor(lo)
    hi = lo + Fr(31, 100) + Fr(1, 5) / t
    Q = g.h_floor(THREE2, B, lo)
    isp = g.is_portion(THREE2, B, P, Q, lo, hi)
    u, v = g.trim_uv(b, P, lo, hi)
    # Away: for all x in [bP+u, bP+v], K*slope(x/(bB)) <= K-1  <=>  x/(bB) <= t^2 (slope increasing)
    away = Fr(b * P + v, b * B) <= t * t
    away16 = None
    pr(f"   K={K}: portion={isp}, K*a=K-1 exactly, Away over the cut holds: {away}" + ("  (FAILS)" if not away else ""))
# room check of the Lean version: K(a+16/B) <= K-1 implies Away over the cut (exact, sampled)
fails = 0
tested = 0
for _ in range(4000):
    q = random.choice((THREE2, TWO3))
    B = random.choice((2000, 20000, 10 ** 6))
    b = random.choice((10, 50, 1000)) if B >= 10 ** 4 else random.choice((5, 10))
    c = g.rand_portion(q, B, tight=True, tries=50)
    if not c:
        continue
    P, Q, lo, hi = c
    s = Fr(lo) / B
    # a rational in the tight family: recover t
    # 3/2: s=t^2, a=3t/2 ; 2/3: s=t^3, a=2/(3t)
    from fractions import Fraction
    def rat_root(x, k):
        n, d = x.numerator, x.denominator
        rn, rd = round(n ** (1 / k)), round(d ** (1 / k))
        for dn in (-1, 0, 1):
            for dd in (-1, 0, 1):
                if (rn + dn) ** k == n and (rd + dd) ** k == d:
                    return Fraction(rn + dn, rd + dd)
        return None
    t = rat_root(s, 2 if q == THREE2 else 3)
    if t is None:
        continue
    a = Fr(3, 2) * t if q == THREE2 else Fr(2, 3) / t
    K = ceil(1 / (1 - a - Fr(16, B))) if a + Fr(16, B) < 1 else None
    if K is None or K <= 0:
        continue
    assert K * (a + Fr(16, B)) <= K - 1
    u, v = g.trim_uv(b, P, lo, hi)
    tested += 1
    # Away: K*slope(x/(bB)) <= K-1 on [bP+u, bP+v]; slope monotone: check both ends
    def ok(x):
        sx = Fr(x, b * B)
        # slope(sx) <= 1-1/K
        L = 1 - Fr(1, K)
        if q == THREE2:
            return Fr(9, 4) * sx <= L * L
        return Fr(8, 27) <= L ** 3 * sx
    if not (ok(b * P + u) and ok(b * P + v)):
        fails += 1
pr(f"   Lean hypothesis K(a+16/B) <= K-1 with the least K: Away over the cut failed in {fails} of {tested} exact cases (room)")
# K >= 4 forced
pr("   K(a+16/B) <= K-1 with a >= 2/3, B > 0 forces K > 3: K=1,2,3 impossible; with 1000(K+2#H) <= b this forces b >= 4000.")

# ---------------------------------------------------------------- controls of check.py
pr("")
pr("== Controls of check.py, re-counted with own predicates ==")
for (qq, f, s, left, right) in ((THREE2, 2, 3, Fr(1, 2), Fr(2, 3)), (TWO3, 3, 2, Fr(2, 3), Fr(199, 200))):
    parents = tl_or = both = outw = kids = 0
    for B, b in ((1000, 1000), (1728, 100), (512, 37), (216, 64)):
        for i in range(ceil(600 * left), ceil(600 * right)):
            t = Fr(i, 600)
            lo = B * t ** f
            P = floor(lo)
            Q = g.h_floor(qq, B, lo)
            a = Fr(3, 2) * t if qq == THREE2 else Fr(2, 3) / t
            hi = lo + Fr(31, 100) + Fr(3, 10) / a
            if not (8 * P >= B and 8 * Q >= B and hi <= B * right ** f):
                continue
            if not g.is_portion(qq, B, P, Q, lo, hi):
                continue
            parents += 1
            u, v = g.trim_uv(b, P, lo, hi)
            assert not g.trim_ok(qq, B, b, P, lo, hi, u, v)
            X, Z = b * (lo - P), b * (hi - P)
            tl_or += (X == u) or (Z == v)
            both += (X == u) and (Z == v)
            uo, vo = floor(X), ceil(Z)
            outw += (b * P + uo < b * lo) or (b * P + vo > b * hi)
            for r in {u, v - 1, (u + v) // 2}:
                k = b * P + r
                m = b * B
                Qc = g.h_floor(qq, m, k)
                if g.h_le(qq, m, k + Fr(19, 25), Qc + 1):
                    assert 0 <= Qc - b * Q < b
                    kids += 1
    pr(f"  fast exponent {f}: {parents} portions, {tl_or} with an integral scaled endpoint, {both} with two, "
       f"{outw} outward-rounding containment failures, {kids} sampled children of length 19/25")

# ---------------------------------------------------------------- descendants at 80 digits
pr("")
pr("== Descendant: every valid Long witness of every unit of the trimmed cut (80 digits) ==")
D0 = Dm(0)


def hD(q, m, x):
    x = Dm(x)
    if q == THREE2:
        return (x ** 3 / Dm(m)).sqrt()
    return (Dm(m) * x * x) ** (Dm(1) / Dm(3))


def inv_hD(q, m, n):
    n = Dm(n)
    if q == THREE2:
        return (n * n * Dm(m)) ** (Dm(1) / Dm(3))
    return (n ** 3 / Dm(m)).sqrt()


def slopeD(q, s):
    if q == THREE2:
        return Dm(3) / 2 * s.sqrt()
    return Dm(2) / 3 / (s ** (Dm(1) / Dm(3)))


def depthD(a):
    return Dm(31) / 100 + Dm(3) / 10 / a


worst = {}
nchild = 0
nunits = 0
kinds = {"left end": 0, "crossing": 0}
for q in (THREE2, TWO3):
    for (B, b) in ((1000, 10), (1000, 37), (2500, 64), (10007, 100), (4096, 512)):
        for trial in range(12):
            c = g.rand_portion(q, B, tie_b=b if trial % 2 else None, tight=(trial % 3 == 0), tries=100)
            if not c:
                continue
            P, Q, lo, hi = c
            u, v = g.trim_uv(b, P, lo, hi)
            m = b * B
            for r in range(u, v):
                k = b * P + r
                nunits += 1
                cands = [(D0, g.h_floor(q, m, k))]
                n0 = g.h_floor(q, m, k) + 1
                while g.h_ge(q, m, k + 1, n0):
                    x = inv_hD(q, m, n0)
                    cands.append((x - k, n0))
                    n0 += 1
                for (r0, Qc) in cands:
                    a0 = slopeD(q, (Dm(k) + r0) / m)
                    d0 = depthD(a0)
                    if r0 + d0 > 1:
                        continue
                    if hD(q, m, Dm(k) + r0 + d0) > Qc + 1:
                        continue
                    nchild += 1
                    kinds["left end" if r0 == 0 else "crossing"] += 1
                    clo, chi = Dm(k) + r0, Dm(k) + r0 + d0
                    marg = {
                        "parent left  b*lo <= child.lo": clo - Dm(b * lo.numerator) / lo.denominator,
                        "parent right child.hi <= b*hi": Dm(b * hi.numerator) / hi.denominator - chi,
                        "label 0 <= Qc-bQ": Dm(Qc - b * Q),
                        "label Qc-bQ < b (b-1-label)": Dm(b - 1 - (Qc - b * Q)),
                        "P' <= child.lo": clo - k,
                        "child.hi <= P'+1": k + 1 - chi,
                        "Q' <= height(child.lo)": hD(q, m, clo) - Qc,
                        "height(child.hi) <= Q'+1": Qc + 1 - hD(q, m, chi),
                        "slope(child) in [2/3,1], lower": min(slopeD(q, clo / m), slopeD(q, chi / m)) - Dm(2) / 3,
                        "slope(child) in [2/3,1], upper": 1 - max(slopeD(q, clo / m), slopeD(q, chi / m)),
                    }
                    for kk, vv in marg.items():
                        if kk not in worst or vv < worst[kk]:
                            worst[kk] = vv
pr(f"  units examined {nunits}, valid Long witnesses {nchild} ({kinds})")
for kk, vv in worst.items():
    flag = "ok" if vv >= Dm("-1e-70") else "FAIL"
    pr(f"  min margin {kk}: {float(vv):.3e} {flag}")
pr("  (margins are computed at 80 digits; an 'ok' at 0.000e+00 is a tie held exactly by construction)")

# ---------------------------------------------------------------- constants
pr("")
pr("== Constants ==")
T = 60000
bmin = (32 * T ** 4) ** 5
pr(f"  (32*60000^4)^5 = {bmin}  ({len(str(bmin))} digits, ~{float(bmin):.4e})")
pr(f"  0.005*b at that b ~ {float(Fr(5, 1000) * bmin):.4e}; exceptional rows: #E+#F <= B/(2T^2) = B*{float(Fr(1, 2 * T * T)):.4e}")
pr(f"  depth on [2/3,1]: depth(1) = {Fr(31, 100) + Fr(3, 10)} , depth(2/3) = {Fr(31, 100) + Fr(9, 20)}")
print("\n".join(out))
