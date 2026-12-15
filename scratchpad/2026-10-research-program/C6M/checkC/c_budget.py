import math
c0 = math.pi/(4*(6-math.pi**2/4))
def row(k):
    p = 2.0**k - 1; m = (p-1)/2
    lb = 2/math.pi*(math.log(m)+0.5773+1/(2*m)) + c0
    T = lb*lb*(lb+0.1) + 0.4*lb*(lb+0.1) + (lb+0.1)**2/25
    EP = 6*lb*(lb+0.2)*math.sqrt(p); EN = 52*math.sqrt(p)*T
    marg = 13/4500*p - 34.75
    return lb, T, EP, EN, marg, marg/(EP+EN)
for k in (55, 56, 57, 61, 89, 127):
    lb, T, EP, EN, mg, r = row(k)
    print(k, "lbar %.2f T %.4g ErrP %.3g ErrN %.3g margin %.3g ratio %.4f" % (lb, T, EP, EN, mg, r))
bad = [k for k in range(57, 1001) if row(k)[5] < 1]
print("k in 57..1000 with ratio < 1:", bad, " min ratio", min(row(k)[5] for k in range(57, 1001)))
# tail: 0.0028*2^(k/2) >= 64*(0.45k)^3 at k=1000 (log form)
k = 1000; print("tail at 1000 (log2 lhs - rhs):", math.log2(0.0028)+k/2 - math.log2(64*(0.45*k)**3))
print("lbar <= 0.45k from k=", min(k for k in range(10, 2000) if (2/math.pi)*(k*math.log(2)+0.58)+0.23 <= 0.45*k))
