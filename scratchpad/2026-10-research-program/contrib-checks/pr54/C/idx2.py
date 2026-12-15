import sys; sys.path.insert(0,'.')
from hits import square_digit
m=288;b=289;Lr=58
for a,c,u in ((5,7,30),(283,101,25),(7,5,20)):
    v=Lr-u; n=a*(b**u-1)//m*b**v+c*(b**v-1)//m
    t=n*n; d=[]
    while t: d.append(t%b); t//=b
    print(a,c,[p for p in range(0,v) if d[p]!=square_digit(m,c,p,-1)], "v=",v)
