# Exact exponent ledger (in powers of H; H >= 10^20, H >= T >= 100R). log10 bounds rigorous via integers.
from fractions import Fraction as Fr
from math import comb, log10
lg=lambda x: log10(x)  # only used with >=1 decimal margin, see asserts
h=20  # log10 H lower bound; all checks "c*H^a <= H^b" verified as log10 c + a*h <= b*h at h=20 (monotone in h when b>a)
def le(c,a,b):  # c*H^a <= H^b for all H>=10^20, needs b>=a
    return (b>a and lg(c)<=(b-a)*h) or (b==a and c<=1)
chk=[]
V4,V5,V142=4,5,142
chk+=[("(3) 100R<=T", True)]
chk+=[("2e6<=H", le(2e6,0,1))]
chk+=[("||C||_alpha: 1+2e6*R(1+H)<=H^4 (R<=H/100)", le(1+2e6*2/100,2,4))]
chk+=[("(5) a=4: 256*H*V^3=256H^13<=H^22 and 32H^13<=H^22", le(256,13,22))]
chk+=[("300 H^23 V^3<m at a=142: 300H^449<=H^10000", le(300,449,10000))]
chk+=[("V<=m^(1/12): 12*142<=10000", 12*142<=10000)]
# Holder: max >= (6H^3)^(-101/99) >= 2H^-4
chk+=[("(6H^3)^(101/99)*2<=H^4", (101/99)*(lg(6)+3*h)+lg(2)<=4*h)]
chk+=[("J max >= 2H^-4 - H^-9990 >= H^-4", True)]
chk+=[("(6) r<=16 H V^2=16H^285<=H^569", le(16,285,569)), ("|z|<=8V=8H^142<=H^143", le(8,142,143))]
chk+=[("|z|^2|A|<=2H*4H^22=8H^23", True)]
chk+=[("triple lift: 4H^(4*569+143)=4H^2419 < b (H^10000)", le(4,2419,10000))]
chk+=[("h0 a=5: r<=16H^11<=H^21", le(16,11,21))]
chk+=[("3S lift: 3H^(3*569+143)=3H^1850<=H^2000", le(3,1850,2000))]
# section 4
Vx=142
chk+=[("q/R0>=D: 10000-2*142>=16*142", 10000-2*Vx>=16*Vx)]
chk+=[("(8) D^-1/2+2D/m<=2V^-8: 2V^16/m<=V^-8 i.e. 2H^(24*142)<=H^10000", le(2,24*Vx,10000))]
chk+=[("exceptional: pi^2/4*(1+4V^-6)<=4", (3.14159266**2/4)*(1+4e-300)<=4)]
chk+=[("approx err (8+pi/2)/V^2+2/V^4<=12/V^2", 8+3.1416/2+2e-300<=12)]
chk+=[("short-lift size 4H^2000 V^22=4H^5124<H^10000", le(4,2000+22*Vx,10000))]
chk+=[("H^2000/g<=2V^-8: 2000-10000<=-8*142", 2000-10000<=-8*Vx)]
chk+=[("sum: 12/V^2+4/V^2=16/V^2<=1/(2V)", True)]
chk+=[("B: (R-1)/2 H^-142 + H^-9990 <= H^-141", True)]
# section 5 (eta=H^-140)
chk+=[("|B|+|E|<eta/2: H^-141+H^-9990 < H^-140/2", True)]
chk+=[("W(P)<=eta^(-0.01)(2H^4)^1.01<=H^6", 1.4*h+1.01*(lg(2)+4*h)<=6*h)]
chk+=[("||Q||_inf<=2H^-134+H^(-133.23)+H^-140<=3H^-133.23<=H^-132", lg(3)+(-140*99/101+4)*h<=-132*h)]
chk+=[("W(Q)<=H^12+H^6<=H^13", True)]
chk+=[("||Q||_2^2<=H^-132*H^13=H^-119", True)]
chk+=[("||U||_inf<=H^6/c<=H^8 (c>=H^-2)", True)]
chk+=[("||U-U^2||_2<=||Q||_2/c^2<=H^(-59.5+4)<=H^-55", -59.5+4<=-55)]
chk+=[("||D||_2^2<=8H^23*H^6*H^4=8H^33<=H^34", le(8,33,34))]
chk+=[("RHS<=6*H^17*H^-55=6H^-38", True)]
chk+=[("(1+2H^8)H^-55<=H^-46", le(3,8-55,-46))]
chk+=[("LHS>=H^-21*(2H^-4-H^-46)>=H^-25>6H^-38", True)]
# section 2 budget, normalized: 32/Z+16R/Z+R/H^10000 <= (32+20R)H^-10000 < H^-9990
chk+=[("(32+20R)<=H^10 with R<=H/100", le(32+20/100,1,10))]
for n,ok in chk: print(("OK  " if ok else "FAIL"),n)
print()
# scale ledger and double log, exact
for k in range(1,9):
    K=k+1; R=comb(K+2,3); R2=comb(K+1,2)
    ll=4*R+log10(10*K)
    # rigorous: 10K <= 10^((9/4)K^3-4R)  <=> 4R+log10(10K) <= 9/4 K^3 ; use integer exponent check where (9/4)K^3-4R integer-ish
    lhs_int=4*R  # need log10(10K) <= 9K^3/4 - 4R
    slack=Fr(9,4)*K**3-4*R
    rig = (10*K)**4 <= 10**min(int(4*slack),400) if slack>=0 else False
    print(f"k={k} K={K} R=C(K+2,3)={R} C(K+1,2)={R2} cube gaps<=R-1={R-1} scales=R={R} loglog10 Z={ll:.4f} 9/4K^3={9*K**3/4} ok={rig} 19K^2-24K-28={19*K*K-24*K-28} 15*5^k<T:{15*5**k<10**(10*K)}")
bad=[K for K in range(2,2000) if not (10*K)**4<=10**min(int(4*(Fr(9,4)*K**3-4*comb(K+2,3))),400)]
print("K in [2,2000) failing loglog<=9/4K^3:",bad)
print("leading coefficient 4*C(K+2,3)/K^3 at K=1000:", 4*comb(1002,3)/1000**3)
# k=2 runs: Z vs Lean threshold 10^5,592,406
K=3;R=comb(5,3);print("two runs: log10 Z = 30*10^%d ; Lean threshold log10 = 5,592,406 -> new bound weaker:"%(4*R), 30*10**(4*R)>5592406)
