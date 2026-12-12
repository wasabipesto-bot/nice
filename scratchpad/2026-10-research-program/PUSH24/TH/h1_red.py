from fractions import Fraction as F
import math
L2U=F(6931471808,10**10); L2L=F(6931471803,10**10)
G={2:6,3:24,4:92}; N={2:28,3:166,4:848}
for d,g in G.items():
    n=N[d]; res=[]
    for k in range(2,6000):
        if not k*g <= (k-1)*(n*L2L+4): continue
        for j in range(0,4):
            q=F(math.ceil((n*L2U+4)*10**j),10**j)
            t=math.gcd(k*g,n*(k-1)); a=k*g//t; c=n*(k-1)//t
            # check q^a <= 2^c via logs first
            if a*math.log2(q) > c: continue
            if q.numerator**a <= 2**c*q.denominator**a:
                res.append((a*math.log2(max(q.numerator,q.denominator)) ,k,j,str(q),a,c,t)); break
    res.sort()
    print(d,res[:3])
print('--- least k with reduced size <= 2000 bits')
def Dpar(e,f,k,n,ap=0,k0=1,A=1):
    L=n; k2=(k+1)//L+1; m=2*(ap+k0+2*A+2*k2+7)
    K1=e*k*m+ap+1; K2=f*k*m+k0+1; Y=2*(k-1)*m+ap+k0+2*A+4
    return K1+2*K1+K2+A+Y+2
EF={2:(2,4),3:(10,14),4:(42,50)}
for d,g in G.items():
    n=N[d]
    for k in range(2,6000):
        if not k*g <= (k-1)*(n*L2L+4): continue
        hit=None
        for j in range(0,4):
            q=F(math.ceil((n*L2U+4)*10**j),10**j)
            t=math.gcd(k*g,n*(k-1)); a=k*g//t; c=n*(k-1)//t
            if a*math.log2(q) <= c and q.numerator**a <= 2**c*q.denominator**a and a*math.log2(max(q.numerator,q.denominator))<=2000:
                hit=(k,j,str(q),a,c); break
        if hit: print(d,hit,'D(k)=',Dpar(*EF[d],hit[0],n)); break
for d,k in [(2,70),(3,913),(4,2968),(2,40),(3,328),(4,1091),(2,4),(3,4),(4,4)]:
    print('D at d=%d k=%d b=2^%d: %d'%(d,k,N[d],Dpar(*EF[d],k,N[d])))
