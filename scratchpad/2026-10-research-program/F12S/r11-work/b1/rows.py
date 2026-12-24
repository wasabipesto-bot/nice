from fractions import Fraction as Fr
w=[999,988,960,910,835,738,624,501,377,263,166,91,41,13,2]
def c(j):
    g=__import__('math').gcd(8,j); r=8//g
    return {2:Fr(708,1000),4:Fr(501,1000),8:Fr(354,1000)}[r]
def active(q,j):
    g=__import__('math').gcd(8,j); p=j//g
    return j!=8 and p%q==0
def C(q,t):
    s=Fr(0)
    for j in range(1,16):
        if active(q,j):
            M=min(Fr(1),(Fr(681*q,10*j*t))**2)
            s+=Fr(w[j-1],1000)*c(j)*M
    return s
def tails(J):
    W1=Fr(J+1)-Fr(15,8); W2=Fr(J+1)
    return Fr(19,100)/(2*(W1-1)*W1)+Fr(19,100)/(2*(W2-1)*W2)
rows=[(1,1,69,6,99),(1,71,175,4,34),(3,1,107,4,52),(3,109,173,4,21),(5,1,147,4,29),(7,1,157,4,20)]
avail=Fr(248191,10**6)-Fr(4866,10000)*Fr(357,1000)
print('avail',float(avail))
for q,tl,th,J,V in rows:
    B=V+1
    F=Fr(113,100)*Fr(7234,100)/B**2+tails(J)
    Cr=C(q,tl)
    size=q*q*V**3+J**3*th**2
    print(q,tl,th,J,V,'C',float(Cr),'F',float(F),'CF',float(Cr*F),'ok',Cr*F<avail-Fr(1,10**5),'size',size, size<2000000)
for q in [1,3,5,7]:
    th=max(r[2] for r in rows if r[0]==q)
    print('beyond',q,th+2,float(C(q,th+2)))
for q in [9,11,13,15]:
    print('q',q,float(C(q,1)))
