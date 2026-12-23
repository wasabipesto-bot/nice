# design-9 probe (ours, floating point, advisory): TL section 2 costs with the sketch definitions C2, W5
from math import sin, pi, sqrt
M=1e9; a=0.5-1/M; w=0.07; h=0.029999; Y=1/(2*pi*pi*a*a); Y0=2*a/3; v=1-Y0
x=lambda j: abs(sin(pi*w*j)*sin(pi*h*j))/(pi*pi*h*j*j)
N=4096
u=2*sum(x(j) for j in range(1,N+1))+2/(pi*pi*h*N)
D1=2*sum(sqrt(j)*x(j) for j in range(1,N+1))+4/(pi*pi*h*64)
K=2*Y*(sum(j**-1.5 for j in range(1,65))+0.25)
b0=max(x(j) for j in range(1,17))+2*(sum(max(x(17+32*b+l) for l in range(32)) for b in range(127))+(1/(pi*pi*h))*(1/4080**2+1/(32*4080)))
b1=max(sqrt(j)*x(j) for j in range(1,17))+2*(sum(max(sqrt(17+32*b+l)*x(17+32*b+l) for l in range(32)) for b in range(127))+(1/(pi*pi*h))*(4080**-1.5+2/(32*sqrt(4080))))
C2=(K*w+Y0*D1)/sqrt(M)+sqrt(M)*(w+u)/(M/20-3)
W5=2*M**-0.25*(b0*K+b1*v)+(32**3/(4*M*M))**(1/6)*u*v
W6=lambda D2: sqrt(D2)*(K*u+D1*v)/sqrt(M)
orig=w*(2*a*a-Y0)
print("origin ppm %.0f C2 %.0f W5 %.0f mu1 %.0f" % (orig*1e6, C2*1e6, W5*1e6, (orig-C2-W5)*1e6))
for D2 in (234,42,36):
    print("D2",D2,"W6 %.0f mu %.0f" % (W6(D2)*1e6, (orig-C2-min(W5,W6(D2)))*1e6))
