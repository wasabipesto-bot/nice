# Referee A, PR 114: every k-dependent inequality of half-353 PROOF.md §§1-6,
# exact rationals with rigorous enclosures of ln 2 and pi. Python stdlib only.
from fractions import Fraction as F
import math

# ---- rigorous enclosures -------------------------------------------------
def ln2_enclosure(terms=40):
    # ln 2 = 2 atanh(1/3) = 2 sum_{i>=0} 1/((2i+1) 3^(2i+1)); tail after n terms
    # <= 2/((2n+1) 3^(2n+1)) * 1/(1-1/9)
    s = F(0)
    for i in range(terms):
        s += F(2, (2*i+1) * 3**(2*i+1))
    tail = F(2, (2*terms+1) * 3**(2*terms+1)) * F(9, 8)
    return s, s + tail

def atan_inv_enclosure(n, terms=60):
    # alternating series for atan(1/n); partial sums bracket the value
    s = F(0)
    for i in range(terms):
        s += F((-1)**i, (2*i+1) * n**(2*i+1))
    nxt = F((-1)**terms, (2*terms+1) * n**(2*terms+1))
    return (min(s, s+nxt), max(s, s+nxt))

def pi_enclosure():
    a5 = atan_inv_enclosure(5); a239 = atan_inv_enclosure(239)
    lo = 16*a5[0] - 4*a239[1]; hi = 16*a5[1] - 4*a239[0]
    return lo, hi

L2 = ln2_enclosure(); PI = pi_enclosure()
assert L2[1] - L2[0] < F(1, 10**30) and PI[1] - PI[0] < F(1, 10**30)
assert F(1,2) < L2[0] and L2[1] < F(694,1000)
assert F(314,100) < PI[0] and PI[1] < F(22,7)

def sqrt_enclosure(x, bits=200):
    # x a positive Fraction; returns rational lo<=sqrt(x)<=hi
    scale = 1 << bits
    lo = F(math.isqrt(int(x * scale * scale)), scale)
    hi = lo + F(1, scale)
    assert lo*lo <= x <= hi*hi
    return lo, hi

def dec(x, n=12):
    return f"{float(x):.{n}g}" if abs(x) < 10**300 else f"~2^{x.numerator.bit_length()-x.denominator.bit_length()}"

out = []
def rec(name, where, lhs, rhs, holds, smallest, monotone):
    out.append((name, where, lhs, rhs, holds, smallest, monotone))

def smallest_k(pred, kmax=2000):
    # smallest k0 >= 1 such that pred(k) for every k0 <= k <= kmax
    last_bad = 0
    for k in range(1, kmax+1):
        if not pred(k): last_bad = k
    return last_bad + 1

K = 353; D = 4096

# (8) G^45 <= b, G = 6 + .91 ln b.  Upper enclosure of G suffices for "holds",
# lower enclosure for "fails".
def G_enc(k):
    return (6 + F(91,100)*k*L2[0], 6 + F(91,100)*k*L2[1])
def eight_holds(k):  return G_enc(k)[1]**45 <= F(2)**k
def eight_fails(k):  return G_enc(k)[0]**45 > F(2)**k
g = G_enc(K)
r_lo = g[0]**45 / F(2)**K; r_hi = g[1]**45 / F(2)**K
rec("(8) G^45 <= b, G=6+.91 ln b", "§4", f"G^45/b in [{dec(r_lo,15)}, {dec(r_hi,15)}]", "1",
    eight_holds(K), smallest_k(eight_holds), "proved: 45*.91*.694/(6+.632k) < 45/k < ln2 for k>=65")
# contributor's majorant (6+.91*.694 k)^45 < 2^k
maj = lambda k: (6 + F(91,100)*F(694,1000)*k)**45 < F(2)**k
rec("(8') majorant (6+.91*.694k)^45 < 2^k", "§4", dec((6+F(91,100)*F(694,1000)*K)**45/F(2)**K,15), "1",
    maj(K), smallest_k(maj), "same derivative argument")
fails_352 = eight_fails(352); fails_351 = eight_fails(351)
# exact boundary info
out.append(("(8) at 351, 352 fails?", "", str(fails_351), str(fails_352), None, None, None))

# (7) paired envelope sum: 2 + (sqrt2 + pi/b)((2/pi)(1+ln b) + 1) <= 6 + .91 ln b
def seven(k, factor):
    b = F(2)**k
    s2 = sqrt_enclosure(F(2))[1] if factor == 'pair' else F(2)
    c = s2 + PI[1]/b
    lnb_hi = k*L2[1]; lnb_lo = k*L2[0]
    if factor == 'pair':
        rhs_lo = 6 + F(91,100)*lnb_lo
    else:
        rhs_lo = 2*(6 + F(91,100)*lnb_lo)
    # LHS increasing in ln b; slope must be checked: compare at the same ln b
    # LHS(x) = 2 + c((2/pi)(1+x)+1), RHS(x) = A + B x; check both at x in [lnb_lo,lnb_hi]
    lhs_hi = 2 + c*((2/PI[0])*(1+lnb_hi) + 1)
    return lhs_hi, rhs_lo
for fac in ('pair', 'free'):
    pr = lambda k, f=fac: seven(k, f)[0] <= seven(k, f)[1]
    l, r = seven(K, fac)
    rec(f"(7) envelope column sum [{fac}]", "§4", dec(l), dec(r), l <= r, smallest_k(pr, 400),
        "slope (sqrt2+pi/b)*2/pi <= .91 resp. (2+pi/b)*2/pi <= 1.82; intercepts fixed")
# 1/sin x <= 1/x + 1 on (0, pi/2]: x(1+x) <= 6 at x = pi/2
x = PI[1]/2
rec("1/sin x <= 1/x+1 needs x(1+x)<=6 at pi/2", "§4", dec(x*(1+x)), "6", x*(1+x) <= 6, "-", "constant")

# §5: I = ceil(log_b Q_T) <= 5 + 8 log_b T  <=> 2^28 <= b
rec("I <= 5+8log_bT: 2^28 <= b", "§5", "28", f"k={K}", 28 <= K, 28, "monotone")
# s <= 7 - i + 12 log_b T  <=> 3*2^44 <= b  (2V+1 <= 3V, V>=1)
rec("s <= 7-i+12log_bT: 3*2^44 <= b", "§5", dec(F(3*2**44)), "b", 3*2**44 <= 2**K, smallest_k(lambda k: 3*2**44 <= 2**k), "monotone")
# W_T b^{1-i} >= 1: Q_T <= W_T, always
# (10) w2 <= 5+86/k+24L <= 6+24L needs 86 <= k ; w2+w3 <= 8+40L needs 140 <= k
rec("(10) 86/k <= 1", "§5", "86", "k", 86 <= K, 86, "monotone")
rec("(10) 140/k <= 1", "§5", "140", "k", 140 <= K, 140, "monotone")
# (11): 2^19 b^{-102/45} < b^{-2} <=> 19*45 < 12 k
rec("(11) 2^19 b^(-102/45) < b^-2", "§6", "19*45=855", f"12k={12*K}", 19*45 < 12*K, smallest_k(lambda k: 19*45 < 12*k), "monotone")
# geometric tail: 1 - 2^{-1/45} > 1/128  <=> 2*127^45 > 128^45
rec("1-2^(-1/45) > 1/128", "§6", dec(F(128**45, 2*127**45),15), "1 (ratio <1 needed)", 2*127**45 > 128**45, "-", "constant")
# 2*2^10*2^{44/45} <= 2^12 trivially (2^{44/45} < 2)
# long word: b^{(w2-3)/2}/4 > 2^41 b T0^12 with (w2-3)/2 >= (b-11)/5
lw = lambda k: k*(2**k - 11) > 5*(43 + k*1537)
rec("both covered at T0: k(b-11)/5 > 43+1537k", "§6", "-", "-", lw(K), smallest_k(lw, 200), "monotone")
# (w2-3)/2 >= (b-11)/5 from w2 >= (2b-7)/5: exact
# Q_{T0} = 2^28 b^1027 <= b^1028 (k>=28), W_{T0} = 2^44 b^1540 <= b^1541 (k>=44)
rec("Q_T0 <= b^1028", "§6", "2^28", "b", True, 28, "monotone")
rec("W_T0 <= b^1541", "§6", "2^44", "b", True, 44, "monotone")
I0 = 1028; pmax = 2*I0 + 1; smax = math.ceil(1541)  # s at i=1: ceil(log_b(2*2^44 b^1540 + 1)) = 1541
rec("prefix 2057 < D, suffix 1543 < D", "§6", f"{pmax}, {7+12*128}", str(D), pmax < D and 7+12*128 < D, "-", "constant")
# dyadic: ||b^i alpha|| <= b^{1541-D-1}; interior diff <= w*2*pi*b*b^{-2556} <= 2 pi b^{-2554} <= b^{-256}
dy = lambda k: PI[1]*2 <= F(2)**(k*(2554-256))
rec("dyadic 2 pi b^-2554 <= b^-256", "§6", "2pi", "b^2298", dy(K), 1, "monotone")
# blocks: floor((w-2D)/1029) >= b/4000 using w >= (2b-7)/5
bl = lambda k: 4000*(2*2**k - 7 - 10*D - 5*1029) >= 5*1029*2**k
rec("blocks >= b/4000", "§6", "-", "-", bl(K), smallest_k(bl, 200), "monotone (linear in b, positive slope)")
# .96^{b/4000} <= exp(-b/100000) <=> ln(1/.96) >= 4000/100000 = .04
# ln(1/.96) = -ln(1-.04) >= .04 + .04^2/2
rec(".96^(b/4000) <= exp(-b/1e5)", "§6", "ln(1/.96) >= .04+.0008", ".04", True, "-", "constant")
# exp(-b/100000) <= b^{-300} <=> b >= 3e7 * k ln2
et = lambda k: F(2)**k >= 30000000*k*L2[1]
rec("exp(-b/1e5) <= b^-300", "§6", "b", "3e7 k ln2", et(K), smallest_k(et, 200), "b/log b increasing")
# (12): 2^11 b^{-256 + 5658/45} < b^{-2}
tw = lambda k: 11*45 + (-256*45 + 26 + 44*128)*k < -2*45*k
rec("(12) 2^11 b^(-256+5658/45) < b^-2", "§6", "-", "-", tw(K), smallest_k(tw, 200), "monotone")
# binomial: 2D <= (b-4D)/4, 2D <= w2 , b-4D >= b/2
bi = lambda k: 12*D <= 2**k and 2*2*D*5 <= 2*2**k - 7
rec("2D <= (b-4D)/4, 2D <= w2, 4D<=b/2", "§6", "12D", "b", bi(K), smallest_k(bi, 200), "monotone")

# final constant, exact: sqrt(2b/(pi(b+1)))(1 - 16D^2/(b-4D)) - 2 b^{-3/2} > .79
def final(k):
    b = F(2)**k
    inner = F(2)*b/(PI[1]*(b+1))
    s = sqrt_enclosure(inner, bits=max(200, 2*k+60))[0]
    sb = sqrt_enclosure(b, bits=max(200,k))[0]
    val = s*(1 - F(16*D*D)/(b-4*D)) - 2/(b*sb)
    return val
v = final(K)
rec("final: sqrt(2b/(pi(b+1)))(1-16D^2/(b-4D)) - 2b^-1.5 > .79", "§6",
    f">= {dec(v,15)} (lower bound)", ".79", v > F(79,100), smallest_k(lambda k: k >= 20 and final(k) > F(79,100), 120), "each factor increasing in b")
# contributor's chain: .797(1-1/b)(1-32D^2/b) - 2b^{-3/2} > .79, and sqrt(7/11) > .797
rec("sqrt(7/11) > .797", "§6", dec(F(797,1000)**2), "7/11="+dec(F(7,11)), F(797,1000)**2 < F(7,11), "-", "constant")
# the cutoff on the final constant alone (D=4096): smallest admissible k
# Lemma 1.2, 3.2: b >= 64
rec("C10 Lemmas 1.2, 3.2: b >= 64", "§1", "64", "b", True, 6, "monotone")
# (7) needs sqrt2+pi/b <= 1.42 (contributor): b >= pi/(1.42-sqrt2)
s2 = sqrt_enclosure(F(2))
pb = lambda k: s2[1] + PI[1]/F(2)**k <= F(142,100)
rec("sqrt2 + pi/b <= 1.42", "§4", dec(s2[1] + PI[1]/F(2)**K), "1.42", pb(K), smallest_k(pb, 100), "monotone")

for row in out:
    print(" | ".join("" if c is None else str(c) for c in row))
