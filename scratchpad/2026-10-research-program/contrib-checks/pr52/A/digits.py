# exact digit check of the formulas used in ends52.c (dump mode is re-implemented here in Python, then compared to
# long division / b-adic expansion). Usage: python3 digits.py j
import sys, random
j=int(sys.argv[1]); m=4*3**j; b=m+1; E=-(-888*m//10000)
def badic(num, den, K):  # first K digits of the b-adic expansion of num/den (gcd(den,b)=1)
    v=num*pow(den,-1,b**K)%b**K; return [(v//b**i)%b for i in range(K)]
def frac(num, den, K):   # digits after the point of num/den in [0,1): digit i>=1
    out=[]; r=num%den
    for i in range(K): r*=b; out.append(r//den); r%=den
    return out
def digit(R): return (b*R)//m**3
bad=0; cnt=0
xs=random.Random(5).sample(range(1,m),min(m-1,60))
for x in xs:
    s=x*x%m; q2=x*x//m; X=x**3; K=min(E+2,300)
    lo2=badic(x*x,m*m,K); hi2=frac(x*x,m*m,K); lo3=badic(-X,m**3,K); hi3=frac(X,m**3,K)
    for p in range(2,K):
        N=((p+1)*s-q2-1)%m; y=N+(N>=s); bad+=y!=lo2[p]
        N=(q2+(p-1)*s)%m; y=N+(N+s>=m); bad+=y!=hi2[p-1]; cnt+=2
    for jj in range(0,K):
        R=X*pow(b,-jj-1,m**3)%m**3; bad+=digit(R)!=lo3[jj]; cnt+=1
    for jj in range(1,K):
        R=X*pow(b,jj-1,m**3)%m**3; bad+=digit(R)!=hi3[jj-1]; cnt+=1
print("j",j,"m",m,"digits compared",cnt,"mismatches",bad)
