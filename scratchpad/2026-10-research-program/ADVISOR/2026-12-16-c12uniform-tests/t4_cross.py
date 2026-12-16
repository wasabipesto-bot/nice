"""t4: cross-end collision claim: first high cube digits of (a/m)^3 and low square digits of c^2/m^2 (b-adic), c=m-2."""
import sys
for b in map(int,sys.argv[1:]):
    m=b-1; P=m//4
    # recover n,z: a = 2z with 7P = z^2+z+1
    import math
    z=(-1+math.isqrt(1-4*(1-7*P)))//2; assert z*z+z+1==7*P
    a=2*z; c=m-2
    hi=[ (a**3*b**j//m**3)%b for j in range(1,6)]
    # low digits of c^2/m^2 b-adic: c^2 * inv(m^2) mod b^K
    K=60; BK=b**K; v=c*c*pow(m*m,-1,BK)%BK
    lo=[(v//b**k)%b for k in range(K)]
    t=14*(z-1)
    print(b,'a',a,'high cube digits',hi,'14(z-1)=',t,'pos in low square of c:',[k for k,y in enumerate(lo) if y==t], 'low sq first',lo[:6])
