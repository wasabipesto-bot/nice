# Sanity check of the energy inequality in Lemma 3 (needs only 3HY < P):
#   E_w sum_{(h,l)!=0,|h|,|l|<=H} |nu_w(h,l)|^2 <= ((2H+1)^2-1)/Y + c^2 H(2H+1)/sqrt(P),  c = 2(1+b^-1/2)
# nu_w(h,l) = E_{y<Y} e((h x^2 + l x^3)/(P B)),  x = w + B y,  w uniform on [0,P).
import cmath, math, sys
b, r, m, H, Y = map(int, sys.argv[1:6])
P, B = b**r, b**m
assert 3*H*Y < P
tot = 0.0
N = P*B
for w0 in range(P):
    xs = [w0 + B*t for t in range(Y)]
    x2 = [xx*xx % N for xx in xs]; x3 = [pow(xx, 3, N) for xx in xs]
    for h in range(-H, H+1):
        for l in range(-H, H+1):
            if h == 0 and l == 0: continue
            v = sum(cmath.exp(2j*math.pi*((h*a + l*c) % N)/N) for a, c in zip(x2, x3)) / Y
            tot += abs(v)**2
lhs = tot / P
c = 2*(1 + b**-0.5)
rhs = ((2*H+1)**2 - 1)/Y + c*c*H*(2*H+1)/P**0.5
print("b r m H Y =", b, r, m, H, Y, " LHS =", lhs, " RHS =", rhs, " OK" if lhs <= rhs else " FAIL")
