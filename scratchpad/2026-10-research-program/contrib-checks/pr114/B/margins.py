# PR114 referee B: exact (integer / Fraction) checks of the margins at k = 353 and the tail, own code.
from fractions import Fraction as F
import math
ok = lambda c, s: print(("ok   " if c else "FAIL ") + s)
# rigorous rationals: ln2 in (0.6931, 0.6932), pi in (3.1415, 3.1416), sqrt(2) < 1.41422
LN2_HI = F(6932, 10000); LN2_LO = F(6931, 10000)
# (8) G^45 <= b with G = 6 + .91 ln b <= 6 + .91*LN2_HI*k ; for k in 353..200000 directly, and the proof's .694 form at 353
def G_hi(k): return 6 + F(91,100)*LN2_HI*k
bad = [k for k in range(353, 200001) if not (G_hi(k)**45 < 2**k)]
ok(not bad, f"(8) G^45 < 2^k for every k in [353, 200000] with ln2<.6932 (first failure {bad[:1]})")
ok((6 + F(91,100)*F(694,1000)*353)**45 < 2**353, "(8) contributor's form (6+.91*.694*353)^45 < 2^353")
k = 352; ok(not ((6 + F(91,100)*LN2_LO*k)**45 < 2**k), "(8) fails at k=352 with ln2>.6931 (so 353 is the sharp cutoff of (8))")
# tail: d/dk[45 ln(6+.6308k)] < ln2 for k >= 353 : 45*.6308/(6+.6308k) < 45/k <= 45/353 < .6931
ok(F(45,353) < LN2_LO, "(8) tail: 45/k < ln 2 for k >= 353")
# (7)-type bounds: 2 + (sqrt2+pi/b)(2/pi(1+ln b)+1) <= G and the sup version <= 2G, for all k>=353 (linear in k, check slopes and k=353)
for kk in (353, 1000, 10**6):
    lnb_hi = LN2_HI*kk; lnb_lo = LN2_LO*kk
    lhs = 2 + (F(141422,100000) + F(1,10**100))*(2/F(31415,10000)*(1+lnb_hi)+1)
    ok(lhs <= 6 + F(91,100)*lnb_lo, f"(7) at k={kk}")
    lhs2 = 2 + (2 + F(1,10**100))*(2/F(31415,10000)*(1+lnb_hi)+1)
    ok(lhs2 <= 2*(6 + F(91,100)*lnb_lo), f"(7') sup version at k={kk}")
# (11): 2^19 b^{-102/45} < b^{-2}  <=>  2^{19*45} < b^{12}
ok(2**(19*45) < 2**(353*12), "(11) 2^19 < b^(12/45) at k=353 (and increasing in k)")
ok(1 - 2**(-1/45) > 1/128 + 1e-6, "(11) 1-2^(-1/45) > 1/128 (float, margin %.5f)" % (1-2**(-1/45)-1/128))
# (12): 2^11 b^{-256+(26+44*128)/45} < b^{-2}: exponent check in 45ths
ok(45*11 + 353*(-256*45 + 26 + 44*128) < 353*(-2*45), "(12) 2^11 b^{-256+(26+5632)/45} < b^{-2} at k=353")
# Q_{T0} <= b^1028, W_{T0} <= b^1541 with T0 = b^128
ok(28 + 353*(3+8*128) <= 353*1028, "Q_T0 = 2^28 b^3 T0^8 <= b^1028"); ok(44 + 353*(4+12*128) <= 353*1541, "W_T0 <= b^1541")
I = 1028; ok(2*I+1 < 4096 and 7 + 12*128 < 4096, "prefix 2I+1 = %d and suffix <= %d below D = 4096" % (2*I+1, 7+12*128))
# both covered at T0: M >= b^{(w2-3)/2}/4 > 2^41 b T0^12; w2 >= (2b-7)/5 astronomically large; check exponent only
ok((2*2**353 - 7)//5 - 3 > 2*(1 + 12*128) + 2*(41+2)//353 + 2, "M > 2^41 b T0^12 (exponent comparison, w2 >= (2b-7)/5)")
# interior: non-dyadic: blocks >= b/4000; .96^(b/4000) <= exp(-b/100000) <= b^-300
ok(F(-1,4000)*F(-408,10000) <= 0 and math.log(0.96)/4000 < -1/100000, ".96^(1/4000) < exp(-1/100000)")
ok(2**353 > 30000000*353*F(694,1000) and 2**353/100000 > 300*353*float(LN2_HI), "exp(-b/1e5) <= b^-300 at k=353 (b/log b increasing)")
# dyadic: b^{1541-D-1}=b^{-2556}, b terms * 2 pi b * b^-2556 <= b^-256
ok(2*7 * 2**(353*2) < 2**(353*2556 - 353*256), "dyadic interior 2*pi*b^2*b^-2556 <= b^-256")
# w2 bounds in the two short ranges at k>=353
ok(F(86,353) <= 1 and F(140,353) <= 1, "w2 <= 6+24 log_b T, w2+w3 <= 8+40 log_b T need 86/k, 140/k <= 1")
# final: sqrt(2b/(pi(b+1)))(1-16D^2/(b-4D)) - 2 b^{-3/2} > .79 at k=353 (monotone in b)
b = 2**353; D = 4096
x = F(2,1)*b/(F(31416,10000)*(b+1))  # pi < 3.1416 makes this a lower bound
y = (1 - F(16*D*D, b-4*D))
# lower bound for sqrt(x): x > .6366 > .7978^2
ok(x > F(7978,10000)**2, "sqrt(2b/(pi(b+1))) > .7978")
ok(F(7978,10000)*y - 2*F(1, 2**529) > F(79,100), "final > .79 at k=353 (margin %.6f)" % float(F(7978,10000)*y - F(79,100)))
ok(2*D <= F(b-4*D, 4), "2D <= (b-4D)/4 (C10 Lemma 8.2 hypothesis)")
