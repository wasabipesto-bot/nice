"""Referee A, pull request 370: the controls the notes report (400 line comparisons; power grids at b=B=216:
225 and 1,044 row-and-K combinations, 5,076 history checks), re-implemented from their description with
integer roots. Exact arithmetic throughout."""
import sys
from fractions import Fraction as F
from math import isqrt

out = []
def say(*a):
    s = " ".join(str(x) for x in a); out.append(s); print(s, flush=True)

def icbrt(n):
    x = int(round(n ** (1/3)))
    while x**3 > n: x -= 1
    while (x+1)**3 <= n: x += 1
    return x

# Line control: slope h = 1-1/K, offset x = j/100, units i<100; index i "repeats" when the first point t >= i
# with h t + x >= i (the left end of the slow-cell crossing or the unit's own left end) lies in the first half of
# both cells.  Check j-i < K over all 100 translations, K in (4, 8, 16, 32).
cnt = 0; worst = {}
for K in (4, 8, 16, 32):
    h = 1-F(1, K); w = -1
    for j in range(100):
        x = F(j, 100)
        eq = [i for i in range(100)
              if (lambda t: t < i+F(1, 2) and h*t+x < i+F(1, 2))(max(F(i), (i-x)/h))]
        if eq:
            assert eq[-1]-eq[0] < K
            w = max(w, eq[-1]-eq[0])
        cnt += 1
    worst[K] = w
say("line comparisons", cnt, "max spread per K", worst, "; slope one G(t)=t: repeats in 100 units =",
    sum(1 for i in range(100) if i == i))

def groups_exact(fast_sq, L, R, b=216):
    """same, but with the tie G(k+6/25) = y+1 counted as in the description (>=)."""
    m = b*b
    def floorG(k):
        return isqrt(k**3 // m) if fast_sq else icbrt(m*k*k)
    def cmp(x, y):    # sign of G(x) - y
        d = (x**3 - y*y*m) if fast_sq else (m*x*x - y**3)
        return (d > 0) - (d < 0)
    e = 2 if fast_sq else 3
    klo = -((-m*L.numerator**e)//L.denominator**e)
    khi = (m*R.numerator**e)//R.denominator**e
    g = {}
    for k in range(klo, khi):
        y = floorG(k)
        P, i = divmod(k, b); Q = y//b
        if 8*min(P, Q) < b or cmp(F(k+1), F(b*(Q+1))) > 0: continue
        if cmp(k+F(19, 25), F(y+1)) <= 0: s = y-b*Q
        elif cmp(k+F(6, 25), F(y+1)) >= 0: s = y+1-b*Q
        else: continue
        assert 0 <= s < b
        g.setdefault((P, Q), []).append((i, s))
    return g

def run(fast_sq, L, R, b=216):
    m = b*b
    g = groups_exact(fast_sq, L, R, b)
    rows = checks = reps = peak = 0; maxold = 0; maxloss_minus = None
    for K in (4, 8, 16, 32, 64):
        h = 1-F(1, K)
        for (P, Q), pairs in g.items():
            x0 = F(b*P+pairs[0][0], m); x1 = F(b*P+pairs[-1][0]+1, m)
            if fast_sq and x1 > (2*h/3)**2: continue        # slope (3/2)sqrt(x) <= h on the sampled span
            if (not fast_sq) and x0 < (2/(3*h))**3: continue  # slope (2/3)x^(-1/3) <= h
            rows += 1
            eq = [i for i, s in pairs if i == s]
            if eq:
                assert eq[-1]-eq[0] < K and len(eq) <= K
                reps += len(eq); peak = max(peak, len(eq))
            for H in (set(), {0, 1}, set(range(0, b, 9)), {pairs[0][0], pairs[-1][1]}):
                old = sum(1 for i, s in pairs if i in H or s in H)
                fr = sum(1 for i, s in pairs if i != s and i not in H and s not in H)
                assert old <= 2*len(H) and len(pairs)-fr <= K+2*len(H)
                checks += 1
    return rows, reps, peak, checks, len(g)

a = run(True, F(1, 2), F(2, 3))
c = run(False, F(2, 3), F(199, 200))
say("fast t^2: rows", a[0], "repeats", a[1], "peak", a[2], "histories", a[3], "groups", a[4])
say("fast t^3: rows", c[0], "repeats", c[1], "peak", c[2], "histories", c[3], "groups", c[4])
say("total histories", a[3]+c[3])
open(sys.argv[1] if len(sys.argv) > 1 else "controls_out.txt", "w").write("\n".join(out)+"\n")

# Tightness of the history charge 2#H in the sampled-success model: a digit h that is the fast digit of one
# sampled index and the slow digit of another in the same (P,Q) group; also: sampled slow digits strictly increasing.
for fast_sq, L, R, name in ((True, F(1, 2), F(2, 3), "t^2"), (False, F(2, 3), F(199, 200), "t^3")):
    g = groups_exact(fast_sq, L, R)
    inst = None; nonmono = 0; ngroups2 = 0
    for (P, Q), pairs in sorted(g.items()):
        ss = [s for i, s in pairs]
        nonmono += sum(1 for a in range(len(ss)-1) if not ss[a] < ss[a+1])
        fd = {i for i, s in pairs}
        hits = [(i, s) for i, s in pairs if s in fd and s != i]
        if hits:
            ngroups2 += 1
            if inst is None: inst = (P, Q, hits[0])
    say(f"fast {name}: sampled slow digits non-increasing steps {nonmono}; groups where one digit is a fast digit of one "
        f"index and the slow digit of another: {ngroups2}; first (P,Q,(j,s_j)) {inst}")
open(sys.argv[1] if len(sys.argv) > 1 else "controls_out.txt", "w").write("\n".join(out)+"\n")
