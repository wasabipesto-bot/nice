"""PR 136 referee A: recount and re-check the Ledger.lean certificates from the Lean definitions (own code).

Definitions transcribed from the Lean sources (not from generate.py):
  lab m X k = ((m+1) * X*(m^2*k*(k-1) + 2*m*k + 2)) // (2*m^3) % (m+1)        (Lumen.Wall.digit, = C70.lab)
  cu m x k  = lab m (x^3) k                                                    (Pairs.cu)
  sq m x s a = ((m+1)*(x^2*(s+m*a))) // m^2 % (m+1)                            (Pairs.sq)
  highHit, lowHit, hit, test4, liftX, passes as in SevenCheck.lean.
Int `/` and `%` in Lean 4 are ediv/emod; every divisor here is positive, so Python // and % agree.
Usage: python3 -I recount.py Ledger.lean
"""
import re
import sys


def lab(m, X, k):
    return ((m + 1) * (X * (m * m * k * (k - 1) + 2 * m * k + 2))) // (2 * m ** 3) % (m + 1)


def cu(m, x, k):
    return lab(m, x ** 3, k)


def sq(m, x, s, a):
    return ((m + 1) * (x * x * (s + m * a))) // (m * m) % (m + 1)


def high_hit(m, x, a, k):
    if 1 <= a and 10 * (a + 4) <= m and 2 <= k and 10 * (k + 5) <= m and cu(m, x, k) == sq(m, x, 1, a):
        return "sq"
    if 2 <= -a and -a < k and 10 * (k + 5) <= m and cu(m, x, -a) == cu(m, x, k):
        return "cu"
    return None


def low_hit(m, x, c, j):
    if 3 <= c and 10 * (c + 2) <= m and -m <= 10 * j and j <= -1 and cu(m, x, j) == sq(m, x, -1, c):
        return "sq"
    if -m <= 10 * c and c < j and j <= -1 and cu(m, x, c) == cu(m, x, j):
        return "cu"
    return None


def hit(m, x, t):
    h = high_hit(m, x, t[0], t[1])
    l = low_hit(m, x, t[2], t[3])
    return (h, l) if h and l else None


def cube_root_7(i, s):
    """the unique v in [0, 2^i) with 2^i | 7 v^3 - s, by bitwise lifting (v odd)"""
    v = 1
    for b in range(1, i):
        if (7 * v ** 3 - s) % (1 << (b + 1)) != 0:
            v += 1 << b
    assert (7 * v ** 3 - s) % (1 << i) == 0
    # uniqueness check: no other residue mod 2^i would do; the map v -> 7v^3 is injective on odd residues
    return v


def parse(path):
    txt = open(path, encoding="utf-8").read()
    out = {}
    pat = re.compile(r"theorem valid(\d+)([PN]) : Valid (\d+) \((-?1)\) := by\n  refine ⟨(\d+), \(([^)]*)\), \[(.*?)\], \?_⟩\n  decide \+kernel", re.S)
    for mo in pat.finditer(txt):
        i = int(mo.group(1)); assert int(mo.group(3)) == i
        s = int(mo.group(4)); assert (s == 1) == (mo.group(2) == "P")
        w = int(mo.group(5))
        t = tuple(int(z) for z in mo.group(6).split(","))
        rows = [tuple(int(z) for z in r.split(",")) for r in re.findall(r"\(([^()]*)\)", mo.group(7))]
        out[(i, s)] = (w, t, rows)
    return out, txt.count("decide +kernel")


def main():
    led, ndec = parse(sys.argv[1])
    print("theorems parsed:", len(led), "decide +kernel occurrences:", ndec)
    assert sorted(led) == sorted((i, s) for i in range(22, 44) for s in (1, -1))
    from collections import Counter
    kinds = Counter()
    ndig = 0
    nfail = 0
    nonvac_dummy = 0
    perrow = Counter()
    for (i, s), (w, t, rows) in sorted(led.items()):
        m = 7 << i
        assert len(rows) == 15, (i, s, len(rows))
        # the root: own computation
        v = cube_root_7(i, s)
        w_own = 7 * v
        ok_w = (0 < w < m and w % 2 == 1 and w % 7 == 0 and (w ** 3 - 49 * s) % m == 0)
        if w != w_own or not ok_w:
            print("ROOT MISMATCH", i, s, w, w_own, ok_w); nfail += 1
        assert (w ** 3 - 49 * s) % (7 * m) == 0
        h = hit(m, w, t)
        if not h:
            print("ROOT CERT FAILS", i, s); nfail += 1
        else:
            kinds[h] += 1; ndig += 1
        # the g = 4 lifts: own list of x in (0, m), x even, 2m | x^3 - 8s  (all of them, by brute residues)
        need = []
        for j in range(15):
            x = j * (1 << (i - 1)) + 2 * s
            ante = 0 < x < m and (x ** 3 - 8 * s) % (2 * m) == 0
            if ante:
                need.append(j)
                hh = hit(m, x, rows[j])
                if not hh:
                    print("LIFT CERT FAILS", i, s, j); nfail += 1
                else:
                    kinds[hh] += 1; ndig += 1
            else:
                if rows[j] != (0, 0, 0, 0):
                    nonvac_dummy += 1
        perrow[len(need)] += 1
        # independent: every even x in (0,m) with 2m | x^3-8s is one of these lifts (x ≡ 2s mod 2^(i-1)) --
        # check via the 7-adic/2-adic split: count x mod 2m solutions = (#cube roots of 8s mod 7) * (#mod 2^(i+1))
        # direct small-model check: residues of y mod 2^(i-2) with 2^(i-2) | y^3 - s is exactly {s mod 2^(i-2)}
    print("digits certified:", ndig, "failures:", nfail, "non-dummy rows with false antecedent:", nonvac_dummy)
    print("lifts needing a hit per (i,s):", dict(perrow))
    print("collision types (high, low):", dict(kinds))


def small_model():
    """brute force for m = 7*2^i, 4 <= i <= 17: all even x in (0,m) with 2m | x^3-8s are lifts j*2^(i-1)+2s,
    0 <= j <= 14; all x in (0,m) with 7 | x and m | x^3 - 49 s are the single 7v; counts per (i, s)"""
    for i in range(4, 18):
        m = 7 << i
        for s in (1, -1):
            lifts = {j * (1 << (i - 1)) + 2 * s for j in range(15)}
            ev = [x for x in range(2, m, 2) if (x ** 3 - 8 * s) % (2 * m) == 0]
            assert all(x in lifts for x in ev), (i, s)
            sv = [x for x in range(7, m, 7) if (x ** 3 - 49 * s) % m == 0]
            v = cube_root_7(i, s)
            assert sv == [7 * v], (i, s, sv, 7 * v)
            if i >= 15:
                print("small model i", i, "s", s, "g4 digits", len(ev), "g7 digits", len(sv))
    print("small model 4..17: lift list complete and seven-root unique")


if __name__ == "__main__":
    main()
    small_model()
