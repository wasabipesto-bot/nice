"""PR 352 referee A: exact arithmetic for points (a), (c), (e), (g) and the mutants.
Integers and fractions only; square and cube roots compared through powers."""
from fractions import Fraction as Fr
from math import isqrt

out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))

# ---- (a) second derivative of h*b*g((A+j)/b) in j equals (h/b) * g''(x), x=(A+j)/b in [1/8,1]
# q=3/2, g=x^(3/2): g''=(3/4)x^(-1/2), decreasing; ends x=1: 3/4, x=1/8: (3/4)*sqrt(8) (square = 9/2)
# q=2/3, g=-x^(2/3) (sign flipped with h): g''=(2/9)x^(-4/3), decreasing; x=1: 2/9, x=1/8: (2/9)*16 = 32/9
lo, hi = Fr(1, 5), Fr(16)
say("(a) q=3/2: g''(1)=3/4 >= 1/5:", Fr(3, 4) >= lo, "; g''(1/8)^2 = 9/2 <= 16^2:", Fr(9, 2) <= hi**2,
    "; g''(1/8) = sqrt(9/2) ~ 2.1213")
say("(a) q=2/3: g''(1)=2/9 >= 1/5:", Fr(2, 9) >= lo, "; g''(1/8)=32/9 <= 16:", Fr(32, 9) <= hi)
say("(a) with mu=|h|/(5b), C=80: |F''| in [|h|/(5b), 16|h|/b]; true ranges [3/4, 2.1214]|h|/b and [2/9, 32/9]|h|/b: inside")
# smallest left end x0 of the domain on which [1/5,16] still holds (for the mutant b/16 <= A)
# q=2/3: (2/9) x^(-4/3) <= 16  <=>  x^4 >= (2/144)^3 = 1/72^3 ; x = 1/16: x^4 = 1/65536 >= 1/373248
say("(mutant b/16) q=2/3 at x=1/16: (2/9)^3*16^4 =", Fr(2, 9)**3 * 16**4, "<= 16^3 = 4096:", Fr(2, 9)**3 * 16**4 <= 4096,
    "; q=3/2 at x=1/16: (3/4)^2*16 =", Fr(9, 16) * 16, "<= 256: True")

# ---- (a) control: 320 b sqrt(mu) + 9/sqrt(mu) with mu=|h|/(5b), 1<=|h|<=T^2
# = sqrt(b) * (320 sqrt(|h|/5) + 9 sqrt(5/|h|)); with s = sqrt(|h|) in [1,T], convex in s: max at s=1 or s=T.
# Lean: b*sqrt(mu) <= sqrt(b)*T (since |h|/5 <= T^2) and sqrt(b mu) >= 1/3 (since |h|/5 >= 1/9): 320T+27 <= 347T <= 350T.
# Sharp: max over s in [1,T] of (320 s/sqrt5 + 9 sqrt5 / s)/T  <=  320/sqrt5 + 9 sqrt5 (attained at T=1).
# bound sqrt5 in [2236067/10^6, 2236068/10^6]
s5lo, s5hi = Fr(2236067, 10**6), Fr(2236068, 10**6)
assert s5lo**2 <= 5 <= s5hi**2
sharp_hi = 320 / s5lo + 9 * s5hi
say("(a) control: Lean constant 320+27 = 347 <= 350; sharp sup over T>=1, 1<=|h|<=T^2 of ratio/(T sqrt b) <=",
    float(sharp_hi), "(exact rational upper bound", sharp_hi.limit_denominator(1000), ")")
say("(mutant 350T^3 sqrt b) 2 * sharp constant =", float(2 * sharp_hi), "< 350: the mutant holds by the same route (room)")

# ---- (b) loss(T^2, 1/T) = 2/T + 1/T^2 + 8/(T^2 * (1/T)) = 10/T + 1/T^2 <= 11/T ; optimum over rho: rho = 2/T gives 8/T+1/T^2
for T in (1, 2, 3, 14, 100):
    def loss(D, rho):
        return 2 * rho + Fr(1, D) + 8 / (D * rho)
    l1 = loss(T * T, Fr(1, T)); l2 = loss(T * T, Fr(2, T))
    say(f"(b) T={T}: loss(T^2,1/T)*T = {l1*T} <= 11: {l1 <= Fr(11, T)};  loss(T^2,2/T)*T = {l2*T} (<= 9: {l2 <= Fr(9, T)})")

# ---- (c) first_level: 700T^3 sqrt b <= b/T  <=>  sqrt b >= 700 T^4 ; n <= b from n-1 <= 7b/8 and b >= 8
def nmax(b):  # b integer: A=b/8, n-1 <= 7b/8
    return (7 * b) // 8 + 1
for T in range(1, 16):
    b0 = (700 * T**4) ** 2
    nontriv = Fr(12 * b0, T) < nmax(b0)
    say(f"(c) T={T}: b0=(700T^4)^2={b0}; 12 b0/T < nmax(b0) = floor(7b0/8)+1: {nontriv}")
# for T<=13 never: 12b/T >= 12b/13 > 7b/8 + 1 as soon as 5b/104 > 1
say("(c) T<=13: 12/13 - 7/8 =", Fr(12, 13) - Fr(7, 8), "> 0, so 12b/T > 7b/8+1 for b > 104/5; first T is 14")
b14 = (700 * 14**4) ** 2
say("(c) smallest b where first_level beats n for some window:", b14, "=", f"{b14:.4e}", "(T=14, window A=b/8, n=7b/8+1)")
say("(c) at b14: 12b/14 =", Fr(12 * b14, 14), " nmax =", nmax(b14), " ratio", float(Fr(12 * b14, 14) / nmax(b14)))

# any_scale at its best T: smallest integer b with 11n/T + 700T^3 sqrt b < n, n = nmax(b)
def beats(b, T):
    n = nmax(b)
    # n - 11n/T > 700 T^3 sqrt b  <=>  (n(T-11))^2 > (700 T^4)^2 b   with T > 11
    lhs = n * (T - 11)
    return lhs > 0 and lhs * lhs > (700 * T**4) ** 2 * b
best = None
for T in range(12, 40):
    lo_, hi_ = 1, 10**17
    assert beats(hi_, T)
    while hi_ - lo_ > 1:
        mid = (lo_ + hi_) // 2
        if beats(mid, T):
            hi_ = mid
        else:
            lo_ = mid
    # not monotone at unit steps (floor in n); check steps of 8 above and doubling
    assert all(beats(hi_ + 8 * k, T) for k in range(0, 200)) and beats(2 * hi_, T)
    say(f"(c) any_scale T={T}: smallest b with bound < n at the longest window: {hi_} ({hi_:.4e})")
    if best is None or hi_ < best[1]:
        best = (T, hi_)
say("(c) any_scale best:", best, f"{best[1]:.4e}")

# ---- (e) linear control q=1, T=32, b=(700T^4)^2, A=b/8, indices through b
T = 32
b = (700 * T**4) ** 2
assert b % 8 == 0
A = b // 8
n = b - A + 1
say("(e) b =", b, " A = b/8 =", A, " n =", n, "; every phase A+j is an integer")
say("(e) arc a=0, l=1/4, f(integer)=1 (half-open [0,1/4)): count n, error 3n/4 =", Fr(3 * n, 4),
    " vs 12b/T =", Fr(12 * b, T), ":", Fr(3 * n, 4) > Fr(12 * b, T))
say("(e) same arc with f(integer)=0 (open (0,1/4)): count 0, error n/4 =", Fr(n, 4), " > 12b/T:", Fr(n, 4) > Fr(12 * b, T))
say("(e) arc l=1 with f(integer)=0: error n =", n, " > 12b/T:", n > Fr(12 * b, T))
say("(e) the hypothesis (700T^4)^2 <= b holds with equality:", (700 * T**4) ** 2 == b)

# ---- (g) check.py integer checks
ok = True
for p, d, k, value in ((3, 2, 16, 8), (2, 3, 8, 16)):
    ok &= value**d * 64**p == 64**d * k**p
say("(g) tie identities at b=64: 64*(16/64)^(3/2) = 8 and 64*(8/64)^(2/3) = 16 exactly:", ok)
nn = b - b // 8 + 1
say("(g) control inequality 3nT > 48b:", 3 * nn * T > 48 * b)
say("(g) five substitutions 2T^2*350T*(700T^4)*T == (700T^4)^2:",
    [2 * t**2 * 350 * t * (700 * t**4) * t == (700 * t**4) ** 2 for t in (1, 2, 13, 32, 100)])
say("(g) counts: sums 4 b x 2 q x 6 windows x 6 h =", 4 * 2 * 6 * 6, "; arcs 4 x 2 x 6 x (4 a x 4 l) =", 4 * 2 * 6 * 16)

# ---- mutants on the thresholds
# (700T^3)^2 <= b: large_scale step 700T^3 sqrt b <= b/T needs sqrt b >= 700T^4; at b=(700T^3)^2 it is 700T^3 sqrt b = b
for T in (2, 14):
    b = (700 * T**3) ** 2
    say(f"(mutant (700T^3)^2<=b) T={T}, b={b}: 700T^3 sqrt b = {700*T**3*isqrt(b)} vs b/T = {Fr(b, T)}: step fails")
# 6b/T: 11n/T with n up to 7b/8+1 already exceeds 6b/T
say("(mutant 6b/T) 11*(7/8) =", Fr(77, 8), "> 6: even with n <= 7b/8+1 the route cannot give 6b/T;",
    "with rho=2/T (loss <= 9/T) the same route gives 9b/T + b/T = 10b/T (room in 12)")
# 5n/T: best loss over rho with D=T^2 is 8/T + 1/T^2 > 5/T
say("(mutant 5n/T) min over rho of loss(T^2,rho) = 8/T + 1/T^2 > 5/T: route cannot give it")

print("\n".join(out))

# ---- (c)/(d) the record's four pieces: first T and b at which first_level (12b/T) beats n for the window of the piece
def piece(lo, hi):
    res = None
    for T in range(1, 200):
        b = (700 * T**4) ** 2
        k0 = -((-lo.numerator * b) // lo.denominator)      # ceil(lo*b)
        k1 = -((-hi.numerator * b) // hi.denominator)      # ceil(hi*b)
        n = k1 - k0
        if Fr(12 * b, T) < n:
            return T, b, n
pieces = [("fast left, t^2 in [1/4,4/9), q=3/2", Fr(1, 4), Fr(4, 9)),
          ("fast right, t^3 in [8/27,(199/200)^3), q=2/3", Fr(8, 27), Fr(199, 200)**3),
          ("slow left, t^3 in [1/8,8/27), q=2/3", Fr(1, 8), Fr(8, 27)),
          ("slow right, t^2 in [4/9,(199/200)^2), q=3/2", Fr(4, 9), Fr(199, 200)**2)]
for lab, lo_, hi_ in pieces:
    T, b, n = piece(lo_, hi_)
    print(f"(d) {lab}: length {float(hi_-lo_):.5f}; first T = {T}, b = (700T^4)^2 = {b} ({b:.4e}), n = {n}, 12b/T = {float(Fr(12*b,T)):.6e}")
