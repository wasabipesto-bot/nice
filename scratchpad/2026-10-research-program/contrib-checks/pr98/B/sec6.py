from fractions import Fraction as F
from math import sin,pi,sqrt
w=F(7,100); a=F(499,1000); M=16000000
c=3*(1/w+1/a)/8
print("3(1/w'+1/a')/8 =",c,"=",float(c),"(<6?)",c<6)
# max of sinc on |x|>=1 (grid + local refine)
best=max((sin(pi*x)/(pi*x),x) for x in [1+k/100000 for k in range(0,400000)])
print("max sinc on [1,5]:",best, "-> min(1-sinc) =",1-best[0])
c2=(1/w+1/a)/(4*(1-F(1285,10000)))
print("constant with 1-sinc>=.8715:",float(c2))
T0=M//20-3; Z0=F(M,3); S=sqrt(Z0)/T0
for K in (6,float(c),float(c2)):
    cost=S+2*sqrt(K*3/M)
    print(f"K={K:.4f}: S+2sqrt(3K/M)={cost:.6f}")
main=w*a/3; l0=w*(F(M,600*T0)**2+F(6*204,64*1000))
print("main",float(main),"l=0 cost",float(l0),"margin with K=6.109:",float(main)-float(l0)-(S+2*sqrt(float(c)*3/M)))
print("1/(pi^2 a') =",1/(pi*pi*0.499))
