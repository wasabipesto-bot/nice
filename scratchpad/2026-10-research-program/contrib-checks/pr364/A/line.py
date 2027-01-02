"""Referee A, PR 364: exact checks of the slow-unit phase test (SCGap, SCFit) on linear models.
Standard library only; exact rationals throughout."""
from fractions import Fraction as Q
from math import floor

def depth(t):            # Lumen.Moving.depth
    return Q(3, 10)*(1 + 1/t) + Q(1, 100)

def rate(t):             # Lumen.Moving.rate
    return Q(2, 5) + Q(19, 50)*t

def L(h, e):             # SCGap.L
    return 1 - depth(1/h) + Q(3, 10)*e

def R(h, e):             # SCGap.R
    return 1 + depth(1/h) - h - Q(13, 10)*e

def supported(x, slope, Hs):
    """Supports for Y(t) = x + slope*t on [0,1], H constant Hs (Control allows H independent of Y).
    Best witness in each fast cell N: s = max(0, (N-x)/slope), t = min(1, (N+1-x)/slope).
    Returns list of cells N with a witness."""
    cells = []
    need = depth(1/Hs)
    for N in range(floor(x), floor(x + slope) + 1):
        ys = max(x, Q(N))
        yt = min(x + slope, Q(N + 1))
        if ys <= yt and yt - ys >= need:
            cells.append(N - floor(x))
    return cells

out = []
# 1. identities and edges on h = 1 + i/100, eps in {0, 1/200, 1/100}
for i in range(51):
    h = 1 + Q(i, 100)
    for e in (Q(0), Q(1, 200), Q(1, 100)):
        assert 0 <= L(h, e) < R(h, e) <= 1
        assert 1 - (R(h, e) - L(h, e)) == rate(1/h)/(1/h) + Q(8, 5)*e
        assert depth(1/h) == Q(31, 100) + Q(3, 10)*h
out.append("identities: edges 0<=L<R<=1 and 1-(R-L) = p_a/a + 8/5 eps hold on 51 slopes x 3 eps")
# minimum of R-L over [1,3/2]x[0,1/100] is at h=3/2, eps=1/100
out.append(f"min R-L = {R(Q(3,2),Q(1,100)) - L(Q(3,2),Q(1,100))} at h=3/2, eps=1/100 (L<R needs eps < {(Q(62,100)-Q(4,10)*Q(3,2))/Q(16,10)})")

# 2. line tests as in the notes (eps=0, H=slope=h): phases k/200 and the two ties
tests = ties = 0
for i in range(51):
    h = 1 + Q(i, 100)
    l, r = L(h, 0), R(h, 0)
    for x in [l, r] + [Q(k, 200) for k in range(200)]:
        c = supported(x, h, h)
        assert bool(c) == (x <= l or x >= r), (h, x, c)
        if x == l:
            assert c == [0]; ties += 1
        if x == r:
            assert c == [1]; ties += 1
        tests += 1
out.append(f"line tests {tests}, ties {ties} (eps=0, exact iff)")

# 3. finer sweep: phases k/2000 and the ties, h = 1 + i/200
n = 0
for i in range(101):
    h = 1 + Q(i, 200)
    l, r = L(h, 0), R(h, 0)
    for x in [l, r] + [Q(k, 2000) for k in range(2000)]:
        assert bool(supported(x, h, h)) == (x <= l or x >= r)
        n += 1
out.append(f"fine sweep {n} exact iff tests (h step 1/200, phase step 1/2000)")

# 4. sharpness of L(h,eps) and R(h,eps) for the abstract Control (grows, span <= h+eps, H >= h-eps)
sharp = 0
for i in range(51):
    h = 1 + Q(i, 100)
    for e in (Q(1, 200), Q(1, 100)):
        # L side: Y slope h-eps, H = h-eps: supported exactly up to L(h,eps)
        l = L(h, e)
        assert supported(l, h - e, h - e) == [0]
        assert not supported(l + Q(1, 10**9), h - e, h - e) or l + Q(1, 10**9) >= R(h, e)
        # R side: Y slope h+eps, H = h-eps: supported from R(h,eps)
        r = R(h, e)
        assert 1 in supported(r, h + e, h - e)
        assert not supported(r - Q(1, 10**9), h + e, h - e)
        sharp += 1
out.append(f"sharpness: L(h,eps), R(h,eps) attained by Control instances on {sharp} (h,eps) pairs")

# 5. mutants
# M1: drop the drift margin (eps := 0 in L, R) while the Control has eps = 1/100
h, e = Q(6, 5), Q(1, 100)
x = R(h, e)
assert L(h, 0) < x < R(h, 0) and 1 in supported(x, h + e, h - e)
out.append(f"M1 (eps:=0 in the arc) FAILS: h=6/5, eps=1/100, Y=x+(h+eps)t, H=h-eps, x=R(h,eps)={x}: supported, inside (L(h,0),R(h,0))")
x2 = R(h, 0) - e/2
assert L(h, 0) < x2 < R(h, 0) and 1 in supported(x2, h + e, h + e)
out.append(f"M1' (notes' control) FAILS: x={x2}, slope h+eps = H: supported, inside unexpanded gap")
# M2: closed gap [L,R] instead of open: the tie x = L is supported
h = Q(1); l = L(h, 0)
assert supported(l, h, h) == [0]
out.append(f"M2 (closed arc) FAILS: h=1, eps=0, x=L={l} supported (cell 0), would be excluded")
# M4: drop a >= 2/3 (h > 3/2): L<R holds while h < 31/20 - 4 eps; beyond, 1-(R-L) >= 1 (trivial)
for e in (Q(0), Q(1, 100)):
    hstar = Q(31, 20) - 4*e
    assert L(hstar, e) == R(hstar, e)
    assert rate(1/hstar)/(1/hstar) + Q(8, 5)*e == 1
out.append("M4 (drop 2/3<=a): holds with room: same proof while h < 31/20-4eps, trivial (factor >= 1) beyond")
# M5: drop a <= 1 (h < 1): edges need R <= 1, i.e. h >= (31-130eps)/70
for e in (Q(0), Q(1, 100)):
    hlow = (Q(31, 100) - Q(13, 10)*e)/Q(7, 10)
    assert R(hlow, e) == 1 and 0 <= L(hlow, e) < 1
out.append("M5 (drop a<=1): holds with room: edges and the proof hold for h >= (31/100-13eps/10)/(7/10) (0.4428.. at eps=0)")
# M6: 8/5 -> 3/2 in `weighted`: the pointwise bound is sharp for abstract Control (section 4); the curve version not decided
out.append("M6 (8/5 -> 3/2): pointwise lemma fails for abstract Control (sharpness above); end statement not decided")

# 6. constants
out.append(f"8/5*16 = {Q(8,5)*16} (=128/5); 32^5 = {32**5} >= 1600: {32**5 >= 1600}")
print("\n".join(out))
