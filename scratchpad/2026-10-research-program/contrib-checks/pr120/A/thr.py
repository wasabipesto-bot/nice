"""Referee A, PR 120: own exact re-computation of the threshold arithmetic.
Python standard library only; Fractions and integers; logs bounded rigorously."""
from fractions import Fraction as F
from math import ceil, floor

# ln 2 = 2*atanh(1/3) = sum 2/((2i+1) 3^(2i+1)); tail after n terms < first omitted term * 9/8
def ln2_bounds(n=30):
    s = sum(F(2, (2*i+1)*3**(2*i+1)) for i in range(n))
    tail = F(2, (2*n+1)*3**(2*n+1)) * F(9, 8)
    return s, s + tail
L2LO, L2HI = ln2_bounds()
assert L2LO > F(1, 2) and L2HI < F(694, 1000)
# pi bounds
PILO, PIHI = F(314159, 100000), F(314160, 100000)

def pow2_ge(x, rhs):
    """2^x >= rhs for rational x>0, rhs>0, exactly."""
    x = F(x); rhs = F(rhs)
    return F(2)**x.numerator >= rhs**x.denominator if rhs > 0 else True

def tests(B, delta, gamma, U, lnB_hi_factor):
    """Tests (1) at b = 2^B (B integer here). lnb upper bound = B*lnB_hi_factor."""
    t1 = B >= 192
    t2 = 2*B >= 5*U.bit_length()-5 if False else (F(2, 5)*B >= F(U).numerator.bit_length()-1)  # U=2^50 -> 50
    lnb = B*lnB_hi_factor
    t3 = pow2_ge((gamma-delta)*B, 2*(2+lnb))
    t4 = pow2_ge((F(1, 5)-3*delta)*B, F(2**20)*B*B)
    return t1, t2, t3, t4

gamma = F(47, 1000)
m = 45
c0 = F(9, m)
kappa = 20 + 5*c0
omega = 1 - kappa*gamma
print("c0", c0, "kappa", kappa, "omega", omega, "gamma<1/kappa", gamma < 1/kappa)
assert omega == F(13, 1000)
# U = ceil(max(2^(m+5)(m/45)^2, (A+k+6)/omega)); with A+k+6 <= .013*2^50 the max is 2^50
U = 2**50
assert F(13, 1000)*2**50/omega == 2**50
print("U = 2^50 when A+k+6 <= .013*2^50; .013*2^50 =", float(F(13,1000)*2**50))

rows = [(F(1, 1000), 192), (F(10, 1000), 256), (F(40, 1000), 2048)]
for delta, B0 in rows:
    r = tests(B0, delta, gamma, U, F(694, 1000))
    der = ((gamma-delta)*B0 >= 2, (F(1, 5)-3*delta)*B0 >= 4)
    print(f"delta={delta} B0={B0}: tests(.694)={r} derivative conds={der}")
    # first integer B satisfying the tests (true ln2 upper bound and with .694), ignoring the B>=192 floor
    for label, fac in (("true ln2", L2HI), (".694", F(694, 1000))):
        first = None
        for B in range(100, 5000):
            _, t2, t3, t4 = tests(B, delta, gamma, U, fac)
            if t2 and t3 and t4 and (gamma-delta)*B >= 2 and (F(1, 5)-3*delta)*B >= 4:
                # also check it stays true for the next 3000 integers (monotone check, sampled exactly)
                if all(all(tests(BB, delta, gamma, U, fac)[1:]) for BB in range(B, B+3000, 7)):
                    first = B; break
        print(f"   first integer B (no 192 floor), {label}: {first}")

# Monotonicity of (1) in real B >= B0 (log-derivatives):
# f3(B) = (g-d) B ln2 - ln(2(2+B ln2)); f3' = (g-d) ln2 - ln2/(2+B ln2) >= 0 iff (g-d)(2+B ln2) >= 1;
#   suffices (g-d) B ln2 >= 1, i.e. (g-d)B >= 1/ln2 < 2.
# f4(B) = (1/5-3d) B ln2 - 20 ln2 - 2 ln B; f4' = (1/5-3d) ln2 - 2/B >= 0 iff (1/5-3d) B >= 2/ln2 < 4.
assert 1/L2LO < 2 and 2/L2LO < 4
print("derivative conditions sufficient: 1/ln2 <", float(1/L2LO), " 2/ln2 <", float(2/L2LO))

# Section 2: divisor exponents, all m >= 45 (worst at m = 45 since 18.45/m, 8.775/m decrease).
cost = F(45**2, 5*32*192)  # m * log_T(m^(2^m)) upper bound
assert cost + 8 + F(205, 100)*F(9, 45) <= F(95, 100)*9
assert cost + 4 + F(975, 1000)*F(9, 45) <= F(475, 1000)*9
print("divisor: seed m*exp =", float(cost+8+F(205,100)*F(9,45)), "<= 8.55; lift", float(cost+4+F(975,1000)*F(9,45)), "<= 4.275")
# log2 m <= m/5 for m >= 45: at 45, 2^9 = 512 >= 45; derivative 1/(m ln2) < 1/5 for m >= 45
assert 2**9 >= 45 and F(1, 45)/L2LO < F(1, 5)
# absorption: .005 c0 U >= .001 2^50 for all m >= 45: .005*(9/m)*2^(m+5)*(m/45)^2 = 2^(m+5) m / 45000, increasing
assert F(5, 1000)*F(9, 45)*2**50 == F(1, 1000)*2**50
# affine exponent inequalities, c in (0, 1/5]: check both endpoints (affine in c)
def ex(c):
    X, Y0, R0 = 4+c, 6+F(3, 2)*c, 4+F(975, 1000)*c
    s, tau = F(5, 1000)*c, F(475, 1000)*c
    out = {}
    out['L^2<=T^(8+2.05c)'] = (2*X, 8+F(205, 100)*c)           # needs 2X + (4 absorbed) <=
    out['seed contradiction: .95c - R0 + s < -4'] = (F(95, 100)*c - R0 + s, F(-4))
    out['lift 4+.475c+s <= R0'] = (4+tau+s, R0)
    out['cube W: R0+s <= X'] = (R0+s, X)
    out['sq term1 4+R0/2+tau+s <= Y0'] = (4+R0/2+tau+s, Y0)
    out['sq term2 2+R0+tau+s <= Y0'] = (2+R0+tau+s, Y0)
    out['sq denom 2+R0/2+tau+s <= X'] = (2+R0/2+tau+s, X)
    out['100Lam/H: 4+s <= X'] = (4+s, X)
    out['slope both 3X+Y0 <= kappa'] = (3*X+Y0, 20+5*c)
    out['slope cube 2X+2Y0 <= kappa'] = (2*X+2*Y0, 20+5*c)
    out['slope none 5X <= kappa'] = (5*X, 20+5*c)
    return out
for c in (F(1, 10**9), F(1, 5)):
    for k_, (lhs, rhs) in ex(c).items():
        ok = lhs <= rhs if 'seed' not in k_ else lhs < rhs
        if not ok: print("FAIL", c, k_, lhs, rhs)
print("affine exponent table checked at c0 -> 0+ and c0 = 1/5")
print("  exact values at c0=1/5:", {k_: (str(a), str(b)) for k_, (a, b) in ex(F(1,5)).items()})

# Section 3 consequences (b >= 2^192, U <= b^(2/5), b^(1/5-3d) >= 2^20 B^2)
assert 64 + 4 + 1 <= 69  # d <= 4(16UB+1) = 64UB+4 <= 68UB, k <= U <= UB
assert F(69**2, 2**20) < F(1, 200)
print("69^2/2^20 =", float(F(69**2, 2**20)))
# blocks: floor(b/(3(5U+1))) - k >= b/(40U) when k <= U and b >= 25 U (U+1)+...; we show b/(15U+3)-1-U >= b/(40U)
# (25U-3)/(40U(15U+3)) >= 1/(25U) iff 25U^2 >= 195U, true; so suffices b/(25U) >= U+1, i.e. b >= 25U^2+25U;
# b/U^2 >= b^(1/5) >= 2^(192/5) > 2^38 > 50.
assert 25*U*U >= 195*U and 2**38 > 50
# contraction: product <= exp(-(b/(40U)) 2^-12 b^-3d) <= b^-4U iff b^(1-3d) >= 40*2^12*4 U^2 ln b
# U^2 <= b^(4/5) -> need b^(1/5-3d) >= 655360 ln b; have >= 2^20 B^2 = 2^20 (ln b)^2/ln2^2 >= 655360 ln b
assert F(2**20, 1)/(L2HI**2) * (192*L2LO) >= 655360
# pointwise contraction constant: loss >= (1/288) b^-3d >= 2^-12 b^-3d ; and N=b^(1-d)>=16 ordered-pair count
assert F(1, 288) >= F(1, 2**12)
bad = []
for N in range(16, 20001):
    lo, hi = -(-N//4), N//2
    cnt = 2*N*(hi-lo+1) - (hi*(hi+1)-(lo-1)*lo)
    if 8*cnt < N*N: bad.append(N)
print("ordered pairs with gap in [N/4,N/2] >= N^2/8 for 16<=N<=20000; failures:", bad[:10])
# asymptotically the count is ~ 2*sum_{N/4}^{N/2}(N-g) ~ (N/2)(5N/8)=5N^2/16 > N^2/8 (failure impossible for large N)
# tails: (2^13/omega) b^(k+1-U omega) < b^-A/2 given U omega >= A+k+6, 1/omega <= U <= b^(2/5): 2^14 b^(2/5) < b^5
assert 2**14 < 2**(192*F(23, 5))
# 2^11 b^(-3U+gamma(10+kappa U)) < b^-A/2: exponent <= -2U - omega U + 10 gamma < -2U + 1 ; 2U-1 >= A+... U >= A+6
# rational case: 4 pi b^(1+7U-D) <= b^-3U: D >= 16UB >= 10U+2 since B >= 192
assert 16*192 >= 10 + 2
# Section 4: eps <= 2*69^2/2^20 + (1+.01) 2^-192 < 1/50
eta_max = 2*F(69**2, 2**20)
print("eta max", float(eta_max), "eps < 1/50:", eta_max + (1+eta_max)*F(1, 2**192) < F(1, 50))
# the falling-factorial ratio: N in [1-x,1], Dn in [1-x,1], x=(d+k)^2/(2 min m) -> |ratio-1|<=2x<=eta=4x

# Section 5: local law constants
assert (PIHI**3)/2 + 1/(PILO**2) < 17
print("pi^3/2 + 1/pi^2 <", float(PIHI**3/2 + 1/PILO**2))
# Taylor: v|t|^3/6 + v^2 t^4/8 <= v|t|^3 iff v|t|/8 <= 5/6: v<=1/4,|t|<=pi
assert F(1, 4)*PIHI/8 <= F(5, 6)
assert F(1, 2) >= 2/PILO**2   # exp(-v t^2/2) <= exp(-2 v t^2/pi^2)
# half sizes at B=256, delta=.01: 2 b^-.01 <= (b-1)/(2b) <=> 2^(2.56) >= 4b/(b-1)
B = 256; b = 2**B
assert pow2_ge(F(256, 100), F(4*b, b-1))
# peak: 2/sqrt(2 pi) >= .797 <=> 2/pi >= .797^2
assert 2/PIHI >= F(797, 1000)**2
# gaussian factor exp(-1/(2 sigma^2)) >= 1 - 1/(2 sigma^2) >= 1 - 5/(2b)  (sigma^2 >= b/5), |t - bp| <= 1
# error: sqrt(b)*((40+4d)/sigma^2 + b^-3) <= (200+20d)/sqrt b + b^-5/2, d <= 64UB+4
d_max = 64*U*B + 4
err = F(200 + 20*d_max, 2**(B//2)) + F(1, 2**(5*B//2))
print("scaled local error at B=256 <=", float(err))
lower = F(797, 1000)*(1-F(5, 2*b)) - err
print(".79 margin at B=256: lower bound", float(lower), ">= .79:", lower >= F(79, 100))
# smallest B (integer, delta optimised over a grid) at which the half-count argument works with gamma=.047, m=45
best = None
for BB in range(150, 400):
    for dn in range(1, 47):
        dl = F(dn, 1000)
        if not (dl < gamma): continue
        bb = 2**BB
        if not (dl*BB >= 2 + F(1, 1000)): continue  # 2 b^-d <= (b-1)/(2b), as log2(b/(b-1)) < 1/1000
        if not (BB >= 192): continue
        t = tests(BB, dl, gamma, U, L2HI)
        if all(t) and (gamma-dl)*BB >= 2 and (F(1,5)-3*dl)*BB >= 4:
            dd = 64*U*BB+4
            e = F(200+20*dd, 2**(BB//2))  # conservative for odd BB
            if F(797,1000)*(1-F(5,2*bb)) - e - F(1, 2**(2*BB)) >= F(79,100):
                best = (BB, dl); break
    if best: break
print("smallest integer log2 b with some delta (grid 1e-3) making the .79 argument work, m=45, gamma=.047:", best)
