"""Exact check of Theorem A (W2/P12-MOMENT.md): M(b, 4) by the exact rational simplex of MB/momlp.py (imported from a
copy, unchanged) on the constraints E S2 = b - 1, E S3 = (b-1)(b-2)/b, mass 1, against the closed form
  (b^2 - b + 2)/(2 b^2)  if b = 0, 2 mod 3 (b >= 6),   (b - 1)/(2 b)  if b = 1 mod 3 (b >= 4).
Also checks, on every profile, the two dual certificates P1 = sum c(c-2)(c-3)/(2b), P2 = (sum c(c-3)^2 - 4)/(4(b-1))
(P >= 0, P(pand) = 1, E_U P = closed form, exactly against the model's profile law), and the primal laws of the proof.
Usage: python3 -I d4check.py bmin bmax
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
    if b % 3 == 1:
        return Fr(b - 1, 2 * b)
    return Fr(b * b - b + 2, 2 * b * b)


def main(b0, b1):
    for b in range(b0, b1 + 1):
        profs = list(partitions(b))
        pand = profs.index(tuple([1] * b))
        A = [[Fr(1)] * len(profs), [Fr(S(l, 2)) for l in profs], [Fr(S(l, 3)) for l in profs]]
        r = [Fr(1), Fr(b - 1), Fr((b - 1) * (b - 2), b)]
        cobj = [Fr(0)] * len(profs); cobj[pand] = Fr(1)
        val, x, y = simplex_max(A, r, cobj)
        pi = [model_prob(l, b) for l in profs]
        assert sum(p * a for p, a in zip(pi, A[1])) == r[1] and sum(p * a for p, a in zip(pi, A[2])) == r[2]
        msg = f"b={b}: exact LP M(b,4) = {val} = {float(val):.6f}; closed form {closed(b)}; equal: {val == closed(b)}"
        # certificates
        if b % 3 == 1:
            P = [Fr(sum(c * (c - 3) ** 2 for c in l) - 4, 4 * (b - 1)) for l in profs]
        else:
            P = [Fr(sum(c * (c - 2) * (c - 3) for c in l), 2 * b) for l in profs]
        EP = sum(p * q for p, q in zip(pi, P))
        msg += f"; certificate: min P = {min(P)}, P(pand) = {P[pand]}, E_U P = {EP} (= closed: {EP == closed(b)})"
        print(msg, flush=True)


if __name__ == '__main__':
    main(int(sys.argv[1]), int(sys.argv[2]))
