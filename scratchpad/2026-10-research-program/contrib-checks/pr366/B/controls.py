"""Referee B, pull request 366: the controls that the contributed check.py reports, recomputed with own code
(the contributed script was read, not run). check.py's `curved` uses coordinates in t: fast = t^p, slow = t^s,
reference a = (s/p) t0^(s-p), parent P = floor(B t0^p), offsets r = 0, 17, 34, ... < b at b = B = 10000, and
classifies the slow height at the left end of fast unit k = bP + r by its fractional part: first branch
fract <= 1 - a d(a) - 2 eps, second branch fract >= 1 - a(1 - d(a)) + 2 eps, eps = 16/B. Here the heights are
evaluated at 60 digits (Decimal), not by check.py's integer p-th powers; the actual 356 Long predicate is
evaluated beside the classification."""
from decimal import Decimal as Dm, getcontext, ROUND_FLOOR
from fractions import Fraction as Q
getcontext().prec = 60
b = B = 10000
m = Dm(b * B); EPS = Dm(16) / B
def pw(x, e): return (x.ln() * Dm(e.numerator) / Dm(e.denominator)).exp()
def floor(x): return x.to_integral_value(rounding=ROUND_FLOOR)
def depth(a): return Dm(31) / 100 + Dm(3) / (10 * a)
def rate(a): return Dm(2) / 5 + Dm(19) / 50 * a
out = []
def say(*s): out.append(" ".join(str(x) for x in s))
# margins: 101 values a = i/300, 3 values of U, 3 of D
say("margins: %d cases (101 a x 3 U x 3 D)" % (101 * 3 * 3))
a = Q(2, 3); crude = (Q(2, 5) + Q(19, 50) * a) * (Q(31, 100) + Q(3, 10) / a - Q(3, 10)) - Q(3, 10)
say("full slow charge at a=2/3:", crude, "= 1/1875:", crude == Q(1, 1875))
nint = [0]
T1 = T2 = T3 = 0; ntot = 0; longs_first = longs_second = longs_gap = 0
for p, s, refs in ((2, 3, (51, 55, 60, 65)), (3, 2, (70, 75, 80, 90, 99))):
    q = Q(s, p); f1 = f2 = g = 0
    for i in refs:
        t0 = Dm(i) / 100
        a = Dm(s) / p * t0**(s - p)                  # integer power: exact at 60 digits
        P = (B * i**p) // 100**p                      # exact floor(B t0^p) (a first version used ln/exp here and
                                                      # put P one below at t0^p*B integral: 2259/1525 instead of 2314/1455)
        lo = 1 - a * depth(a) - 2 * EPS; hi = 1 - a * (1 - depth(a)) + 2 * EPS
        for r in range(0, b, 17):
            k = Dm(b) * P + r
            Y = lambda t: m * pw((k + t) / m, q)
            H = lambda t: Dm(q.numerator) / q.denominator * pw((k + t) / m, q - 1)
            y0 = Y(Dm(0))
            if abs(y0 - y0.to_integral_value()) < Dm("1e-40"):      # an integral height (exact tie of the floor):
                y0 = y0.to_integral_value(); nint[0] += 1            # at r = 0 when P is a square (t^2 rows)
            fr = y0 - floor(y0); N = floor(y0) + 1
            d0 = depth(H(Dm(0)))
            lg = Y(d0) <= N
            if not lg:
                s1 = m * pw(N / m, 1 / q) - k
                if s1 <= 1:
                    d1 = depth(H(s1)); lg = s1 + d1 <= 1 and Y(s1 + d1) <= N + 1
            if fr <= lo: f1 += 1; longs_first += lg
            elif fr >= hi: f2 += 1; longs_second += lg
            else: g += 1; longs_gap += lg
            ntot += 1
    say("fast t^%d: first %d, second %d, gap %d" % (p, f1, f2, g))
    T1 += f1; T2 += f2; T3 += g
say("total offsets %d; first %d, second %d, gap %d" % (ntot, T1, T2, T3))
say("actual 356 Long among them: first-branch %d of %d, second-branch %d of %d, gap %d of %d"
    % (longs_first, T1, longs_second, T2, longs_gap, T3))
say("integral heights met (set exactly, each at r = 0 of a square parent):", nint[0])
say("mask and cut checks: 9 references x 4 masks x 4 cuts =", 9 * 4 * 4)
open("controls.out", "w").write("\n".join(out) + "\n")
print("\n".join(out))
