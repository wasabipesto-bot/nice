#!/usr/bin/env python3
"""Referee B, PR 52: every m-dependent inequality of §§2-4, evaluated exactly (Fractions) at j = 18, 19 (and 20)."""
from fractions import Fraction as Fr
import math
def run(j):
    m = 4 * 3 ** j; b = m + 1; B = Fr(b, m)
    out = []
    def chk(name, lhs, rhs):
        out.append((name, float(lhs), float(rhs), float(Fr(lhs) / Fr(rhs)), lhs <= rhs))
    # short test 7.1 d |t| q D^2 <= m (strict bounds q<..., |t|<... -> use bound-1 for integers)
    rows = [("off d=1 odd  D=36", 1, 161, 970, 36), ("off d=1 even D=9", 1, 647, 3263, 9),
            ("off d=4 odd  D=9", 4, 647, 970, 9), ("grid d=1 D=36", 1, 14, 1629, 36),
            ("grid d=4 D=9", 4, 7, 291, 9), ("grid d=27 D=4 (3∤q)", 27, 430, 2699, 4)]
    for name, d, q, t, D in rows:
        chk("short " + name, Fr(71, 10) * d * t * q * D * D, m)
    # translation rows: |t0| < 2 B d D |t|, then short test with q = D = 2, d = 27: 7.1*27*|t0|*2*4
    for name, D, t in (("odd r, D=4", 4, 6899), ("even r, D=1", 1, 23199)):
        t0 = 2 * B * 27 * D * t
        chk("translation+short " + name, Fr(71, 10) * 27 * t0 * 8, m)
        chk("  eps<1 for translation " + name, 2 * B * D * 27 * t / m, 1)
    # room: P + 4qD within alpha m - 6 (P = m/36, d=1,4, II alpha=.07, I alpha=.13)
    chk("room off d=1 odd (P+4qD)", Fr(m, 36) + 4 * 161 * 36, Fr(7, 100) * m - 6)
    chk("room off d=1 even", Fr(m, 36) + 4 * 647 * 9, Fr(7, 100) * m - 6)
    chk("room off d=4", Fr(m, 36) + 4 * 647 * 9, Fr(7, 100) * m - 6)
    chk("room grid d=27 (P=m/108 + 4qD)", Fr(m, 108) + 4 * 430 * 4, Fr(888, 10000) * m - 6)
    chk("room translation d=27 odd (P+J+2qD)", Fr(m, 108) + Fr(2 * m, 27) + 2 * 54 * 729 * 4, Fr(888, 10000) * m - 6)
    chk("room translation d=27 even (P+J+2qD)", Fr(m, 108) + Fr(2 * m, 27) + 2 * 108 * 1458 * 1, Fr(888, 10000) * m - 6)
    chk("room 2nd short d=27 (m/108 + 4*2*2)", Fr(m, 108) + 16, Fr(888, 10000) * m - 6)
    # §4
    chk("§4 d=1: 2*354294*1630/m < .3", Fr(2 * 354294 * 1630, m), Fr(3, 10))
    chk("§4 d=4: 8*520000*292/m < .3", Fr(8 * 520000 * 292, m), Fr(3, 10))
    chk("§4 III inactive: 215*2700/m <= 1/(4*430)", Fr(215 * 2700, m), Fr(1, 4 * 430))
    chk("§4 III off-grid r<3^10: 54*39366*340/m < .25", Fr(54 * 39366 * 340, m), Fr(1, 4))
    # T/m lower bounds: T = floor((ceil(alpha m)-5)/2)
    for a, lb in ((Fr(13, 100), Fr(6499, 100000)), (Fr(7, 100), Fr(3499, 100000)), (Fr(888, 10000), Fr(4439, 100000)), (Fr(1, 10), Fr(4999, 100000))):
        T = (math.ceil(a * m) - 5) // 2
        chk(f"T/m >= {float(lb)} (alpha={float(a)})", lb, Fr(T, m))
    # 3-adic: subgroup K | m
    chk("4*3^15 | m (needs j>=15)", 15, j); chk("108*3^10 | m", 13, j)
    # length margin §6: .0888m + m/9 + 4 < m/5
    chk("§6 .0888m+m/9+4 < L", Fr(888, 10000) * m + Fr(m, 9) + 4, Fr(-(-b // 5)))
    return out
def masses(j):
    m = 4 * 3 ** j; b = m + 1; B = b / m
    def T(a): return ((math.ceil(a * m) - 5) // 2)
    S2 = T(.07); S3 = T(.0888)
    res = []
    for d, k, g, cg, S in ((1, 11, 1, 3, S2), (4, 9, 4, 1, S2), (4, 12, 4, 1, S2), (4, 15, 4, 1, S2), (27, 10, 9, 1, S3)):
        K = (4 if d != 27 else 108) * 3 ** k
        Nk = 1 + (S - 1) * g // K
        exact = cg * Nk * b * K / m / math.ceil(S / 2) - .5   # Lemma 9 with n2 = ceil(S/2)
        stated = 2 * cg * (g + K / S) * B - .5
        r = 3 ** (k + 1); dd = d
        out1 = (1 + r * r / (4 * S * S)) / math.sqrt(r)
        out2 = math.sqrt(m / dd) / S
        res.append((d, k, exact, stated, max(out1, out2) if r < S else max(math.sqrt(r) / S, out2)))
    return res
if __name__ == "__main__":
    for j in (18, 19, 20):
        print(f"=== j = {j}, m = {4*3**j}")
        for name, l, r, q, ok in run(j):
            print(f"  {'ok ' if ok else 'FAIL'} {name:48s} lhs={l:.6g} rhs={r:.6g} lhs/rhs={q:.4f}")
        if j >= 19:
            for d, k, ex, st, ob in masses(j):
                print(f"  mass d={d} k={k}: Lemma9 exact {ex:.4f} stated-form {st:.4f}  outside bound {ob:.6f}")
            S2 = (math.ceil(.07 * 4 * 3 ** j) - 5) // 2; S3 = (math.ceil(.0888 * 4 * 3 ** j) - 5) // 2
            tb2 = 2 * (4 * 3 ** j + 1) / S2; tb3 = 2 * (4 * 3 ** j + 1) / S3
            M = {r[:2]: r[3] for r in masses(j)}
            c1 = (.0642 - .001372) * 5.527 + .001372 * tb2
            c4 = (.0642 - .004116) * 7.501 + (.004116 - .000793) * 7.527 + (.000793 - .000210) * 8.206 + .000210 * tb2
            c27 = (.0214 - .00238) * 17.562 + .00238 * tb3
            print(f"  2b/S: {tb2:.3f} (II) {tb3:.3f} (III); off-grid costs d=1 {c1:.5f} (<.427) d=4 {c4:.5f} (<.493) d=27 {c27:.5f} (<.45)")
