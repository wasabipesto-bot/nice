# Referee B, PR 100 item (2): U^2 = g B^3 and F | L^3 t^2 + g n^3 Q^2 (F = gcd(Z, L+nR)) on real long-end digits.
import sys, math, random
random.seed(3)
lines=[l.split() for l in open(sys.argv[1])]
random.shuffle(lines)
tested=0; fails=0; nontriv=0; seen=set()
for f in lines:
    b,x=int(f[1]),int(f[2]); m=b-1
    if (m,x) in seen: continue
    seen.add((m,x))
    g=math.gcd(m,x*x)
    if g==1 or m%4==2: continue
    d=math.gcd(m,x**3); Z=m//d; Mg=m//g
    U=x**3//g; B=x*x//g
    assert U*U==g*B**3
    R=pow(B,-1,Mg) if Mg>1 else 0
    assert (R*B-1)%Mg==0
    for Q in range(1,65):
        u=(Q*U)%m; u=u-m if u>m//2 else u
        if 1<=abs(u)<=300 and math.gcd((Q*U-u)//m,Q)==1: break
    else: continue
    for L in range(1,8):
        for n in range(-8,9):
            if n==0 or math.gcd(L,n)!=1: continue
            F=math.gcd(Z,L+n*R)
            val=L**3*u*u+g*n**3*Q*Q
            tested+=1
            if F>1: nontriv+=1
            if val%F: fails+=1; print('FAIL',m,x,L,n,F,val)
    if len(seen)>4000: break
print('digits',len(seen),'(L,n) tests',tested,'with F>1',nontriv,'failures',fails)
