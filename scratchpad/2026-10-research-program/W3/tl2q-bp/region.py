# region.py (tl2q-bp, leg 2): continuum budget of the parity-tilt scheme of section 8.
# State (y, k0, k1): depth y = j/q, list densities k0 (evens), k1 (odds). Usable a = amax(yeff), yeff = y + (k0+k1)/2,
# amax = largest a with phi(yeff, a) <= PHI. Tilted mean xbar = 2y(1-k0)/(2-k0-k1); thresholds
# x+ = y + (a - k0 + k1)/2, x- = y - (a + k0 - k1)/2; per-letter gains g- = ln((1-k0-x-)/(1-k0-xbar)),
# g+ = ln((1-k1-2y+x+)/(1-k1-2y+xbar)); rates dk_pi/d(-y) = ln2*K/g, K = 1 + 2 log2(1/(1-yeff)).
# Reachable set from (y1,0,0) down to y = 0 under any mixture of the two moves; prints whether it stays usable.
import sys, math
PHI=float(sys.argv[2]) if len(sys.argv)>2 else 0.49
def phi(y,a): return (1-y+a/2)*(y+a/2)/(1-y-a/2)**2
def amax(ye):
    if ye>=1/3 or phi(ye,0)>=PHI: return None
    lo,hi=0.0,2.0
    for _ in range(60):
        m=(lo+hi)/2
        if 1-ye-m/2>0 and phi(ye,m)<=PHI: lo=m
        else: hi=m
    return lo
def rates(y,k0,k1):
    ye=y+(k0+k1)/2; a=amax(ye)
    if a is None: return None
    xb=2*y*(1-k0)/(2-k0-k1); xp=y+(a-k0+k1)/2; xm=y-(a+k0-k1)/2
    K=1+2*math.log2(1/(1-ye))
    out=[]
    # minus event (list in evens): only exists if xm>0 (else no node is bad-minus)
    if xm>0:
        if xm>=xb: return None
        gm=math.log((1-k0-xm)/(1-k0-xb)); out.append(math.log(2)*K/gm)
    else: out.append(0.0)
    if xp<min(2*y,1-k0):
        if xp<=xb: return None
        gp=math.log((1-k1-2*y+xp)/(1-k1-2*y+xb)); out.append(math.log(2)*K/gp)
    else: out.append(0.0)
    return out
def run(y1,steps=400,grid=200):
    h=y1/steps; pts={(0,0)}
    y=y1
    for s in range(steps):
        new=set(); worst=None
        for (i0,i1) in pts:
            k0,k1=i0/grid,i1/grid
            r=rates(y,k0,k1)
            if r is None: return (False,y,k0,k1)
            for (d0,d1) in ((r[0]*h,0),(0,r[1]*h),(r[0]*h/2,r[1]*h/2)):
                new.add((min(grid*2,math.ceil((k0+d0)*grid)),min(grid*2,math.ceil((k1+d1)*grid))))
        pts=new; y-=h
        if len(pts)>4000:
            pts=set(sorted(pts,key=lambda p:-max(p[0]-p[1],p[1]-p[0],0)-0.001*(p[0]+p[1]))[:4000])
    m=max(pts,key=lambda p:p[0]+p[1])
    return (True,0.0,m[0]/grid,m[1]/grid)
y1=float(sys.argv[1])
print(y1, PHI, run(y1))
