import math
def params(e,f,A,ap,k0=1):
    g=2*e+f
    m0=math.ceil(1.8*A+(2*ap+k0)/(2*g))+4
    K1=e*m0+ap+1; K2=f*m0+k0+1
    t1=(2*ap+k0+2)/(3*g); Y=m0/3+1.2*A+2+t1; c1=17*Y
    D=K1+K2+ap+math.ceil(2.2*A+m0/3)+4
    return m0,K1,K2,Y,c1,D
worst=-1e9
for i in range(200001):
    A=1+i*0.0005
    D=params(10,26,A,0)[5]; worst=max(worst,D-67.6*A-190.1)
print('max D-67.6A-190.1 (d=3):',worst)
x0={2:151.3753,3:946.2243,4:5650.7209,5:32060.2895,6:173188.4766}
W={2:(2,6),3:(10,26),4:(42,134),5:(170,690),6:(682,3422)}
wr=[-1e9]*4
for d,(e,f) in W.items():
    g=2*e+f
    for lnb in [x0[d],x0[d]*1.5,x0[d]*10,1e6]:
        L=lnb/math.log(2)
        for ap in [0,1,int(L)]:
            for x in [lnb, lnb*1.01, lnb*2, lnb*50, lnb*1e4]:
                A=x/lnb
                m0,K1,K2,Y,c1,D=params(e,f,A,ap)
                Wl=2*D+(K1+2)*math.ceil(c1*L)
                lam=(0.33*math.sqrt(x)+1)*D*math.exp(-x/2) if x<1400 else 0
                wr[0]=max(wr[0],D/((1.9*g+6.7)*x))
                wr[1]=max(wr[1],math.log(Wl)-x)
                wr[2]=max(wr[2],(K1+2)/(1.14*g*x))
                wr[3]=max(wr[3],c1/(33.48*x))
print('max D/((1.9g+6.7)x), max ln(Wlow)-ln w, max (K1+2)/(1.14gx), max c1/(33.48x):',wr)
