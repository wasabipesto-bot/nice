"""Referee check of Lemma P1 and Proposition P2 of TL-2Q-BP §9 (written from the statements only; p1.py not read).
N = CRT(mu mod 2^j, rho mod q^j), rho a unit, X = N^e mod b^j, digits d_i, pi_i = d_i mod 2, k_i = (d_i - pi_i)/2.
(a) pi_i is a function of (mu, d_0..d_{i-1}) and equals bit i of (t - X_<i), t = mu^e mod 2^j;
(b) given (mu, d_0..d_{i-1}), 1 <= i <= j-1, d_i takes each of the q letters of parity pi_i equally often;
(c) given (mu, d_0..d_{i-2}), 2 <= i <= j-1, P(pi_i = 0) in {(q+1)/(2q), (q-1)/(2q)};
P2.1 / P2.2: exact tails of S = sum (-1)^pi_i (with / without distinctness of the j letters) against the bounds.
Usage: python3 p1ref.py q j [p2]"""
import sys, math
from collections import defaultdict
from fractions import Fraction as Fr
q, j = int(sys.argv[1]), int(sys.argv[2]); do_p2 = len(sys.argv) > 3
b = 2 * q; M2, Mq = 2 ** j, q ** j
inv = pow(M2, -1, Mq)
bad = defaultdict(int); checks = defaultdict(int)
p2worst = 0.0
for e in (2, 3):
    for mu in range(M2):
        t = pow(mu, e, M2)
        A = {}; B = defaultdict(lambda: defaultdict(int)); C = defaultdict(lambda: [0, 0])
        Sdist = defaultdict(int); Sall = defaultdict(int); tot = 0
        for rho in range(Mq):
            if rho % q == 0: continue
            N = mu + M2 * (((rho - mu) * inv) % Mq)  # N = mu mod 2^j, rho mod q^j
            X = pow(N, e, b ** j)
            d = [(X // b ** i) % b for i in range(j)]
            for i in range(j):
                pi = d[i] % 2
                Xl = sum(d[k] * b ** k for k in range(i))
                checks['a'] += 1
                if (((t - Xl) % 2 ** (i + 1)) >> i) & 1 != pi or (t - Xl) % 2 ** i: bad['a-bit'] += 1
                key = (tuple(d[:i]))
                if key in A and A[key] != pi: bad['a-measurable'] += 1
                A[key] = pi
                if i >= 1: B[key][d[i]] += 1
                if i >= 2: C[tuple(d[:i - 1])][pi] += 1
            if do_p2:
                S = sum(1 if x % 2 == 0 else -1 for x in d); tot += 1
                Sall[S] += 1
                if len(set(d)) == j: Sdist[S] += 1
        for key, cnt in B.items():
            checks['b'] += 1
            par = A[key + ()] if False else None
            vals = list(cnt.keys())
            pars = {v % 2 for v in vals}
            if len(pars) != 1 or len(vals) != q or len(set(cnt.values())) != 1: bad['b-uniform'] += 1
        for key, (n0, n1) in C.items():
            checks['c'] += 1
            if Fr(n0, n0 + n1) not in (Fr(q + 1, 2 * q), Fr(q - 1, 2 * q)): bad['c-values'] += 1
        if do_p2:
            for lam in (0.2, 0.5, 0.9, 1.5, 2.5):
                m = math.cosh(lam) + math.sinh(lam) / q
                kq = 2 / ((1 + math.exp(2 * lam)) * (1 + 1 / q))
                for s in range(3, j + 1):
                    for sign in (1, -1):
                        pa = sum(v for S, v in Sall.items() if sign * S >= s) / tot
                        pd = sum(v for S, v in Sdist.items() if sign * S >= s) / tot
                        b1 = m ** (j - 2) * math.exp(-lam * (s - 2))
                        b2 = b1 * math.exp(-kq * ((j * j + s * s) / 4 - 1.5 * j) / q)
                        checks['p2'] += 2
                        if pa > b1 * (1 + 1e-12): bad['P2.1'] += 1
                        if pd > b2 * (1 + 1e-12): bad['P2.2'] += 1
                        if b1 > 0: p2worst = max(p2worst, pa / b1)
                        if b2 > 0: p2worst = max(p2worst, pd / b2)
print(f"q={q} j={j}: checks {dict(checks)}; failures {dict(bad) if bad else 0}"
      + (f"; largest tail/bound {p2worst:.4f}" if do_p2 else ""), flush=True)
