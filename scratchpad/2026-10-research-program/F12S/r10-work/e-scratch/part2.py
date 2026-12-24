from fractions import Fraction as Fr
pl=Fr(3141592,1000000)
def sUB(b):
    y=pl*(1-2*b)/4; z=y-y**3/6; return 1-2*z*z
def Eub(a,b):
    return 1/(a*(1-b*b))+1/((1-b)*a*(2-b))+1/((1+a)*a*(2+a))+1/(2*(1-b)*(2-b))+1/(2*(1+a)*(2+a))
worst=0
for k in range(35):
    a=Fr(15+k,100); b=Fr(16+k,100)
    v=sUB(b)*Eub(a,b); r=v/(2*pl)
    worst=max(worst,float(r))
    assert v <= Fr(113,100)*2*pl, k
print('worst',worst)
t=Fr(15,100)
small=(1/(1-t*t)+1/((1-t)*(2-t))+Fr(1,2)+t/(2*(1-t)*(2-t))+t/4)/2
print('small',float(small))
