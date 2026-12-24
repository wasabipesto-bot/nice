#!/usr/bin/env python3
"""thm1.py -- the arithmetic of Theorems 1 and 2 of W3/P1T-MIDDLE.md for b = 2q (floating point, margins printed).

Notation of the report: q prime, b = 2q, an even residue r0 = 2 sigma has the order d = ord_q(3 sigma).
  rho(i) = G(q)/G(q-i), G(f) = Gamma(f/2+1)/Gamma(f/2+1/2)                      (Lemma P)
  class m <= M = floor((k-3)/2) is "unrefined" for r0 iff d <= 4m+3 (d = 1 included); the residual part iff d <= 2k-3
  Excess_k  = sum_m 2^-m (rho(2m+3)-1) n(d <= 4m+3)  +  2^-M (rho(k)-1) n(d <= 2k-3)
  Savings_k = (1/2) sum_{r0, d >= 2} (1 - s_k(r0)),  s_k = prod_{5 <= j < k, d !| 2j, d !| 2j-2} (1 - 1/(b-2j))
  Theorem 1 at (q, k):  Savings_k >= Excess_k   (then T_k <= T_1 P_k);   k = 6..q.

modes
  actual q1 q2     every prime q in [q1,q2]: the true numbers n_d of even residues of each order d | q-1 (the residue
                   2 sigma = 1 is no node and is left out); prints min over k of Savings - Excess, pass/fail;
                   the savings include the unit term n1/(q-1) (Lemma U of the report); a second list without it
  worst q1 q2      the same with every order d <= q-1 present phi(d) times in the excess and the lower bound
                   good(j) >= q - 2 - min(4j-4, (q-1)/2+2) (levels j with (q-1) | 2j or 2j-2 dropped) in the savings,
                   with 1 - s_k >= (g/b)(1 - (k-6)/(2b));  for every integer q in [q1,q2] (no primality used)
  const            the constant C = sum_{m>=1} 2^-m (m+2) Phi(4m+3), Phi(n) = sum_{d<=n} phi(d)
  level q1 q2      Theorem 2: for every prime q in [q1,q2] the set of levels 5 <= i <= q-1 at which the sufficient
                   condition  (surplus of class 1 at good residues) >= 2i * (bound for the residual classes)  holds
"""
import sys
from math import lgamma, exp, log, sqrt


def phi_table(n):
    ph = list(range(n + 1))
    for i in range(2, n + 1):
        if ph[i] == i:
            for j in range(i, n + 1, i):
                ph[j] -= ph[j] // i
    return ph


def is_prime(n):
    if n < 2:
        return False
    i = 2
    while i * i <= n:
        if n % i == 0:
            return False
        i += 1
    return True


def order(x, q):
    x %= q
    k, y = 1, x
    while y != 1:
        y = y * x % q
        k += 1
    return k


def rho(i, q):
    return exp(lgamma(q / 2 + 1) - lgamma(q / 2 + 0.5) - lgamma((q - i) / 2 + 1) + lgamma((q - i) / 2 + 0.5))


def orders_actual(q, PH):
    """n[d] = number of even residues 2 sigma (sigma != 0, 2 sigma != 1) with ord_q(3 sigma) = d"""
    n = {}
    for d in range(1, q):
        if (q - 1) % d == 0:
            n[d] = PH[d]
    lam = 3 * pow(2, -1, q) % q      # sigma = 1/2 is excluded
    n[order(lam, q)] -= 1
    assert sum(n.values()) == q - 2
    return n


def thm1_actual(q, PH, with_unit=True):
    b = 2 * q
    # unit residues r0 (odd, r0 mod q not 0, 1) whose square has an odd digit 1: N_2(r0) <= b-4, saving 1/(q-1) each
    n1 = sum(1 for r in range(1, b, 2) if r % q not in (0, 1) and (r * r // b) % 2 == 1)
    unit = n1 / (q - 1) if with_unit else 0.0
    n = orders_actual(q, PH)
    ds = sorted(n)
    # cumulative count of residues with order <= x
    def cnt_le(x):
        return sum(n[d] for d in ds if d <= x)
    s = {d: 1.0 for d in ds if d >= 2}
    worst = (None, 1e99, 0, 0)
    cls = 0.0
    Mdone = 0
    for k in range(6, q + 1):
        j = k - 1                      # level j = k-1 enters the savings (levels 5..k-1)
        for d in s:
            if (2 * j) % d != 0 and (2 * j - 2) % d != 0:
                s[d] *= 1 - 1 / (b - 2 * j)
        M = (k - 3) // 2
        while Mdone < M:
            Mdone += 1
            cls += 2.0 ** (-Mdone) * (rho(2 * Mdone + 3, q) - 1) * cnt_le(4 * Mdone + 3)
        exc = cls + 2.0 ** (-M) * (rho(k, q) - 1) * cnt_le(2 * k - 3)
        sav = 0.5 * sum(n[d] * (1 - s[d]) for d in s) + unit
        if sav - exc < worst[1]:
            worst = (k, sav - exc, sav, exc)
    return worst


def thm1_worst(q, PH, CUM):
    b = 2 * q
    worst = (None, 1e99, 0, 0)
    cls = 0.0
    Mdone = 0
    gsum = 0.0
    for k in range(6, q + 1):
        j = k - 1
        if (2 * j) % (q - 1) != 0 and (2 * j - 2) % (q - 1) != 0:
            gsum += max(0, q - 2 - min(4 * j - 4, (q - 1) // 2 + 2))
        M = (k - 3) // 2
        while Mdone < M:
            Mdone += 1
            cls += 2.0 ** (-Mdone) * (rho(2 * Mdone + 3, q) - 1) * CUM[min(4 * Mdone + 3, q - 1)]
        exc = cls + 2.0 ** (-M) * (rho(k, q) - 1) * CUM[min(2 * k - 3, q - 1)]
        sav = 0.5 * (gsum / b) * (1 - (k - 6) / (2 * b))
        if sav - exc < worst[1]:
            worst = (k, sav - exc, sav, exc)
    return worst


def levels(q, PH):
    """Theorem 2: levels i where  sum_{d good at i} n_d LB_i >= 2 i 2^-Mi sum_d n_d rho_d(i) P_i  (logs)"""
    b = 2 * q
    n = orders_actual(q, PH)
    ok = []
    # log of LB_i / P_i :  LB_5 = (q-5)(b-18)(b-26)(b-34),  LB_{j+1} = (b-4j-2) LB_j ;  P_i = prod_{l<i} (b-2l)
    if b - 34 <= 0:
        return ok
    lr = log(q - 5) + log(b - 18) + log(b - 26) + log(b - 34) - sum(log(b - 2 * l) for l in range(1, 5))
    for i in range(5, q):
        if i > 5:
            j = i - 1
            if b - 4 * j - 2 <= 0:
                break
            lr += log(b - 4 * j - 2) - log(b - 2 * j)
        good = sum(n[d] for d in n if d >= 2 and (2 * i) % d != 0 and (2 * i - 2) % d != 0)
        if good == 0:
            continue
        Mi = (i - 3) // 2
        r = rho(i, q)
        resid = sum(n[d] * (r if (d == 1 or d <= 2 * i - 3) else 1.0) for d in n)
        if log(good) + lr >= log(2 * i) - Mi * log(2) + log(resid) + 1e-9:
            ok.append(i)
    return ok


def main():
    mode = sys.argv[1]
    if mode == 'const':
        PH = phi_table(400)
        CUM = [0] * 401
        for d in range(1, 401):
            CUM[d] = CUM[d - 1] + PH[d]
        tot = 0.0
        for m in range(1, 90):
            tot += 2.0 ** (-m) * (m + 2) * CUM[4 * m + 3]
            if m in (16, 40, 89):
                print(f"partial sum to m={m}: {tot:.6f}")
        return
    q1, q2 = int(sys.argv[2]), int(sys.argv[3])
    PH = phi_table(q2 + 5)
    CUM = [0] * (q2 + 6)
    for d in range(1, q2 + 6):
        CUM[d] = CUM[d - 1] + PH[d]
    if mode == 'actual':
        fails = []
        fails0 = []
        npr = 0
        for q in range(max(q1, 7), q2 + 1):
            if not is_prime(q):
                continue
            npr += 1
            k0, mg0, sav0, exc0 = thm1_actual(q, PH, with_unit=False)
            if mg0 <= 1e-9:
                fails0.append(q)
            k, mg, sav, exc = thm1_actual(q, PH)
            if mg <= 1e-9:
                fails.append(q)
            if q < 100 or mg <= 1e-9 or len(sys.argv) > 4:
                print(f"q={q}: worst k={k} savings={sav:.5f} excess={exc:.5f} margin={mg:.5f} {'PASS' if mg > 1e-9 else 'fail'}")
        print(f"primes checked in [{q1},{q2}]: {npr}; failing: {fails}")
        print(f"failing without the unit term (class-1 savings only): {fails0}")
    elif mode == 'worst':
        fails = []
        for q in range(q1, q2 + 1):
            k, mg, sav, exc = thm1_worst(q, PH, CUM)
            if mg <= 1e-9:
                fails.append(q)
        print(f"integers checked in [{q1},{q2}]: {q2 - q1 + 1}; failing: last={fails[-1] if fails else None} count={len(fails)}")
        for q in (q1, (q1 + q2) // 2, q2):
            k, mg, sav, exc = thm1_worst(q, PH, CUM)
            print(f"  q={q}: worst k={k} savings>={sav:.5f} excess<={exc:.5f} margin={mg:.5f}")
    elif mode == 'level':
        for q in range(q1, q2 + 1):
            if not is_prime(q):
                continue
            ok = levels(q, PH)
            if not ok:
                print(f"q={q}: no level")
                continue
            # longest run of consecutive levels
            runs = []
            a = ok[0]
            p = a
            for x in ok[1:]:
                if x != p + 1:
                    runs.append((a, p))
                    a = x
                p = x
            runs.append((a, p))
            best = max(runs, key=lambda t: t[1] - t[0])
            print(f"q={q}: levels holding {len(ok)}; first={ok[0]} last={ok[-1]} longest run {best[0]}..{best[1]} "
                  f"(= {best[0] / log(q, 2):.2f} log2 q .. {best[1] / q:.3f} q); runs={len(runs)}")


main()
