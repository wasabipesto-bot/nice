import sys
sys.argv=['x','100000']
src=open('t4.py').read().split("cases=[")[0]
exec(src)
for b,P,lab in [(8,lambda n:n**3-15*n*n+600,'n^3-15n^2+600'),(9,lambda n:2*n**4-n**3+1,'2n^4-n^3+1')]:
    print(min(P(n) for n in range(100000)))
    w,out=law(b,P,100000,[0,1,2,3,4,5]); print(lab,b,w,out)
