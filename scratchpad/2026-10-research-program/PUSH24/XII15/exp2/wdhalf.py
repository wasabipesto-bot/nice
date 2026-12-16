#!/usr/bin/env python3
"""XII-15 exp2: the reflection wall at HALF-INTEGRAL centres (a refinement not stated in section 13.4).
For q X = m zeta + tau, D | m, N = m/D, s = 2c odd, q D odd, and N | tau (s - 1)/2 + zeta:
   claim  D((s - qD)/2) = D((s + qD)/2)   or   D((s - 3qD)/2) = D((s + 3qD)/2).
(Derivation: for Delta = qD j, j odd, F(k + Delta) - F(k) == D j [tau (s - 1)/2 + zeta] + D j tau/m (mod m), s = 2k + Delta.)
Also re-tests the integer-centre form (s even, N | tau (s - 1) + 2 zeta, pairs Delta = 2qD, 4qD) for comparison.
usage: wdhalf.py FILE QMAX NC   (FILE lines "b x ...")"""
import sys, math, random
from collections import defaultdict
random.seed(77)
exec(open(__file__.replace('wdhalf.py', 'wdtest.py')).read().split("if __name__")[0])

def run(path, QMAX, NC):
    st = defaultdict(lambda: [0, 0]); ex = defaultdict(list)
    for ln in open(path):
        w = ln.split()
        if len(w) < 2: continue
        b, x = int(w[0]), int(w[1]); m = b - 1; L = -(-b // 5); X = x ** 3
        for q in range(1, QMAX + 1):
            t = q * X % m
            if 2 * t > m: t -= m
            if t == 0: continue
            z = (q * X - t) // m
            for D in divisors(m):
                if D == m: continue
                N = m // D; s0 = q * D
                rr = 6 * abs(t) * q * D * D / m
                rb = 'r<=1' if rr <= 1 else ('r<=2' if rr <= 2 else 'r>2')
                qb = 'qD>=4' if s0 >= 4 else f'qD={s0}'
                for kind in ('half', 'int'):
                    if kind == 'half':
                        if s0 % 2 == 0: continue
                        # tau*(s-1)/2 + zeta == 0 mod N, s odd: write s = 2r + 1: tau*r + zeta == 0 mod N
                        h = math.gcd(t, N)
                        if (-z) % h: continue
                        stp = N // h
                        r0 = ((-z) // h * pow((t // h) % stp, -1, stp)) % stp if stp > 1 else 0
                        sv = lambda i: 2 * (r0 + i * stp) + 1
                        span = 3 * s0
                    else:
                        h = math.gcd(2 * t, N)
                        if (t - 2 * z) % h: continue
                        stp = N // h
                        c0 = ((t - 2 * z) // h * pow((2 * t // h) % stp, -1, stp)) % stp if stp > 1 else 0
                        sv = lambda i: 2 * (c0 + i * stp)
                        span = 4 * s0
                    # s range: all four positions within [-L, L]: |s| <= 2L - span
                    smax = 2 * L - span
                    if smax < 0: continue
                    # indices i with -smax <= sv(i) <= smax
                    step_s = 2 * stp
                    i_lo = -((sv(0) + smax) // step_s); i_hi = (smax - sv(0)) // step_s
                    idx = list(range(i_lo, i_hi + 1))
                    if len(idx) > NC: idx = random.sample(idx, NC)
                    for i in idx:
                        s = sv(i)
                        if abs(s) > smax: continue
                        if kind == 'half':
                            ok = Dk(b, X, (s - s0) // 2) == Dk(b, X, (s + s0) // 2) or Dk(b, X, (s - 3 * s0) // 2) == Dk(b, X, (s + 3 * s0) // 2)
                        else:
                            c = s // 2
                            ok = Dk(b, X, c - s0) == Dk(b, X, c + s0) or Dk(b, X, c - 2 * s0) == Dk(b, X, c + 2 * s0)
                        k = (kind, qb, rb); st[k][0] += 1
                        if not ok:
                            st[k][1] += 1
                            if len(ex[k]) < 3: ex[k].append((b, x, q, t, D, s))
    for k in sorted(st): print(k, st[k], "rate %.4f" % (st[k][1] / st[k][0]), ex.get(k, [])[:2])

run(sys.argv[1], int(sys.argv[2]), int(sys.argv[3]))
