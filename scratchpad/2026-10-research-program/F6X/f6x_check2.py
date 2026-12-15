# F6X statement tests (designer 2, 2026-12-15): every new statement of BLUEPRINT-F6X on exact integers.
# Standard library only. Imports the kill-test module f6x_check (parameters re-typed from F6A/Defs.lean).
#
#   python3 -I f6x_check2.py E            the Lean definitions (base/lo/hi/boundX) and the certificate, k = 25..35
#   python3 -I f6x_check2.py F            Rows statements (base00_eq, base23_eq, mem_IT00, mem_IT23, card_*) at the six k
#   python3 -I f6x_check2.py G            Phase statements (ph_T00, ph_T23, ph_Gset/T1, lowT1_le) by samples at the six k
#   python3 -I f6x_check2.py H 18 19 22   brute force over the formula digits: injectivity, disjointness, |GsetX|
#   python3 -I f6x_check2.py I 18 19      TRUE digits of root^2, root^3 (F6A/f6a_lib.py): digit = formula on IT00, IT23,
#                                         and |GsetX| counted on the true digits
#   python3 -I f6x_check2.py X <k> <file> write the parameter file for f6x_brute.c
import os
import random
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import f6x_check as K                      # noqa: E402

KS = [29, 30, 31, 33, 34, 35]
C2 = K.C2


def tdiv(x, d):
    """Lean's Int `/` (Int.div = ediv; d > 0 here, so floor)"""
    return x // d


def to_nat(x):
    return x if x > 0 else 0


class X(K.P):
    """the definitions of F6X/Defs.lean, literally"""

    def __init__(q, k):
        super().__init__(k)
        q.B = q.bands()
        m = q.m
        q.rowsC = [r for r in range(m) if r + 12 < m and (r + q.rho1) % m + 12 < m and (r + q.rho2) % m + 12 < m]
        q.rowsS = [r for r in range(m) if r + 8 < m and (r + q.rho1) % m + 8 < m]
        q.rows00 = [r for r in q.rowsC if r % 4 == 0]
        q.rows23 = [r for r in q.rowsC if r % 4 == 3]
        q.rows12 = [r for r in q.rowsC if r % 4 in (1, 2)]
        q.rows1 = [r for r in q.rowsC if 1 <= r]

    def base00(q, r):
        return 3 * q.a + (r // 4) * q.e0 + 3 * (r * K.nsub(r, 1) // 2)

    def base23(q, r):
        return 3 * q.c + (r // 4) * q.e2 + 9 * q.v2 + 3 * (r * K.nsub(r, 1) // 2)

    def lo00(q, r):
        return to_nat(tdiv(q.base00(r) - q.B['bS0lo'], 6) + 1)

    def hi00(q, r):
        return min(q.s, to_nat(tdiv(q.base00(r) - q.B['bT1hi'] + 5, 6)))

    def lo23(q, r):
        return to_nat(tdiv(q.B['bS1hi'] + q.p - q.base23(r), 3) + 1)

    def hi23(q, r):
        return min(q.s, to_nat(tdiv(q.B['lowT1', 1] + q.p - 1 - q.base23(r), 3)))

    def sum00(q):
        return sum(K.nsub(q.hi00(r), q.lo00(r)) for r in q.rows00)

    def sum23(q):
        return sum(K.nsub(q.hi23(r), q.lo23(r)) for r in q.rows23)

    def boundX(q):
        return (K.nsub(q.s * (2 * len(q.rowsS) + 2 * len(q.rows12) + len(q.rows1)), 3 * q.Lam())
                + q.sum00() + q.sum23())

    # formula digits (F6A.Defs: cdig, sdig, yT0 .. yS1, lT0 .. lT2)
    def cdig(q, y, l):
        p = q.p
        Y = y % p
        return Y + (1 if p ** 3 <= p * p * Y + (p + 1) * l else 0)

    def sdig(q, y, l):
        p = q.p
        Y = y % p
        return Y + (1 if p * p <= p * Y + (p + 1) * l else 0)

    def yT0(q, i, r):
        return q.a - 2 * i + r * q.v0 + C2(r)

    def yT1(q, i, r):
        return q.d + i - r * (q.v0 + q.v2) - 2 * C2(r)

    def yT2(q, i, r):
        return q.c + i + r * q.v2 + C2(r)

    def lT0(q, r):
        return 1 + q.p * (q.v0 + r)

    def lT1(q, r):
        return K.nsub(K.nsub(q.p ** 2, 2), q.p * (q.v0 + q.v2 + 2 * r))

    def lT2(q, r):
        return 1 + q.p * (q.v2 + r)

    def fT0(q, i, r):
        return q.cdig(q.yT0(i, r), q.lT0(r))

    def fT1(q, i, r):
        return q.cdig(q.yT1(i, r), q.lT1(r))

    def fT2(q, i, r):
        return q.cdig(q.yT2(i, r), q.lT2(r))

    def fS0(q, i, r):
        return q.sdig(2 * q.h + i * q.st + r, 1)

    def fS1(q, i, r):
        return q.sdig(q.y10 - i * q.st - r, q.p - 1)

    def selT1(q, i, r):
        ph = q.PhiT1(i, r)
        if r % 2 == 1:
            return q.B['cutA'] <= ph
        return q.B['cutBlo'] <= ph <= q.B['cutBhi']

    def t1_range(q, r):
        """the blocks i < s of row r selected by selT1, as an interval [lo, hi)"""
        base = q.PhiT1(0, r)
        if r % 2 == 1:
            lo = max(0, K.cdiv(q.B['cutA'] - base, 3))
            return (min(lo, q.s), q.s)
        lo = max(0, K.cdiv(q.B['cutBlo'] - base, 3))
        hi = min(q.s - 1, K.fdiv(q.B['cutBhi'] - base, 3)) + 1
        return (min(lo, max(hi, 0)), max(hi, 0)) if hi > lo else (0, 0)


def part_E():
    print("== E. the Lean definitions: boundX k and the certificate Cert k (Side, Big, HeadOK, t1, cnt) ==")
    for k in [25, 26, 27] + KS:
        q = X(k)
        R = K.routes(q)
        bx = q.boundX()
        ok = dict(side=all(q.side().values()), big=all(q.big().values()), head=q.head(), t1=q.B['bT1hi'] >= 0,
                  cnt=3 * q.b <= 4 * bx)
        assert q.sum00() == R['IT00'] and q.sum23() == R['IT23'], "row sums differ from the kill-test counts"
        print(f"k={k} rows: S={len(q.rowsS)} C12={len(q.rows12)} C1={len(q.rows1)} C00={len(q.rows00)} C23={len(q.rows23)}"
              f" Lam={q.Lam()} sum00={q.sum00()} sum23={q.sum23()} boundX={bx} = {bx / q.b:.5f} b"
              f"  4*boundX-3b={4 * bx - 3 * q.b}  exact A={R['A']} (A-boundX={R['A'] - bx}, 3Lam={3 * q.Lam()})"
              f"  Cert: {ok} {'CERT OK' if all(ok.values()) else 'no certificate'}")


def cand(lo, hi, s, rng):
    c = {0, s - 1, lo - 1, lo, lo + 1, (lo + hi) // 2, hi - 2, hi - 1, hi, hi + 1}
    c |= {rng.randrange(s) for _ in range(4)}
    return sorted(i for i in c if 0 <= i < s)


def part_F():
    print("== F. Rows: base00_eq, base23_eq, mem_IT00, mem_IT23 (both directions), card_IT00, card_IT23 ==")
    rng = random.Random(606)
    for k in KS:
        q = X(k)
        B, p, s = q.B, q.p, q.s
        n = bad = 0
        for r in q.rows00:
            lo, hi = q.lo00(r), q.hi00(r)
            assert hi <= s
            for i in cand(lo, hi, s, rng):
                n += 1
                ph = q.PhiT0(i, r)
                bad += (ph != q.base00(r) - 6 * i)
                bad += ((lo <= i < hi) != (B['bT1hi'] < ph < B['bS0lo']))
        for r in q.rows23:
            lo, hi = q.lo23(r), q.hi23(r)
            assert hi <= s
            for i in cand(lo, hi, s, rng):
                n += 1
                ph = q.PhiT2(i, r)
                bad += (ph != q.base23(r) + 3 * i)
                bad += ((lo <= i < hi) != (B['bS1hi'] + p < ph and ph + 3 < B['lowT1', 1] + p))
        # card_rowwise on this instance: count the filtered product row by row, by brute force on a few rows
        for r in rng.sample(q.rows00, 3) + rng.sample(q.rows23, 3):
            lo, hi = (q.lo00(r), q.hi00(r)) if r % 4 == 0 else (q.lo23(r), q.hi23(r))
            cnt = sum(1 for i in range(s) if lo <= i < hi) if s <= 400000 else None
            if cnt is not None:
                n += 1
                bad += (cnt != K.nsub(hi, lo))
        print(f"k={k} checks={n} failures={bad}")


def part_G():
    print("== G. Phase: ph_T00 (no carry, congruence, window), ph_T23 (congruence with carry, window),")
    print("      ph_Gset on the middle third (odd rows: lowT1 1 <= Phi; all selected: the two bands), lowT1_le ==")
    rng = random.Random(607)
    for k in KS:
        q = X(k)
        B, p, s = q.B, q.p, q.s
        n = bad = ncar = 0
        for r in q.rows00:
            lo, hi = q.lo00(r), q.hi00(r)
            for i in cand(lo, hi, s, rng):
                if not (lo <= i < hi):
                    continue
                n += 1
                Y = q.yT0(i, r) % p
                ph = q.PhiT0(i, r)
                bad += not (p * p * Y + (p + 1) * q.lT0(r) < p ** 3)          # no carry
                bad += (q.fT0(i, r) != Y)
                bad += ((3 * Y - ph) % p != 0)
                bad += not (B['bT1hi'] < ph < B['bS0lo'])
        for r in q.rows23:
            lo, hi = q.lo23(r), q.hi23(r)
            for i in cand(lo, hi, s, rng):
                if not (lo <= i < hi):
                    continue
                n += 1
                dg = q.fT2(i, r)
                car = dg - q.yT2(i, r) % p
                ncar += car
                ph = q.PhiT2(i, r) + 3 * car - p
                bad += (car not in (0, 1))
                bad += ((3 * dg - ph) % p != 0)
                bad += not (B['bS1hi'] < ph < B['lowT1', 1])
        for r in q.rows1:
            lo, hi = q.t1_range(r)
            for i in cand(lo, hi, s, rng):
                n += 1
                sel = q.selT1(i, r)
                bad += (sel != (lo <= i < hi))
                if not sel:
                    continue
                dg = q.fT1(i, r)
                car = dg - q.yT1(i, r) % p
                ph = q.PhiT1(i, r) + 3 * car
                bad += ((3 * dg - ph) % p != 0)
                if r % 2 == 1:
                    bad += not (B['cutA'] <= ph and B['lowT1', 1] <= ph <= B['bT1hi'])
                else:
                    bad += not (B['bS0lo'] <= ph < B['bS1lo'] + p)
        bad += not (B['lowT1', 1] <= B['bT1hi'])
        # the three zones and the two gaps, in order (what GsetX_card uses; proved in Lean from band_order)
        chain = [B['bS1lo'], B['bS1hi'], B['lowT1', 1], B['bT1hi'], B['bS0lo'], B['bS1lo'] + p]
        bad += not (chain[0] <= chain[1] and chain[2] <= chain[3] < chain[4] < chain[5])
        print(f"k={k} checks={n} failures={bad} (T23 samples with carry: {ncar}; gap23 = lowT1(1) - bS1hi - 1 = "
              f"{B['lowT1', 1] - B['bS1hi'] - 1}, gap00 = bS0lo - bT1hi - 1 = {B['bS0lo'] - B['bT1hi'] - 1})")


def families(q):
    """the seven index sets as lists of (name, f, [(i, r)]) generators"""
    s = q.s
    fam = []
    fam.append(("S0", q.fS0, ((i, r) for i in range(s) for r in q.rowsS)))
    fam.append(("S1", q.fS1, ((i, r) for i in range(s) for r in q.rowsS)))
    fam.append(("T0", q.fT0, ((i, r) for r in q.rows12 for i in range(s))))
    fam.append(("T1", q.fT1, ((i, r) for r in q.rows1 for i in range(*q.t1_range(r)))))
    fam.append(("T2", q.fT2, ((i, r) for r in q.rows12 for i in range(s))))
    fam.append(("T00", q.fT0, ((i, r) for r in q.rows00 for i in range(q.lo00(r), q.hi00(r)))))
    fam.append(("T23", q.fT2, ((i, r) for r in q.rows23 for i in range(q.lo23(r), q.hi23(r)))))
    return fam


def part_H(ks):
    print("== H. brute force over the formula digits: each family injective, the seven images pairwise disjoint ==")
    for k in ks:
        q = X(k)
        seen = set()
        sizes, coll = {}, {}
        for name, f, idx in families(q):
            n = c = 0
            for (i, r) in idx:
                v = f(i, r)
                n += 1
                if v in seen:
                    c += 1
                else:
                    seen.add(v)
            sizes[name], coll[name] = n, c
        g = sizes["S0"] + sizes["S1"] + sizes["T0"] + sizes["T1"] + sizes["T2"]
        R = K.routes(q)
        ok = (sum(coll.values()) == 0 and g == R['Gset'] and sizes["T00"] == q.sum00() and sizes["T23"] == q.sum23()
              and len(seen) == g + q.sum00() + q.sum23() and len(seen) >= q.boundX())
        print(f"k={k} sizes={sizes} collisions={coll} |GsetX|={len(seen)} = |Gset| {g} + {q.sum00()} + {q.sum23()}"
              f"  boundX={q.boundX()}  Side={all(q.side().values())} Big={all(q.big().values())} t1={q.B['bT1hi'] >= 0}"
              f"  {'OK' if ok else 'FAIL'}")


def part_I(ks):
    print("== I. TRUE digits of root k ^ 2 and root k ^ 3 (root from F6A/f6a_lib.py, digits by binary slicing) ==")
    sys.path.insert(0, os.path.join(HERE, '..', 'F6A'))
    import f6a_lib as A
    for k in ks:
        q = X(k)
        P = A.Par(k)
        assert (P.p, P.m, P.s, P.a, P.c, P.v0, P.v2) == (q.p, q.m, q.s, q.a, q.c, q.v0, q.v2)
        n = P.root()
        d2 = A.digits(n * n, k)
        d3 = A.digits(n ** 3, k)
        s, m = q.s, q.m
        assert len(d2) + len(d3) == q.b
        posC = lambda a, i, r: (3 * s - (a * s + i)) * m - 1 - r
        posS = lambda a, i, r: (2 * s - (a * s + i)) * m - 1 - r
        mis = {}
        seen = set()
        tot = dup = 0
        src = dict(S0=(d2, 0, posS), S1=(d2, 1, posS), T0=(d3, 0, posC), T1=(d3, 1, posC), T2=(d3, 2, posC),
                   T00=(d3, 0, posC), T23=(d3, 2, posC))
        for name, f, idx in families(q):
            dd, a, pos = src[name]
            bad = cnt = 0
            for (i, r) in idx:
                v = dd[pos(a, i, r)]
                cnt += 1
                bad += (v != f(i, r))
                tot += 1
                if v in seen:
                    dup += 1
                else:
                    seen.add(v)
            mis[name] = (cnt, bad)
        ok = all(b == 0 for (_, b) in mis.values()) and dup == 0 and len(seen) == tot
        print(f"k={k} lengths {len(d2)}+{len(d3)}=b  (positions, mismatches) per family: {mis}  distinct true digits on "
              f"the seven families: {len(seen)} of {tot} positions (duplicates {dup})  4*|GsetX|-3b={4 * len(seen) - 3 * q.b}"
              f"  {'OK' if ok else 'FAIL'}")


def part_X(k, path):
    """parameter file for f6x_brute.c: the seven families as runs of consecutive digits"""
    q = X(k)
    p, s = q.p, q.s
    with open(path, "w") as f:
        f.write(f"{k} {p} {q.m} {s}\n")
        # T-type rows: name r Y0 lam l lo hi   (digit_i = cdig((Y0 + lam*i) mod p, l), lo <= i < hi)
        rows = []
        for r in q.rows12:
            rows.append(("T0", r, q.yT0(0, r) % p, -2, q.lT0(r), 0, s))
        for r in q.rows1:
            lo, hi = q.t1_range(r)
            rows.append(("T1", r, q.yT1(0, r) % p, 1, q.lT1(r), lo, hi))
        for r in q.rows12:
            rows.append(("T2", r, q.yT2(0, r) % p, 1, q.lT2(r), 0, s))
        for r in q.rows00:
            rows.append(("T00", r, q.yT0(0, r) % p, -2, q.lT0(r), q.lo00(r), max(q.lo00(r), q.hi00(r))))
        for r in q.rows23:
            rows.append(("T23", r, q.yT2(0, r) % p, 1, q.lT2(r), q.lo23(r), max(q.lo23(r), q.hi23(r))))
        f.write(f"{len(rows)}\n")
        for (nm, r, y0, lam, l, lo, hi) in rows:
            f.write(f"{nm} {r} {y0} {lam} {l} {lo} {hi}\n")
        # S-type: per block i the rows of rowsS: S0: sdig((2h + i st + r) mod p, 1); S1: sdig((y10 - i st - r) mod p, p-1)
        f.write(f"{(2 * q.h) % p} {q.st % p} {q.y10 % p} {len(q.rowsS)}\n")
        f.write(" ".join(str(r) for r in q.rowsS) + "\n")
        R = K.routes(q)
        f.write(f"{R['Gset']} {q.sum00()} {q.sum23()} {q.boundX()}\n")
    print("wrote", path)


if __name__ == "__main__":
    part = sys.argv[1] if len(sys.argv) > 1 else "E"
    if part == "E":
        part_E()
    elif part == "F":
        part_F()
    elif part == "G":
        part_G()
    elif part == "H":
        part_H([int(x) for x in sys.argv[2:]] or [18, 19, 22])
    elif part == "I":
        part_I([int(x) for x in sys.argv[2:]] or [18, 19])
    elif part == "X":
        part_X(int(sys.argv[2]), sys.argv[3])
