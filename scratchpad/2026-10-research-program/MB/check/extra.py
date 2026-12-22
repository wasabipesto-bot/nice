#!/usr/bin/env python3
"""Theorem 1 certificate and the M(b,3) primal law, exact on the profile law."""
import sys
from fractions import Fraction as Fr
from math import comb
sys.path.insert(0, __import__("os").path.dirname(__file__))
from mylp import partitions, nwords, feature
for b in range(4, 19):
    profs = list(partitions(b)); prob = [Fr(nwords(l, b), b ** b) for l in profs]
    X = [sum(comb(x, 2) for x in l) for l in profs]
    EX = sum(p * x for p, x in zip(prob, X)); EX2 = sum(p * x * x for p, x in zip(prob, X))
    assert EX == Fr(b - 1, 2) and EX2 - EX ** 2 == Fr((b - 1) ** 2, 2 * b)
    s = EX + (EX2 - EX ** 2) / EX
    EP = sum(p * (x - s) ** 2 for p, x in zip(prob, X)) / s ** 2
    assert EP == Fr(2, b + 2)
    # D=3 primal law: (b-1)/b on (1^b), 1/b on (b); match all power-sum products of degree <= 2
    q = {tuple([1] * b): Fr(b - 1, b), (b,): Fr(1, b)}
    for d in range(3):
        for nu in partitions(d):
            assert sum(v * feature(nu, l) for l, v in q.items()) == sum(p * feature(nu, l) for p, l in zip(prob, profs))
    # upper bound (b)_{D-1}/b^{D-1} certificate e_2/C(b,2) at D=3: P>=0, P(pand)=1, E=(b-1)/b
print("b=4..18: E X=(b-1)/2, Var X=(b-1)^2/(2b), E_U (X-s)^2/s^2 = 2/(b+2) exactly; D=3 law feasible with mass (b-1)/b")
