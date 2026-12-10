from decimal import Decimal as Dm, getcontext
import math
getcontext().prec=60
def phi(x,g): return x-3*g*(x+4).ln()
def x0(g):
    lo=Dm(3*g-4); hi=Dm(10**7)
    for _ in range(300):
        mid=(lo+hi)/2
        if phi(mid,g)>0: hi=mid
        else: lo=mid
    return hi
W={2:(6,2,16,6),3:(31,10,74,26),4:(129,42,403,134),5:(518,170,2087,690),6:(2064,682,10338,3422)}
for d,(a,e,c,f) in W.items():
    g=2*e+f; x=x0(g)
    print(d,g,'x0=',+x.quantize(Dm('0.0001')),'log2=',float(x/Dm(2).ln()),'2a+c+4',2*a+c+4)
# parameters
def params(e,f,g,A,ap,k0):
    m0=math.ceil(1.8*A+(2*ap+k0)/(2*g))+4
    K1=e*m0+ap+1; K2=f*m0+k0+1
    t1=(2*ap+k0+2)/(3*g); Y=m0/3+1.2*A+2+t1; c1=17*Y
    D=K1+K2+ap+math.ceil(2.2*A+m0/3)+4
    return m0,K1,K2,t1,Y,c1,D
for d,(a,e,c,f) in W.items():
    g=2*e+f
    print(d,params(e,f,g,1,0,1))
# 8.4 constants
D=60
dw=2/(1e6*D); r=1/(1-dw); print('2D/w',dw,'r',repr(r))
print('6r',6*r,'12r',12*r,'6r*0.1089',6.0000003*0.1089)
print('eps bound', 0.2100001*(3.6e9)**(-0.3465999))
num=12.0000006*math.exp(0.0121)+12.0062; print('num',num)
print('quot',24.1523/0.98779, 0.4200002/0.98779)
print('0.21r',0.21*r)
print('ln(1/0.96)',math.log(1/0.96), 17*0.04082, math.log(2))
print('15ln13.62',15*math.log(13.62))
# E_small margin at b=B0(2)
x=float(x0(10)); print('Esmall exponent', -5/3+1/10+math.log(13.62)/x, 'margin', -1.5-(-5/3+0.1+math.log(13.62)/x))
print('E_big margin', -1.5-(-2+math.log(12)/x))
# D=54 generic case
D=54; dw=2/(1e6*D); r=1/(1-dw); w=1e6*D*D
e=0.21*r*w**(-0.3465999); print('D=54',r,e, 1-0.0121-e)
