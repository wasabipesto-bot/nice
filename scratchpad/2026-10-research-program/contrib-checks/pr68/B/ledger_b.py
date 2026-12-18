# Referee B, PR 68: own recomputation of the rows of PROOF.md §5 from XII15 §5 definitions.
# B0, B1 from the exact Fourier series of the trapezoids (XII15 §5: N terms + rigorous tails),
# Err(q,T) = sqrt(q)(7/m)^(1/4) B1 + sqrt(m) B0 / T at m = M = 2e17 (decreasing in m),
# plus support/plateau conditions with Fractions. Floats only for the series (margins are large).
import math
from fractions import Fraction as Fr

M = 2 * 10**17
NS = 200000

def coef(a, be, n):
    return abs(math.sin(math.pi * a * n) * math.sin(math.pi * be * n)) / (math.pi**2 * be * n * n)

def S(a, be):
    s0 = 0.0; sh = 0.0
    for n in range(1, NS + 1):
        c = coef(a, be, n)
        s0 += c; sh += math.sqrt(n) * c
    s0 = 2 * s0 + 2 / (math.pi**2 * be * NS)
    sh = 2 * sh + 4 / (math.pi**2 * be * math.sqrt(NS))
    return s0, sh

def B01(w, h, p, r):
    s0u, shu = S(w, h); s0p, shp = S(p, r)
    B0 = (w + s0u) * (1 - p + s0p) - w * (1 - p)
    B1 = shu * (1 - p + s0p) + (w + s0u) * shp
    return B0, B1

def err(q, Tfrac, B0, B1, m=M):
    T = math.floor(Tfrac * m) - 1  # conservative
    return math.sqrt(q) * (7 / m) ** 0.25 * B1 + math.sqrt(m) * B0 / T

rho = Fr(1, 1000); rho1 = Fr(1, 10000); Tf = Fr(1, 100000)
def d0_second(alpha, rh, U0, Q):
    pos = 1 - (alpha - 2 * rh - Fr(9, M)) * U0
    if pos < 0: pos = 0
    return 7 * (pos / (2 * Q) + Fr(U0, 2 * M) + Tf * U0)

def arc(alpha, g=7, m=M):
    E = -((-alpha.numerator * m) // alpha.denominator)  # ceil(alpha m)
    return Fr((E - 5) * g, m)

rows = []
# name, w,h,p,r, q, Tfrac, left-claim (millionths), d0, g, alpha for arc
a0 = Fr(26, 1000)
e1 = 1 / (400 * 0.0424)
lam = 0.026 * (1 - (math.pi**2 / 6) * e1**2) - (1 + (math.pi**2 / 4) * e1**2) / (3 * 0.026 * 80**2)
rows.append(("extraction", .45, .14, .25, .065, 1, 0.0424, 7 * a0, Fr(85, 1000), 7, lam))
rows.append(("long", .78, .024, .736, .024, 1, 0.00001, d0_second(Fr(115, 1000), rho1, 7, 1), Fr(115, 1000), 7, 1))
rows.append(("short U0=7 Q=3", .56, .03, .52, .026, 3, 0.00001, d0_second(Fr(85, 1000), rho, 7, 3), Fr(85, 1000), 7, 1))
rows.append(("short U0=7 Q>=4", .50, .09, .43, .05, 80, 0.00001, d0_second(Fr(85, 1000), rho, 7, 4), Fr(85, 1000), 7, 1))
# U0 >= 14: worst d0 at largest U0=400 (positive part 0 already at U0=14 since 14*.083>1)
d14 = max(d0_second(Fr(85, 1000), rho, U, Q) for U in (14, 400) for Q in (1, 80))
rows.append(("short 14<=U0<=400", .50, .09, .43, .05, 80, 0.00001, d14, Fr(85, 1000), 7, 1))
dcross = 392 * (Tf * M + 1) / M
rows.append(("cross g=1", .06, .024, .03, .02, 8, 0.00001, dcross, Fr(85, 1000), 1, 1))
rows.append(("cross g=4", .06, .024, .03, .02, 8, 0.00001, dcross, Fr(85, 1000), 4, 1))
dint = 245 * (Tf * M + 1) / M
rows.append(("interior", .50, .09, .43, .05, 1, 0.00001, dint, Fr(85, 1000), 7, 1))

print("lambda (extraction) =", lam)
cache = {}
for (name, w, h, p, r, q, Tfr, d0, alpha, g, lf) in rows:
    key = (w, h, p, r)
    if key not in cache: cache[key] = B01(w, h, p, r)
    B0, B1 = cache[key]
    E = err(q, Tfr, B0, B1)
    left = (w - p) * lf
    W, H, P_, R_ = (Fr(str(v)) for v in (w, h, p, r))
    sup = W + H <= arc(alpha, g)
    plat = P_ - R_ >= d0 + Fr(2 * g, M)
    shape = (0 < H <= W) and (0 < R_ <= P_) and W + H < 1 and P_ + R_ < 1
    print(f"{name:20s} B0={B0:.4f} B1={B1:.4f} left={left*1e6:9.1f} err={E*1e6:9.1f} ratio={left/E:6.3f} "
          f"support(w+h<=arc {float(arc(alpha,g)):.6f}):{sup} plateau(p-r={float(P_-R_):.4f} >= d0+2g/M={float(d0+Fr(2*g,M)):.6f}):{plat} shape:{shape}")

# span checks of the circuits
print("cross span 49*(.098-24/M) =", float(49 * (Fr(98, 1000) - Fr(24, M))), "> 4")
print("interior span 245*(.083-9/M) =", float(245 * (Fr(83, 1000) - Fr(9, M))), "> 7")
print("fit: 80*T <= .001m:", 80 * Tf <= rho, "; Q=1 T+1/2 <= .0001m:", Tf <= rho1)
print("(7/M)^(1/4) =", (7 / M) ** 0.25, " sqrt(M)=", math.sqrt(M))
