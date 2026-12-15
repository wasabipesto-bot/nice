# sup over v of sum_i |c(i-v)| and sum_i |c(s(i-v))|, s = m/b, c(u) = 2|cos(pi u)|/(pi|1-4u^2|)
import math
def c(u):
    if abs(abs(u)-.5) < 1e-12: return 0.5
    return 2*abs(math.cos(math.pi*u))/(math.pi*abs(1-4*u*u))
best1=best2=0
for s in (1.0, 1-1/2**30, 0.9999):
    for k in range(0, 1001):
        v = k/1000
        t1 = sum(c(i-v) for i in range(-3000, 3001))
        t2 = sum(c(s*(i-v)) for i in range(-3000, 3001))
        best1=max(best1,t1); best2=max(best2,t2)
    print("s=%.10f sup sum|c(i-v)|=%.5f (4/pi=%.5f) sup sum|c(s(i-v))|=%.5f" % (s,best1,4/math.pi,best2))
