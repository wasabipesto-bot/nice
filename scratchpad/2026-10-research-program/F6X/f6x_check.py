# F6X kill tests: for k = 29, 30, 31, 33, 34, 35 the bound each candidate route delivers against 3b/4.
# Exact integer arithmetic only; standard library; O(m) per exponent (m <= 1280): light.
# Written 2026-12-15 by the designer of line F6X. The parameters are re-typed from F6A/conj6a/F6A/Defs.lean
# (not imported from F6A/f6a_lib.py; part Z compares the two when f6a_lib is importable).
#
#   python3 -I F6X/f6x_check.py            -> parts A (parameters, Side/Big/HeadOK), B (F6A count),
#                                             C (written lane bound L(k), reproduced), D (candidate routes)
import sys

KS = [29, 30, 31, 33, 34, 35]


def nsub(x, y):
    return x - y if x >= y else 0


def C2(r):
    return r * (r - 1) // 2


def third(p, y):
    r = y % p
    return r // 3 if p % 3 == 0 else (r + ((2 * r) % 3) * p) // 3


def iroot(x, e):
    lo, hi = 0, 1
    while hi ** e <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x:
            lo = mid
        else:
            hi = mid
    return lo


class P:
    """every `def` of F6A.Defs that the count uses, for one k"""

    def __init__(s_, k):
        s_.k = k
        b = s_.b = 1 << k
        p = s_.p = b - 1
        s_.L = (b + 3) // 5
        s_.mu = 5 if k % 2 == 1 else 15
        s_.gam = 9 if k % 2 == 1 else 3
        s_.j = nsub(4 * (k // 12), 0 if k % 4 == 3 else (1 if k % 4 == 1 else 2))
        m = s_.m = s_.mu * 2 ** s_.j
        s_.F = nsub(p, s_.gam * 2 ** nsub(k, s_.j)) // 5
        s = s_.s = s_.F // m
        E = s_.E = s * m
        V = s_.V = s_.F % m
        s_.J = 1 if (p + 2 * m) % 3 == 0 else 2
        s_.D = nsub(s_.J * p, m) // 3
        w = (nsub(p + s + 6 * V + (nsub(6 * V, 36) if 6 <= V else 0), 30) + 11) // 12
        s_.v0 = w + (3 - w % 3) % 3 if k % 2 == 0 else w
        s_.v2 = nsub(s_.v0, V)
        s_.e0 = 12 * s_.v0 - p
        s_.e2 = 12 * s_.v2 - p
        s_.e1 = 6 * (s_.v0 + s_.v2) - p
        s_.h = third(p, s_.v0)
        s_.z = third(p, -(s_.v2 + m))
        s_.kap0 = (3 * s_.h - s_.v0) // p
        s_.kap2 = (s_.v2 + m + 3 * s_.z) // p
        a0 = (4 * p + 45) // 90
        s_.a = a0 + (s_.kap0 - a0) % 3 if k % 2 == 0 else a0
        c0 = (7 * p + 45) // 90
        s_.c = c0 + (1 - s - s_.kap2 - c0) % 3 if k % 2 == 0 else c0
        s_.tnum = 1 if k % 4 == 1 else (3 if k % 4 == 2 else 2)
        s_.cstar = iroot(2 ** (k * s_.tnum), 5)
        s_.o = nsub(s_.L, 3 + E)          # (LL - 3) - EE, truncated
        s_.rho1 = s_.o % m
        s_.rho2 = (2 * s_.o) % m
        s_.d = (-s_.a - s_.c + 2 - 3 * s + m * V + 3 * (s_.h + s_.z) ** 2 + 3 * (s - 1) * s_.D ** 2)
        s_.st = m + 2 * s_.D
        s_.y10 = nsub(2 * s_.z + nsub(s, 1) * s_.st + m, 1)

    # ---- phases and bands (Defs.lean) ----
    def PhiT0(q, i, r):
        return 3 * q.a - 6 * i + (r // 4) * q.e0 + 3 * (r % 4) * q.v0 + 3 * C2(r)

    def PhiT2(q, i, r):
        return 3 * q.c + 3 * i + (r // 4) * q.e2 + 3 * (r % 4) * q.v2 + 3 * C2(r)

    def PhiT1(q, i, r):
        return (q.p - 3 * q.a - 3 * q.c + q.V ** 2 - 9 * q.s - 3 + 3 * i - (r // 2) * q.e1
                - 3 * (r % 2) * (q.v0 + q.v2) - 6 * C2(r))

    def bands(q):
        p, m, s, E, V, a, c, v0, v2, e0, e1, e2 = q.p, q.m, q.s, q.E, q.V, q.a, q.c, q.v0, q.v2, q.e0, q.e1, q.e2
        B = {}
        B['bS1lo'] = -2 * v2 - 2 * m
        B['bS1hi'] = E - 2 * v2
        B['bT1hi'] = p - 3 * a - 3 * c + V * V - 6 * s - 3 - 3 * (v0 + v2)
        B['bS0lo'] = 2 * v0
        B['bS0hi'] = 2 * v0 + E + 2 * m
        for r in (0, 1, 2, 3):
            B['bT0lo', r] = 3 * a + 3 * r * v0 - 6 * s
            B['bT0hi', r] = 3 * a + 3 * r * v0 + (m // 4) * (e0 + 6 * m)
            B['bT2lo', r] = 3 * c + 3 * r * v2
            B['bT2hi', r] = 3 * c + 3 * r * v2 + 3 * s + (m // 4) * (e2 + 6 * m)
        B['cutA'] = B['bS1hi'] + 1
        B['cutBlo'] = B['bT2hi', 1] + 1
        B['cutBhi'] = B['bT0lo', 2] - 4
        for r in (0, 1):
            B['lowT1', r] = (p - 3 * a - 3 * c + V * V - 9 * s - 3 - 3 * r * (v0 + v2) - (m // 2) * (e1 + 6 * m))
        B['ctTop'] = p - 3 * a - 3 * c + V * V - 6 * s - 6
        return B

    def Lam(q):
        B = q.bands()
        return (max(0, B['cutA'] - B['lowT1', 1]) + max(0, B['cutBlo'] - B['lowT1', 0])
                + max(0, B['ctTop'] - B['cutBhi']))

    # ---- row sets ----
    def rows(q, w, classes):
        """rows r < m with r + w < m and (r + rho) % m + w < m for rho in classes"""
        m = q.m
        return [r for r in range(m) if r + w < m and all((r + rho) % m + w < m for rho in classes)]

    def side(q):
        k, p, m, s = q.k, q.p, q.m, q.s
        return dict(k12=12 <= k, h4=k % 4 != 0, Fpos=q.gam * 2 ** nsub(k, q.j) < p, s2=2 <= s, Vv=q.V <= q.v0,
                    vm=q.v0 + q.v2 + 2 * m <= p, oE=q.E + 3 <= q.L, cs=q.cstar + s + 1 <= q.b)

    def big(q):
        B = q.bands()
        p, m, s = q.p, q.m, q.s
        return dict(m4=m % 4 == 0, e2nn=0 <= q.e2, e0lb=s <= q.e0 + 30, e1lb=s <= q.e1 + 30, e2lb=s <= q.e2 + 66,
                    sz=m * (q.e0 + 12 * m) + 24 * s < p, szS=q.E + 3 * m < p,
                    c2=B['bT1hi'] < B['bS0lo'], c3=B['bS0hi'] < B['bT0lo', 1], c4=B['bT0hi', 1] < B['bT2lo', 1],
                    c5=B['cutA'] <= B['bT1hi'], c6=B['cutBlo'] <= B['cutBhi'] + 3, c7=B['bT0hi', 2] < B['bT2lo', 2],
                    c8=B['bT2hi', 2] < B['bS1lo'] + p, car=B['bT0hi', 2] + 3 * q.v0 + 3 * m + 3 <= p)

    def head(q):
        k, c, p, b = q.k, q.cstar, q.p, q.b
        if k % 4 == 1:
            return 2 <= c and (c + 2) ** 3 <= b
        if k % 4 == 3:
            return (c + 2) ** 2 <= b and b ** 7 <= c ** 3 * p ** 6 and (c + 2) ** 3 <= b ** 2
        return b ** 5 <= c ** 2 * p ** 4 and c + 2 <= b and b ** 7 <= c ** 3 * p ** 6 and (c + 2) ** 3 <= b ** 2


def cnt_range(lo, hi, s):
    """#{i in [0, s) : lo <= i <= hi}"""
    return max(0, min(s - 1, hi) - max(0, lo) + 1)


def fdiv(x, d):
    return x // d          # floor


def cdiv(x, d):
    return -((-x) // d)    # ceiling


# ---------- exact cardinalities of the index sets ----------
def card_IT1(q, rows1):
    """#{(i, r): i < s, r in rows1, r >= 1, selT1}; selT1: odd r: cutA <= Phi; even r: cutBlo <= Phi <= cutBhi"""
    B = q.bands()
    tot = 0
    for r in rows1:
        if r < 1:
            continue
        base = q.PhiT1(0, r)                       # Phi = base + 3 i
        if r % 2 == 1:
            tot += cnt_range(cdiv(B['cutA'] - base, 3), q.s, q.s)
        else:
            tot += cnt_range(cdiv(B['cutBlo'] - base, 3), fdiv(B['cutBhi'] - base, 3), q.s)
    return tot


def card_IT00(q, rows0):
    """new family: third 0, rows = 0 (mod 4), bT1hi < PhiT0 < bS0lo  (PhiT0 = base - 6 i)"""
    B = q.bands()
    tot = 0
    for r in rows0:
        if r % 4 != 0:
            continue
        base = q.PhiT0(0, r)
        # base - 6i <= bS0lo - 1  <=>  i >= ceil((base - bS0lo + 1)/6);  base - 6i >= bT1hi + 1 <=> i <= floor((base - bT1hi - 1)/6)
        tot += cnt_range(cdiv(base - B['bS0lo'] + 1, 6), fdiv(base - B['bT1hi'] - 1, 6), q.s)
    return tot


def card_IT23(q, rows2):
    """new family: third 2, rows = 3 (mod 4), bS1hi + p < PhiT2 and PhiT2 + 3 < lowT1(1) + p  (PhiT2 = base + 3 i)"""
    B = q.bands()
    tot = 0
    lo_ph = B['bS1hi'] + q.p + 1
    hi_ph = B['lowT1', 1] + q.p - 4
    for r in rows2:
        if r % 4 != 3:
            continue
        base = q.PhiT2(0, r)
        tot += cnt_range(cdiv(lo_ph - base, 3), fdiv(hi_ph - base, 3), q.s)
    return tot


def routes(q, wC=12, wS=8):
    """exact cardinalities of the designed digit sets (each a disjoint union of injective families)"""
    s, m = q.s, q.m
    rC = q.rows(wC, [0, q.rho1, q.rho2])         # = rowsC k for wC = 12 (the class 0 condition is r + w < m)
    rC1 = q.rows(wC, [0, q.rho1])
    rC2 = q.rows(wC, [0])
    rS = q.rows(wS, [0, q.rho1])                 # = rowsS k for wS = 8
    rS1 = q.rows(wS, [0])
    n12 = lambda R: sum(1 for r in R if r % 4 in (1, 2))
    out = {}
    # F6A's set, exactly
    out['IS'] = s * len(rS)
    out['IT02'] = s * n12(rC)
    out['IT1all'] = s * sum(1 for r in rC if r >= 1)
    out['IT1'] = card_IT1(q, rC)
    out['Gset'] = 2 * out['IS'] + 2 * out['IT02'] + out['IT1']
    # route A: F6A's rows, two more families
    out['IT00'] = card_IT00(q, rC)
    out['IT23'] = card_IT23(q, rC)
    out['A0'] = out['Gset'] + out['IT00']
    out['A'] = out['Gset'] + out['IT00'] + out['IT23']
    # route B: windows per third (a class of terms that lies wholly above the position needs no window)
    out['B_S'] = s * len(rS) + s * len(rS1)
    out['B_T0'] = s * n12(rC)
    out['B_T2'] = s * n12(rC2)
    out['B_T1all'] = s * sum(1 for r in rC1 if r >= 1)
    out['B_T1'] = card_IT1(q, rC1)
    out['B_T00'] = card_IT00(q, rC)
    out['B_T23'] = card_IT23(q, rC2)
    out['B'] = out['B_S'] + out['B_T0'] + out['B_T2'] + out['B_T1'] + out['B_T00'] + out['B_T23']
    out['rows'] = (len(rC), len(rC1), len(rC2), len(rS), len(rS1))
    return out


# ---------- the written lane bound L(k) (PROOF Lemma 5.4, windows 9 / 6 per third), re-implemented ----------
def excluded(q, power, part, w):
    m = q.m
    X = set(range(m - w, m))
    offs = []
    if power == 3:
        offs = [q.rho1, q.rho2] if part == 0 else ([q.rho1] if part == 1 else [])
    else:
        offs = [q.rho1] if part == 0 else []
    for off in offs:
        for dd in range(w):
            X.add((m - 1 - off - dd) % m)
    return X


def pieces(lo, hi, p):
    assert hi - lo + 1 <= p
    t = lo // p
    a, b_ = lo - t * p, hi - t * p
    return [(a, b_)] if b_ < p else [(a, p - 1), (0, b_ - p)]


def inter(I, J):
    return max(0, min(I[1], J[1]) - max(I[0], J[0]) + 1)


def lane_bound(q, w2=6, w3=9):
    p, s, m = q.p, q.s, q.m
    w1 = p - q.v0 - q.v2
    cube_ext, NC, Theta = [], 0, 0
    for a_ in range(3):
        X = excluded(q, 3, a_, w3)
        per = 6 if a_ == 1 else 12
        used = [r for r in range(m) if r not in X]
        for rho in range(per):
            lane = [r for r in used if r % per == rho]
            if not lane:
                continue
            first, last = lane[0], lane[-1]

            def ell(r):
                t = (r - rho) // per
                if a_ == 0:
                    return q.a + rho * q.v0 + t * q.e0 + C2(r)
                if a_ == 2:
                    return q.c + rho * q.v2 + t * q.e2 + C2(r)
                return q.d + rho * w1 - t * q.e1 - 2 * C2(r)
            if a_ == 0:
                lo, hi = ell(first) - 2 * (s - 1), ell(last)
            elif a_ == 2:
                lo, hi = ell(first), ell(last) + s - 1
            else:
                lo, hi = ell(last), ell(first) + s - 1
            NC += len(lane) * s
            for (x, y) in pieces(lo, hi, p):
                cube_ext.append((a_, (x, y + 1)))
        rmin, rmax = used[0], used[-1]
        Theta += max(0, (2 * (rmax - rmin) if a_ == 1 else (rmax - rmin)) - 1)
    sq_ext, NS = [], 0
    for h_ in range(2):
        X = excluded(q, 2, h_, w2)
        for l in range(3):
            n = (s - l + 2) // 3
            if h_ == 0:
                Y = (2 * q.h + l * q.st) % p
                A = Y
            else:
                Y = (q.y10 - l * q.st) % p
                A = Y - n * m + 1
            Bq = A + n * m - 1
            NS += n * (m - len(X))
            for t in range(A // p, Bq // p + 1):
                sq_ext.append((max(A, t * p) - t * p, min(Bq, t * p + p - 1) - t * p + 1))
    NS -= 6
    ov_sq = sum(inter(I, J) for _, I in cube_ext for J in sq_ext)
    ov_cc = sum(inter(cube_ext[i][1], cube_ext[j][1]) for i in range(len(cube_ext))
                for j in range(i + 1, len(cube_ext)) if cube_ext[i][0] != cube_ext[j][0])
    npairs = len(cube_ext) * len(sq_ext) + sum(1 for i in range(len(cube_ext)) for j in range(i + 1, len(cube_ext))
                                                 if cube_ext[i][0] != cube_ext[j][0])
    return dict(L=NS + NC - Theta - ov_sq - ov_cc, NS=NS, NC=NC, Theta=Theta, ov_sq=ov_sq, ov_cc=ov_cc, npairs=npairs)


def main():
    print("== A. parameters; Side, Big, HeadOK of F6A at each exponent ==")
    for k in KS:
        q = P(k)
        sd, bg = q.side(), q.big()
        print(f"k={k} m={q.m} s={q.s} E={q.E} V={q.V} J={q.J} v0={q.v0} v2={q.v2} e0={q.e0} e1={q.e1} e2={q.e2} "
              f"a={q.a} c={q.c} cstar={q.cstar} o={q.o} rho1={q.rho1} rho2={q.rho2}")
        print(f"   Side: {all(sd.values())} {[n for n, v in sd.items() if not v]}   "
              f"Big: {all(bg.values())} {[n for n, v in bg.items() if not v]}   HeadOK: {q.head()}   "
              f"(c*+s+1)^3 <= b^2: {(q.cstar + q.s + 1) ** 3 <= q.b ** 2}")
    print()
    print("== B. the F6A count at each exponent: the proved bound s(4m-141) - 3 Lam, and |Gset| exactly ==")
    for k in KS:
        q = P(k)
        b = q.b
        lam = q.Lam()
        f6a = q.s * (4 * q.m - 141) - 3 * lam
        fin = 3 * b + 12 * lam + 564 * q.s <= 16 * q.s * q.m
        R = routes(q)
        print(f"k={k} Lam={lam} bound={f6a} = {f6a / b:.5f} b  final_ineq: {fin}  |Gset|={R['Gset']} = {R['Gset'] / b:.5f} b"
              f"  4|Gset|-3b = {4 * R['Gset'] - 3 * b}  IT1all-IT1={R['IT1all'] - R['IT1']}")
    print()
    print("== C. the written lane bound L(k) (windows 9/6 per third), re-implemented ==")
    for k in KS:
        q = P(k)
        r = lane_bound(q)
        print(f"k={k} L={r['L']} L/b={r['L'] / q.b:.6f} NS/b={r['NS'] / q.b:.4f} NC/b={r['NC'] / q.b:.4f} "
              f"ovsq/b={r['ov_sq'] / q.b:.4f} ovcc/b={r['ov_cc'] / q.b:.5f} Theta={r['Theta']} pairs={r['npairs']}")
    print()
    print("== D. candidate routes: exact size of the designed set, and 4*size - 3b (must be >= 0) ==")
    print("   A0 = Gset + T00;  A = Gset + T00 + T23 (F6A's rows, windows 12/8 uniform);")
    print("   B = the same families with windows per third (12/8);  B11 = B with cube window 11")
    for k in KS:
        q = P(k)
        b = q.b
        R = routes(q)
        R11 = routes(q, wC=11, wS=8)
        R96 = routes(q, wC=9, wS=6)
        print(f"k={k} rows(C,C1,C2,S,S1)={R['rows']} IT00={R['IT00']} IT23={R['IT23']}")
        for name, val in (("Gset", R['Gset']), ("A0", R['A0']), ("A", R['A']), ("B", R['B']), ("B11", R11['B']),
                          ("B(9/6, not designed)", R96['B'])):
            print(f"      {name:22s} {val:>12d} = {val / b:.5f} b   4*size - 3b = {4 * val - 3 * b:>12d}"
                  f" ({(4 * val - 3 * b) / (4 * b):+.5f} b)  {'OK' if 4 * val >= 3 * b else 'SHORT'}")
        print(f"      B parts: S={R['B_S']} T0={R['B_T0']} T2={R['B_T2']} T1={R['B_T1']} (all {R['B_T1all']}) "
              f"T00={R['B_T00']} T23={R['B_T23']}")


if __name__ == "__main__":
    main()
