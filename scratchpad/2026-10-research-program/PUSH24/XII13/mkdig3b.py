#!/usr/bin/env python3
"""XII-13, Theorem R(c): digit lists for the bridge 10,819,336 <= M < M3.

  python3 -I mkdig3b.py MLO MHI [check]

For every prime MLO <= M < MHI one line "b n x1 ... xn" (b = 3M + 1): all digits x, 3 !| x, with x^3 = +-tau (mod 3M)
for the tau in {1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17, 19, 20, 22} whose threshold (Theorems A1, B) is > M, except
1, 2, m - 1, m - 2 (Lemma E).  The digits with x^3 = tau are the cube roots r of tau modulo M (all of them: one if
M = 2 mod 3, three or none if M = 1 mod 3) lifted by x = r (mod M), x = tau (mod 3); those with x^3 = -tau are m - x.
Every digit is re-checked against x^3 = +-tau (mod 3M).  With "check": every 97th prime is recomputed by
lib13.class1_digits (another route: the generic class routine) and compared."""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L

THR = {1: 13462067, 2: 15909335, 4: 23376453, 5: 28974204, 7: 37509678, 8: 40438505, 10: 44184955,
       11: 40292185, 13: 27908346, 14: 23825265, 16: 18214206, 17: 16286252, 19: 13562574, 20: 12610727, 22: 11272682}

def primes_in(lo, hi):
    s = bytearray([1]) * (hi + 1); s[0:2] = b'\x00\x00'
    i = 2
    while i * i <= hi:
        if s[i]: s[i * i::i] = bytearray(len(range(i * i, hi + 1, i)))
        i += 1
    return [M for M in range(lo, hi) if s[M]]

def digits(M):
    m = 3 * M
    out = []
    Minv3 = M % 3                      # M^{-1} mod 3 = M mod 3 (M = 1 or 2 mod 3)
    for tau, thr in THR.items():
        if M >= thr: continue
        if M % 3 == 2:
            roots = (pow(tau, (2 * M - 1) // 3, M),)
        else:
            if pow(tau, (M - 1) // 3, M) != 1: continue
            roots = L.cube_roots(tau, M)
        for r in roots:
            x = r + (((tau - r) * Minv3) % 3) * M
            assert pow(x, 3, m) == tau and x % 3
            for y in (x, m - x):
                if y not in (1, 2, m - 1, m - 2): out.append(y)
    return sorted(out)

def main():
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    chk = len(sys.argv) > 3
    w = sys.stdout.write
    for i, M in enumerate(primes_in(lo, hi)):
        ds = digits(M)
        if chk and i % 97 == 0:
            ref = set()
            for tau, thr in THR.items():
                if M >= thr: continue
                ref.update(L.class1_digits(M, 1, tau)); ref.update(L.class1_digits(M, 1, -tau))
            ref -= {1, 2, 3 * M - 1, 3 * M - 2}
            assert sorted(ref) == ds, M
        w('%d %d %s\n' % (3 * M + 1, len(ds), ' '.join(map(str, ds))))

main()
