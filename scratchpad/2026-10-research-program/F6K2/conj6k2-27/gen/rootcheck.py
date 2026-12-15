"""conj6k2 (k = 27 leg): an independent construction of the root, compared with the root file written by
gen/rootgen.c (standard library only; run on eventeo, never on ivory). Not trusted and not needed by the proof (the
theorem is about the literal `C6K2.root27`, whatever its origin); it shows that the literal is the intended number.

  python3 -I gen/rootcheck.py <k> <root.bin>

k = 27: `F6A.root 27` of F6A/conj6a (the block-reset root n_27 of C6A/PROOF.md), evaluated from its Lean definition
  (F6A/Defs.lean) by the literal transcription `lean_params` of the F6A audit (F6A/conj6a/audit/eval_root.py,
  copied below without change of logic; natural subtraction truncated at 0, Int % = emod, Nat.findGreatest);
  the sum n = c* p² b^(L-3) + (b^E - 1)/p + Σ_{i ≤ s} (H_i + p T_i) b^(E - i m) is formed by a balanced tree.
k = 21: the PR 6 row of gen/mkk.py by the formula of `C6K2.rowRoot` (Core2.lean).
Prints: equal (full integer equality with the file), bit length, residues modulo 2^61-1, 10^9+7, 998244353,
2^31-1, and n < b^((b-2)/5+1). Exit 0 only if equal and below the root bound. """
import sys
from math import comb


def ns(a, b):  # natural subtraction
    return a - b if a > b else 0


def lean_params(k):  # F6A audit, eval_root.py, `lean_params` (all indices: s = 20234 for k = 27)
    pp = 2**k - 1
    LL = (2**k + 3) // 5
    mu = 5 if k % 2 == 1 else 15
    gam = 9 if k % 2 == 1 else 3
    jj = ns(4 * (k // 12), 0 if k % 4 == 3 else (1 if k % 4 == 1 else 2))
    mm = mu * 2**jj
    FF = ns(pp, gam * 2**ns(k, jj)) // 5
    ss = FF // mm if mm else 0
    EE = ss * mm
    VV = FF % mm if mm else FF
    JJ = 1 if (pp + 2 * mm) % 3 == 0 else 2
    DD = ns(JJ * pp, mm) // 3
    w = (ns(pp + ss + 6 * VV + (ns(6 * VV, 36) if 6 <= VV else 0), 30) + 11) // 12
    v0 = w + (3 - w % 3) % 3 if k % 2 == 0 else w
    v2 = ns(v0, VV)

    def third(p, y):
        if p == 0:
            return 0
        if p % 3 == 0:
            return (y % p) // 3
        return ((y % p) + (2 * (y % p)) % 3 * p) // 3
    hh = third(pp, v0)
    zz = third(pp, -(v2 + mm))
    kap0 = (3 * hh - v0) // pp
    kap2 = (v2 + mm + 3 * zz) // pp
    bet = comb(mm, 2)
    a0 = (4 * pp + 45) // 90
    aa = a0 + (kap0 - a0) % 3 if k % 2 == 0 else a0
    c0 = (7 * pp + 45) // 90
    cc = c0 + (1 - ss - kap2 - c0) % 3 if k % 2 == 0 else c0

    def TT(i):
        if i == 0:
            return third(pp, aa - kap0 - 3 * hh**2)
        if i < ss:
            return third(pp, -2 - mm * v0 - bet - JJ - 6 * hh * DD - 3 * (i - 1) * DD**2)
        return third(pp, 1 - ss - kap2 - mm * v2 - bet - cc + 3 * zz**2)

    def HH(i):
        return hh if i == 0 else (DD if i < ss else zz)
    tnum = 1 if k % 4 == 1 else (3 if k % 4 == 2 else 2)
    bound = 2**(k * tnum)
    lo, hi = 0, 2**k
    while lo < hi:  # Nat.findGreatest (c^5 <= bound) (2^k), monotone predicate
        mid = (lo + hi + 1) // 2
        if mid**5 <= bound:
            lo = mid
        else:
            hi = mid - 1
    cstar = lo
    terms = [(HH(i), TT(i), ns(EE, i * mm)) for i in range(ss + 1)]
    return dict(p=pp, L=LL, m=mm, s=ss, E=EE, cstar=cstar, terms=terms, k=k)


def tree_sum(k, items):
    """sum of v * 2^(k*e) over items (e, v), e increasing; balanced tree (each level touches the number once)"""
    def go(i, j):  # value relative to items[i]'s position
        if j - i == 1:
            return items[i][1]
        h = (i + j) // 2
        return go(i, h) + (go(h, j) << (k * (items[h][0] - items[i][0])))
    return go(0, len(items)) << (k * items[0][0])


def f6a_root(k):
    P = lean_params(k)
    p, L, E = P['p'], P['L'], P['E']
    items = sorted([(ns(L, 3), P['cstar'] * p * p)] + [(e, H + p * T) for H, T, e in P['terms']])
    n = tree_sum(k, items) + ((1 << (k * E)) - 1) // p
    return n, 'F6A.root %d (Defs.lean transcription): m=%d s=%d E=%d cstar=%d' % (k, P['m'], P['s'], E, P['cstar'])


def row_root(k, m, s, f, A, B, Dl, M, C):  # C6K2.rowRoot
    p = 2**k - 1
    L = (2**k + 3) // 5
    E = s * m
    items = sorted([(L - 3, f * p * p), (E, A), (0, C)] + [(E - i * m, (B + (i - 1) * Dl) % M) for i in range(1, s)])
    return tree_sum(k, items) + ((1 << (k * E)) - 1) // p, 'rowRoot %d (PR 6 row)' % k


ROW21 = (86, 4820, 18, 3467995752563, 884997022921, 486947976445, 4398042316801, 50955817537)


def main():
    k = int(sys.argv[1])
    if k == 27:
        n, how = f6a_root(27)
    elif k == 21:
        n, how = row_root(21, *ROW21)
    else:
        sys.exit('rootcheck: no independent construction for k = %d' % k)
    with open(sys.argv[2], 'rb') as f:
        x = int.from_bytes(f.read(), 'little')
    b = 2**k
    rb = k * ((b - 2) // 5 + 1)
    eq = n == x
    print('rootcheck k=%d %s' % (k, how))
    print('rootcheck k=%d equal_to_file=%s bits=%d file_bits=%d mod_2^61-1=%d mod_1e9+7=%d mod_998244353=%d '
          'mod_2^31-1=%d below_root_bound=%s' % (k, eq, n.bit_length(), x.bit_length(), n % (2**61 - 1),
                                                 n % (10**9 + 7), n % 998244353, n % (2**31 - 1), n.bit_length() <= rb))
    sys.exit(0 if eq and n.bit_length() <= rb else 1)


if __name__ == '__main__':
    main()
