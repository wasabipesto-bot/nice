from math import log, sqrt
ex={1:(0,0,0,1)}
def clog2(x):
    k=0
    while 2**k<x:k+=1
    return k
def cdiv(p,q): return -(-p//q)
for d in range(2,7):
    a,e,c,f=ex[d-1]
    ed=4*e+2; ad=2*a+6*e+5+clog2(d)
    fd=max(2*f+4*e+4, d*(4*e+4)-ed, cdiv(d*(2*f+2*e+2),d-1)-ed)
    cd=max(2*a+6*e+3*f+c+11, d*(2*a+6*e+11)-ad, cdiv(d*(a+3*e+c+3*f+6),d-1)-ad)
    ex[d]=(ad,ed,cd,fd)
for d in range(2,7):
    a,e,c,f=ex[d]; g=2*e+f
    # x0: zero of x-3g ln(x+4) on (3g-4, inf): bisection
    lo,hi=3*g-4+1e-9, 1e9
    for _ in range(300):
        mid=(lo+hi)/2
        if mid-3*g*log(mid+4)<0: lo=mid
        else: hi=mid
    B0=max(lo, (2*a+c+4)*log(2), 40)/log(2)
    cr=max(2*g*(2*clog2(g)+3), 2*a+c+4)
    print(f"d={d} written B0 = 2^{B0:.2f}  crude = 2^{cr}")
    # range condition under (alpha) with a'=floor(log2 b), b = 2^cr, w = b^x
    L=cr
    for x in (1,2,10,100):
        A=x  # clog_b(b^x)=x
        D=2*g*(L+2)*(L+A+5)
        ok = 12*log(10)+2*log(D) <= x*L*log(2)
        print(f"   w=b^{x}, a'=L: 10^12 D^2 <= w ? {ok}")
