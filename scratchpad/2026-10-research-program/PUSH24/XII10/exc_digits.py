#!/usr/bin/env python3
"""XII-10, Computation X: from the lines "X q0 tau r nu P" of exc.out build the list of exceptional digits.

For a prime P = M and the class (q0; +-tau): the residue x0 = +-tau r (q0 nu)^(-1) mod M is the only residue with
q0 x^3 = +-tau and r x^2 = nu (mod M); its lifts 0 < x < 9M with 3 !| x and q0 (x^3 mod 9M) = +-tau (mod 9M) in
lowest terms are the exceptional digits.  Output: lines "b n x1 ... xn" (stdout, sorted by M) for probe.c, and a
summary on stderr.  Every digit is re-checked: member of its class by the definition (lib9.classify form), and
r x^2 = nu (mod M)."""
import sys, os
from math import gcd
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib9 as L9

def main():
    by = {}
    nx = 0
    for line in open(sys.argv[1]):
        f = line.split()
        if f[0] != 'X': continue
        q0, tau, r, nu, M = map(int, f[1:])
        nx += 1
        assert L9.isprime(M) and (q0 * q0 * nu ** 3 - r ** 3 * tau * tau) % M == 0
        m = 9 * M
        for sg in (1, -1):
            x0 = sg * tau * r * pow(q0 * nu, -1, M) % M
            assert (q0 * pow(x0, 3, M) - sg * tau) % M == 0 and (r * x0 * x0 - nu) % M == 0
            for i in range(9):
                x = x0 + i * M
                if x % 3 == 0 or x == 0: continue
                X = pow(x, 3, m)
                if (q0 * X - sg * tau) % m: continue
                a = (q0 * X - sg * tau) // m
                assert gcd(a, q0) == 1
                by.setdefault(M, set()).add(x)
    nd = 0
    for M in sorted(by):
        ds = sorted(by[M]); nd += len(ds)
        sys.stdout.write('%d %d %s\n' % (9 * M + 1, len(ds), ' '.join(map(str, ds))))
    sys.stderr.write('X lines %d, primes %d, digits %d, largest M %d\n' % (nx, len(by), nd, max(by)))

main()
