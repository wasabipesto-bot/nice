# Referee B, exact side checks for S2L-A2 (seconds; standard library only).
from fractions import Fraction as Fr
from math import log, ceil, isqrt
import random

print("== Theorem A exponents from the recursion of PROOF.md section 0.2 ==")
def clog2(d):
    k = 0
    while (1 << k) < d: k += 1
    return k
def cdiv(p, q): return -((-p) // q)
t = {1: (0, 0, 0, 1)}
for d in range(2, 5):
    a, e, c, f = t[d - 1]
    ed = 4 * e + 2
    ad = 2 * a + 6 * e + 5 + clog2(d)
    fd = max(2 * f + 4 * e + 4, d * (4 * e + 4) - ed, cdiv(d * (2 * f + 2 * e + 2), d - 1) - ed)
    cd = max(2 * a + 6 * e + 3 * f + c + 11, d * (2 * a + 6 * e + 11) - ad, cdiv(d * (a + 3 * e + c + 3 * f + 6), d - 1) - ad)
    t[d] = (ad, ed, cd, fd)
for d in (2, 3): print("d=%d (a,e,c,f) =" % d, t[d])
assert t[2] == (6, 2, 16, 6) and t[3] == (31, 10, 74, 26)

print("== Lemma W exponent bookkeeping (powers of 2, of 1/delta, of M); delta >= 1/(4 tau) ==")
a3, e3, c3, f3 = t[3]; a2, e2, c2, f2 = t[2]
# W1: Q3 <= 2^a3 d^-e3 ; |eps3| <= 2^c3 d^-f3 M^-3
# W3: 1 + 2 pi 2^c3 d^-f3 <= 2^(c3+4) d^-f3 ; Y = 2^-(c3+4) d^(f3+1) M/Q3
assert 1 + 2 * 3.1416 * 2 ** c3 <= 2 ** (c3 + 4)
Yp, Yd = -(c3 + 4), f3 + 1
dp_p, dp_d = Yp - 1, Yd                      # delta' >= Y/K_s, K_s <= 2M/Q3
Q2p, Q2d = a2 - e2 * dp_p, e2 * dp_d         # Q2 <= 2^a2 delta'^-e2
# ||Q2 Q3^2 g2|| <= 2^c2 k^4 |Z|^-6 <= 2^c2 (2M/Q3)^4 Y^-6 = 2^(c2+4-6Yp) Q3^2 d^(-6Yd) M^-2
W4p, W4d = c2 + 4 - 6 * Yp, 6 * Yd
W4p_full, W4d_full = W4p + 2 * a3, W4d + 2 * e3
print("W3 Y = 2^%d d^%d M/Q3 ; delta' >= 2^%d d^%d ; Q2 <= 2^%d d^-%d" % (Yp, Yd, dp_p, dp_d, Q2p, Q2d))
print("W4 ||Q2Q3^2 g2|| <= 2^%d Q3^2 d^-%d M^-2 <= 2^%d d^-%d M^-2" % (W4p, W4d, W4p_full, W4d_full))
qp, qd = Q2p + 2 * a3, Q2d + 2 * e3
print("W5 q <= 2^%d d^-%d (b-1)^3 ; Q2Q3|eps3| <= 2^%d d^-%d M^-3" % (qp, qd, Q2p + a3 + c3, Q2d + e3 + f3))
t3p, t3d = Q2p + a3 + c3, Q2d + e3 + f3
# ||q t2|| <= (b-1)[2^W4p_full d^-W4d_full + 12 * 2^t3p d^-t3d] M^-2 <= (b-1) 2^(W4p_full+1) d^-W4d_full M^-2
assert 12 * 2 ** t3p <= 2 ** W4p_full and t3d <= W4d_full
print("W6 lcd <= 2^%d b^3 tau^%d ; D2 offset <= 2^%d b^4 tau^%d ; D3 offset <= 2^%d b^4 tau^%d" % (
    qp + 2 * qd, qd, 4 + W4p_full + 1 + 2 * W4d_full, W4d_full, 6 + t3p + 2 * t3d, t3d))
assert (qp + 2 * qd, qd) == (374, 74) and (4 + W4p_full + 1 + 2 * W4d_full, W4d_full) == (919, 182)
assert (6 + t3p + 2 * t3d, t3d) == (455, 90)

print("== W5 identity with exact rationals (random instances) ==")
random.seed(7)
for _ in range(2000):
    b = random.choice([10, 14, 22, 34, 38]); X0 = random.randint(0, 10**6)
    t2 = Fr(random.randint(0, 10**6), random.randint(1, 10**6)); t3 = Fr(random.randint(0, 10**6), random.randint(1, 10**6))
    Q2, Q3 = random.randint(1, 50), random.randint(1, 50)
    g3 = (b - 1) ** 3 * t3; g2 = (b - 1) ** 2 * (t2 + 3 * X0 * t3)
    a = round(Q3 * g3); e3_ = Q3 * g3 - a; q = Q2 * Q3 ** 2 * (b - 1) ** 3
    assert (b - 1) * Q2 * Q3 ** 2 * g2 == q * t2 + 3 * X0 * Q2 * Q3 * (a + e3_)
    assert q * t3 == Q2 * Q3 * (a + e3_)
print("2000 instances: identity exact")

print("== Lemma B at real bases b = 2l in F2, 10 <= b <= 1400 (big integers); hypothesis b >= 729 ==")
def iroot(N, k):
    # integer k-th root by Newton's method from above
    if N < 2: return N
    x = 1 << ((N.bit_length() + k - 1) // k)
    while True:
        y = ((k - 1) * x + N // x ** (k - 1)) // k
        if y >= x: break
        x = y
    while x ** k > N: x -= 1
    while (x + 1) ** k <= N: x += 1
    return x
def isprime(n): return n > 1 and all(n % p for p in range(2, isqrt(n) + 1))
bad = 0; nb = 0; worst = 0.0
for l in range(5, 701):
    if not isprime(l) or l % 5 == 3: continue
    b = 2 * l; nb += 1
    L = (b + 3) // 5
    bands = []
    for L2 in range(max(1, 2 * L - 4), min(b, 2 * L + 5)):
        L3 = b - L2
        lo = max(isqrt(b ** (L2 - 1) - 1) + 1, iroot(b ** (L3 - 1) - 1, 3) + 1)
        hi = min(isqrt(b ** L2 - 1), iroot(b ** L3 - 1, 3))
        if lo <= hi: bands.append((L2, lo, hi))
    ok = len(bands) == 1
    if ok:
        L2, lo, hi = bands[0]; J = hi - lo + 1
        ok = (hi <= 2 * J) and (L2 in (2 * L - 1, 2 * L)) and (b ** (L - 1) <= lo) and (hi < b ** L)
        if b >= 729: worst = max(worst, hi / (2 * J))
        # classes: 0 and -1 admissible, so |A_b| >= 2 floor(J/(b-1)) >= b^(L-2)/2 once J >= 2(b-1)
        cnt0 = hi // (b - 1) - (lo - 1) // (b - 1)
        cntm = (hi + 1) // (b - 1) - lo // (b - 1)
        if J >= 2 * (b - 1): ok = ok and (2 * (cnt0 + cntm) >= b ** (L - 2)) and ((b - 1) * (cnt0 + 1) >= J)  # exact integers
    if not ok:
        if b >= 729: bad += 1
        print("Lemma B (iii) or (ii) fails at b = %d (%s 729): band L2=%d, n_max/(2|J|) = %.3f" % (b, ">=" if b >= 729 else "<", bands[0][0], bands[0][2] / (2 * (bands[0][2] - bands[0][1] + 1))))
print("bases checked: %d, failures at b >= 729: %d, max n_max/(2|J|) over b >= 729 = %.4f" % (nb, bad, worst))

print("== Thresholds (per-b form, G at its lower corner 0.6*eta*(b-1)-1 ~ 0.6*eta*b) ==")
C0 = 100000001
for eta in (Fr(1, 20), Fr(1, 100), Fr(1, 1000)):
    g = 0.6 * float(eta)
    rho = 2e-6 * float(eta)
    # (b11): 4C0 + ln(4+x) + rho x + 101 <= (g/2e5) x   (dropping ln(4b)/b)
    x = 10.0
    while 4 * C0 + log(4 + x) + rho * x + 101 > g / 2e5 * x: x *= 1.001
    # (b5'a): 1e4 H^5 B^8 b^-v <= e^-101b :  5C0 + 101 <= g x (1/2 - 8/1000)  (v >= G/2 - 1; lower-order dropped)
    x5a = (5 * C0 + 101) / (g * (0.5 - 0.008))
    # (b5'b): 1e4 H^4 B^10 b^(w+6-L) <= e^-101b : 4C0 + 101 <= x (1/5 - g/8 - 10 g/1000)
    x5b = (4 * C0 + 101) / (0.2 - g / 8 - g / 100)
    print("eta=%s: (b11) from ln b ~ %.3e ; new (b5'a) from ln b ~ %.3e ; (b5'b) from ln b ~ %.3e" % (eta, x, x5a, x5b))

print("== ln C1 bound ==")
print("2.2^40 * ln 2.2 = %.4e (< 4e13)" % (2.2 ** 40 * log(2.2)))

print("== consumer: H(rho/2) + (rho/2) ln2 < (0.6 kappa eta - rho/2) ln2 at rho = 2e-6 eta ==")
def Hn(x): return -x * log(x) - (1 - x) * log(1 - x)
for eta in (1 / 20, 1 / 100, 1e-3, 1e-6, 1e-12):
    for kap in (0.1, 0.125, 0.15):
        rho = 2e-6 * eta; lhs = Hn(rho / 2) + rho / 2 * log(2); rhs = (0.6 * kap * eta - rho / 2) * log(2)
        print("eta=%-8g kappa=%-5g rho=%.1e  lhs=%.3e rhs=%.3e  %s" % (eta, kap, rho, lhs, rhs, "ok" if lhs < rhs else "FAILS"))
print("DONE")
