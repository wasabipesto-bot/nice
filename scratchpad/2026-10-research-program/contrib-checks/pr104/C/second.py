# Referee C (pr104): own recomputation of the second test of progression-grid §4 at (g,d,Q,t) = (4,4,3,6), r = 3,
# parameters 10000*(w/g, p, c) = (830, 5100, 400). Own reading of §§1-4; not the contributed grid.py.
# Floating point with explicit tail bounds; the off-line extra is bounded from above by summing over ALL (i, j)
# (line points included), which can only lower the margin.
import math
M = 16_000_000
g, d, Q, t, r, L, N = 4, 4, 3, 6, 3, 1, 1
wg, p, c = 0.0830, 0.5100, 0.0400
w = wg * g
h = 0.099999 * g - w
a = (1 - p - c) / g - 0.00001
f = min(0.049999 / Q, a / t, (a - (1 - 0.099999 * t) / (2 * Q)) / (2 * t))
B = math.gcd(Q, t)
em = d * B // math.gcd(d, B)            # lcm(d, B)
ep = math.gcd(d * B * B, g * Q * t)
S = math.sqrt(M / em) / (f * M - 1)
b0 = 1 / (4 * math.sqrt(f * M - 1))
s = S - b0
alpha = (1 - 0.099999 * t)  # for the record
J0 = 2_000_000
def xj(j): return abs(math.sin(math.pi * w * j) * math.sin(math.pi * h * j)) / (math.pi ** 2 * h * j * j)
def yi(i): return abs(math.sin(math.pi * p * i) * math.sin(math.pi * c * i)) / (math.pi ** 2 * c * i * i)
U1 = 0.0; V = 0.0; Ax = 0.0; Ay = 0.0
for j in range(1, J0 + 1):
    x = xj(j); y = yi(j)
    U1 += 2 * x; V += 2 * y
    kx = math.sqrt(ep * r * L * j / M) - s / 2
    ky = math.sqrt(ep * r * N * j / M) - s / 2
    if kx > 0: Ax += 2 * x * kx
    if ky > 0: Ay += 2 * y * ky
# tails beyond J0: x_j <= 1/(pi^2 h j^2); sum_{j>J0} 1/j^2 <= 1/J0; sum sqrt(j)/j^2 <= 2/sqrt(J0)
tU = 2 / (math.pi ** 2 * h * J0); tV = 2 / (math.pi ** 2 * c * J0)
tAx = 2 * math.sqrt(ep * r * L / M) * 2 / (math.pi ** 2 * h * math.sqrt(J0))
tAy = 2 * math.sqrt(ep * r * N / M) * 2 / (math.pi ** 2 * c * math.sqrt(J0))
U1u, Vu, Axu, Ayu = U1 + tU, V + tV, Ax + tAx, Ay + tAy
base = S * ((w + U1u) * (p + Vu) - w * p)
extra = (p + Vu) * Axu + (w + U1u) * Ayu
# line, first bound: wp - 2 sum_k x_{kN} y_{kL} sqrt(gcd(k,r)/r); remaining tail beyond K0 bounded
K0 = 2_000_000
ls = 0.0
for k in range(1, K0 + 1):
    ls += xj(k * N) * yi(k * L) * math.sqrt(math.gcd(k, r) / r)
ls += 1 / (math.pi ** 4 * h * c * (L * N) ** 2) / (3 * K0 ** 3)
line1 = w * p - 2 * ls
line2 = w - (1 - p) * math.ceil(N * (w + h)) / N
line = max(line1, line2)
print("w=%.6f h=%.6f a=%.6f f=%.7f fM=%.1f e-=%d e+=%d S=%.7f b0=%.7f s=%.7f" % (w, h, a, f, f * M, em, ep, S, b0, s))
print("U1=%.7f V=%.7f Ax=%.7f Ay=%.7f (tails %.2e %.2e %.2e %.2e)" % (U1u, Vu, Axu, Ayu, tU, tV, tAx, tAy))
print("base=%.7f extra(upper, line points included)=%.7f line1=%.7f line2=%.7f" % (base, extra, line1, line2))
print("margin = line - base - extra = %.7f" % (line - base - extra))
