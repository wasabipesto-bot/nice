import math
pi_lo=3.14159; 
def sinub(b):  # sin(pi b) <= 1-2(y-y^3/6)^2, y = pi_lo(1-2b)/4 (needs y-y^3/6>=0)
    y=pi_lo*(1-2*b)/4; z=y-y**3/6
    return min(1.0, 3.1416*b, 1-2*z*z)
def Eub(a,b):
    return 1/(a*(1-b*b)) + (1/a+0.5)*(1/((1-b)*(2-b)) + 1/((1+a)*(2+a)))
def small(t1):
    return (1/(1-t1**2) + (1+t1/2)*(1/((1-t1)*(2-t1))+0.5))/2
for t1 in [0.1,0.15,0.2,0.22,0.25]:
    print('small',t1,small(t1))
def run(t1,step):
    a=t1; worst=0
    while a<0.5-1e-12:
        b=min(a+step,0.5)
        v=sinub(b)*Eub(a,b)/(2*pi_lo)
        worst=max(worst,v); a=b
    return worst
for t1 in [0.15,0.2]:
  for step in [0.05,0.025,0.02,0.01]:
    print(t1,step,run(t1,step))
