#!/usr/bin/env python3
"""acc41.py -- the accounting (4.1) of W3/P1T-MIDDLE.md at the primes q < 47 with its unit term replaced by the
value function W of W3/P1T-SMALL-PRIMES.md (Lemma W), started from the exact tallies of the unit nodes of depth 2.

  (4.1):   T_k <= P_k [ (q-2) - n1/(q-1) ]  +  P_k [ (q-2) + Excess_k - SavingsEven_k ]      (unit part + even part)
  here:    T_k <= UW_k                      +  P_k [ (q-2) + Excess_k - SavingsEven_k ],
           UW_k = sum over (e, pi) of P[e][pi] * W_{k-2}(q - e, q - (4 - e), pi)   (lines "P e pi n" of tally_<b>_2.txt)
  margin_old(k) = SavingsEven_k + n1/(q-1) - Excess_k          (the margin of MID section 4.4)
  margin_new(k) = SavingsEven_k + (q-2) - UW_k/P_k - Excess_k
  margin_W4(k)  = the same with W4 (Lemma W4) in place of W
The even part is evaluated in floating point exactly as W3/pt/thm1.py does (its functions are copied below); UW_k/P_k
is an exact fraction converted at the end.  Output: per prime the least margins over 6 <= k <= q and the list of k
with margin_new < 0; a per-k table in acc41_out.txt.
"""
import sys
from fractions import Fraction as Fr
from functools import lru_cache
from math import lgamma, exp


class T1:
    """the functions phi_table, order, rho, orders_actual of W3/pt/thm1.py, copied unchanged"""

    @staticmethod
    def phi_table(n):
        ph = list(range(n + 1))
        for i in range(2, n + 1):
            if ph[i] == i:
                for j in range(i, n + 1, i):
                    ph[j] -= ph[j] // i
        return ph

    @staticmethod
    def order(x, q):
        x %= q
        k, y = 1, x
        while y != 1:
            y = y * x % q
            k += 1
        return k

    @staticmethod
    def rho(i, q):
        return exp(lgamma(q / 2 + 1) - lgamma(q / 2 + 0.5) - lgamma((q - i) / 2 + 1) + lgamma((q - i) / 2 + 0.5))

    @staticmethod
    def orders_actual(q, PH):
        n = {}
        for d in range(1, q):
            if (q - 1) % d == 0:
                n[d] = PH[d]
        lam = 3 * pow(2, -1, q) % q      # sigma = 1/2 is excluded
        n[T1.order(lam, q)] -= 1
        assert sum(n.values()) == q - 2
        return n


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
    """Lemma W4 (the same function as in hybrid.py)"""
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
        if b_[1] >= b_[0]:
            x = min(g, m)
            y = min(h, m - x)
        else:
            y = min(h, m)
            x = min(g, m - y)
        best = max(best, g * a[0] + h * a[1] + x * b_[1] + y * b_[0])
    return best


def run(q, PH, out):
    b = 2 * q
    P = {}
    for line in open(f"tally_{b}_2.txt"):
        w = line.split()
        if w[0] == 'P':
            P[(int(w[1]), int(w[2]))] = int(w[3])
    n1 = sum(1 for r in range(1, b, 2) if r % q not in (0, 1) and (r * r // b) % 2 == 1)
    n = T1.orders_actual(q, PH)
    ds = sorted(n)

    def cnt_le(x):
        return sum(n[d] for d in ds if d <= x)
    s = {d: 1.0 for d in ds if d >= 2}
    cls, Mdone = 0.0, 0
    Pk = 1
    for i in range(1, 6):
        Pk *= b - 2 * i            # P_6 = prod_{1<=i<6}
    res = []
    for k in range(6, q + 1):
        j = k - 1
        if k > 6:
            Pk *= b - 2 * j
        for d in s:
            if (2 * j) % d != 0 and (2 * j - 2) % d != 0:
                s[d] *= 1 - 1 / (b - 2 * j)
        M = (k - 3) // 2
        while Mdone < M:
            Mdone += 1
            cls += 2.0 ** (-Mdone) * (T1.rho(2 * Mdone + 3, q) - 1) * cnt_le(4 * Mdone + 3)
        exc = cls + 2.0 ** (-M) * (T1.rho(k, q) - 1) * cnt_le(2 * k - 3)
        sav_even = 0.5 * sum(n[d] * (1 - s[d]) for d in s)
        UW = sum(c * W(k - 2, q - e, q - (4 - e), pi) for (e, pi), c in P.items())
        usave = float((q - 2) - Fr(UW, Pk))
        UW4 = sum(c * W4(k - 2, q - e, q - (4 - e), pi, q) for (e, pi), c in P.items())
        usave4 = float((q - 2) - Fr(UW4, Pk))
        new4 = sav_even + usave4 - exc
        old = sav_even + n1 / (q - 1) - exc
        new = sav_even + usave - exc
        res.append((k, old, new, usave, exc, sav_even, new4))
        out.write(f"q={q} k={k} excess={exc:.4f} savings_even={sav_even:.4f} unit_old={n1 / (q - 1):.4f} unit_W={usave:.4f} "
                  f"margin_old={old:.4f} margin_new={new:.4f} unit_W4={usave4:.4f} margin_W4={new4:.4f}\n")
    wo = min(res, key=lambda r: r[1])
    wn = min(res, key=lambda r: r[2])
    bad = [r[0] for r in res if r[2] < 0]
    w4 = min(res, key=lambda r: r[6])
    bad4 = [r[0] for r in res if r[6] < 0]
    print(f"q={q}: least margin_old {wo[1]:.4f} (k={wo[0]}); least margin_new {wn[2]:.4f} (k={wn[0]}); "
          f"{'closes at every 6<=k<=q' if not bad else 'fails at k=' + str(bad)}; "
          f"with W4: least margin {w4[6]:.4f} (k={w4[0]}), {'closes' if not bad4 else 'fails at k=' + str(bad4)}")


PH = T1.phi_table(200)
with open('acc41_out.txt', 'w') as out:
    for q in (7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43):
        run(q, PH, out)
