#!/usr/bin/env python3
"""C10S3 check.py -- numerical checks of every new or changed lemma of PROOF.md (Theorem S3).
Run: nice -n 19 python3 -I -u check.py > check_out.txt ; exits non-zero if any check fails.
Sections follow PROOF.md: P (parameters, Sec. 9), 1 (model identities, Sec. 2), 2 (envelope, Lemma 3.1*),
3 (arc mass with position-dependent envelopes, Lemma 5.1*), 4 (transfer size, Lemma 4.6), 5 (dichotomy,
Lemma 6.3), 6 (Dirichlet kernel and Lipschitz, Lemma 6.4/3.3*), 7 (Lemma U*), 8 (edge average and the
simplified epsilon, Lemma 8.2 / Sec. 8.4), 9 (nu(s) for cube residues), 10 (the gap example, Sec. 10),
11 (small-b sanity: exact distributions against the main term; the director's probe line)."""
import math, cmath, random, sys

FAILS = []
def check(cond, msg):
    if not cond:
        FAILS.append(msg); print("  FAIL:", msg)
def e(x): return cmath.exp(2j*math.pi*x)
def nrm(x):  # distance to nearest integer, float
    return abs(x - round(x))
LN2 = math.log(2)

# ---------------------------------------------------------------- P. parameters (PROOF Sec. 9)
print("P. parameters")
def kappa_ok(k):  # (K): G := k ln2 + 4 <= b^(1/1164)
    return 1164*math.log(k*LN2 + 4) <= k*LN2
k0 = next(k for k in range(1197, 10**6) if kappa_ok(k))
print(f"  least k >= 1197 with 1164 ln(k ln2 + 4) <= k ln2 : k0 = {k0}")
check(k0 == 15599, "k0 should be 15599")
# monotone beyond: Phi'(k) = ln2 (1 - 1164/(k ln2 + 4)) > 0 for k ln2 + 4 > 1164
check(k0*LN2 + 4 > 1164, "Phi increasing at k0")
check(all(kappa_ok(k) for k in range(k0, k0 + 20000)), "kappa condition persists")
check(not kappa_ok(k0 - 1), "k0 - 1 fails")
def params(A):
    a = math.ceil(A); m0 = math.ceil(1.8*A) + 4
    K1 = 78*m0 + 1; K2 = 232*m0 + 1; D = 311*m0 + 3*a + 5
    c1 = 17*(m0/3 + 1.2*A + 2)
    return a, m0, K1, K2, D, c1
for A in [1, 1.3, 2, 3.7, 5, 10, 47.2, 100, 1000]:
    a, m0, K1, K2, D, c1 = params(A)
    check(D == K1 + K2 + 3*a + m0 + 3, "D identity")
    for k in [k0, k0 + 1, 40000, 10**6]:
        lb = lambda x: math.log2(x)/k   # log_b
        G = k*LN2 + 4
        # Q_T0 <= b^K1, V_T0 <= b^K2 (k >= 714), p0 <= 156 m0 + 1, s0 <= 232 m0 + 1
        check(240/k + 78*m0 <= K1 and 714/k + 232*m0 <= K2, "K1/K2")
        p0 = math.ceil(481/k + 156*m0); s0 = math.ceil(716/k + 232*m0)   # 2V+1 <= 2^716 b^(232 m0)
        check(p0 <= 156*m0 + 1 and s0 <= 232*m0 + 1 and p0 <= D and s0 <= D, "p0, s0 <= D")
        check(D >= K1 + K2 + 2 and D >= K2 + 4 and D >= K1 + 1, "D >= K1 + K2 + 2")
        # (i): 2 pi b^(A + K2 - D) <= b^(-m0/3 - 1.2A - 2)
        check(lb(2*math.pi) + A + K2 - D <= -m0/3 - 1.2*A - 2, "(i)")
        # E_small: 13.62 G^3 b^(1 - 2 m0/3) <= b^(-1.2A - 3/2)
        check(lb(13.62) + 3*math.log(G)/(k*LN2) + 1 - 2*m0/3 <= -1.2*A - 1.5, "E_small")
        # E_big: 4 G^(388 m0 + 2) * 3 b^(-m0/3 - 1.2A - 2) <= b^(-1.2A - 3/2)
        check(lb(12) + (388*m0 + 2)*math.log(G)/(k*LN2) - m0/3 - 1.2*A - 2 <= -1.2*A - 1.5, "E_big")
        # (ii): rho^(c1 k) <= b^(-(m0/3 + 1.2A + 2)) ; ln(1/0.96) * 17 >= ln 2
        check(-math.log(0.96)*c1*k >= (m0/3 + 1.2*A + 2)*k*LN2, "(ii)")
        # (iii): M' >= (K1+2) ceil(c1 k) >= K1 + 4 + m0/3 + 1.2A
        check((K1 + 2)*math.ceil(c1*k) >= K1 + 4 + m0/3 + 1.2*A, "(iii)")
    Wlow = 2*D + (K1 + 2)*math.ceil(c1*k0)
    c3 = (K1 + 2)*(c1 + 1) + 2*D
    print(f"  A={A}: m0={m0} K1={K1} K2={K2} D={D} c1={c1:.2f} W_low(A,k0)={Wlow:.4e} c3={c3:.0f}")
print(f"  -log(0.96)*17 = {-math.log(0.96)*17:.6f} >= ln2 = {LN2:.6f}")
check(-math.log(0.96)*17 >= LN2, "17 ln(1/rho) >= ln 2")
print(f"  13.62 >= 4*2^(1/3)/(1-2^(-2/3)) = {4*2**(1/3)/(1-2**(-2/3)):.5f}")
check(4*2**(1/3)/(1 - 2**(-2/3)) <= 13.62, "E_small constant")

# ---------------------------------------------------------------- helpers
def digits(N, b, w): return [(N // b**i) % b for i in range(w)]
def phi1(t, b):  # (1/b) sum_{d<b} e(-d t)
    s = 0
    for d in range(b): s += e(-d*t)
    return s/b
def phi1_abs_closed(t, b):
    u = nrm(t)
    if u < 1e-15: return 1.0
    return abs(math.sin(math.pi*b*t))/(b*abs(math.sin(math.pi*t)))
def icbrt_ceil(x):  # least r >= 0 with r^3 >= x (exact binary search)
    lo, hi = 0, 1 << ((x.bit_length() + 2)//3 + 1)
    while lo < hi:
        mid = (lo + hi)//2
        if mid**3 >= x: hi = mid
        else: lo = mid + 1
    return lo
def interval(b, w):  # I_w = [N1, N2)
    return icbrt_ceil(b**(w-1)), icbrt_ceil(b**w)

# ---------------------------------------------------------------- 1. model identities (PROOF Sec. 2)
print("1. expansion of chi, of each chi_mod_J, and the exact inversion identity (b=8, w=5, D=1)")
b, w, D = 8, 5, 1
N1, N2 = interval(b, w); ns = list(range(N1, N2)); M = len(ns)
edge = list(range(D)) + list(range(w - D, w)); mid = list(range(D, w - D)); Mp = len(mid)
BW = b**w
cubes = [n**3 for n in ns]
Z = [sum(e(h*c/BW) for c in cubes)/M for h in range(BW)]
def mu(y): return sum(e(y*d) for d in range(b))/b          # mu(y) = phi1(-y)
rng = random.Random(5)
for trial in range(3):
    theta = rng.random()
    # true chi
    chi_dir = sum(e(theta*sum(digits(c, b, w))) for c in cubes)/M
    # phi tables per position for speed: factor at position i depends on b^i alpha mod 1
    def Fhat(h, local):  # local(i, t) -> factor
        a = h/BW; p = 1
        for i in range(w): p *= local(i, (b**i*a) % 1.0)
        return p
    chi_fou = sum(Fhat(h, lambda i, t: phi1(t - theta, b))*Z[h] for h in range(BW))
    check(abs(chi_dir - chi_fou) < 1e-9, "chi = sum_h Fhat Z")
    for J in [0, 3, b - 2]:
        xJ = J/(b - 1); muJ = mu(theta - xJ)
        closed = muJ**Mp*sum(e((theta - xJ)*sum(digits(c, b, w)[i] for i in edge))*e(J*c/(b-1)) for c in cubes)/M
        direct = sum(muJ**Mp*e(theta*sum(digits(c, b, w)[i] for i in edge))*e(J*sum(digits(c, b, w)[i] for i in mid)/(b-1)) for c in cubes)/M
        fou = sum(Fhat(h, lambda i, t: phi1(t - theta, b) if i in edge else muJ*phi1(t - xJ, b))*Z[h] for h in range(BW))
        check(abs(closed - direct) < 1e-9 and abs(closed - fou) < 1e-9, f"chi_mod_J closed form / transform J={J}")
    print(f"  theta={theta:.4f}: |chi direct - Fourier| = {abs(chi_dir-chi_fou):.1e}; model J identities ok")
# inversion: int_0^1 chi_mod(theta) e(-theta s) = (b-1) E[1[n^3 = s mod b-1] U_{M'}(s - Sigma_edge)]
def U_exact(b, N):
    dist = [1.0]
    for _ in range(N):
        L = len(dist); pre = [0.0]*(L + 1)
        for i in range(L): pre[i+1] = pre[i] + dist[i]
        new = [0.0]*(L + b - 1)
        for x in range(L + b - 1):
            lo = max(0, x - b + 1); hi = min(L - 1, x)
            new[x] = (pre[hi+1] - pre[lo])/b
        dist = new
    return dist
UM = U_exact(b, Mp)
def Uval(dist, x): return dist[x] if 0 <= x < len(dist) else 0.0
Ls = 64  # > w(b-1)+1 = 36: no aliasing onto frequency 0
sedge = [sum(digits(c, b, w)[i] for i in edge) for c in cubes]
def chi_mod(theta):
    tot = 0
    for J in range(b - 1):
        xJ = J/(b - 1)
        tot += mu(theta - xJ)**Mp*sum(e((theta - xJ)*v)*e(J*c/(b-1)) for v, c in zip(sedge, cubes))/M
    return tot
grid = [chi_mod(l/Ls) for l in range(Ls)]
worst = 0
for s in range(0, w*(b-1) + 1):
    inv = sum(grid[l]*e(-l*s/Ls) for l in range(Ls))/Ls
    rhs = (b - 1)*sum(Uval(UM, s - v) for v, c in zip(sedge, cubes) if (c - s) % (b - 1) == 0)/M
    worst = max(worst, abs(inv - rhs))
check(worst < 1e-9, "inversion identity of the global model")
print(f"  inversion identity: max |int chi_mod e(-theta s) - (b-1)E[1[n^3=s]U_M'(s-v)]| = {worst:.1e}")

# ---------------------------------------------------------------- 2. envelope g_c (Lemma 3.1*)
print("2. envelope g_c: |phi1(t - c)| <= g_c(cell of t); G_* = 3 + H_{b/2-2} + 1/(b-2) <= ln b + 3.33")
def gam(j): return 1.0 if j <= 1 else 1/(2*(j - 1))
def g_c(a, c, b):
    ac = math.floor(b*(c % 1.0)); j = (a - ac) % b; return gam(min(j, b - j))
for b in [64, 128, 256, 1024]:
    Gs = sum(gam(min(j, b - j)) for j in range(b))
    H = sum(1/i for i in range(1, b//2 - 1))
    check(abs(Gs - (3 + H + 1/(b - 2))) < 1e-12 and Gs <= math.log(b) + 3.33 and Gs >= 1, "G_* formula/bound")
    worst = 0
    for _ in range(4000):
        c = rng.random(); a = rng.randrange(b)
        # include cell ends and c at its cell ends
        x = rng.choice([0.0, 1 - 1e-12, rng.random()])
        if rng.random() < 0.2: c = (math.floor(b*c) + rng.choice([0.0, 1 - 1e-12]))/b
        t = (a + x)/b
        r = phi1_abs_closed(t - c, b)/g_c(a, c, b)
        worst = max(worst, r)
    check(worst <= 1 + 1e-9, f"envelope b={b}")
    print(f"  b={b}: G_*={Gs:.4f} <= ln b + 3.33 = {math.log(b)+3.33:.4f}; max |phi1|/g = {worst:.4f}")

# ---------------------------------------------------------------- 3. arc mass, position-dependent envelopes (Lemma 5.1*)
print("3. Lemma 5.1* (position-dependent envelopes) by brute force")
from fractions import Fraction
def arcset(b, w, Q, V):
    BW = b**w; S = set()
    rats = {Fraction(a, q) for q in range(1, Q + 1) for a in range(q)}
    for r in rats:
        centre = r*BW
        lo = math.ceil(centre - V); hi = math.floor(centre + V)
        for h in range(lo, hi + 1): S.add(h % BW)
    return S
for (b, w, Q, V) in [(4, 5, 2, 1), (4, 6, 3, 2), (8, 4, 2, 1), (8, 4, 3, 3), (4, 7, 4, 5), (16, 3, 2, 1), (8, 5, 5, 2)]:
    S = arcset(b, w, Q, V)
    p = math.ceil(math.log(2*Q*Q, b) - 1e-12); s = math.ceil(math.log(2*V + 1, b) - 1e-12)
    for trial in range(6):
        gs = [[rng.random()**3 if rng.random() < 0.8 else 1.0 for _ in range(b)] for _ in range(w)]
        for g in gs: g[rng.randrange(b)] = 1.0
        G = max(1.0, max(sum(g) for g in gs))
        tot = 0.0
        for h in S:
            ds = digits(h, b, w)[::-1]   # a_1 .. a_w (a_1 most significant)
            pr = 1.0
            for j in range(w): pr *= gs[j][ds[j]]
            tot += pr
        check(tot <= 4*G**(p + s) + 1e-9, f"5.1*(b) b={b} w={w}")
        if p + s <= w:  # (a): omega = prefix * suffix product only
            tot2 = 0.0
            for h in S:
                ds = digits(h, b, w)[::-1]; pr = 1.0
                for j in list(range(p)) + list(range(w - s, w)): pr *= gs[j][ds[j]]
                tot2 += pr
            check(tot2 <= 4*G**(p + s) + 1e-9, f"5.1*(a) b={b} w={w}")
    print(f"  b={b} w={w} Q={Q} V={V}: |A|={len(S)}, p+s={p+s}: ok")

# ---------------------------------------------------------------- 4. transfer: M >= b^(w/3)/2 (Lemma 4.6)
print("4. M = #I_w >= b^(w/3)/2, i.e. 8 M^3 >= b^w (exact integers)")
for b in [64, 128, 256, 1024, 2**16]:
    for w in range(1, 61):
        N1, N2 = interval(b, w); Mw = N2 - N1
        check(8*Mw**3 >= b**w, f"M size b={b} w={w}")
        check((N1 - 1)**3 < b**(w-1) <= N1**3 and (N2 - 1)**3 < b**w <= N2**3, "interval ends")
print("  ok for b in {64,128,256,1024,2^16}, w = 1..60")

# ---------------------------------------------------------------- 5. dichotomy (Lemma 6.3)
print("5. Lemma 6.3: r of denominator <= b^K, x_J = J/(b-1); r - x_J dyadic => b^i r = x_J (i >= K+1);")
print("   else ||b^i(r - x_J)|| >= b^(-K-1) (i >= K+1) and every K+2 consecutive i >= K+1 contain one with >= 1/(b+1);")
print("   at most one J*; J* exists iff (b-1) r dyadic")
def is_pow2(n): return n & (n - 1) == 0
for (b, K) in [(4, 1), (4, 2), (4, 3), (8, 1), (8, 2), (16, 1), (16, 2), (64, 1)]:
    qmax = b**K; cnt = 0
    for q in range(1, qmax + 1):
        if b == 64 and q > 400 and rng.random() > 0.05: continue
        for a_ in range(q):
            if math.gcd(a_, q) != 1: continue
            cnt += 1
            dy = []
            for J in range(b - 1):
                num = a_*(b - 1) - J*q; den = q*(b - 1)
                g = math.gcd(num, den); n0, d0 = num//g, den//g
                if is_pow2(d0):
                    dy.append(J)
                    for i in range(K + 1, K + 6):
                        check((n0*b**i) % d0 == 0, "dyadic case")
                else:
                    seq = []
                    for i in range(K + 1, K + 1 + 4*(K + 2)):
                        m = (num*pow(b, i, den)) % den; dist = min(m, den - m)
                        check(dist*b**(K + 1) >= den, "lower bound b^(-K-1)")
                        seq.append((b + 1)*dist >= den)
                    for st in range(len(seq) - (K + 2) + 1):
                        check(any(seq[st:st + K + 2]), f"K+2 window b={b} K={K} r={a_}/{q} J={J}")
            check(len(dy) <= 1, "J* unique")
            tn = a_*(b - 1); g = math.gcd(tn, q)
            check((len(dy) == 1) == is_pow2(q//g), "J* exists iff (b-1) r dyadic")
    print(f"  b={b} K={K}: {cnt} rationals x {b-1} windows ok")

# ---------------------------------------------------------------- 6. Dirichlet kernel identity, Lipschitz (Lemma 6.4, 3.3*)
print("6. prod_{i=D}^{D+L-1} phi1(b^i y) = b^-L sum_{d<b^L} e(-d b^D y); |.| <= 1/(2 b^L ||b^D y||); |phi1(x)-phi1(y)| <= pi b |x-y|")
for (b, Dd, L) in [(4, 1, 3), (8, 2, 2), (8, 0, 3), (16, 1, 2)]:
    for _ in range(20):
        y = rng.random()
        lhs = 1
        for i in range(Dd, Dd + L): lhs *= phi1(b**i*y, b)
        rhs = sum(e(-d*b**Dd*y) for d in range(b**L))/b**L
        check(abs(lhs - rhs) < 1e-9, "Dirichlet identity")
        check(abs(rhs) <= 1/(2*b**L*nrm(b**Dd*y)) + 1e-12, "Dirichlet bound")
worstL = 0
for b in [64, 128]:
    for _ in range(300):
        x = rng.uniform(-1, 1); y = x + rng.uniform(-0.05, 0.05)
        worstL = max(worstL, abs(phi1(x, b) - phi1(y, b))/(math.pi*b*abs(x - y)))
check(worstL <= 1, "Lipschitz")
print(f"  ok; Lipschitz ratio max {worstL:.3f}")

# ---------------------------------------------------------------- 7. Lemma U* (uniform in b, any parity)
print("7. Lemma U*: |sigma_N sqrt(2pi) U_N(x) - exp(-y^2/(2 sigma_N^2))| <= eps_U*(N), every integer x, y = x - c_N")
def epsU(N):
    return 0.2001/N + (1 + 0.7237*math.sqrt(N))*math.exp(-0.4111*N) + 0.7237*math.sqrt(N)*2.0**(1 - N)/(N - 1)
cases = [(64, list(range(4, 41)) + [64, 65, 127, 200]), (128, [4, 5, 7, 16, 33, 64, 101]), (256, [4, 5, 9, 31, 64]),
         (4096, [4, 5, 6, 7, 8, 11, 16]), (2**15, [4, 5, 6])]
for b, Ns in cases:
    dist = [1.0]; cur = 0
    for N in sorted(Ns):
        while cur < N:
            L = len(dist); pre = [0.0]*(L + 1)
            for i in range(L): pre[i+1] = pre[i] + dist[i]
            new = [0.0]*(L + b - 1)
            for x in range(L + b - 1):
                lo = max(0, x - b + 1); hi = min(L - 1, x)
                new[x] = (pre[hi+1] - pre[lo])/b
            dist = new; cur += 1
        cN = N*(b - 1)/2; sig = math.sqrt(N*(b*b - 1)/12); f = sig*math.sqrt(2*math.pi)
        err = max(abs(f*dist[x] - math.exp(-(x - cN)**2/(2*sig*sig))) for x in range(len(dist)))
        check(err <= epsU(N), f"Lemma U* b={b} N={N}")
        if N in (4, 5, 64, 65) or b >= 4096:
            print(f"  b={b} N={N}: N*err = {N*err:.4f}, N*eps_U* = {N*epsU(N):.4f}")
# the old C10S bound is not uniform in b: its term 0.7237 b sqrt(N) e^(-0.4111N) at b = 2^15, N = 4
print(f"  (C10S's eps_U at b=2^15, N=4: {0.2001/4 + (2 + 0.7237*2**15*2)*math.exp(-0.4111*4):.1f}; eps_U*(4) = {epsU(4):.4f})")
for N in range(64, 5000):
    check(epsU(N) <= 0.21/N, "eps_U* <= 0.21/N for N >= 64")

# ---------------------------------------------------------------- 8. edge average (Lemma 8.2) and the simplified epsilon (Sec. 8.4)
print("8. eq. (8.3) at the extreme points; the simplified bound 25 lambda + 0.43 w^(-1/3) at extreme parameters")
worst = 0
for _ in range(20000):
    g0 = rng.uniform(0.05, 1); nm = rng.uniform(0, 0.3); npl = rng.uniform(0, 0.3); eps = rng.uniform(0, 0.02)
    Lo = g0*math.exp(-nm) - eps; Hi = g0*math.exp(npl) + eps
    if Lo <= 0: continue
    u = -math.log(g0)
    bound = (math.exp(npl) - math.exp(-nm) + 2*eps*math.exp(u))/(math.exp(-nm) - eps*math.exp(u))
    for P, Uu in [(Lo, Hi), (Hi, Lo)]:
        worst = max(worst, abs(P/Uu - 1)/bound)
check(worst <= 1 + 1e-9, "(8.3)")
print(f"  (8.3): worst |R-1|/bound = {worst:.6f}")
def eps_full(b, w, D, y0):
    N = w - 2*D; X = D*(b - 1)
    sN2 = N*(b*b - 1)/12
    u = y0*y0/(2*sN2); npl = abs(y0)*X/sN2; nmi = (2*abs(y0)*X + X*X)/(2*sN2); eU = epsU(N)
    den = math.exp(-nmi) - eU*math.exp(u)
    if den <= 0: return float('inf')
    return (math.exp(npl) - math.exp(-nmi) + 2*eU*math.exp(u))/den
worst = 0; ncase = 0
for D in [1874, 2500, 10**4, 10**6, 10**8]:
    for lam in [1e-3, 3e-4, 1e-5]:
        for Cmode in ["0", "1", "max", "mid"]:
            for b in [2.0**20, 2.0**60]:
                C = {"0": 0.0, "1": 1.0, "mid": 2.0}.get(Cmode, None)
                if Cmode == "max":
                    # largest C with C <= 0.33 sqrt(ln w) where w = ((C+1)D/lam)^2: fixed point iteration
                    C = 1.0
                    for _ in range(60): C = 0.33*math.sqrt(math.log(((C + 1)*D/lam)**2))
                    C *= 0.999999
                w = ((C + 1)*D/lam)**2
                if C > 0.33*math.sqrt(math.log(w)): continue
                y0 = C*b*math.sqrt(w)
                val = eps_full(b, w, D, y0); simp = 25*lam + 0.43*w**(-1/3)
                worst = max(worst, val/simp); ncase += 1
                check(val <= simp, f"simplified eps D={D} lam={lam} C={C}")
print(f"  simplified bound: {ncase} extreme cases, worst exact/simplified = {worst:.4f}")

# ---------------------------------------------------------------- 9. nu(s) for cube residues
print("9. (b-1) nu(s) >= R(s)(1 - (b-1)/M) and <= R(s)(1 + (b-1)/M), R(s) = #cube roots of s mod b-1")
for b in [64, 128]:
    for w in [7, 8, 9, 10]:
        N1, N2 = interval(b, w); Mw = N2 - N1
        cnt = [0]*(b - 1)
        # count n in [N1, N2) by residue: exact via arithmetic
        for r in range(b - 1):
            cnt[r] = (N2 - 1 - r)//(b - 1) - (N1 - 1 - r)//(b - 1)
        nu = [0]*(b - 1); R = [0]*(b - 1)
        for r in range(b - 1):
            nu[pow(r, 3, b - 1)] += cnt[r]; R[pow(r, 3, b - 1)] += 1
        for s in range(b - 1):
            val = (b - 1)*nu[s]/Mw
            check(R[s]*(1 - (b - 1)/Mw) - 1e-12 <= val <= R[s]*(1 + (b - 1)/Mw) + 1e-12, "nu bound")
    print(f"  b={b}: ok (w = 7..10); cube residues mod {b-1}: {sum(1 for r in R if r)}")

# ---------------------------------------------------------------- 10. the gap example (Sec. 10)
print("10. the window-boundary example: theta = 1/(2(b-1)), alpha = 1/(b^2-1): every factor |phi1(b^i alpha - theta)| = |phi1(1/(2(b+1)))|")
for b in [2**7, 2**10, 2**20, 2**40]:
    a = Fraction(1, b*b - 1); th = Fraction(1, 2*(b - 1))
    vals = set()
    for i in range(6):
        t = (b**i*a - th) % 1
        tt = float(t if t <= Fraction(1, 2) else t - 1)
        vals.add(round(tt*2*(b + 1), 9))
    f = phi1_abs_closed(1/(2*(b + 1)), b)
    check(vals <= {1.0, -1.0} and abs(f - 2/math.pi) < 2/b, "gap example")
    # (b-1) alpha = 1/(b+1) is not dyadic: no J*
    print(f"  b=2^{b.bit_length()-1}: b^i alpha - theta = +-1/(2(b+1)) for all i; |phi1| = {f:.6f} (2/pi = {2/math.pi:.6f})")

# ---------------------------------------------------------------- 11. small-b sanity (no claim at these b)
print("11. exact distributions of s3(n), n uniform on I_w, against the main term (b-1) nu(s) U_w(s) (exact U_w)")
def run_exact(b, w):
    k = b.bit_length() - 1
    chunk = max(1, 16//k)          # digits per table chunk
    cb = chunk*k; mask = (1 << cb) - 1
    tab = [0]*(1 << cb)
    for x in range(1, 1 << cb): tab[x] = tab[x >> k] + (x & (b - 1))
    N1, N2 = interval(b, w); Mw = N2 - N1
    hist = {}; bad = 0
    for n in range(N1, N2):
        v = n*n*n; s = 0
        while v: s += tab[v & mask]; v >>= cb
        if (s - n*n*n) % (b - 1): bad += 1
        hist[s] = hist.get(s, 0) + 1
    check(bad == 0, "lattice s3 = n^3 mod b-1")
    Uw = U_exact(b, w)
    nu = [0]*(b - 1)
    for r in range(b - 1):
        c = (N2 - 1 - r)//(b - 1) - (N1 - 1 - r)//(b - 1)
        nu[pow(r, 3, b - 1)] += c
    tv = 0.0; tvU = 0.0
    for s in range(len(Uw)):
        pm = (b - 1)*nu[s % (b - 1)]/Mw*Uw[s]
        ph = hist.get(s, 0)/Mw
        tv += abs(ph - pm); tvU += abs(ph - Uw[s])
    cw = w*(b - 1)/2; sc = int(round(cw))
    # relative error at the centre, averaged over the b-1 residues next to the centre (cube residues only)
    rel = []
    for s in range(sc - (b - 1)//2, sc + (b - 1)//2 + 1):
        pm = (b - 1)*nu[s % (b - 1)]/Mw*Uw[s]
        if pm > 0: rel.append(hist.get(s, 0)/Mw/pm - 1)
    mean = sum(s*c for s, c in hist.items())/Mw
    return Mw, tv/2, tvU/2, sum(rel)/len(rel), mean - cw
tvs = {}
for b, ws in [(8, [9, 12, 15, 18, 21]), (16, [6, 9, 12, 15])]:
    for w in ws:
        Mw, tv, tvU, rel, sh = run_exact(b, w)
        tvs[(b, w)] = tv
        print(f"  b={b} w={w}: #I_w={Mw}; TV(exact, (b-1)nu U_w)={tv:.4f}; TV(exact, U_w)={tvU:.4f}; "
              f"mean rel. error near centre {rel:+.4f}; mean - c_w = {sh:+.2f}; sqrt(w)*TV = {math.sqrt(w)*tv:.3f}")
    check(tvs[(b, ws[-1])] < tvs[(b, ws[0])], f"TV decreases with w at b={b}")
import os
here = os.path.dirname(os.path.abspath(__file__))
for fn in sorted(os.listdir(here)):
    if fn.startswith("probe_") and fn.endswith(".out"):
        with open(os.path.join(here, fn)) as fh:
            txt = fh.read().strip()
        print(f"  director's {fn}: {txt if txt else '(empty: run not finished)'}")

print()
if FAILS:
    print(f"{len(FAILS)} FAILURES"); sys.exit(1)
print("ALL CHECKS PASSED")
