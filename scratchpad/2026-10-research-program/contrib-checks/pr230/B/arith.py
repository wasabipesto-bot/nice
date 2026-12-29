"""Referee B, PR 230: index set, centres, block, and the arithmetic chain (own code, exact)."""
from fractions import Fraction as F
from itertools import product
from math import prod

LIMIT = 2_000_000  # bound on any explicit enumeration
FULL = [0]


def ln_bounds(x, terms=60):
    """Rigorous rational bounds lo < ln(x) < hi for rational x > 0 via atanh series."""
    x = F(x)
    k = 0
    while x > 2:
        x /= 2
        k += 1
    z = (x - 1) / (x + 1)
    s = F(0)
    for j in range(terms):
        s += z ** (2 * j + 1) / (2 * j + 1)
    tail = abs(z) ** (2 * terms + 1) / (1 - z * z)
    lo, hi = 2 * s, 2 * (s + tail)
    if k:
        z2 = F(1, 3)
        s2 = sum(z2 ** (2 * j + 1) / (2 * j + 1) for j in range(terms))
        t2 = z2 ** (2 * terms + 1) / (1 - z2 * z2)
        lo += k * 2 * s2
        hi += k * 2 * (s2 + t2)
    return lo, hi


# ---------- 1. the index set Slot, built explicitly (40 replaced by e for enumeration) ----------
def slot_set(p, R, n, s, e, signs=(True, False), deadlines=None):
    b = p * R
    size = len(signs) * (R * (s + 1) + R ** n + R ** (n + 1) + b ** e)
    assert size <= LIMIT, "enumeration too large"
    dl = range(s + 1) if deadlines is None else deadlines
    out = set()
    for sg in signs:
        for c in range(R):
            for d in dl:
                out.add((sg, "bin", c, d))
        for cl in range(R ** n):
            out.add((sg, "ord", cl))
        for cl in range(R ** (n + 1)):
            out.add((sg, "nar", cl))
        for x in range(b ** e):
            out.add((sg, "extra", x))
    return out


def recorded_family(p, R, n, s, e):
    """C4.44 §3, §3.1: every bin c mod R at every deadline 0..s; every class mod R^n and mod R^(n+1)
    (each actually realised as a residue of words in [0, b^n)); b^e extra tests; both signs."""
    b = p * R
    fam = []
    for c in range(R):
        for d in range(0, s + 1):
            fam.append(("bin", c, d))
    assert b ** n <= LIMIT
    ords = sorted({w % R ** n for w in range(b ** n)})
    nars = sorted({w % R ** (n + 1) for w in range(b ** n)})
    fam += [("ord", x) for x in ords] + [("nar", x) for x in nars]
    fam += [("extra", x) for x in range(b ** e)]
    return [(sg,) + f for sg in (True, False) for f in fam]


def part1():
    print("== 1. Slot count ==")
    rows = 0
    for p, R, n, s, e in product((5, 7), (1, 2, 3, 4, 6), (0, 1, 2), (0, 1, 3), (0, 1, 2)):
        b = p * R
        if R * (s + 1) + R ** (n + 1) + b ** e > 200_000 or b ** n > 200_000:
            continue
        S = slot_set(p, R, n, s, e)
        lean = 2 * (R * (s + 1) + (R ** n + (R ** (n + 1) + b ** e)))
        fam = recorded_family(p, R, n, s, e)
        assert len(S) == lean, (p, R, n, s, e)
        assert len(fam) <= len(S)
        # narrow classes: is every residue mod R^(n+1) realised by a word of length n?  (needs R^(n+1) <= b^n)
        assert len(fam) == len(S) or R ** (n + 1) > b ** n
        # mutants
        one = slot_set(p, R, n, s, e, signs=(True,))
        late = slot_set(p, R, n, s, e, deadlines=range(1, s + 1))
        if len(fam) == len(S):  # every residue class realised: the recorded family fills the type exactly
            assert len(fam) > len(one), "one sign only must fail"
            assert len(fam) > len(late), "deadlines 1..s must fail"
            full = globals().setdefault("FULL", [0])
            full[0] += 1
        rows += 1
    print("cases:", rows, "explicit set = Lean count >= recorded family in all; equal (every class realised) in",
          FULL[0], "cases, and there the mutants one-sign and deadlines-1..s are too small")


# ---------- 2. the count against p^D, exact ----------
def part2():
    print("== 2. count <= p^((A+1)(n+46)) and the mutant without 46 ==")
    cases = fails46 = 0
    first46 = {}
    for p in (5, 7, 11, 13):
        for A in range(0, 10):
            Rs = {1, 2, p ** A, max(1, p ** A - 1)}
            for R in Rs:
                if R % p == 0 or R > p ** A:
                    continue
                b = p * R
                for n in (0, 1, 2, 5, 13, 39, 40, 41, 100, 601, 800, 1129):
                    for s in (0, 1, b // 10, b):
                        c = 2 * (R * (s + 1) + R ** n + R ** (n + 1) + b ** 40)
                        assert c <= 10 * b ** (n + 40) <= b ** (n + 46) <= p ** ((A + 1) * (n + 46))
                        cases += 1
                        if c > p ** ((A + 1) * n):
                            fails46 += 1
                            key = (A, R == p ** A)
                            first46[key] = max(first46.get(key, -1), n)
    print("cases:", cases, "all hold; mutant D=(A+1)n fails in", fails46, "cases;",
          "largest failing n per (A, R=p^A):", dict(sorted(first46.items())))
    # original row: R^2 <= p^15 => R <= p^8 (exact on a grid, including R = floor(p^7.5))
    from math import isqrt
    for p in (5, 7, 11, 13, 101):
        Rmax = isqrt(p ** 15)
        assert Rmax <= p ** 8 and Rmax * Rmax <= p ** 15 < (Rmax + 1) ** 2
    print("R^2 <= p^15 => R <= p^8 checked at the largest such R for p = 5, 7, 11, 13, 101")


# ---------- 3. centres ----------
def lam(b, j, mut=False):
    return 1 - F(j if mut else 2 * j, b)


def center(i, w_total, dues, weighted, b, mut_lam=False, mut_w=False):
    if weighted:
        return (1 if mut_w else w_total) * prod((lam(b, min(i, d), mut_lam) for d in dues), start=F(1))
    return lam(b, i, mut_lam) ** len(dues)


def part3():
    print("== 3. centres ==")
    cases = 0
    over = []
    for b in (10, 12, 30):
        for i in range(0, b + 1):
            for ar in range(0, 4):
                for dues in product((0, 1, i, b // 2, b), repeat=ar):
                    for w in (F(0), F(1, 3), F(1)):
                        for flag in (False, True):
                            u = center(i, w, dues, flag, b)
                            if 2 * i <= b:
                                assert abs(u) <= 1 and u >= 0
                                cases += 1
                            elif abs(u) > 1:
                                over.append((b, i, ar, dues, w, flag))
                            # record: O's delta uses lambda_i^a; C4.44's u_i = w prod lambda_min(i,j_q)
                            if flag:
                                assert u == w * prod((1 - F(2 * min(i, d), b) for d in dues), start=F(1))
                            else:
                                assert u == (1 - F(2 * i, b)) ** ar
    print("cases with 2i<=b:", cases, "all 0<=u<=1; cases with 2i>b and |u|>1:", len(over),
          "(|u|<=1 holds up to i<=b; 2i<=b also gives u>=0)")
    # empty tuple, deadline 0, zero mass
    b = 30
    assert center(5, F(1, 3), (), True, b) == F(1, 3) and center(5, F(1, 3), (), False, b) == 1
    assert center(5, F(1), (0,), True, b) == 1 and center(5, F(0), (3, 4), True, b) == 0
    # mutants differ from the record on a test with w<1 and a deadline below i
    assert center(5, F(1, 3), (2, 9), True, b, mut_w=True) != center(5, F(1, 3), (2, 9), True, b)
    assert center(5, F(1, 3), (2, 9), True, b, mut_lam=True) != center(5, F(1, 3), (2, 9), True, b)
    print("empty tuple (u = w resp. 1), deadline zero (lambda_0 = 1), zero mass (u = 0): as recorded; "
          "mutants 'no w' and 'lambda = 1 - j/b' differ")


# ---------- 4. block against C4.37 §2.1 / C4.44 §3.1 ----------
def part4():
    print("== 4. block ==")
    for A in range(0, 101):
        k0 = A + 1
        t0 = (A + 1) * k0 + A + 2
        n = (A + 1) * t0 + A + 10
        lean = (A + 1) * ((A + 1) * (A + 1) + A + 2) + A + 10
        assert n == lean
        assert n + 46 <= 64 * (A + 1) ** 3
        assert n == (A + 1) ** 3 + (A + 1) * (A + 2) + A + 10  # R4's closed form
    print("A=0..100: block = recursion = R4 closed form; n+46 <= 64(A+1)^3; block(9) =",
          (10) * (100 + 11) + 19, "block(7) =", 8 * (64 + 9) + 17)


# ---------- 5. the chain at the thresholds ----------
def part5():
    print("== 5. the chain ==")
    lo100, hi100 = ln_bounds(100)
    rows = [("original", 1, 9 * 846, 800)] + [("growing A=%d" % A, A + 1, (A + 1) * (blk + 46), blk)
                                              for A in range(0, 101)
                                              for blk in [(A + 1) * ((A + 1) ** 2 + A + 2) + A + 10]]
    for name, N, D, n in rows:
        T = 10000 * N * D  # the threshold on L = log p
        # Lean's route (room): i >= exp(2L/5) >= 1 + 2L/5
        ilo = 1 + F(2 * T, 5)
        assert 204000 * N <= T and 2000 * N * D <= ilo
        imin = 2000 * N * D  # what room passes on
        if name == "original":
            assert imin >= 160900 and imin // 100 > 801
        else:
            A = N - 1
            assert 2 * (n + 1) + 7 <= imin // (100 * (A + 1))
        # pays: (L*B)^(2000N) <= p^(3i), with L <= p^D, |t| <= i, B <= e^(102 i): needs 2000N*D <= i and
        # 2000N*102 <= log p, both linear: check at the threshold exactly
        assert 2000 * N * 102 <= T
        if name in ("original", "growing A=9", "growing A=7"):
            print(f"{name}: N={N} D={D} threshold {T:,}; i >= {imin:,} passed on; Lean route's constants:"
                  f" needs 10000 >= max(5000, 204000/D) = {max(F(5000), F(204000, D))}")
    # how coarse: the true per-test budget, for i >= exp(2L/5) and |t| <= exp(0.26L):
    # 2000N (D L + i ln100 + 2|t|) <= 3 i L.  Divide by i: 3L - 2000N ln100 >= 2000N (D L + 2|t|)/i,
    # the right side <= 2000N(D L + 2 e^(.26L)) e^(-.4L), < 1e-6 once L >= 200.  Threshold ~ 2000N ln100/3.
    for N in (1, 10):
        print(f"N={N}: true budget threshold on log p in ({F(2000 * N) * lo100 / 3:.3f},"
              f" {F(2000 * N) * hi100 / 3 + F(1, 10**5):.3f}) (+tiny), against Lean's 10000*N*D")
    # mutant: depth cutoff p^(1/5).  room still passes (1 + L/5 >= 2000ND at L = T), but |t| <= i fails:
    T = 10000 * 1 * 9 * 846
    assert 1 + F(T, 5) >= 2000 * 9 * 846  # room survives the mutant
    # control: p^0.26 <= p^0.2 is false for p > 1; the budget then needs 4000N e^(.26L) <= 3L e^(.2L) roughly:
    # log of left minus log of right at L = T:
    # at i = ceil(p^(1/5)) <= 2 p^(1/5), |t| = p^0.26: log(4000 N |t|) - log(3 i L) >= 0.06 L + ln 4000 - ln 6L
    val = F(6, 100) * T + ln_bounds(4000)[0] - ln_bounds(6 * T)[1]
    assert val > 0
    print("mutant depth p^(1/5): room still holds at the threshold; the budget fails (the e^(2|t|) factor alone"
          " exceeds p^(3i)): log ratio >", float(val))
    # mutant 'D without the 46' at the smallest growing row A=0 (n = 13): count 2p^40 > p^13
    assert 2 * 5 ** 40 > 5 ** 13
    print("mutant D=(A+1)n at A=0, n=block(0)=13, p=5, R=1: count >= 2*5^40 > 5^13: fails")


if __name__ == "__main__":
    part1()
    part2()
    part3()
    part4()
    part5()
    print("DONE")
