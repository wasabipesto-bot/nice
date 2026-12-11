from math import isqrt, sqrt
def clog2(x):  # ceil(log2 x), Nat.clog 2 x (0 for x<=1)
    k=0
    while 2**k < x: k+=1
    return k
def cdiv(p,q): return -(-p//q)
ex={1:(0,0,0,1)}
for d in range(2,7):
    a,e,c,f=ex[d-1]
    ed=4*e+2; ad=2*a+6*e+5+clog2(d)
    fd=max(2*f+4*e+4, d*(4*e+4)-ed, cdiv(d*(2*f+2*e+2),d-1)-ed)
    cd=max(2*a+6*e+3*f+c+11, d*(2*a+6*e+11)-ad, cdiv(d*(a+3*e+c+3*f+6),d-1)-ad)
    ex[d]=(ad,ed,cd,fd)
for d in range(1,7):
    a,e,c,f=ex[d]; g=2*e+f
    h1=2*g*(2*clog2(g)+3); h2=2*a+c+4
    print(d,(a,e,c,f),"g=",g,"hb1 exp",h1,"hb2 exp",h2,"threshold 2^",max(h1,h2))
# non-vacuity instance: d=2, P=X^2, b=2^220, a'=0, H=1
d=2;a,e,c,f=ex[2];g=2*e+f;b=2**220
L=b.bit_length()-1
def clogb(b,x):
    k=0
    while b**k < x: k+=1
    return k
def Dcr(A,ap=0): return 2*g*(L+2)*(ap+A+5)
print("g=",g,"log2b=",L,"Dcr(A=1)=",Dcr(1))
# w must be >= 1e12 D^2 with A=max(1,clog_b w); w < b so A=1 when w<=b
D=Dcr(1); wmin=10**12*D*D
print("D=",D,"wmin=",wmin, "wmin<=b:", wmin<=b, "log2 wmin=",wmin.bit_length())
# m: P(m)=m^2 has w digits base 2^220 => m^2 >= b^(w-1) => m ~ 2^(110(w-1))
print("log2 m needed ~", 110*(wmin-1))
print("error bound 4e5*D/sqrt(w) at wmin:", 4e5*D/sqrt(wmin))
# window half-width b*sqrt(w)/10 vs b: is window larger than 1 integer? and vs centre
print("window half-width / b = sqrt(w)/10 =", sqrt(wmin)/10)
# R_P for X^2 mod b-1: residues; s in window? s ranges over > b consecutive integers, so all classes mod b-1 hit
