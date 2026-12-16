import sys, random; sys.path.insert(0,'.')
from rbz import is_prime
random.seed(16)
def nextprime(n):
    while not is_prime(n): n+=1
    return n
L=[]
taus=[1,-1,2,-2,3,-3,4,-4,6,8,-8,9,-9,12,16,-16]
# resonant type I: N = 4 tau q D - w, m = D N
for _ in range(150):
    t=random.choice([1,2,3,4]); q=random.choice([1,2,3]); w=random.choice([v for v in range(-4*t,4*t+1) if v!=0])
    Dmin=(2*(4*t+2)**2+abs(w))//(4*t*q)+1; D=random.randint(Dmin,Dmin*3)
    N=4*t*q*D-w; m=D*N
    if m<=250000: L.append((m,q,[t,-t]))
# resonant type H: N = tau q D - w, qD odd
for _ in range(150):
    t=random.choice([1,2,3]); q=random.choice([1,3]); w=random.choice([v for v in range(-2*t,2*t+1) if v!=0])
    Dmin=(2*(4*t+2)**2+abs(w))//(t*q)+1; D=random.randint(Dmin,Dmin*2)|1
    N=t*q*D-w; m=D*N
    if m<=250000: L.append((m,q,[t,-t]))
# translation: N = 4 tau q D / k
for _ in range(80):
    t=random.choice([1,2]); q=random.choice([1,2]); D=random.randint(20,60)
    for k in (1,2,4):
        if (4*t*q*D)%k==0:
            N=4*t*q*D//k
            if N>=2*(4*t+2)**2 and D*N<=250000: L.append((D*N,q,[t,-t]))
# shapes: G*P1*P2 balanced, G*p1*P, G*P^2, prime powers, 2^e*H, 3^f*W
for _ in range(120):
    G=random.choice([1,2,3,4,6,8,9,12,16,18,24,27,36]); sh=random.choice(['bal','p1P','P2','pp'])
    if sh=='bal':
        a=nextprime(random.randint(30,200)); c=nextprime(a+random.randint(1,40)); m=G*a*c
    elif sh=='p1P':
        a=random.choice([5,7,11,13]); c=nextprime(random.randint(500,5000)); m=G*a*c
    elif sh=='P2':
        a=nextprime(random.randint(20,140)); m=G*a*a
    else:
        m=random.choice([2**random.randint(10,17),3**random.randint(7,11),5**random.randint(5,7),7**random.randint(4,6)])
    if m<=250000: L.append((m,random.choice([1,2,3]),random.sample(taus,6)))
for m,q,ts in L: print(m,q,*ts)
