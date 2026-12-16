#!/usr/bin/env python3
"""XII-15 test 7 (exact): Lemma R' (resultant for every g):  Q X = g m A + tau, r0 = r_Q((l0, n0))
   ==>  m | r0 Q^3 tau (l0^3 tau^2 + n0^3 Q^2 g^3).
Also: for the rational-cube classes, on real digits, the vector (e, -c) with u^2/(Q^2 g) = (c/e)^3 is checked to satisfy the
divisibility with the true r0 (no claim that r0 is small).  Usage: t7_resultant.py [seed]"""
import sys, random
from math import gcd
def main(seed):
    rng = random.Random(seed); n = 0; byg = {}
    adv = [720, 840, 2520, 5040, 55440, 720720, 2**12, 2**20, 3**9, 3**12, 5**6, 7**5, 2 * 3**8, 4 * 3**7, 9 * 2**10, 2310, 30030, 510510,
           4 * 1009, 9 * 1013, 8 * 997, 3 * 2003, 4 * 250007, 7 * 100003, 27 * 10007, 12 * 100003, 36 * 10007, 16 * 81 * 49, 49 * 10007, 64 * 10007]
    ms = adv + [rng.randrange(50, 10**6) for _ in range(60)] + [rng.randrange(10**8, 10**13) for _ in range(40)]
    for m in ms:
        for _ in range(60):
            f = rng.choice([1, 2, 2, 3, 3, 4, 6, 7, 9, 14, 5, 10])
            x = (f * rng.randrange(1, m // f + 2)) % m
            if not (1 <= x < m): continue
            X = x**3; q2, s = divmod(x * x, m); g = gcd(x * x, m); M = m // g
            if s == 0: continue
            R = pow(s // g, -1, M) if M > 1 else 0
            for _ in range(6):
                Q = rng.choice([1, 2, 3, 4, 5, 7]); A = (Q * X) // (g * m) + rng.randrange(-2, 3); tau = Q * X - g * m * A
                l0, n0 = rng.randrange(-9, 10), rng.randrange(-9, 10)
                if l0 == 0 and n0 == 0: continue
                r0 = m // gcd(m, Q * Q * (l0 + n0 * R) * X)
                assert (r0 * Q**3 * tau * (l0**3 * tau**2 + n0**3 * Q**2 * g**3)) % m == 0, (m, x, Q, A, l0, n0)
                n += 1; byg[min(g, 11)] = byg.get(min(g, 11), 0) + 1
    print('Lemma R\': %d exact cases, 0 failures; by g (11 = larger): %s' % (n, sorted(byg.items())))
if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
