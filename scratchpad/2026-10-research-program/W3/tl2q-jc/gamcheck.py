# gamcheck.py (tl2q-jc): check the formula of section 2 for gamma_i on random residues (no tree condition needed):
# gamma_i(R'+t'b^(i-1)) == 3 r0 rho1 t' + k3(t') - alpha k2(t') (mod q), i >= 3.
import random, sys
random.seed(1); bad=0; n=0
for q in (5,7,11,13,101):
    b=2*q
    for _ in range(300):
        i=random.randint(3,7); Rp=random.randrange(b**(i-1)); r0=Rp%b
        if r0%q==0: continue
        al=3*r0*pow(2,-1,q)%q; rho1=(Rp//b)%q
        Ap=Rp*Rp//b**(i-1); Bp=Rp**3//b**(i-1)
        for tp in range(b):
            R=Rp+tp*b**(i-1); A=R*R//b**i; B=R**3//b**i
            g=(B-al*A)%q
            k2=(Ap+2*r0*tp)//b; k3=(Bp+3*r0*r0*tp)//b
            n+=1
            if g!=(3*r0*rho1*tp+k3-al*k2)%q: bad+=1
print("checked",n,"failures",bad)
