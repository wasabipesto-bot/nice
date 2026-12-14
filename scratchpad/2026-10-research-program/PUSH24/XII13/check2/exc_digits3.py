#!/usr/bin/env python3
"""XII-13, Computation X: from the lines "X q0 tau r nu P" (stdin) build the list of exceptional digits.

For a prime P = M and the class (q0; +-tau): the residue x0 = +-tau r (q0 nu)^(-1) mod M is the only residue with
q0 x^3 = +-tau and r x^2 = nu (mod M); its lift 0 < x < 3M with 3 !| x and q0 (x^3 mod 3M) = +-tau (mod 3M), in
lowest terms, is an exceptional digit.  Output: lines "b n x1 ... xn" (stdout, sorted by M) for probe3.c, and a
summary on stderr.  Every digit is re-checked: member of its class by the definition, r x^2 = nu (mod M), M prime and
M | q0^2 nu^3 - r^3 tau^2.  Lines "Z q0 tau r nu" (the integer is 0) are counted and must have q0 = 1, tau = c^3,
nu = r c^2 with c in {1, 2}: these are the digits c, m - c of Lemma E."""
import sys, os
from math import gcd
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L

def main():
    by = {}
    nx = nz = 0
    perq = {}
    for line in sys.stdin:
        f = line.split()
        if not f: continue
        if f[0] == 'Z':
            q0, tau, r, nu = map(int, f[1:]); nz += 1
            c = {1: 1, 8: 2}.get(tau)
            assert q0 == 1 and c is not None and nu == r * c * c, line
            continue
        if f[0] != 'X': continue
        q0, tau, r, nu, M = map(int, f[1:])
        nx += 1
        assert L.isprime(M) and (q0 * q0 * nu ** 3 - r ** 3 * tau * tau) % M == 0
        m = 3 * M
        for sg in (1, -1):
            x0 = sg * tau * r * pow(q0 * nu, -1, M) % M
            assert (q0 * pow(x0, 3, M) - sg * tau) % M == 0 and (r * x0 * x0 - nu) % M == 0
            got = 0
            for i in range(3):
                x = x0 + i * M
                if x % 3 == 0 or x == 0: continue
                X = pow(x, 3, m)
                if (q0 * X - sg * tau) % m: continue
                a = (q0 * X - sg * tau) // m
                if gcd(a, q0) != 1: continue
                by.setdefault(M, set()).add(x); got += 1
            perq[q0] = perq.get(q0, 0) + got
    nd = 0; hs = 1469598103934665603
    for M in sorted(by):
        ds = sorted(by[M]); nd += len(ds)
        ln = '%d %d %s\n' % (3 * M + 1, len(ds), ' '.join(map(str, ds)))
        for ch in ln.encode():
            hs ^= ch; hs = hs * 1099511628211 % 2 ** 64
        sys.stdout.write(ln)
    sys.stderr.write('X lines %d, Z lines %d, primes %d, digits %d (per q0: %s), smallest M %d, largest M %d, FNV of the digit list %016x\n' % (
        nx, nz, len(by), nd, sorted(perq.items()), min(by) if by else 0, max(by) if by else 0, hs))

main()
