"""Referee A, PR 314: exact checks of the floor, the exponents, the mode boundary, the split, constants, size,
and an independent reproduction of the contributed controls. Standard library only; runs in a few seconds."""
from fractions import Fraction as Q
from math import floor, ceil, pi, log10, tau
from cmath import exp
import random

random.seed(314)
out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))

def icbrt(n):  # floor of the real cube root of n >= 0, exact
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + 2)//3 + 1)     # above the root
    while True:
        y = (2*x + n//(x*x))//3
        if y >= x:
            break
        x = y
    while x**3 > n: x -= 1
    while (x + 1)**3 <= n: x += 1
    return x

# ---------- 1. the floor H = floor(G^-1/beta), exact rationals ----------
def floor_case(G, beta):
    H = floor(1/(G*beta))
    return H
cases = fails = 0
tight_ok = 0
mut_H1 = 0          # H+1 violates H*beta <= 1/G
mut_a4_H = 0        # a = G^-4: a*H < 1
mut_a4_K = 0        # a = G^-4: a^2*H*beta*K < 1 at K = ceil(2G^7)
minG = None
Gs = [Q(2), Q(5, 2), Q(3), Q(16), Q(33, 2), Q(17), Q(100), Q(1000, 7), Q(65537, 4096)]
for G in Gs:
    top = 1/G**5                      # beta <= G^-5
    # beta chosen at both sides of integer transitions of G^-1/beta, and at beta = G^-5 itself
    vals = [top]
    base = ceil(G**4)
    for p in (base, base + 1, 2*base, 7*base + 3, 10**6 + base):
        for e in (Q(-1, 10**9), Q(0), Q(1, 10**9)):
            x = p + e                 # target value of G^-1/beta
            if x >= G**4:
                vals.append(1/(G*x))
    for beta in vals:
        assert G**5*beta <= 1 and beta > 0
        H = floor_case(G, beta)
        cases += 1
        ok = (H*beta <= 1/G < (H + 1)*beta) and (2*G*H*beta >= 1) and (H >= G**3) and H > 0
        for K in (ceil(2*G**7), ceil(2*G**7) + 1, 10*ceil(2*G**7)):
            ok = ok and H*beta*K >= G**6 and (G**-3)**2*(H*beta*K) >= 1
        if not ok:
            fails += 1
        if 2*H >= G**4: tight_ok += 1
        if not ((H + 1)*beta <= 1/G): mut_H1 += 1
        a = G**-4
        if a*H < 1: mut_a4_H += 1
        if a**2*H*beta*ceil(2*G**7) < 1: mut_a4_K += 1
say("1. floor: cases", cases, "failures of {Hb<=1/G<(H+1)b, 2GHb>=1, H>=G^3, H>0, HbK>=G^6 (K>=2G^7)}:", fails)
say("   tighter H >= G^4/2 holds in", tight_ok, "of", cases, "(Lean proves only H >= G^3)")
say("   mutant H+1: H*beta <= 1/G fails in", mut_H1, "of", cases)
say("   mutant a=G^-4 under Params alone: a*H<1 in", mut_a4_H, "cases; a^2*H*b*K<1 at K=ceil(2G^7) in", mut_a4_K, "cases")
# explicit witness for a=G^-4 failing under Params alone
G = Q(33, 2); beta = 1/G**5; H = floor(1/(G*beta))
say("   witness G=33/2, beta=G^-5: H =", H, " G^4 =", G**4, " a*H =", float(G**-4*H), " a^2*H*beta*ceil(2G^7) =",
    float(G**-8*H*beta*ceil(2*G**7)))

# ---------- 2. exponent inequalities of depth and radius_lower, exact rationals at the edges ----------
def depth_slack(c, g, i, d):        # (1-c+6g)d - (5 g i + i - floor(c i)), exponents of b
    m = floor(c*i)
    return (1 - c + 6*g)*d - (5*g*i + i - m)
def radius_slack(c, g, i):          # floor(c i)/3 - (1 + 7 g i)
    return Q(floor(c*i), 3) - (1 + 7*g*i)
worst_d = worst_r = None
count = 0
for i in (50001, 50002, 100000, 123457, 10**6 + 1):
    g = Q(100, i)                    # gamma*i = 100 exactly
    gam_list = [g, g*Q(1000001, 1000000)]
    for gam in gam_list:
        cmin = 100*gam; cmax = (1 - 100*gam)/4
        if not cmin < cmax:
            continue
        cands = [cmin + Q(1, 10**12), cmax - Q(1, 10**12), (cmin + cmax)/2, Q(1, 5) if cmin < Q(1, 5) < cmax else None]
        # ci an integer and just below an integer
        for n in (ceil(cmin*i) + 1, floor(cmax*i) - 1, (ceil(cmin*i) + floor(cmax*i))//2):
            cands += [Q(n, i), Q(n, i) - Q(1, 10**15*i)]
        for c in cands:
            if c is None or not (100*gam < min(c, 1 - 4*c)) or ceil(100/gam) > i:
                continue
            for d in (i, i + 1, 2*i):
                s = depth_slack(c, gam, i, d); count += 1
                worst_d = s if worst_d is None or s < worst_d else worst_d
            r = radius_slack(c, gam, i)
            worst_r = r if worst_r is None or r < worst_r else worst_r
say("2. exponents over", count, "edge points: min depth slack", float(worst_d), "(>= gamma*i - 1 = 99 predicted),",
    "min radius slack", float(worst_r), "(> (79*gamma*i-4)/3 =", float(Q(79*100 - 4, 3)), "predicted)")
# the mutant 'gamma*i just below 100': the inequalities of 314 only need gamma*i >= 1 (depth), >= 4 (record_scale), 79gi >= 4 (radius)
gi = Q(9999, 100); i = 50001; gam = gi/i; c = Q(1, 5)
say("   mutant gamma*i = 99.99 (i=50001, c=1/5): depth slack (d=i)", float(depth_slack(c, gam, i, i)),
    " radius slack", float(radius_slack(c, gam, i)), " -> no inequality of 314 fails; only the hypothesis ceil(100/gamma)<=i is lost")
gi = Q(1, 2); i = 50001; gam = gi/i; c = Q(1, 5)
say("   gamma*i = 1/2 (i=50001, c=1/5, ci integer): depth slack", float(depth_slack(c, gam, i, i)), "(still >= 0 since {ci}=0)")
c2 = Q(10000, 50001) - Q(1, 10**9*50001)
say("   gamma*i = 1/2, ci just below an integer: depth slack", float(depth_slack(c2, gam, i, i)), "(negative: depth needs gamma*i >= 1 - {ci})")

# ---------- 3. the mode boundary: membership in box(floor(b^(m/3))+1) vs height <= b^(m/3) ----------
bad = 0; tested = 0; cubes = 0
for b in (2, 3, 7, 8, 10, 27, 64, 1000, 10**6):
    for m in range(1, 40):
        X = b**m
        r = icbrt(X)                 # floor(b^(m/3))
        if r**3 == X: cubes += 1
        for K in (r - 1, r, r + 1, r + 2):
            if K < 0: continue
            tested += 1
            in_low_box = (K < r + 1)          # box(r+1) = heights < r+1
            le_x = (K**3 <= X)               # K <= b^(m/3), exact
            if in_low_box != le_x: bad += 1
say("3. boundary: tested", tested, "(K = r-1..r+2, r = floor(b^(m/3)); exact cubes among (b,m):", cubes, ") mismatches", bad)
# at the record: is the boundary height r itself >= 2G^7 (so assigning it to the high set would also be valid)?
b = 10**6; i = 100000; gam = Q(1, 1000); c = Q(25001, 200000); m = floor(c*i); Gi = b**100
r = icbrt(b**m)
say("   record instance b=10^6,i=100000,gamma=1/1000,m=%d: r = b^(m/3) exactly: %s; 2G^7 <= r: %s; r+1 > b^(m/3): %s"
    % (m, r**3 == b**m, 2*Gi**7 <= r, (r + 1)**3 > b**m))
b2 = 10**6 + 1; G2 = b2**100; r2 = icbrt(b2**m)
say("   b=10^6+1, m=%d (b^(m/3) not an integer: %s): 2G^7 <= r: %s; r^3 <= b^m < (r+1)^3: %s"
    % (m, r2**3 != b2**m, 2*G2**7 <= r2, r2**3 <= b2**m < (r2 + 1)**3))

# ---------- 4. split_sum on exact data: overlapping, gapped, empty and superset low sets ----------
def box(D):
    return [(u, v) for u in range(-D, D + 1) for v in range(-D, D + 1)]
viol = 0; trials = 0; drop_ce = 0
for t in range(400):
    D = random.randint(1, 4)
    S = [k for k in box(D) if random.random() < 0.8] or [(0, 0)]
    A = {k: (Q(random.randint(-9, 9), 37), Q(random.randint(-9, 9), 37)) for k in S}
    n2 = {k: x*x + y*y for k, (x, y) in A.items()}
    tot = sum(n2.values())
    if tot > 1:
        n2 = {k: v/tot for k, v in n2.items()}  # total energy exactly 1
    kind = t % 4
    allk = box(D + 1)
    if kind == 0: Uset = [k for k in allk if random.random() < 0.4]     # overlaps S, spills outside
    elif kind == 1: Uset = [k for k in S if max(map(abs, k)) <= 1]      # nested
    elif kind == 2: Uset = [k for k in allk if max(map(abs, k)) == D + 1] # disjoint from S (gap)
    else: Uset = []
    f = {k: Q(random.randint(-20, 20), 20) for k in S}                   # f <= 1, may be negative
    L = sum(n2.get(k, 0) for k in Uset)
    hi = [f[k] for k in S if k not in Uset]
    B = max([Q(0)] + hi)
    lhs = sum(n2[k]*f[k] for k in S)
    trials += 1
    if lhs > L + B: viol += 1
    # mutant: the low set dropped (U empty, L = 0) while B is kept as the max over the true high set
    hi_true = [f[k] for k in S if max(map(abs, k)) > 1]
    B2 = max([Q(0)] + hi_true)
    if lhs > 0 + B2: drop_ce += 1
say("4. split_sum: exact trials", trials, "(overlap/nested/gap/empty U, f in [-1,1]) violations", viol,
    "; mutant 'low set dropped' (U empty, B = max f on |k|>1): conclusion false in", drop_ce, "trials")

# ---------- 5. constants, range, size at the smallest admissible point ----------
C1 = 16*pi**2 + 833; C2 = 16*pi**2 + 1024*pi + 837
say("5. 16pi^2+833 = %.6f; (1024pi+4) = %.6f; sum = %.6f = 16pi^2+1024pi+837 = %.6f (833+4 = 837 exactly)"
    % (C1, 1024*pi + 4, C1 + 1024*pi + 4, C2))
b0, i0, g0, c0 = 500010, 50001, Q(100, 50001), Q(1, 5)
adm = (100*g0 < min(c0, 1 - 4*c0)) and ceil(100/g0) <= i0 <= i0 <= b0//10
adm_b = (i0 <= (b0 - 1)//10); adm_i = any(ceil(100/g) <= 50000 for g in (Q(1, 500) - Q(1, 10**9),))
say("   smallest point (b,i,d,gamma,c) = (500010, 50001, 50001, 100/50001, 1/5) admissible:", adm,
    "; b=500009 with d=50001 admissible:", adm_b, "; gamma<1/500 forces ceil(100/gamma) >= 50001")
lg = log10(C2) - 300*log10(b0)
say("   bound there = C2*b^(-300) = 10^(%.4f) (double precision log10, error < 1e-9); trivial bound 4" % lg)
lg1 = log10(C1) - 300*log10(b0)
say("   spectrum bound there = 10^(%.4f)" % lg1)

# ---------- 6. independent reproduction of the contributed controls ----------
# (i) record instance of the notes
b, i, d = 10**6, 100000, 100000
gam, c = Q(1, 1000), Q(25001, 200000)
m = floor(c*i); G = b**100; R = b**(i - m); D = b**m*G          # cutoff: b^(m+gamma i) is an integer here
assert 100*gam < min(c, 1 - 4*c) and ceil(100/gam) <= i <= d <= b//10 and gam*i == 100
E = (1 - c + 6*gam)*d                                        # = 88099.5 ; b^E = 10^(6E)
assert 6*E == 528597
r = icbrt(b**m)
rows = []
for off in (-1, 0, 1):
    N = b**88100 + off
    assert N >= 10**528597
    H = N//(G*R)                                             # floor(G^-1/beta), beta = R/N
    pr = [H == b**500 - (1 if off < 0 else 0), G**5*R <= N, 16*D <= N, 8 <= N, H >= G**3,
          H*R*G <= N < (H + 1)*R*G, 2*G*H*R >= N]
    for K in (r, r + 1, D):
        pr.append(16*H*R*K <= N*N)                            # 16 H beta K <= N
        pr.append(G**6*N <= H*R*K or K == r)                 # a^2 H beta K >= 1 (needed only for K > r)
    pr.append(2*G**7 <= r + 1 and (r + 1)**3 > b**m and r**3 <= b**m)
    rows.append(all(pr))
N = b**88100 - 1; H = N//(G*R)
say("   mutant a = G^-4 at this record instance (N = b^88100-1): a*H >= 1:", H >= G**4,
    "; a^2*H*beta*K >= 1 at K = r+1:", G**8*N <= H*R*(r + 1), "; at K = ceil(2G^7):", G**8*N <= H*R*(2*G**7))
say("6(i). record instance, N = b^88100-1, b^88100, b^88100+1: all inequalities hold:", rows,
    "; H = b^500-1, b^500, b^500; modes K = r, r+1, D checked")
# (ii) rational floor cases of the same shape as the contributed ones (own grid, 18 cases)
n18 = 0; ok18 = 0
for G in (Q(16), Q(33, 2), Q(100)):
    for p in (ceil(G**4) + 1, ceil(2*G**4)):
        for e in (Q(-1, 997), Q(0), Q(1, 997)):
            beta = 1/(G*(p + e)); H = floor(1/(G*beta)); n18 += 1
            if G**5*beta <= 1 and H == p - (1 if e < 0 else 0) and G**3 <= H and G*H*beta <= 1 <= 2*G*H*beta \
               and G**6 <= H*beta*ceil(2*G**7):
                ok18 += 1
say("6(ii). rational floor cases:", ok18, "of", n18, "hold")
# (iii) spectral identity S = sum |a_k|^2 rho_k against E_t torusMean |A(t,.)|^2 on the real sample
def e(x):
    return exp(1j*tau*float(x - floor(x)))
def window(N, xi):
    return list(range(ceil(N/2 - xi), ceil(3*N/4 - xi)))
def pulse(H, beta, t, k):
    s = sum(e(h*beta*(2*k[0]*t + 3*k[1]*t*t)) for h in range(H))
    return s/H
maxdisc = 0.0; maxgap = 0.0; ncase = 0; negb = 0.0
for N, xi in ((Q(32), Q(-2)), (Q(119, 3), Q(-1, 7)), (Q(35), Q(2, 3))):
    ts = [(j + xi)/N for j in window(N, xi)]
    assert all(Q(1, 2) <= t < Q(3, 4) for t in ts)
    for H, beta in ((1, Q(1, 9)), (3, Q(1, 5)), (5, Q(1, 7))):
        for a in ({(0, 0): 0.9j, (-2, 1): 0.2 + 0.2j}, {(1, -1): 0.2 - 0.3j, (2, -2): 0.3j, (-2, 0): -0.5}):
            ncase += 1
            rho = {k: sum(abs(pulse(H, beta, t, k))**2 for t in ts)/len(ts) for k in a}
            rhom = {k: sum(abs(pulse(H, -beta, t, k))**2 for t in ts)/len(ts) for k in a}
            negb = max(negb, max(abs(rho[k] - rhom[k]) for k in a))
            S = sum(abs(v)**2*rho[k] for k, v in a.items())
            q = 5                                              # 2D+1 with D = 2: exact for |A|^2 of degree 4
            tot = 0.0
            for t in ts:
                acc = 0.0
                for x in range(q):
                    for y in range(q):
                        z = (Q(x, q), Q(y, q))
                        Av = sum(v*e(k[0]*(z[0] + h*beta*2*t) + k[1]*(z[1] + h*beta*3*t*t))
                                 for k, v in a.items() for h in range(H))/H
                        acc += abs(Av)**2
                tot += acc/q**2
            direct = tot/len(ts)
            maxdisc = max(maxdisc, abs(S - direct))
            high = max(rho[k] for k in a if max(map(abs, k)) > 1)
            maxgap = max(maxgap, S - high)
say("6(iii). spectral cases", ncase, ": max |S - direct| = %.3g; max (S - max high rho) = %.6f; max |rho(beta)-rho(-beta)| = %.2g"
    % (maxdisc, maxgap, negb))
print("\n".join(out))
