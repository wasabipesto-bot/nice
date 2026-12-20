# PR118 referee B: exact checks of the binding inequalities (own code; check.py not run, not copied).
from fractions import Fraction as Fr
from math import isqrt
L2lo = Fr(693147180559945309417232121458,10**30); L2hi = L2lo + Fr(1,10**30)   # ln 2 interval
PIlo = Fr(314159265358979323846,10**20); PIhi = PIlo + Fr(1,10**20)
def lnb(k): return (k*L2lo, k*L2hi)
# (11): G^21.05 <= b  <=>  G^421 <= 2^(20k); G = 5 + .64 ln b
def holds11(Gup, k):
    n, d = Gup.numerator, Gup.denominator
    return n**421 <= 2**(20*k) * d**421
# proof's route: ln2 < .694
for k in (124,125,126):
    print("(11) with ln2<.694: k=%d holds:"%k, holds11(5+Fr(64,100)*Fr(694,1000)*k, k))
# true threshold with rigorous ln2 interval
for k in range(118,131):
    up = holds11(5+Fr(64,100)*lnb(k)[1], k); lo = holds11(5+Fr(64,100)*lnb(k)[0], k)
    print("  k=%d  G^21.05<=b : upper-G %s lower-G %s"%(k,up,lo))
# margin at 125 in log terms (float, for reporting only)
import math
k=125; G=5+.64*k*math.log(2); print("  k=125: 21.05 ln G = %.6f vs ln b = %.6f, margin %.4f"%(21.05*math.log(G), k*math.log(2), k*math.log(2)-21.05*math.log(G)))
# derivative step: d/dk 21.05 ln(5+.64*.694k) < 21.05/k < ln2 for k>=125
print("  21.05/125 =", 21.05/125, "< ln2:", Fr(2105,100*125) < L2lo)
# §5: 2+pi/b+(1+pi/b)J <= G at k=125 with the stated J majorant, pi<22/7, pi>3.14
def Jmaj(k, pi_hi, lnb_hi):
    b = Fr(2)**k
    return Fr(2)/Fr(314,100)*(1+lnb_hi) + 1 + Fr(1,2) + (1+lnb_hi)/b + pi_hi/8 + pi_hi/(4*b)
for k in (2,3,5,10,20,50,125,1000):
    b=Fr(2)**k; J=Jmaj(k,Fr(22,7),lnb(k)[1]); lhs = 2+Fr(22,7)/b+(1+Fr(22,7)/b)*J; G=5+Fr(64,100)*lnb(k)[0]
    print("(G) k=%4d  2+pi/b+(1+pi/b)J <= %.6f   G >= %.6f   ok=%s"%(k, float(lhs), float(G), lhs<=G))
# J majorant itself: check sum_{1<=s<b/2}(2/(pi s)+2/b)(1+pi(s+1)/(2b)) <= Jmaj for small k (float, exact sums)
for k in range(2,21):
    b=2**k; S=sum((2/(math.pi*s)+2/b)*(1+math.pi*(s+1)/(2*b)) for s in range(1,b//2))
    Jm = 2/math.pi*(1+math.log(b))+1.5+(1+math.log(b))/b+math.pi/8+math.pi/(4*b)
    if S>Jm: print("  J majorant FAILS at k",k,S,Jm)
print("  J majorant checked k=2..20 (float sums)")
# §6 interior: b >= 2000 U^2 ln b at k=125
U=2**50; k=125; print("(int) b>=2000U^2 ln b at 125:", Fr(2)**125 >= 2000*U*U*lnb(125)[1], " log2 ratio %.2f"%(125-math.log2(2000*U*U*125*math.log(2))))
# number of interior blocks: ((2b-7)/5 - 32U)/(5U+1) >= b/(20U)  and .96^(b/(20U)) <= exp(-b/(500U))
b=Fr(2)**125; print("(int) blocks:", ((2*b-7)/5-32*U)/(5*U+1) >= b/(20*U), "  -ln .96*... : 20*500/ ... ", -math.log(.96)/20 >= 1/500)
# divisor exponents (3): tau(n) <= 2^(6*2^45) n^(1/45), log2 T >= 125*2^50
print("(3) 8.41/45 + 6*2^45/(125*2^50) =", float(Fr(841,4500)+Fr(6,125*32)), "<= .19:", Fr(841,4500)+Fr(6,125*32) <= Fr(19,100))
print("(3) 4.195/45 + 6/(125*32) =", float(Fr(4195,45000)+Fr(6,125*32)), "<= .095:", Fr(4195,45000)+Fr(6,125*32) <= Fr(95,1000))
# 64 * 2^? : prime-power step a+1 <= 64 p^(a/45) for p<2^45 -- check a+1 <= 45(j+1) <= 64*2^j  (j>=0)
print("(3) 45(j+1)<=64*2^j all j:", all(45*(j+1)<=64*2**j for j in range(0,200)))
# §6 small sums: 1-2^(-1/421) > 1/1024
print("(6) 1-2^(-1/421) > 1/1024:", 1-2**(-1/421) > 1/1024, 1-2**(-1/421))
# §6 edge mass: 2^10 G^(10+21U) <= 2^10 b^U  given G^21.05<=b: (10+21U)/21.05 <= U
print("(6) (10+21U)/21.05 <= U:", Fr(10+21*U)/Fr(2105,100) <= U)
# §6 final constant at k=125, D=16U
D=16*U; b=Fr(2)**125
# sqrt(2b/(pi(b+1))) > sqrt(7/11)*sqrt(b/(b+1)) >= .797(1-1/b); loss 16D^2/(b-4D) <= 32D^2/b
val = Fr(797,1000)*(1-1/b)*(1-32*D*D/b) - 2/b**Fr(3,2) if False else None
lb = Fr(797,1000)*(1-1/b)*(1-32*D*D/b) - Fr(2,1)/Fr(isqrt(int(b**3)))  # b^{3/2} = isqrt exact since b^3 = 2^375 -> floor
print("(6) final lower bound at k=125 >= %.6f  > .79: %s ; 7/11 > .797^2: %s ; 16D^2/(b-4D) <= 32D^2/b: %s ; 2D <= (b-4D)/4: %s"%(float(lb), lb>Fr(79,100), Fr(7,11)>Fr(797,1000)**2, Fr(16)*D*D/(b-4*D) <= 32*D*D/b, 2*D <= (b-4*D)/4))
print("     2/pi > 7/11 via pi<22/7:", 2/Fr(22,7) >= Fr(7,11))
# §2/§4 exponents
print("(4) .095+4+4.195/2 =", .095+4+4.195/2, " .095+2+4.195 =", .095+2+4.195, " u exponent .095+2+4.195/2 =", .095+2+4.195/2)
# §4 constants absorbed: log2 of 512 b^3 sqrt(b^3) <= .0075 log2 T ; 512 b^3 *1024 b^{2.5} <= T^{.01}
k=125; lT=125*U
print("(4) u: 9+4.5k <= .0075 log2T:", 9+4.5*k <= .0075*lT, "  W: 9+3k+10+2.5k <= .01 log2T:", 19+5.5*k <= .01*lT)
# §3: 256 Lam T^.19 < R = T^4.195 -> need 256 b^3 < T^.005 ;  32 tau Lam^2 T^4 <= R -> 32 b^6 <= T^.1 ; 27R/H < 1/2 -> 54 <= T^.005
print("(3') 8+3k < .005 log2T:", 8+3*k < .005*lT, " 5+6k <= .1 log2T:", 5+6*k<=.1*lT, " 100 b^3/T^4.2 <= T^-4/2: 7.7+3k <= .2log2T:", 7.7+3*k <= .2*lT)
# (1) and §6: M >= b^{(b-11)/5}/4 >= b^{6.30U}
print("(6) (b-11)/5 - log_b 4 >= 6.3U at k=125:", (Fr(2)**125-11)/5 - Fr(2,125) >= Fr(63,10)*U)
print("(6) prefix 2I+1 <= 10U+1 with I <= 1+4.2U: ", 2*(1+Fr(42,10)*U)+1 <= 10*U+1, "; suffix 3-1+6.3U <= 7U+3:", 2+Fr(63,10)*U <= 7*U+3, "; 17U+4 < 2D:", 17*U+4<2*D)
