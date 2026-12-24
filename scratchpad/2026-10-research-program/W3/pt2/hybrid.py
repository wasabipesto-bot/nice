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
Checked: T_k <= T_1 P_k exactly for k <= J (the tallies); B_k <= T_1 P_k and B'_k <= T_1 P_k for J < k <= q.
If the exact tree file ../pt/out_<b>.txt (lines "T i r0 m N sumch" of W3/pt/ptree.c, m = -1 for unit residues) is
present, every part is also compared with the true number of nodes of its class at every depth in that file
(the part must be at least the true number).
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
        return pr, uw

    # the exact tree, if present: true[(i, m)] = number of nodes of depth i in class m (m = -1 unit, m = i capped)
    true = {}
    tree = os.path.join(os.path.dirname(os.path.abspath(path)), '..', 'pt', f'out_{b}.txt')
    if os.path.exists(tree):
        for line in open(tree):
            w = line.split()
            if w[0] == 'T':
                key = (int(w[1]), int(w[3]))
                true[key] = true.get(key, 0) + int(w[4])
    ncmp = nviol = 0
    tight = Fr(0)

    out = open(path.replace('tally_', 'hybrid_'), 'w')
    out.write(f"# b={b} q={q} J={J}; columns: k, B_k/(T_1 P_k) as a decimal, unit part, class parts, B_k <= T_1 P_k (decided exactly); "
              f"after the bar the same with the unit part bounded by W (theta = that part / the Lemma 2 part)\n")
    ok = True
    for k in range(1, J + 1):
        good = T[k] <= T[1] * Pi(1, k)
        ok = ok and good
        out.write(f"{k} exact T_k={T[k]} ratio={float(Fr(T[k], T[1] * Pi(1, k))):.6f} {'ok' if good else 'FAIL'}\n")
    worst = (None, Fr(0))
    worstW = (None, Fr(0))
    fails, failsW = [], []
    for k in range(J + 1, q + 1):
        pr, uw = parts(k)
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
                ncmp += 1
                if true.get((k, -1), 0) > uw:
                    nviol += 1
    out.close()
    ok = ok and not fails
    msg = (f"b={b} q={q} J={J}: T_J/(T_1 P_J)={float(Fr(T[J], T[1] * Pi(1, J))):.5f}; "
           f"max over {J + 1}<=k<={q} of B_k/(T_1 P_k) = {float(worst[1]):.6f} at k={worst[0]}; "
           f"{'ALL k PASS (exact)' if ok else 'FAILS at k=' + str(fails)}")
    if useW:
        msg += (f"; with W: max {float(worstW[1]):.6f} at k={worstW[0]}, "
                f"{'ALL k PASS' if not failsW else 'FAILS at k=' + str(failsW)}")
    if true:
        msg += f"; exact tree: {ncmp} class parts compared, {nviol} below the true count, largest true/part {float(tight):.4f}"
    print(msg)


for p in sys.argv[1:]:
    run(p)
