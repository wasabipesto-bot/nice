"""PR 118 referee A: every numerical margin of PROOF.md §§2-6 in exact rational / interval arithmetic.
Own code (check.py was read, not run). Standard library only. Run: python3 -I margins.py
For each inequality: both sides at k = 125 (as intervals where irrational), and the smallest k0 such that it
holds for all k0 <= k <= KMAX (with KMAX = 400). T enters only through T >= T0 = b^U; every T-inequality has the
form c * b^e <= T^eps (eps > 0), so the worst case is T = T0 and it is checked there in log2."""
from fractions import Fraction as F
from math import isqrt

U = 2**50
D = 16 * U
KMAX = 400

# ---- rigorous enclosures -------------------------------------------------------------
def ln2_interval():
    # ln 2 = 2 atanh(1/3) = sum 2/((2i+1) 3^(2i+1)); tail after n terms <= next term / (1 - 1/9)
    n = 40
    s = sum(F(2, (2*i+1) * 3**(2*i+1)) for i in range(n))
    nxt = F(2, (2*n+1) * 3**(2*n+1))
    return s, s + nxt * F(9, 8)

def atan_inv(x, n):  # partial sum of atan(1/x) with n terms
    return sum(F((-1)**i, (2*i+1) * x**(2*i+1)) for i in range(n))

def pi_interval():
    # Machin: pi = 16 atan(1/5) - 4 atan(1/239); alternating series bracket
    n = 30
    a_lo, a_hi = sorted((atan_inv(5, n), atan_inv(5, n+1)))
    c_lo, c_hi = sorted((atan_inv(239, n), atan_inv(239, n+1)))
    return 16*a_lo - 4*c_hi, 16*a_hi - 4*c_lo

L2 = ln2_interval()
PI = pi_interval()
assert L2[1] - L2[0] < F(1, 10**30) and PI[1] - PI[0] < F(1, 10**30)
assert F("0.6931471805599453") < L2[1] and L2[0] < F("0.6931471805599454")
assert F("3.141592653589793") < PI[1] and PI[0] < F("3.141592653589794")

def dec(x, n=12):
    return f"{float(x):.{n}g}"

def iv(lo, hi, n=12):
    return f"[{float(lo):.{n}g}, {float(hi):.{n}g}]"

def root_bracket(lo, hi, m, digits=12):
    """Decimal bracket [x, y] with x^m <= lo and y^m >= hi (lo <= hi positive rationals)."""
    def find(target, up):
        a, b_ = F(0), F(1)
        while b_**m < target:
            b_ *= 2
        for _ in range(60):
            c = (a + b_) / 2
            if c**m <= target:
                a = c
            else:
                b_ = c
        return b_ if up else a
    return find(lo, False), find(hi, True)

def G_iv(k):
    return 5 + F(64, 100) * k * L2[0], 5 + F(64, 100) * k * L2[1]

results = []

def record(sec, name, at125, holds_fn, ext):
    ks = [k for k in range(1, KMAX + 1) if holds_fn(k)]
    hold125 = holds_fn(125)
    # smallest k0 such that holds for all k in [k0, KMAX]
    k0 = None
    for k in range(KMAX, 0, -1):
        if holds_fn(k):
            k0 = k
        else:
            break
    fails = [k for k in range(100, 125) if not holds_fn(k)]
    results.append((sec, name, at125, hold125, k0, fails[-3:] if fails else [], ext))

# ---------------------------------------------------------------- §2
# (2a) 2^20 b^20 <= T^.001 at T = T0 = b^U (log2): 20 + 20k <= kU/1000
record("2", "(2a) 2^20 b^20 <= T^.001",
       "log2: 2520 <= 1.407e14", lambda k: 20 + 20*k <= F(k*U, 1000), "linear in k, positive slope; T-monotone")
# (2b) 1 + log(M^3) <= Lambda = b^3 with log M <= b log b
record("2", "(2b) 1 + 3 b ln b <= b^3",
       "1+3b*86.64 vs b^3", lambda k: 1 + 3 * 2**k * k * L2[1] <= 2**(3*k), "b^3 grows faster")
# (3) divisor exponents: tau(n) <= 2^(6*2^45) n^(1/45); log2 T >= kU
def cost(k):
    return F(6 * 2**45, k * U)
record("2", "(3a) 8.41/45 + 6*2^45/(kU) <= .19",
       f"{dec(F('8.41')/45 + cost(125))} <= 0.19", lambda k: F("8.41")/45 + cost(k) <= F(".19"), "cost decreasing in k")
record("2", "(3b) 4.195/45 + 6*2^45/(kU) <= .095",
       f"{dec(F('4.195')/45 + cost(125))} <= 0.095 (slack {dec(F('.095') - F('4.195')/45 - cost(125))})",
       lambda k: F("4.195")/45 + cost(k) <= F(".095"), "cost decreasing in k")
# the a+1 <= 64 p^(a/45) step: 45(j+1) <= 64*2^j for all j >= 0 (checked to j = 200; induction beyond: ratio)
assert all(45*(j+1) <= 64 * 2**j for j in range(200))
# §3 initial block. L^2 <= 4 T^8.40 <= T^8.41: 2 <= .01 log2 T
record("3", "L^2 <= 4T^8.40 <= T^8.41", "2 <= .01kU", lambda k: 2 <= F(k*U, 100), "monotone")
# coefficient: 10 + 16*(2 + 4 + 1 + 2) = 154 <= 256; then 256 b^3 T^.19 < T^.195: 8 + 3k < .005 kU
assert 10 + 16 * (2 + 4 + 1 + 2) <= 256
record("3", "initial: 256 Lambda T^.19 / R < T^-4  <=> 8+3k < .005kU", "383 < 7.0e14",
       lambda k: 8 + 3*k < F(5*k*U, 1000), "monotone")
# H >= R: floor(T^4.2) >= T^4.195  <=  T^4.2 - 1 >= T^4.195: true when T^.005 >= 2
record("3", "H = floor(T^4.2) >= R = T^4.195 (T^.005 >= 2)", "1 <= .005kU",
       lambda k: 1 <= F(5*k*U, 1000), "monotone")
# lifting: 27R/H < 1/2 with H >= T^4.2/2: 108 < T^.005
record("3", "lift: L^2|nu| <= 27R/H < 1/2  <=> 108 < T^.005", "log2 108 = 6.75 < 7.0e14",
       lambda k: 7 <= F(5*k*U, 1000), "monotone")
# lifting coefficients: 10 + 16*4 = 74 <= 100; 100 Lambda / H <= T^-4 / 2 <= 400 b^3 <= T^.2
assert 10 + 16*4 <= 100
record("3", "lift: 100 Lambda/L <= T^-4/2  <=  400 b^3 <= T^.2", "9+3k <= .2kU",
       lambda k: 9 + 3*k <= F(2*k*U, 10), "monotone")
record("3", "lift: 32 tau(r) Lambda^2 T^4 <= R  <=  32 b^6 <= T^.1 (tau<=T^.095)", "5+6k <= .1kU",
       lambda k: 5 + 6*k <= F(k*U, 10), "monotone")
# ---------------------------------------------------------------- §4
record("4", "cube: 6 b^3 R <= T^4.2 and 64 b^4 V <= T^4.2", "6+4k <= .005kU",
       lambda k: 6 + 4*k <= F(5*k*U, 1000), "monotone")
assert 1 + 8 + 2 <= 16  # d_h^2 <= (1 + 8 Lambda)/M + 2g/r <= 16 Lambda g / r (uses r <= M, Lambda >= 1)
# eps = 32 b (r T^2 + V)/(g M): 8 + 12 + 9 = 29 <= 32 (c q/(d M), 12 c V/(gM), 9 b V/(gM))
assert 8 + 12 + 9 <= 32
# H' >= 16/eta  <=  M >= 512 T^.095 b^1.5 T^2, M >= T^6.3: 9 + 1.5k <= 4.205 kU
record("4", "H' >= 16/eta  <=  512 b^1.5 T^2.095 <= T^6.3", "196.5 <= 5.9e17",
       lambda k: 9 + F(3, 2)*k <= F(4205*k*U, 1000), "monotone")
# eps <= eta/32  <=  32 * 1024 b^2.5 T^6.29 <= T^6.3
record("4", "eps <= eta/32  <=  2^15 b^2.5 <= T^.01", "327.5 <= 1.4e15",
       lambda k: 15 + F(5, 2)*k <= F(k*U, 100), "monotone")
# exponents
assert F(".095") + 4 + F("4.195")/2 == F("6.1925") and F(".095") + 2 + F("4.195") == F("6.290")
record("4", "square u: 512 b^4.5 T^4.1925 <= T^4.2", "9+4.5k <= .0075kU",
       lambda k: 9 + F(9, 2)*k <= F(75*k*U, 10000), "monotone")
record("4", "square radius: 512 b^3 * 1024 b b^1.5 T^6.29 <= T^6.30", "19+5.5k <= .01kU",
       lambda k: 19 + F(11, 2)*k <= F(k*U, 100), "monotone")
# ---------------------------------------------------------------- §5
def lnb(k):
    return k*L2[0], k*L2[1]
record("5", "(1 + ln b)/b <= .001", "87.6/2^125", lambda k: (1 + k*L2[1]) * 1000 <= 2**k, "decreasing")
record("5", "pi/b <= .001", "tiny", lambda k: PI[1] * 1000 <= 2**k, "decreasing")

def Jbound(k):
    """upper bound of J from the text, with exact intervals: (2/pi)(1+ln b) + 1 + 1/2 + (1+ln b)/b + pi/8 + pi/(4b)"""
    b = 2**k
    return 2/PI[0]*(1 + k*L2[1]) + 1 + F(1, 2) + (1 + k*L2[1])/b + PI[1]/8 + PI[1]/(4*b)

def col_ok(k):
    b = 2**k
    lhs = 2 + PI[1]/b + (1 + PI[1]/b) * Jbound(k)
    return lhs <= G_iv(k)[0]

def free_ok(k):
    b = 2**k
    lhs = 2 + PI[1]/b + (2 + PI[1]/b) * Jbound(k)
    return lhs <= 2*G_iv(k)[0]

b125 = 2**125
lhs_col = 2 + PI[1]/b125 + (1 + PI[1]/b125) * Jbound(125)
lhs_free = 2 + PI[1]/b125 + (2 + PI[1]/b125) * Jbound(125)
record("5", "column: 2 + pi/b + (1+pi/b) J <= G = 5 + .64 ln b",
       f"{dec(lhs_col)} <= {iv(*G_iv(125))}", col_ok,
       "slope (1+pi/b)(2/pi) <= .6376 < .64; intercept 4.535 < 5 for all k >= 14")
record("5", "free: 2 + pi/b + (2 + pi/b) J <= 2G",
       f"{dec(lhs_free)} <= {iv(2*G_iv(125)[0], 2*G_iv(125)[1])}", free_ok, "slope 1.2739 < 1.28")
# (10) intercepts: w2 <= 3 + 4/k + 12.6 lam <= 4 + 12.6 lam; w2 + w3 <= 7 + 10/k + 21 lam <= 8 + 21 lam
record("5", "(10) intercepts 4/k <= 1, 10/k <= 1", "0.08", lambda k: 10 <= k, "decreasing")
assert 3*F("4.20") + F("6.30") <= 21 and 2*F("4.20") + 2*F("6.30") <= 21 and 5*F("4.20") == 21
assert F("8.4") + F("12.6") == 21 and F("8.4") + F("10.5") == F("18.9")
# ---------------------------------------------------------------- §6 (11)
def g11(k, num=421, den=20):  # G^(num/den) <= b  <=>  G_hi^num <= 2^(den k)   (rigorous: use G_hi)
    return G_iv(k)[1]**num <= 2**(den*k)

def g11_lo_fails(k, num=421, den=20):  # certainly fails: G_lo^num > 2^(den k)
    return G_iv(k)[0]**num > 2**(den*k)

Glo, Ghi = G_iv(125)
r_lo, r_hi = root_bracket(Glo**421 / F(2**(20*125)), Ghi**421 / F(2**(20*125)), 20)
record("6", "(11) G^21.05 <= b, G = 5 + .64 ln b",
       f"G in {iv(Glo, Ghi, 15)}; G^21.05/b in {iv(r_lo, r_hi)}", g11,
       "proved in text: d/dk 21.05 ln(5+.64k ln2) < 21.05/k < ln 2 for k >= 31; I re-verify k <= 400 and the derivative bound")
# derivative argument: 21.05 * c/(5 + c k) < 21.05/k < ln2 for k >= 31 (c = .64 ln 2 > 0)
assert all(F("21.05")/k < L2[0] for k in range(31, 126)) and F("21.05")/30 > L2[0]
# contributor's majorant (5 + .64*.694 k)^421 < 2^(20k) at k = 125
maj = 5 + F(64, 100)*F(694, 1000)*125
m_lo, m_hi = root_bracket(maj**421 / F(2**2500), maj**421 / F(2**2500), 20)
results.append(("6", "contributor's majorant (5+.64*.694k)^21.05 <= 2^k", f"ratio {iv(m_lo, m_hi)}",
                maj**421 < 2**2500, None, [], "same derivative argument"))
# Variant: exponent 21 exactly (the least that the argument structurally needs) and a sharper G
r21_lo, r21_hi = root_bracket(Glo**21 / F(b125), Ghi**21 / F(b125), 1)
# ---------------------------------------------------------------- §6 tail
# 1 - 2^(-1/421) > 1/1024  <=>  2 * 1023^421 > 1024^421
record("6", "1 - 2^(-1/421) > 1/1024  <=> 2*1023^421 > 1024^421", "constant",
       lambda k: 2 * 1023**421 > 1024**421, "constant")
# shell constant: 2/T * 2^10 * G^10 * (2T)^(420/421) <= 2^12 b T^(-1/421): needs G^10 <= b and 2^(420/421) <= 2
# total 2^22 b^(1 - U/421) < b^-2  <=>  22 + k(1 - U/421) < -2k
record("6", "tail: 2^22 b^(1-U/421) < b^-2", "22 + 125(1-U/421) < -250",
       lambda k: 22 + k*(1 - F(U, 421)) < -2*k, "monotone")
# M >= b^((b-11)/5)/4 >= b^(6.3U): k(b-11)/5 - 2 >= 6.3 U k
record("6", "M >= b^((b-11)/5)/4 >= T0^6.30", "holds", lambda k: F(k*(2**k - 11), 5) - 2 >= F(63, 10)*U*k,
       "b grows")
# centres u <= b^(5U): Q = b^(4.2U); prefix p <= 2*ceil(4.2U)+1 <= 10U+1 < D; s <= 2 - 1 + 6.3U + 1... <= 7U+3 < D
I0 = -(-(42*U) // 10)
assert 2*I0 + 1 <= 10*U + 1 < D and 7*U + 3 < D
# suffix: s <= 3 - i + log_b W with W = b^(6.3U): s <= 2 + 6.3U <= 7U+3
record("6", "w_j >= (2b-7)/5 > 2D", "holds", lambda k: F(2*2**k - 7, 5) > 2*D, "linear in b")
record("6", "edge mass: 10 + 21U <= 21.05U", "10 <= .05U", lambda k: 10 + 21*U <= F(2105, 100)*U, "constant")
# phase error on interior: b^(7U - D - 1) = b^(-9U-1)
assert 7*U - D - 1 == -9*U - 1
record("6", "dyadic: 2 pi b^(1-9U) <= b^(-3U)", "holds", lambda k: 3 + k <= 6*U*k,  # log2: 2 pi < 8
       "trivial for k >= 1 (2pi b < b^(6U))")
# blocks: floor((w - 2D)/(5U+1)) >= b/(20U) for w >= ceil((2b-7)/5)
def blocks_ok(k):
    b = 2**k
    w = -(-(2*b - 7) // 5)
    if w <= 2*D:
        return False
    return F((w - 2*D) // (5*U + 1)) >= F(b, 20*U)
record("6", "blocks: floor((w-2D)/(5U+1)) >= b/(20U)", "holds", blocks_ok, "slope 2/(25U+5) > 1/(20U)")
# .96^(b/(20U)) <= exp(-b/(500U)): ln(1/.96) >= 1/25
# ln(25/24) >= 1/25: series ln(1+x) >= x - x^2/2 with x = 1/24
x = F(1, 24)
assert x - x**2/2 >= F(1, 25)
results.append(("6", "ln(1/.96) >= .04 (exp(-b/500U) step)", f"{dec(x - x*x/2)} >= .04", True, None, [], "constant"))
# exp(-b/(500U)) <= b^(-4U)  <=>  b >= 2000 U^2 ln b
record("6", "decay: b >= 2000 U^2 ln b", f"2^125 / (2000 U^2 * 125 ln2) = {dec(F(2**125) / (2000*U*U*125*L2[1]))}",
       lambda k: 2**k >= 2000 * U * U * k * L2[1], "b / ln b increasing")
record("6", "2 b^(-4U) <= b^(-3U); 2^11 b^(-2U) < b^(-2)", "holds", lambda k: k >= 1, "monotone")
record("6", "2D <= (b - 4D)/4  (12D <= b)", "holds", lambda k: 12*D <= 2**k, "monotone")

def central_lo(k):
    """rigorous lower bound of sqrt(2b/(pi(b+1)))(1 - 16D^2/(b-4D)) - 2 b^(-3/2)"""
    b = 2**k
    if b <= 4*D:
        return F(-1)
    q = F(2*b) / (PI[1] * (b + 1))           # lower bound of 2b/(pi(b+1))
    # rational lower bound for sqrt(q): isqrt on scaled
    S = 10**30
    sq_lo = F(isqrt(int(q * S * S)), S)
    fac = 1 - F(16 * D * D, b - 4*D)
    # 2 b^(-3/2) upper: b^(3/2) >= isqrt(b^3)
    err = F(2, isqrt(b**3))
    return sq_lo * fac - err

c125 = central_lo(125)
record("6", "central: sqrt(2b/(pi(b+1)))(1-16D^2/(b-4D)) - 2b^-1.5 > .79", f"lower bound {dec(c125, 15)}",
       lambda k: central_lo(k) > F(79, 100), "each factor increasing in b")
record("6", "text's sufficient form: 797(b-1)(b-32D^2) - 2000b > 790 b^2", "holds",
       lambda k: 797*(2**k - 1)*(2**k - 32*D*D) - 2000*2**k > 790 * 2**k * 2**k, "monotone")
assert 797**2 * 11 < 7 * 1000**2 and 22 * 7 > 0 and PI[1] < F(22, 7)

# ---------------------------------------------------------------- output
print("ln2 in", iv(*L2, 20), " pi in", iv(*PI, 20))
print()
print(f"{'sec':3} | {'inequality':62} | {'at k=125':60} | holds | k0 (all k in [k0,{KMAX}]) | fails at (100..124, last 3)")
for sec, name, at, h, k0, fails, ext in results:
    print(f"{sec:3} | {name:62} | {at:60} | {str(h):5} | {str(k0):5} | {fails}  || ext: {ext}")
print()
print("(11) status near the cutoff (rigorous):")
for k in range(118, 132):
    st = "holds" if g11(k) else ("FAILS" if g11_lo_fails(k) else "undecided")
    st21 = "holds" if g11(k, 21, 1) else ("FAILS" if g11_lo_fails(k, 21, 1) else "undecided")
    print(f"  k={k} 4|k={k % 4 == 0}:  G^21.05<=b {st};   G^21<=b {st21}")
print("G^21/b at 125 in", iv(r21_lo, r21_hi))
# sharper envelope constant G* = 2 + pi/b + (1+pi/b) Jbound (what the column bound proves) with exponent 21
print("sharper G* = column LHS, exponent 21 (what the structure needs at least):")
for k in range(119, 127):
    b = 2**k
    Gs = 2 + PI[1]/b + (1 + PI[1]/b) * Jbound(k)
    print(f"  k={k}: G*^21 <= b ? {Gs**21 <= b}   (G* = {dec(Gs)})")
