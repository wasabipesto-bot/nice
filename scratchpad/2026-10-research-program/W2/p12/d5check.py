"""Exact check of Theorem C (W2/P12-MOMENT.md): M(b, 5) by the exact rational simplex of MB/momlp.py (imported, unchanged)
on the constraints for S2, S3, S4, S2^2 (they span the label-symmetric polynomials of degree <= 4 modulo sum c = b),
right-hand sides verified against the model's exact profile law; compared with the closed form
  (2b^2 - b + 2)/(b^2 (b + 2))  (b even),   2(b - 1)/(b (b + 1))  (b odd),
which is also the value E_U P of the certificate P = (X - n)(X - n - 1)/(n(n + 1)), X = S2/2, n = floor(b/2) for b even,
(b - 1)/2 for b odd (checked exactly here too, with min P >= 0 over all profiles).
Usage: python3 -I d5check.py bmin bmax
"""
import sys, os
from fractions import Fraction as Fr
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from momlp import partitions, simplex_max, model_prob


def S(lam, r):
    t = 0
    for c in lam:
        v = 1
        for i in range(r):
            v *= c - i
        t += v
    return t


def closed(b):
    if b % 2 == 0:
        return Fr(2 * b * b - b + 2, b * b * (b + 2))
    return Fr(2 * (b - 1), b * (b + 1))


def main(b0, b1):
    for b in range(b0, b1 + 1):
        profs = list(partitions(b))
        pand = profs.index(tuple([1] * b))
        s2 = [S(l, 2) for l in profs]
        A = [[Fr(1)] * len(profs), [Fr(v) for v in s2], [Fr(S(l, 3)) for l in profs], [Fr(S(l, 4)) for l in profs],
             [Fr(v * v) for v in s2]]
        pi = [model_prob(l, b) for l in profs]
        r = [sum(p * a for p, a in zip(pi, row)) for row in A]
        assert r == [1, b - 1, Fr((b - 1) * (b - 2), b), Fr((b - 1) * (b - 2) * (b - 3), b * b),
                     Fr((b - 1) ** 2 * (b + 2), b)], r
        cobj = [Fr(0)] * len(profs); cobj[pand] = Fr(1)
        val, x, y = simplex_max(A, r, cobj)
        n = b // 2 if b % 2 == 0 else (b - 1) // 2
        P = [Fr((v // 2 - n) * (v // 2 - n - 1), n * (n + 1)) for v in s2]
        EP = sum(p * q for p, q in zip(pi, P))
        supp = [profs[j] for j in range(len(profs)) if x[j] != 0]
        print(f"b={b}: exact LP M(b,5) = {val} = {float(val):.6f}; closed form {closed(b)}; equal: {val == closed(b)}; "
              f"certificate min P = {min(P)}, P(pand) = {P[pand]}, E_U P = closed: {EP == closed(b)}; "
              f"LP support {['.'.join(map(str, s)) if len(s) < 12 else str(s[:6]) + '..' for s in supp]}", flush=True)


if __name__ == '__main__':
    main(int(sys.argv[1]), int(sys.argv[2]))
