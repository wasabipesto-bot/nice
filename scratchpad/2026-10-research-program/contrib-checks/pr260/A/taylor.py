# Referee A, pull request 260: the scalar Taylor estimate and its average, with exact rational enclosures.
# Not the contributed check.py; written from the statements of ExpStep.scalar and MaskedMean.masked_linear.
#   scalar: |B| >= 0, |a-b| <= nB, |u| <= B, (n+1)|t|B <= 1  =>
#           |e^(ta)(e^(tu)-1) - e^(tb) t u| <= e^(tb) (4n+1) t^2 B |u|
#   masked: the same averaged under any probability weights with a 0/1 mask J on both terms, mean |u| unmasked.
# Also: the smallest factor c(n) replacing 4n+1 that holds on a fine grid of the admissible region (sharpness),
# and mutants that must fail.
import sys, random
from fractions import Fraction as F
LIMIT = 200000          # size limit: at most this many scalar evaluations in total
count = 0
N = 40                  # Taylor degree; |x| <= 2 is all we evaluate, tail bounded by 2*|x|^(N+1)/(N+1)!
FACT = [1]
for i in range(1, N+3): FACT.append(FACT[-1]*i)

def exp_enc(x):
    """Exact rational interval [lo, hi] containing exp(x), for |x| <= 2."""
    global count
    count += 1
    if count > LIMIT: sys.exit("size limit reached")
    assert abs(x) <= 2
    s = F(0); term = F(1)
    for k in range(N+1):
        s += term; term = term*x/(k+1)
    tail = 2*abs(x)**(N+1)/FACT[N+1]   # ratio of successive terms <= 2/(N+2) < 1/2
    return s - tail, s + tail

def mul(a, b):
    c = [a[0]*b[0], a[0]*b[1], a[1]*b[0], a[1]*b[1]]
    return min(c), max(c)
def add(a, b): return a[0]+b[0], a[1]+b[1]
def neg(a): return -a[1], -a[0]
def absmax(a): return max(abs(a[0]), abs(a[1]))
def pt(x): return x, x

def err_enc(n, t, a, b, u):
    """enclosure of e^(ta)(e^(tu)-1) - e^(tb) t u, and of e^(tb)"""
    ea, eb, eu = exp_enc(t*a), exp_enc(t*b), exp_enc(t*u)
    lhs = add(mul(ea, add(eu, pt(F(-1)))), neg(mul(eb, pt(t*u))))
    return lhs, eb

out = []
# 1. scalar on a grid, both signs, t = 0, boundary values; record worst ratio err/(e^(tb) t^2 B |u|)
viol = 0; checks = 0
worst = {}
for n in (0, 1, 2, 3, 5, 8):
    wr = F(0)
    for Bv in (F(1, 7), F(1, 3), F(1)):
        for tfrac in (F(0), F(1, 4), F(1, 2), F(1)):
            for sgn in (1, -1):
                t = sgn*tfrac/((n+1)*Bv)          # (n+1)|t|B = tfrac <= 1
                for afrac in (F(-1), F(-1, 2), F(0), F(1, 2), F(1)):
                    for ufrac in (F(-1), F(-1, 3), F(0), F(1, 3), F(1)):
                        b = F(1, 5)
                        a = b + afrac*n*Bv
                        u = ufrac*Bv
                        lhs, eb = err_enc(n, t, a, b, u)
                        rhs_lo = eb[0]*(4*n+1)*t*t*Bv*abs(u)
                        checks += 1
                        if absmax(lhs) > rhs_lo: viol += 1
                        den = eb[0]*t*t*Bv*abs(u)
                        if den > 0:
                            r = absmax(lhs)/den
                            if r > wr: wr = r
    worst[n] = wr
out.append("scalar: %d grid checks, %d violations" % (checks, viol))
for n in sorted(worst):
    out.append("  n=%d: largest err/(e^(tb) t^2 B |u|) on the grid (upper enclosure) = %.4f against 4n+1 = %d"
               % (n, float(worst[n]), 4*n+1))
# 2. the worst case of the ratio analytically sits at |v| = n|t|B, |u| = |t|B, (n+1)|t|B = 1, v and u of one sign
for n in (0, 1, 2, 5, 20, 100):
    for s in (1, -1):
        Bv = F(1); t = F(1, n+1)
        a = F(0) + s*n*Bv; b = F(0); u = s*Bv
        lhs, eb = err_enc(n, t, a, b, u)
        out.append("  extreme n=%d sign %+d: ratio = %.5f (4n+1 = %d)" % (n, s, float(absmax(lhs)/(t*t*Bv*abs(u))), 4*n+1))

# 3. masked average on random finite laws: J in {0,1} (partial survival), any weights, Z and deviations at bounds
random.seed(260)
mviol = 0; mchecks = 0; mut = {"opposite sign": 0, "mean in both factors": 0, "factor (e-1)n+1 in place of 4n+1": 0}
for trial in range(300):
    n = random.choice([0, 1, 2, 3])
    Bv = F(random.randint(1, 6), 7)
    t = F(random.choice([-1, 1])*random.randint(0, 4), 4)/((n+1)*Bv)
    b = F(random.randint(-3, 3), 10)
    S = random.randint(1, 5)
    wts = [F(random.randint(1, 5)) for _ in range(S)]; tot = sum(wts); wts = [x/tot for x in wts]
    pts = []
    for s in range(S):
        J = random.choice([0, 1, 1])
        u = F(random.randint(-6, 6), 6)*Bv
        a = b + F(random.randint(-4, 4), 4)*n*Bv
        pts.append((J, a, u))
    A = (F(0), F(0)); lin = F(0); mz = F(0)
    for wgt, (J, a, u) in zip(wts, pts):
        if J:
            ea, eu = exp_enc(t*a), exp_enc(t*u)
            A = add(A, mul(pt(wgt), mul(ea, add(eu, pt(F(-1))))))
            lin += wgt*u
        mz += wgt*abs(u)
    eb = exp_enc(t*b)
    errv = add(A, neg(mul(eb, pt(t*lin))))
    bound_lo = eb[0]*(4*n+1)*t*t*Bv*mz
    mchecks += 1
    if absmax(errv) > bound_lo: mviol += 1
    # mutants (each counted when it FAILS, judged by the enclosure so a failure is certain)
    errm = add(A, mul(eb, pt(t*lin)))     # linear term with the opposite sign
    if min(abs(errm[0]), abs(errm[1])) > eb[1]*(4*n+1)*t*t*Bv*mz and (errm[0] > 0 or errm[1] < 0):
        mut["opposite sign"] += 1
    if min(abs(errv[0]), abs(errv[1])) > eb[1]*(4*n+1)*t*t*mz*mz and (errv[0] > 0 or errv[1] < 0):
        mut["mean in both factors"] += 1
    c = F(17183, 10000)*n + 1             # e - 1 < 1.7183
    if min(abs(errv[0]), abs(errv[1])) > eb[1]*c*t*t*Bv*mz and (errv[0] > 0 or errv[1] < 0):
        mut["factor (e-1)n+1 in place of 4n+1"] += 1
out.append("masked average: %d random laws (n<=3, partial masks, both signs, t=0 included), %d violations" % (mchecks, mviol))
for kk, vv in mut.items():
    out.append("  mutant %s: fails on %d of %d laws" % (kk, vv, mchecks))
out.append("scalar evaluations used: %d (limit %d)" % (count, LIMIT))
print("\n".join(out))
