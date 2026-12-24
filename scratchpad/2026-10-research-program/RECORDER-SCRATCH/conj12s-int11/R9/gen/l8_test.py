# l8 (builder N): numeric checks of the constants used in B3 round_caps / B4 short_line (floating point)
import math
w, h, a = 0.07, 0.029999, 0.5 - 1e-9
Y = 1 / (2 * math.pi**2 * a**2)
def x(j):
    return abs(math.sin(math.pi*w*j)*math.sin(math.pi*h*j))/(math.pi**2*h*j*j) if j else w
def Yc(i):
    t = 2*a*i
    return (1 - math.sin(math.pi*t)/(math.pi*t))/(math.pi**2*a*i*i)
# envelopes used
assert all(x(j) <= min(w, 1/(math.pi*j), 1/(math.pi**2*h*j*j)) + 1e-15 for j in range(1, 20000))
assert all(Yc(i) <= Y/i**2 + 1e-15 for i in range(1, 20000))
# tail k > 128 with sqrt(k) multiplier, x <= 1/(pi k N), Y <= Y/(kL)^2: Y/(pi N L^2) * sum k^{-5/2}
t = sum(k**-2.5 for k in range(129, 2_000_000)) + (2/3)*2_000_000**-1.5
print("sum_{k>=129} k^-5/2 =", t, " bound used 1/(11*128) =", 1/(11*128), " line7 tail 4/(3*128*11) =", 4/(3*128*11))
assert t <= 1/(11*128) <= 4/(3*128*11)
s3 = sum(math.sqrt(k)/k**2 for k in range(1, 2_000_000)); print("sum k^-3/2 =", s3, "<= 3")
s4 = sum(k**-3 for k in range(1, 2_000_000)); print("sum k^-3 =", s4, "<= 5/4 < 7/5")
# far directions: actual line sums at L or N = 33, r = 1 (worst: gcd(k,1)=1 -> use sqrt k version as upper)
for (L, N) in [(33, 1), (1, 33), (33, 33)]:
    s = 2*sum(math.sqrt(k)*x(k*N)*Yc(k*L) for k in range(1, 20000))
    print(L, N, "2*sum sqrt(k) x Y =", s, " far bounds:", 2*w*Y*3/33**2, 2*Y*1.4/(math.pi**2*h*33**2))
# Tw m >= m/20 - 3
for m in [10**9, 10**9+1, 10**9+9, 10**9+10, 1234567891, 10**12+7]:
    Tw = ((m + 9)//10 - 5)//2
    assert Tw >= m/20 - 3, m
print("Tw ok; w+h =", w+h, "< 1/10 - 5/16e6 =", 0.1 - 5/16e6)
