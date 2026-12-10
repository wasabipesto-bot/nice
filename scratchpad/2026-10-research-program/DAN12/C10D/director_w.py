#!/usr/bin/env python3
"""Director's own derivation of the top-coefficient inverse theorem W_d (to compare with the prover's).
W_{d-1}: Q <= 2^a delta^-e, ||Q gamma|| <= 2^c delta^-f M^-(d-1).  Degree d (differencing, pigeonhole, Lemma 4.1):
  Q_d <= 32 d 2^(2a) 8^(2e) delta^-(4e+2)
  main case  ||Q gamma_d|| <= 2^11 2^c 2^(2a) 8^(f+2e) delta^-(2f+4e+4) M^-d   when M >= M0
  M0 = max(2^10 2^(2a) 8^(2e) delta^-(4e+4) + 1, (64 2^a 2^c 8^(e+f))^(1/(d-1)) delta^-((2f+2e+2)/(d-1)), 4 delta^-2, 2)
  small case (M < M0): Q = 1 needs 2^c_d delta^-f_d >= M0^d / 2."""
import math
from fractions import Fraction as F
a, e, c, f = 0, 0, 0, 1          # d = 1: ||gamma_1|| <= 1/(2 delta M) <= delta^-1 M^-1
print("d  a_d  e_d  c_d  f_d  2e+f  ln B0 (3(2e+f) ln(x+4) = x)")
for d in range(2, 7):
    a2 = math.ceil(math.log2(32*d)) + 2*a + 6*e; e2 = 4*e + 2
    f_main = 2*f + 4*e + 4; c_main = 11 + c + 2*a + 3*f + 6*e
    # small case, first term: (2^(11+2a+6e) delta^-(4e+4))^d / 2 ; second: (2^(6+a+c+3e+3f))^(d/(d-1)) delta^-((2f+2e+2) d/(d-1)) / 2
    f_s1 = d*(4*e + 4); c_s1 = d*(11 + 2*a + 6*e) - 1
    f_s2 = F((2*f + 2*e + 2)*d, d - 1); c_s2 = F((6 + a + c + 3*e + 3*f)*d, d - 1) - 1
    f2 = max(f_main, f_s1, math.ceil(f_s2)); c2 = max(c_main, c_s1, math.ceil(c_s2))
    K = 3*(2*e2 + f2); x = 10.0
    for _ in range(200): x = K*math.log(x + 4)
    print(d, a2, e2, c2, f2, 2*e2 + f2, round(x, 1), "| main f", f_main, "small f", f_s1, float(f_s2))
    a, e, c, f = a2, e2, c2, f2
