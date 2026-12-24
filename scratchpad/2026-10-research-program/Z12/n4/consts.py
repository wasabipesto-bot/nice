# Arithmetic of the constants in N4-EXTERIOR.md section 3 (exact rationals where possible).
from fractions import Fraction as Fr
T = 1152            # low cut (package: LowExterior, HighLaw g 1152)
D0 = 3840           # cap of the high depth (leading_transfer with A = 2, T = 3840)
f = 2*T + 4         # |F| <= 2T + 4
I = 2*D0            # number of slots at depth D0
print("f =", f, " I =", I)
c_bad = 360 * I * (f + I)          # bad heads <= c_bad * eta_b * N_c  (45*8 = 360)
print("c_bad = 360*I*(f+I) =", c_bad)
c1 = I * (2*T + I)                 # b*(1 - mass(size mu, b, 2d)) <= 2d(2T + 2d) <= c1
print("c1 =", c1)
sc = 2*T*T + T + (2*T+3)*4         # startCost(T, 4)
print("startCost(1152,4) =", sc, " (2T)^2 =", (2*T)**2)
# eta_b = 2^(1/3) * b^(-1/9);  beta = c_bad * eta_b
two13 = 2 ** (1/3)
print("c_bad * 2^(1/3) =", c_bad * two13)
# eps_H <= 32/(b-1) + (3*beta + c1/b)/(1 - c1/b)  <= 6*beta + (2*c1+64)/b   for b >= 2*c1, b >= 2
print("6*c_bad*2^(1/3) =", 6 * c_bad * two13)
# eps_L <= (3*sc/2^floor(s/3) + (2T)^2/b)/(1 - (2T)^2/b); 2^floor(s/3) >= b^(1/3)/2^(2/3)
print("3*sc*2^(2/3) =", 3 * sc * 2 ** (2/3))
# check of the claimed overall constant: eps(b) <= 2.3e11 * b^(-1/9) for b >= 2^120000
# terms: 6*beta ; (2*c1+64)/b ; eps_L <= 2*(3*sc*2^(2/3) b^(-1/3) + (2T)^2/b) ; eps_L*eps_H ; (1+eps_H)/b^2 ; 4/b^3
# with x = b^(-1/9) <= 2^(-13333): b^(-1/3) = x^3, 1/b = x^9.
from math import log2
lx = -120000/9
main = 6 * c_bad * two13
rest_log2 = max(log2(2*3*sc*2**(2/3)) + 3*lx, log2(2*c1+64 + 2*(2*T)**2) + 9*lx)
print("main constant =", main, "; log2 of the largest other term at b = 2^120000 <", rest_log2, "; log2(main*x) =", log2(main) + lx)
# exponent arithmetic of Lemma R: with h >= 3(s2-1)+1 and N >= b^(h/6): N^2 >= b^(s2-1+1/3); h >= 2(s3-1)+1: N^3 >= b^(s3-1+1/2)
print("1/3 =", Fr(3*1+1, 3) - 1, " 1/2 =", Fr(2*1+1, 2) - 1)
# decoupling: 4 b^(3g+1) * 2^(4g) / b^(L-2) with L-2 >= 4g+4: exponent of b: 3g+1-(4g+4) = -g-3, times 16^g
