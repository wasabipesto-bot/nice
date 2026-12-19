import math
for line in open("elines_1001_1e6.txt"):
    f=line.split(); b,x=int(f[1]),int(f[2]); m=b-1
    g=math.gcd(m,x*x)
    if m%4==2: continue
    r=(x**3//g)%m; u=r if r<=m//2 else r-m
    if (g,abs(u)) in ((3,6),(4,6)): print(line.strip(), "m=",m,"g=",g,"d=",math.gcd(m,x**3),"u=",u)
