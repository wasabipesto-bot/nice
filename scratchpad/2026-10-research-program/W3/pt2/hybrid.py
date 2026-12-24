#!/usr/bin/env python3
"""hybrid.py tally_<b>_<J>.txt ... : the exact bounds B_k and B'_k of W3/P1T-SMALL-PRIMES.md (Proposition H) for b = 2q.

Input: the tallies of tally.c at depth J (T i n; U e n; P e pi n; E m e n).  Exact arithmetic only (integers and
Fractions); the decimals printed are for reading, every comparison is made on the exact numbers.

  D_n(f0, f1) (Lemma D): D_0 = 1,
      D_n = max( 2 f0 D_{n-1}(f0-2, f1) [f0 >= 2],  2 f1 D_{n-1}(f0, f1-2) [f1 >= 2],
                 2 min(f0,f1) D_{n-1}(f0-1, f1-1) [f0, f1 >= 1] )                      (0 if no case applies)
  W_n(f0, f1, pi) (Lemma W): W_0 = 1, and with fp = f_pi, fo = f_(1-pi), m = min(fp, fo),
      a_p = W_{n-1}(state with fp - 2; p) (0 if fp < 2),  b_p = W_{n-1}(f0 - 1, f1 - 1; p) (0 if m < 1):
      W_n = m * max(a_0 + b_1, a_1 + b_0) + (fp - m) * max(a_0, a_1).
  S(m, n) = sum over e of E[m][e] * D_n(q - e, q - (2J - e));   Pi(i0, i1) = prod_{i0 <= j < i1} (b - 2j).
  Parts of B_k (J < k <= q):
      unit:                    U_J * Pi(J, k)                                              (P1T Lemma 2)
      class m, 1 <= m < J:     S(m, min(k, i*) - J) * Pi(i*, k),   i* = max(J, 2m + 3)     (Lemma D (a), Theorem C)
      class m', J <= m' < k:   2^-(m'-J+1) * S(J, min(k, i*) - J) * Pi(i*, k),   i* = 2m' + 3   (Lemma D (b), Theorem C)
      capped at k:             2^-(k-J) * S(J, k - J)                                      (Lemma D (b))
  B'_k (needs J >= 2): the unit part replaced by sum over (e, pi) of P[e][pi] * W_{k-J}(q - e, q - (2J - e), pi).
  B°_k (the bound that does not use the letter tallies): S(m, n) replaced by
      S°(m, n) = |X_{J,m}| * max over 2 <= e <= min(2J, q) of D_n(q - e, q - (2J - e))   (an even node has e >= 2);
      it needs only U_J and the J class sizes |X_{J,m}|.
Checked: T_k <= T_1 P_k exactly for k <= J (the tallies); B_k <= T_1 P_k, B'_k <= T_1 P_k, B°_k <= T_1 P_k for J < k <= q.
If the exact tree file ../pt/out_<b>.txt (lines "T i r0 m N sumch" of W3/pt/ptree.c, m = -1 for unit residues) is
present (or a deeper tree tree_<b>.txt of the same format next to the tallies), every part is also compared with the
true number of nodes of its class at every depth in that file, and one level further with the children counted
there (the part must be at least the true number).
Output: a per-k table hybrid_<b>_<J>.txt; one summary line per file on the standard output.
"""
import os
import sys
from fractions import Fraction as Fr
from functools import lru_cache

sys.setrecursionlimit(100000)


@lru_cache(maxsize=None)
def D(n, f0, f1):
    if n == 0:
        return 1
    best = 0
    if f0 >= 2:
        best = max(best, 2 * f0 * D(n - 1, f0 - 2, f1))
    if f1 >= 2:
        best = max(best, 2 * f1 * D(n - 1, f0, f1 - 2))
    if f0 >= 1 and f1 >= 1:
        best = max(best, 2 * min(f0, f1) * D(n - 1, f0 - 1, f1 - 1))
    return best


@lru_cache(maxsize=None)
def W(n, f0, f1, pi):
    if n == 0:
        return 1
    fp, fo = (f1, f0) if pi else (f0, f1)
    m = min(fp, fo)
    a = [0, 0]
    b_ = [0, 0]
    if fp >= 2:
        g0, g1 = (f0, f1 - 2) if pi else (f0 - 2, f1)
        a = [W(n - 1, g0, g1, 0), W(n - 1, g0, g1, 1)]
    if m >= 1:
        b_ = [W(n - 1, f0 - 1, f1 - 1, 0), W(n - 1, f0 - 1, f1 - 1, 1)]
    return m * max(a[0] + b_[1], a[1] + b_[0]) + (fp - m) * max(a[0], a[1])


@lru_cache(maxsize=None)
def W4(n, f0, f1, pi, q):
    """Lemma W4: as W, with the residues of parity pi split by their class mod 4 (g and fp - g free ones, both at
    least fp - (q+1)/2): a residue of the first class gives its type-A child the next parity 0 and its type-B child
    the next parity 1, a residue of the second class the reverse; at most m children of type B in all."""
    if n == 0:
        return 1
    fp, fo = (f1, f0) if pi else (f0, f1)
    m = min(fp, fo)
    a = [0, 0]
    b_ = [0, 0]
    if fp >= 2:
        g0, g1 = (f0, f1 - 2) if pi else (f0 - 2, f1)
        a = [W4(n - 1, g0, g1, 0, q), W4(n - 1, g0, g1, 1, q)]
    if m >= 1:
        b_ = [W4(n - 1, f0 - 1, f1 - 1, 0, q), W4(n - 1, f0 - 1, f1 - 1, 1, q)]
    lo = max(0, fp - (q + 1) // 2)
    best = 0
    for g in range(lo, fp - lo + 1):
        h = fp - g
        # first class: A -> parity 0 (a[0]), B -> parity 1 (b_[1]); second class: A -> a[1], B -> b_[0]
        if b_[1] >= b_[0]:
            x = min(g, m)
            y = min(h, m - x)
        else:
            y = min(h, m)
            x = min(g, m - y)
        best = max(best, g * a[0] + h * a[1] + x * b_[1] + y * b_[0])
    return best


def run(path):
    T, U, E, P = {}, {}, {}, {}
    for line in open(path):
        w = line.split()
        if w[0] == 'T':
            T[int(w[1])] = int(w[2])
        elif w[0] == 'U':
            U[int(w[1])] = int(w[2])
        elif w[0] == 'P':
            P[(int(w[1]), int(w[2]))] = int(w[3])
        elif w[0] == 'E':
            E[(int(w[1]), int(w[2]))] = int(w[3])
    name = os.path.basename(path)
    b = int(name.split('_')[1])
    J = int(name.split('_')[2].split('.')[0])
    q = b // 2
    assert T[1] == b - 4, "T_1"
    assert sum(U.values()) + sum(E.values()) == T[J], "tallies do not add up"
    useW = J >= 2 and bool(P)
    if useW:
        assert all(sum(P.get((e, pi), 0) for pi in (0, 1)) == U[e] for e in U), "P lines do not add up"

    def Pi(i0, i1):
        r = 1
        for j in range(i0, i1):
            r *= b - 2 * j
        return r

    def S(m, n):
        return sum(cnt * D(n, q - e, q - (2 * J - e)) for (mm, e), cnt in E.items() if mm == m)

    Xsize = {}
    for (mm, e), cnt in E.items():
        Xsize[mm] = Xsize.get(mm, 0) + cnt
        assert 2 <= e <= min(2 * J, q) and 2 * J - e <= q

    def Dmax(n):
        return max(D(n, q - e, q - (2 * J - e)) for e in range(2, min(2 * J, q) + 1) if 2 * J - e <= q)

    def B0(k):
        """B°_k: as B_k with S(m, n) replaced by |X_{J,m}| * Dmax(n)"""
        tot = Fr(sum(U.values()) * Pi(J, k))
        for m in range(1, J):
            istar = max(J, 2 * m + 3)
            tot += Xsize.get(m, 0) * Dmax(min(k, istar) - J) * Pi(istar, k)
        for mp in range(J, k):
            istar = 2 * mp + 3
            tot += Fr(Xsize.get(J, 0) * Dmax(min(k, istar) - J) * Pi(istar, k), 2 ** (mp - J + 1))
        tot += Fr(Xsize.get(J, 0) * Dmax(k - J), 2 ** (k - J))
        return tot

    def parts(k):
        """the parts of B_k as exact numbers, keyed by class: -1 unit, m (1 <= m < k), k capped; and the W unit part"""
        pr = {-1: Fr(sum(U.values()) * Pi(J, k))}
        for m in range(1, J):
            istar = max(J, 2 * m + 3)
            pr[m] = Fr(S(m, min(k, istar) - J) * Pi(istar, k))
        for mp in range(J, k):
            istar = 2 * mp + 3
            pr[mp] = Fr(S(J, min(k, istar) - J) * Pi(istar, k), 2 ** (mp - J + 1))
        pr[k] = Fr(S(J, k - J), 2 ** (k - J))
        uw = Fr(sum(cnt * W(k - J, q - e, q - (2 * J - e), pi) for (e, pi), cnt in P.items())) if useW else None
        uw4 = Fr(sum(cnt * W4(k - J, q - e, q - (2 * J - e), pi, q) for (e, pi), cnt in P.items())) if useW else None
        return pr, uw, uw4

    # the exact tree, if present: true[(i, m)] = number of nodes of depth i in class m (m = -1 unit, m = i capped)
    #   a deeper tree tree_<b>.txt next to the tallies is preferred; chs[(i, m)] = the number of children of that class
    true, chs = {}, {}
    here = os.path.dirname(os.path.abspath(path))
    tree = os.path.join(here, f'tree_{b}.txt')
    if not os.path.exists(tree):
        tree = os.path.join(here, '..', 'pt', f'out_{b}.txt')
    if os.path.exists(tree):
        for line in open(tree):
            w = line.split()
            if w[0] == 'T':
                key = (int(w[1]), int(w[3]))
                true[key] = true.get(key, 0) + int(w[4])
                chs[key] = chs.get(key, 0) + int(w[5])
    Ktree = max((i for (i, m) in true), default=0)
    ncmp = nviol = 0
    tight = Fr(0)

    out = open(path.replace('tally_', 'hybrid_'), 'w')
    out.write(f"# b={b} q={q} J={J}; columns: k, B_k/(T_1 P_k) as a decimal, unit part, class parts, B_k <= T_1 P_k (decided exactly); "
              f"after the first bar the same with the unit part bounded by W (theta = that part / the Lemma 2 part), "
              f"after the second with W4 (theta4), after the third the bound B°_k without the letter tallies\n")
    ok = True
    for k in range(1, J + 1):
        good = T[k] <= T[1] * Pi(1, k)
        ok = ok and good
        out.write(f"{k} exact T_k={T[k]} ratio={float(Fr(T[k], T[1] * Pi(1, k))):.6f} {'ok' if good else 'FAIL'}\n")
    worst = (None, Fr(0))
    worstW = (None, Fr(0))
    worst0 = (None, Fr(0))
    worst4 = (None, Fr(0))
    fails, failsW, fails0, fails4 = [], [], [], []
    for k in range(J + 1, q + 1):
        pr, uw, uw4 = parts(k)
        bound = T[1] * Pi(1, k)
        unit = pr[-1]
        low = sum(pr[m] for m in range(1, J))
        cap = sum(pr[m] for m in range(J, k + 1))
        B = unit + low + cap
        if B > bound:
            fails.append(k)
        if B / bound > worst[1]:
            worst = (k, B / bound)
        line = (f"{k} ratio={float(B / bound):.6f} unit={float(unit / bound):.6f} classes<J={float(low / bound):.6f} "
                f"capped={float(cap / bound):.6f} {'ok' if B <= bound else 'FAIL'}")
        if useW:
            assert uw <= unit
            BW = uw + low + cap
            if BW > bound:
                failsW.append(k)
            if BW / bound > worstW[1]:
                worstW = (k, BW / bound)
            line += (f" | with W: ratio={float(BW / bound):.6f} unit={float(uw / bound):.6f} "
                     f"theta={float(uw / unit):.6f} {'ok' if BW <= bound else 'FAIL'}")
            assert uw4 <= uw
            B4 = uw4 + low + cap
            if B4 > bound:
                fails4.append(k)
            if B4 / bound > worst4[1]:
                worst4 = (k, B4 / bound)
            line += (f" | with W4: ratio={float(B4 / bound):.6f} unit={float(uw4 / bound):.6f} "
                     f"theta4={float(uw4 / unit):.6f} {'ok' if B4 <= bound else 'FAIL'}")
        b0 = B0(k)
        assert b0 >= B
        if b0 > bound:
            fails0.append(k)
        if b0 / bound > worst0[1]:
            worst0 = (k, b0 / bound)
        line += f" | without letter tallies: ratio={float(b0 / bound):.6f} {'ok' if b0 <= bound else 'FAIL'}"
        out.write(line + "\n")
        # comparison with the exact tree
        if any(i == k for (i, m) in true):
            for m, val in pr.items():
                t = true.get((k, m), 0)
                ncmp += 1
                if t > val:
                    nviol += 1
                if val > 0:
                    tight = max(tight, Fr(t) / val)
            if useW:
                ncmp += 2
                if true.get((k, -1), 0) > uw:
                    nviol += 1
                if true.get((k, -1), 0) > uw4:
                    nviol += 1
        elif Ktree and k == Ktree + 1:
            # one level below the tree: the children of the classes of depth Ktree (the capped class of depth
            # Ktree feeds the two classes Ktree and Ktree + 1 of depth k, which are compared together)
            for m in [-1] + list(range(1, Ktree)):
                ncmp += 1
                t = chs.get((Ktree, m), 0)
                if t > pr[m]:
                    nviol += 1
                if pr[m] > 0:
                    tight = max(tight, Fr(t) / pr[m])
            ncmp += 1
            if chs.get((Ktree, Ktree), 0) > pr[Ktree] + pr[Ktree + 1]:
                nviol += 1
            if useW:
                ncmp += 2
                if chs.get((Ktree, -1), 0) > uw:
                    nviol += 1
                if chs.get((Ktree, -1), 0) > uw4:
                    nviol += 1
    out.close()
    ok = ok and not fails
    msg = (f"b={b} q={q} J={J}: T_J/(T_1 P_J)={float(Fr(T[J], T[1] * Pi(1, J))):.5f}; "
           f"max over {J + 1}<=k<={q} of B_k/(T_1 P_k) = {float(worst[1]):.6f} at k={worst[0]}; "
           f"{'ALL k PASS (exact)' if ok else 'FAILS at k=' + str(fails)}")
    if useW:
        msg += (f"; with W: max {float(worstW[1]):.6f} at k={worstW[0]}, "
                f"{'ALL k PASS' if not failsW else 'FAILS at k=' + str(failsW)}")
        msg += (f"; with W4: max {float(worst4[1]):.6f} at k={worst4[0]}, "
                f"{'ALL k PASS' if not fails4 else 'FAILS at k=' + str(fails4)}")
    msg += (f"; without letter tallies: max {float(worst0[1]):.6f} at k={worst0[0]}, "
            f"{'ALL k PASS' if not fails0 else 'FAILS at ' + str(len(fails0)) + ' values of k, first k=' + str(fails0[0])}")
    if true:
        msg += f"; exact tree: {ncmp} class parts compared, {nviol} below the true count, largest true/part {float(tight):.4f}"
    print(msg)


for p in sys.argv[1:]:
    run(p)
