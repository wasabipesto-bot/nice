import sys, os, random
sys.dont_write_bytecode = True; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lib13 as L, check as C
from fractions import Fraction
from math import gcd, sqrt
rng = random.Random(3)
B = L.BCUT; AL = L.ALPHA
for M in (C.nextp(3700000), C.nextp(44184955)):
    m = 3 * M; b = m + 1; T = (C.E7(m) - 5) // 2
    xs = [x for q, t, x in C.classdig3(M, ((1, 3), (2, 1), (3, 2), (4, 1), (5, 2), (2, 9), (1, 30), (3, 40)))]
    for x in xs:
        y = 3 * pow(x // 3, 3, M) % M; xi = Fraction(y, M)
        Z = [j for j in range(1, 6) if T * abs(L.cres(j * y, M)) <= B * M]
        R3 = sum(2 * L.Ftr(j * M / b) * L.DT(T, j * y / M) for j in range(1, 6))
        if not Z: continue
        fr = {Fraction(round(j * xi), j) for j in Z}
        if len(fr) != 1: print('3: many fractions', M, x, Z, fr); continue
        aq = fr.pop(); q0 = aq.denominator; a = aq.numerator
        t = q0 * y - M * a
        if t == 0 or gcd(q0, abs(t)) != 1 or any(j % q0 for j in Z) or abs(t) * T > M * B: print('3: cond', M, x, Z, q0, a, t, abs(t) * T / M)
    xs = []
    for q, t in ((1, 7), (2, 5), (4, 13), (5, 2), (1, 200), (2, 301), (5, 22)):
        xs += L.class1_digits(M, q, t)
    for x in xs:
        X0 = pow(x, 3, m)
        Z = [p for p in L.P4 if T * abs(L.cres(p * X0, m)) <= 3 * B * m]
        if not Z: continue
        fr = {Fraction(round(Fraction(p * X0, m)), p) for p in Z}
        if len(fr) != 1: print('1: many', M, x, Z, fr); continue
        aq = fr.pop(); q0 = aq.denominator; a = aq.numerator
        tau = q0 * X0 - a * m
        print('1:', M, x, 'Z', Z, 'q0', q0, 'tau', tau, 'cond', tau == 0, q0 not in L.P4, gcd(q0, abs(tau)) != 1, tau % 3 == 0, (tau - q0 * x) % 3, any(p % q0 for p in Z))
