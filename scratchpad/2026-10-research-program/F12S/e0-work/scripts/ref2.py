import math
D=2**64; PL,PH,PD=314159265358979323846,314159265358979323847,10**20
def cdiv(a,b): return (a+b-1)//b
C=[51090942171709440000, 8515157028618240000, 425757851430912000, 10137091700736000, 140792940288000, 1279935820800, 8204716800, 39070080, 143640, 420, 1]
def pe8(n): return sum(C[i]*D**(20-2*i)*n**(2*i+1) for i in (0,2,4,6,8))
def pe10(n): return pe8(n)+n**21
def po(n): return sum(C[i]*D**(20-2*i)*n**(2*i+1) for i in (1,3,5,7,9))
sden=C[0]*D**20
def red(a,b):
    m=abs(a)%b; return b-m if b<2*m else m
def lo(a,b):
    m=red(a,b); l=PL*m*D//(PD*b); h=cdiv(PH*m*D,PD*b); return max(pe8(l)-po(h),0)//sden
def hi(a,b):
    m=red(a,b); l=PL*m*D//(PD*b); h=cdiv(PH*m*D,PD*b); return cdiv(max(pe10(h)-po(l),0),sden)
for (a,b) in [(1,7),(3,1024),(5,11),(1,2),(0,3),(7,7),(-3,8),(1,1),(1,3)]:
    print(a,b,lo(a,b)/D, abs(math.sin(math.pi*a/b)), hi(a,b)/D, hi(a,b)-lo(a,b))
def coef(j,wn=1,wd=7,hn=3,hd=1024):
    return cdiv(hi(wn*j,wd)*hi(hn*j,hd)*hd*PD*PD, PL*PL*hn*j*j)
for N in (64,512,4096,8192):
    print(N, sum(coef(j) for j in range(1,N+1))/D/D)
