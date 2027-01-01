# Referee A, pull request 316: exact checks of the generic lemmas (own code; Fractions only).
import sys
from fractions import Fraction as Q
from itertools import product
from math import floor

out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))

# 1. end_loss: sum over Ico l r of f(j) minus f(j+h), |f| <= 2; exhaustive over f in {-2,0,2,2i,-2i}^span.
vals = [2, -2, 2j]
worst_ratio_ok = True
table = {}
for n in range(0, 4):          # interval length (0 = empty window)
    for h in range(0, 6):      # shift, also h > n
        span = n + h
        best = 0
        for fv in product(vals, repeat=span):
            f = lambda j: fv[j] if j < span else 0
            d = abs(sum(f(j) for j in range(n)) - sum(f(j + h) for j in range(n)))
            best = max(best, d)
        table[(n, h)] = best
        if best > 4 * h + 1e-12:
            worst_ratio_ok = False
say("end_loss exhaustive (values in {2,-2,2i}), max |diff| per (n,h):")
for n in range(0, 4):
    say("  n=%d:" % n, [round(table[(n, h)], 9) for h in range(0, 6)], " 4*min(h,n) =", [4 * min(h, n) for h in range(6)])
say("  all <= 4h:", worst_ratio_ok, "; equality 4*min(h,n) attained in every case:",
    all(abs(table[(n, h)] - 4 * min(h, n)) < 1e-9 for n in range(4) for h in range(6)))
# mutant: |f| <= 1 with constant 2 (bound 2h) is the same inequality scaled by 1/2: cannot fail (room, not a pass).

# 2. advance: displacement factors on 0<=t<=T, 0<=s<=S (polynomials increasing in t and s; max at the corner).
def f1(t, s): return 2 * t + s                         # R(t+s)^2 - Rt^2 = Rs(2t+s)
def f2(t, s): return (t + s) ** 2 + (t + s) * t + t * t  # R(t+s)^3 - Rt^3 = Rs((t+s)^2+(t+s)t+t^2)
def g(t, s): return 1 + 3 * t + s                      # remainders Rs^2 + Rs^2(3t+s) = Rs^2(1+3t+s)
grid = [Q(k, 40) for k in range(0, 41)]
for (T, S, name) in [(Q(3, 4), Q(1, 4), "recorded box t<=3/4, s<=1/4"),
                     (Q(1), Q(1, 4), "mutant t<=1, s<=1/4"),
                     (Q(3, 4), Q(1, 2), "mutant t<=3/4, s<=1/2 (H/N above 1/4)"),
                     (Q(3, 4), Q(3, 4), "mutant t<=3/4, s<=3/4"),
                     (Q(3, 4), Q(4, 5), "mutant t<=3/4, s<=4/5")]:
    m1 = max(f1(T * x, S * y) for x in grid for y in grid)
    m2 = max(f2(T * x, S * y) for x in grid for y in grid)
    mg = max(g(T * x, S * y) for x in grid for y in grid)
    say("%s: max 2t+s = %s, max cubic factor = %s, max 1+3t+s = %s; advance(4eps) holds: %s; taylor(5Rs^2) holds: %s"
        % (name, m1, m2, mg, m1 <= 4 and m2 <= 4, mg <= 5))
# largest s with the cubic factor <= 4 at t = 3/4: (3/4+s)^2+(3/4+s)(3/4)+9/16 <= 4
lo, hi = Q(0), Q(2)
for _ in range(60):
    mid = (lo + hi) / 2
    if f2(Q(3, 4), mid) <= 4: lo = mid
    else: hi = mid
say("advance at t=3/4 holds for s up to about", float(lo), "(the Lean proof uses t+s<=1, i.e. s<=1/4)")

# 3. taylor identities, exactly, at rational points; R(t+s)^2-(Rt^2+Rs*2t) = Rs^2 and cube remainder Rs^2(3t+s)
ok = True
for R in [Q(1), Q(5), Q(37, 3)]:
    for t in [Q(0), Q(1, 2), Q(2, 3), Q(3, 4)]:
        for s in [Q(0), Q(1, 100), Q(1, 7), Q(1, 4)]:
            ok &= R * (t + s) ** 2 - (R * t * t + R * s * 2 * t) == R * s * s
            ok &= R * (t + s) ** 3 - (R * t ** 3 + R * s * 3 * t * t) == R * s * s * (3 * t + s)
say("taylor identities exact at 48 rational points:", ok)
# h*(R/N) = R*(h/N): linear part of move for s=h/N
ok = all(Q(h) * (Q(R) / N) * 2 * t == Q(R) * (Q(h) / N) * (2 * t) for h in range(5) for R in [1, 7] for N in [Q(8), Q(77, 3)] for t in [Q(1, 2), Q(5, 8)])
say("move(R/N,t,h) = (hR/N*2t, hR/N*3t^2) = R*s*(2t,3t^2) with s = h/N:", ok)

# 4. stable: closed strip needed in the generic lemma (upward move by exactly delta)
x = Q(7) + Q(1) - Q(1, 10); delta = Q(1, 10); y = x + delta
frac = x - floor(x)
in_open = min(frac, 1 - frac) < delta
say("stable, open-strip mutant: x=%s, delta=%s, y=x+delta=%s: dist to integer = %s (not in open strip: %s), floor x=%d, floor y=%d"
    % (x, delta, y, min(frac, 1 - frac), not in_open, floor(x), floor(y)))
# downward by exactly delta from frac = delta keeps the floor (y is the integer itself)
x2 = Q(7) + delta; y2 = x2 - delta
say("  downward from frac = delta: floor x=%d floor y=%d (unchanged)" % (floor(x2), floor(y2)))
# in the application the move is at most (37/16)Rs <= (37/16)eps < 4eps, so open strips would do there (eps>0)

# 5. the notes' control: R=5, t=63/100, s=1/100
R, t, s = 5, Q(63, 100), Q(1, 100)
a1, a2 = R * t * t, R * t ** 3
b1, b2 = R * (t + s) ** 2, R * (t + s) ** 3
eps = R * s
say("control R=5,t=63/100,s=1/100: Rt^2=%s->%s floors %d->%d; Rt^3=%s->%s floors %d->%d"
    % (a1, b1, floor(a1), floor(b1), a2, b2, floor(a2), floor(b2)))
fr = a1 - floor(a1)
say("  eps=Rs=%s, distance of fract(Rt^2) to an integer = %s <= 4eps = %s: risk holds: %s"
    % (eps, min(fr, 1 - fr), 4 * eps, min(fr, 1 - fr) <= 4 * eps))
say("  multiplier (-1)^floor: change |%d - %d| = 2; Taylor allowance 40*pi*R*s^2 = %.6f < 2; with F=1 (D=0) cost = 0"
    % ((-1) ** floor(a1), (-1) ** floor(b1), 40 * 3.141592653589793 * R * float(s * s)))

# 6. finer-digit multiplier mutant: U reads floor(b*R*t^2); point not in the coarse strip, the fine floor changes
b = 10
found = None
for num in range(500, 750):
    t = Q(num, 1000); R = 5; s = Q(1, 1000); e = R * s
    z1 = R * t * t; z2 = R * t ** 3
    risk = any(min(v - floor(v), 1 - (v - floor(v))) <= 4 * e for v in (z1, z2))
    if not risk and floor(b * R * (t + s) ** 2) != floor(b * z1):
        found = (t, s, R, e); break
say("finer-digit mutant (b=10, R=5, s=1/1000, eps=Rs): first t with no coarse risk but a changed finer floor:", found)

# 7. constants
from math import pi, log10
C = 32 + 40 * pi + 36 * pi * pi
say("32+40pi+36pi^2 = %.10f" % C)
say("end cost: #W > N/4-1 >= N/8 iff N >= 8: N=8 gives N/4-1 = 1 = N/8:", Q(8, 4) - 1 == Q(8, 8))
# smallest admissible point: gamma*i = 100 at i = 50001, gamma = 100/50001, c = 1/5, b = 500010, d = 50001
g_ = Q(100, 50001); c_ = Q(1, 5)
say("range: 100*gamma =", 100 * g_, "< min(c,1-4c) =", min(c_, 1 - 4 * c_), ":", 100 * g_ < min(c_, 1 - 4 * c_),
    "; ceil(100/gamma) =", -(-100 // g_), "; 500010//10 =", 500010 // 10, "; 500009//10 =", 500009 // 10)
say("gamma < 1/500 forced (min(c,1-4c) <= 1/5): i >= ceil(100/gamma) >= 50001 and b//10 >= 50001 so b >= 500010")
say("bound at the smallest point: log10 = %.4f (i.e. %.3e x 10^%d)" % (log10(C) - 100 * log10(500010),
    10 ** ((log10(C) - 100 * log10(500010)) % 1), int((log10(C) - 100 * log10(500010)) // 1)))
say("nontrivial (below 4, the trivial bound for |E U F - E U A|) iff eps < 4/C = %.6f" % (4 / C))

print("\n".join(out))
