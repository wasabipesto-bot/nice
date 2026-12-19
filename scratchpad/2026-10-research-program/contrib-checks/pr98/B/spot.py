# float spot-check of Sec.1 'off' and Sec.4 'line' at the binding triples of the Sec.5 table (own code)
from math import *
M=16e6; a=0.5-1/M; Y=1/(2*pi*pi*a*a); C=.203
def xj(w,h,j): return w if j==0 else abs(sin(pi*w*j)*sin(pi*h*j))/(pi*pi*h*j*j)
def O(i,t,g): return C/(i+t)**2*min(1,C/(g*t*t)+C/t)
def line(g,d,L,N,r):
    e=d/g; w=.076*g; h=.023999*g; tot=0
    for k in range(1,65):
        i=k*L; D=r//gcd(k,r); sig=2 if D%2==0 else 1; f0=(6.68*D*sig*e/300)**2; Yi=Y/i**2
        p=.165 if i==1 else (.042 if i==2 else 2*C/i**2)
        p0=C/(2*(i-i/M)**2) if i%2 else 1e-9
        best=Yi
        for J in (16,12,8,5):
            t=J/g-i/2-i/M
            if t>0:
                B=e*D*(J+g*i/2); fB=(6.68*max(1/75,4*B*D/M))**2; best=min(best,p/g+fB*Yi+2*O(i,t,g))
        h1=(64/sig+1)/(d*D)-i/M
        if h1>i: best=min(best,f0*Yi+O(i,h1,g)+O(i,h1-i,g)+((p0/g if i%2 else p0) if D==1 else 0))
        if i<=2 and D<=8:
            t=16/g-i/2-i/M
            if t>0:
                B=e*D*(48+g*i/2); fB=(6.68*max(1/75,4*B*D/M))**2; pp=p
                if h1>=i: pp=min(pp,C/(2*h1*h1))
                if D==1: pp=max(pp,p0)
                best=min(best,max(f0,fB)*Yi+2*O(i,t+32/g,g)+(pp+2*C*C/(t*(i+t))**2)/g)
        tot+=2*xj(w,h,k*N)/sqrt(D)*best
    return tot+Y/(pi*N*L*L*64*64)
def off(g,d,L,N,r):
    w=.076*g; h=.023999*g; Z0=M/d; T0=M/20-3; S=sqrt(Z0)/T0; b0=1/(4*sqrt(T0)); s=S-b0
    best=0
    units=[u for u in range(r) if gcd(u,r)==1] if r>1 else [0]
    for u in units:
        tot=0
        for i in range(1,65):
            for j in list(range(-64,0))+list(range(1,65)):
                if L*j==N*i: continue
                gg=gcd(r,i+j*u) if r>1 else 1
                tot+=2*xj(w,h,j)*(Y/i**2)*max(0,sqrt(abs(L*j-N*i)*gg/Z0)-s)
        best=max(best,tot)
    return best
rem={(3,3):13681,(4,4):14342,(4,8):14994,(7,7):15473,(8,8):15485,(9,9):15679,(9,27):15485}
tab={(3,3):((1,2,1),20,10641),(4,4):((1,1,1),24,13343),(4,8):((1,1,4),485,13659),(7,7):((1,1,210),2049,8904),(8,8):((1,1,189),1928,9148),(9,9):((3,1,2),512,8083),(9,27):((1,1,2),1038,13345)}
for (g,d),((L,N,r),o,l) in tab.items():
    lo=off(g,d,L,N,r)*1e6; li=line(g,d,L,N,r)*1e6
    print(f"({g},{d}) {(L,N,r)}: off {lo:.0f} [table {o}]  line {li:.0f} [table {l}]  rem-off-line {rem[(g,d)]-lo-li:.0f}")
# the g=d=3 diagonal (1,1,1) that Sec.6 takes:
print("(3,3) (1,1,1) via Sec.4:", f"off {off(3,3,1,1,1)*1e6:.0f} line {line(3,3,1,1,1)*1e6:.0f} rem 13681")
