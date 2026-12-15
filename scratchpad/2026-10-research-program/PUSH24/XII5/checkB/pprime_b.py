import math
def ok(a,m):
    b=m+1; t=(a*m-6)/2; eps=8/b**3
    rho=math.sqrt(m)/t; M=2*b/t-0.5
    if 0.5-eps-rho*M<=0: return False,0,0
    lb=2*(0.5-eps-rho*M)/(1+2/b)+rho
    tgt=1/(t*t*math.sin(math.pi/(2*t))**2)
    return lb>tgt, lb, tgt
for a,th in ((3/40,22026351),(1/10,6880923)):
    lo,hi=1000,10**9
    while hi-lo>1:
        mid=(lo+hi)//2
        if ok(a,mid)[0]: hi=mid
        else: lo=mid
    print(a,"least m",hi,"stated",th, ok(a,th), ok(a,th-1), "m/(am-6)=",th/(a*th-6))
    # monotonicity spot check on a grid above
    print(all(ok(a,int(th*(1+k/50.)))[0] for k in range(0,500)))
