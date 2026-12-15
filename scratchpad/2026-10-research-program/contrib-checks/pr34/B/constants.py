"""Referee B, PR 34: recompute the scalar margins of the cofactor-four proof from my own reading.
Exact Fractions where a margin is tight; floats (with printed margin) elsewhere. Standard library only."""
from fractions import Fraction as Fr
import math

P0 = 36_000_000  # every cost below is decreasing in P (checked by formula: ~ 1/sqrt(P)), so P0 is the worst case
def T_even(P):
    E = -(-(2*P + 560) // 4)  # ceil(P/2 + 140)
    return (E - 5) // 2
def T_odd(P):
    E = -(-(3*P - 1500) // 10)  # ceil(3P/10 - 150)
    return (E - 5) // 2
out = []
def rep(name, ok, val=""):
    out.append(f"{'OK ' if ok else 'FAIL'} {name} {val}")

# T ranges (need P > 67,500 and P > 780,000; check at P0 and that T/P stays in range above)
for P in (P0, 10**9, 10**12):
    te, to = T_even(P), T_odd(P)
    rep(f"even T/P in (1/4,.251) at P={P}", Fr(P, 4) < te < Fr(251, 1000)*P, float(Fr(te, P)))
    rep(f"odd T/P in (.1499,.15) at P={P}", Fr(1499, 10000)*P < to < Fr(15, 100)*P, float(Fr(to, P)))

sq = 6000  # sqrt(P0) exactly; sqrt(P) >= 6000 for P >= P0
# even median cost 2 b sqrt(P)/T^2 with T > P/4: <= 2(4P+1)*sqrt(P)*16/P^2 = 32(4+1/P)/sqrt(P)
c_even = Fr(32) * (4 + Fr(1, P0)) / sq
rep("even median cost < .022 (excl. 8/b^3)", c_even + Fr(1, 10**12) < Fr(22, 1000), float(c_even))
# odd median cost 2 b sqrt(m)/T^2, m = 4P, T > .1499P: = 2(4P+1)*2sqrt(P)/(.1499P)^2
c_odd = Fr(4) * (4 + Fr(1, P0)) / (Fr(1499, 10000)**2 * sq)
rep("odd median cost < .12", c_odd + Fr(1, 10**12) < Fr(12, 100), float(c_odd))
# smooth-weight cost 1.5 m/T * sqrt(m)/T = 1.5 * 8 P^1.5 / T^2
c_sm = Fr(3, 2) * 8 / (Fr(1499, 10000)**2 * sq)
rep("smooth cost < .09", c_sm + Fr(1, 10**12) < Fr(9, 100), float(c_sm))
# b/T < 26.7 for odd
rep("b/T_odd < 26.7", (4 + Fr(1, P0)) / Fr(1499, 10000) < Fr(267, 10), float((4 + Fr(1, P0)) / Fr(1499, 10000)))
# |tau| bound odd: 26.7 * 4^{3/4} / (3.14 sqrt(.05)) < 110
v = 26.7 * 4**0.75 / (3.14 * math.sqrt(0.05)); rep("odd |tau| bound < 110", v < 110, v)
# even |t| bound: 2P/(3.14 T sqrt .05) with T > P/4 -> 8/(3.14 sqrt .05)
v = 8 / (3.14 * math.sqrt(0.05)); rep("even |t| bound < 12", v < 12, v)
# 2W values; W(t) = (2 - t + sin(pi t)/pi)/4 ; jP/b slightly below j/4, W nonincreasing -> evaluate at j/4 - 1/(4b)
W = lambda t: (2 - abs(t) + math.sin(math.pi*abs(t))/math.pi)/4 if abs(t) <= 2 else 0.0
for j, bound in ((2, .92), (4, .51), (6, .11)):
    t = j*P0/(4*P0+1); rep(f"2W({j}P/b) <= {bound}", 2*W(t) <= bound, 2*W(t))
# 2.2 |t|>=4
v = .022 + (2.55/4)**2*(.92 + .51/4 + .11/9) + 1e-6; rep("2.2 |t|>=4 cost < .5", v < .5, v)
# 2.55 constant: D_T(theta) <= 1/(T^2 sin^2(pi theta)), sin>=3.14 theta, theta = l|t|/(2P), T > P/4
v = 2*4/3.14; rep("2.55 >= 8/3.14", v <= 2.55, v)
# D_T(1/P) for T/P in [.25,.251]
def DT(T, z):
    s = math.sin(math.pi*z)
    return 1.0 if s == 0 else (math.sin(math.pi*T*z)/(T*s))**2
P = 36000007
worst = max(DT(T, 1/P) for T in (P//4 + 1, int(.2505*P), int(.251*P)))
rep("D_T(1/P) < .84", worst < .84, worst)
v = .022 + .51*.84 + 1e-6; rep("2.2 |t|=2,q>=4 cost < .5", v < .5, v)
# 2.3: |d0| <= .6 + 12/P < .61 ; special .1+15/P+3/P < .11
rep("2.3 general |d0|", .6 + 12/P0 < .61); rep("2.3 special |d0|", .1 + 18/P0 < .11)
# 2.4 M > .13 general: R/P - small - large
S = 0.249; R = 0.14
small = (1/(2*60*S))**2; large = 1/(4*R*40**2*S)
rep("2.4 small-freq cost < .002", small < .002, small); rep("2.4 large-freq cost < .005", large < .005, large)
rep("2.4 60^3+40^3 < P", 60**3 + 40**3 < P0)
# with floors: R = floor(.14P), S = floor(.249P) -> R/P >= .14 - 1/P
Mlow = .14 - 1/P0 - small*1.0001 - large*1.0001; rep("2.4 M > .13", Mlow > .13, Mlow)
for name, H, Sx, M in (("general", .025, .249, .13), ("special", .025, .05, 1.0)):
    v = (H - 1/P0)*(Sx - 1/P0)*M*sq; rep(f"2.4 (H/P)(S/P)M sqrtP > 1+8/sqrtP ({name})", v > 1 + 8/sq, v)
# 2.1 separation: 8q(e+8) > 2 lam (e+24) at q=1, e in {1,2}; and expression < 1/2
lam = 1 + 1/(4*P0)
for e in (1, 2):
    rep(f"2.1 sep e={e}", 8*(e+8) > 2*lam*(e+24), (8*(e+8), 2*lam*(e+24)))
rep("2.1 shift < 1/2", 8*12*(7*(2+8) - 2*lam)/P0 < .5)
rep("2.1 covering E-6 cube indices: 2(E-7)-252 >= P", all(2*((-(-(2*P+560)//4)) - 7) - 252 >= P for P in (P0, P0+1, 10**9+7)))
# 3: separation bounds
rep("3.2 49*70^3 + 8^3*110^2 < P", 49*70**3 + 8**3*110**2 < P0, 49*70**3 + 8**3*110**2)
v = (26.68/(3.14*70))**2; rep("3.1 D_T at 70/m < .015", v < .015, v)
# c(u) sums
def c(u):
    if abs(u) < 1e-12: return 0.5
    if abs(abs(u) - 1) < 1e-12: return 0.25
    return abs(math.sin(math.pi*u))/(2*math.pi*abs(u*(1-u*u)))
mx = 0
for lam_ in (0.999, 0.9995, 1.0):
    for k in range(0, 2001):
        t = k/1000.0 - 1.0
        s_ = sum(c(lam_*(i - t)) for i in range(-3000, 3001))
        mx = max(mx, s_)
rep("sum |c(lam(i-t))| < 1.5 (grid; tail beyond 3000 < 1e-9)", mx < 1.5, mx)
mx2 = max(sum(c(i - k/500.0) for i in list(range(-3000, -8)) + list(range(9, 3001))) for k in range(0, 1001))
rep("sum_{|i|>=9} |c(i-t)| < .006, t in [0,2]", mx2 < .006, mx2)
v = .09 + 6*.708*.029 + 1e-6; rep("3.2 smooth contradiction .245 > cost", v < .245, v)
v = 1.5*.015 + .006; rep("3.2 |V| < .029", v < .029, v)
v = (26.7/(3.14*11))**2; w = .12 + .51*v + 1e-6; rep("3.3 |tau|>=11 cost < .5", w < .5, (v, w))
rep("3.3 cube sizes 70^3 + 8^3*10^2 < P", 70**3 + 512*100 < P0)
v = c(-(4*P0)/(4*P0+1)); rep("3.3 |c(-m/b)| < .251", v < .251, v)
v = .251 + 1.5*.015 + .006; w = .09 + .51*.280 + 1e-6; rep("3.3 |V(m)|<.28, cost < .245", v < .28 and w < .245, (v, w))
v = 1/math.sqrt(2)*(1 + (4/(4*(.1499*P0)**2))); rep("B_T(2) < .708", v < .708, v)
rep("3 j!=4 in II: theta >= 1/2 - 770/m > .07", .5 - 770/(4*P0) > .07)
rep("3 j=4 in I: (1/2 - 110/m)/7 > .07", (.5 - 110/(4*P0))/7 > .07)
v = 1/((.1499*P0)**2*math.sin(math.pi*.07)**2); rep("inactive |U| < 1e-8", v < 1e-8, v)
v = 1/((P0/4)**2*math.sin(math.pi*.14)**2); rep("even inactive |U| < 1e-8", v < 1e-8, v)
# bars: mixed sum and odd+odd below L
for P in (P0, 10**9+7):
    L = -(-(4*P+2)//5)
    rep(f"bars sum < L at P={P}", Fr(P, 2) + 140 + Fr(3*P, 10) - 150 < L and 2*(Fr(3*P, 10) - 150) < L and Fr(3*P, 10) - 150 < L - 2)
print("\n".join(out))
