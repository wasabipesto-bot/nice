#!/usr/bin/env python3
"""C10S check.py: numerical checks of every new or changed lemma of PROOF.md (Theorem S).
Run: nice -n 19 python3 -I -u check.py > check_out.txt ; exits non-zero if any check fails.
Sections follow PROOF.md: S1 lattice; S3 envelope g', rho, Lipschitz; S6 Lemma 6.2'; S8 Lemma U and its
sub-inequalities, the edge-average lemma, the centre estimate; S9 constants at k0; S10 probe sanity."""
import math, random, os, re, sys
from fractions import Fraction

FAIL = []
def check(cond, msg):
    print(("ok   " if cond else "FAIL ") + msg, flush=True)
    if not cond: FAIL.append(msg)

def e(x): return complex(math.cos(2*math.pi*x), math.sin(2*math.pi*x))
def nrm(x): return abs(x - round(x))
def phi1_direct(t, b): return sum(e(-d*t) for d in range(b))/b

# ---------------------------------------------------------------- S1: lattice, the test function
print("== S1 lattice and test function")
def ilen(v, b):
    c = 0
    while v: v //= b; c += 1
    return c
def Ib_bounds(b):
    f = lambda n: ilen(n*n, b) + ilen(n**3, b)
    def first(t):
        lo, hi = 1, b**((b+3)//5 + 1)
        while lo < hi:
            mid = (lo+hi)//2
            if f(mid) >= t: hi = mid
            else: lo = mid + 1
        return lo
    return first(b), first(b+1)
def dsum(v, b):
    s = 0
    while v: s += v % b; v //= b
    return s
rng = random.Random(7)
for b in (32, 64, 128):
    lo, hi = Ib_bounds(b); m1 = b-1
    R = [r for r in range(m1) if (r*r*(r+1)) % m1 == 0]
    bad = 0; tot = 0
    for _ in range(2000):
        n = rng.randrange(lo, hi); r = R[rng.randrange(len(R))]; n -= (n - r) % m1
        if n < lo: continue
        tot += 1
        S = dsum(n*n, b) + dsum(n**3, b)
        if S % m1: bad += 1
        if ilen(n*n, b) + ilen(n**3, b) != b: bad += 1
    check(bad == 0 and tot > 1500, f"b={b}: Sigma(n) in (b-1)Z and l(n^2)+l(n^3)=b on {tot} random n in A_b")
# phi_theta(t) = phi_1(t - theta), mu = phi_1(-theta)
mx = 0
for _ in range(300):
    b = rng.choice((8, 16, 64)); th = rng.uniform(-1, 1); t = rng.uniform(-1, 1)
    pt = sum(e(th*d)*e(-d*t) for d in range(b))/b
    mx = max(mx, abs(pt - phi1_direct(t-th, b)), abs(sum(e(th*d) for d in range(b))/b - phi1_direct(-th, b)))
check(mx < 1e-12, f"phi_theta(t) = phi_1(t-theta) and mu(theta) = phi_1(-theta): max dev {mx:.1e}")

# ---------------------------------------------------------------- S3: envelope, rho, Lipschitz
print("== S3 local factors")
def absphi1(u, b):
    s = math.sin(math.pi*u)
    if abs(s) < 1e-300: return 1.0
    return abs(math.sin(math.pi*b*u)/(b*s))
def gprime(a, b):
    m = min(a, b-1-a)
    return 1.0 if m <= 1 else min(1.0, 1/(2*(m-1)))
for b in (64, 128, 256):
    W = 1/(2*(b-1)); worst = 0.0
    thetas = [-W, W, 0.0, W*0.999, -W*0.5] + [rng.uniform(-W, W) for _ in range(5)]
    for th in thetas:
        for a in range(b):
            for j in range(41):
                t = (a + j/40*(1 - 1e-12))/b
                g = gprime(a, b)
                worst = max(worst, absphi1(t - th, b) - g, absphi1(t, b) - g)
    G = sum(gprime(a, b) for a in range(b))
    check(worst <= 1e-12, f"Lemma 3.1' b={b}: |phi_theta|,|mu phi_1| <= g'(a) on cells, theta in W incl. endpoints (max excess {worst:.1e})")
    H = sum(1/j for j in range(1, b//2-1))
    check(abs(G - (4 + H)) < 1e-9 and G <= math.log(b) + 4.307 and G <= 2*math.log(b) + 4,
          f"G'(b={b}) = 4 + H_(b/2-2) = {G:.4f} <= ln b + 4.307 = {math.log(b)+4.307:.4f} <= 2 ln b + 4")
# rho = 0.96 for ||u|| >= 1/(3b) (C10 Lemma 3.2 with theta_C10 = 0); grid incl. the endpoint
for b in (64, 128, 1024):
    sup = max(absphi1(1/(3*b) + i*(0.5 - 1/(3*b))/200000, b) for i in range(200001))
    check(sup <= 0.96, f"sup |phi_1(u)| on ||u|| >= 1/(3b), b={b}: {sup:.5f} <= 0.96")
# tau inequality: 0.84/b - b^-5 - 1/(2(b-1)) >= 1/(3b), extreme point b = 128 (fails at 64)
def tau_ok(b): return Fraction(84, 100*b) - Fraction(1, b**5) - Fraction(1, 2*(b-1)) >= Fraction(1, 3*b)
check(tau_ok(128) and not tau_ok(64) and all(tau_ok(2**k) for k in range(7, 40)),
      "0.84/b - b^-5 - 1/(2(b-1)) >= 1/(3b) for b = 2^7..2^39 (exact), false at b = 64; LHS-RHS decreasing in b? see next")
check(all(Fraction(84,100) - Fraction(1, b**4) - Fraction(b, 2*(b-1)) <= Fraction(84,100) - Fraction(1, (2*b)**4) - Fraction(2*b, 2*(2*b-1))
          for b in (2**k for k in range(7, 30))), "b*(LHS-RHS) = 0.84 - b^-4 - b/(2(b-1)) - 1/3 is increasing in b (so b=128 is the extreme)")
check(all(Fraction(84, 100*b) <= Fraction(1, b+1) for b in (2**k for k in range(3, 60))), "0.84/b <= 1/(b+1) for b >= 8")
# Lipschitz
mx = 0
for _ in range(2000):
    b = rng.choice((64, 128)); th = rng.uniform(-0.5, 0.5); t = rng.uniform(-0.5, 0.5)
    mu = phi1_direct(-th, b)
    mx = max(mx, abs(phi1_direct(t - th, b) - mu)/(math.pi*b*abs(t)), abs(mu*phi1_direct(t, b) - mu)/(math.pi*b*abs(t)))
check(mx <= 1, f"Lemma 3.3': |phi_theta(t)-mu|, |mu phi_1(t)-mu| <= pi b |t| (max ratio {mx:.3f})")

# ---------------------------------------------------------------- S6: Lemma 6.2'(b) with tau = 1/(b+1)
print("== S6 Lemma 6.2'")
for (b, K) in ((8, 1), (8, 2), (16, 1), (16, 2), (4, 3)):
    tau = Fraction(1, b+1); bad = 0; cnt = 0
    for q in range(2, b**K + 1):
        qq = q
        while qq % 2 == 0: qq //= 2
        if qq == 1: continue          # dyadic
        for a in range(1, q):
            if math.gcd(a, q) != 1: continue
            cnt += 1
            r = Fraction(a, q)
            vals = []
            x = (r * b**K) % 1
            for i in range(K, K + 3*K + 6):
                vals.append(min(x, 1 - x)); x = (x*b) % 1
            if min(vals) < Fraction(1, b**K): bad += 1
            for s0 in range(len(vals) - K):
                if max(vals[s0:s0+K+1]) < tau: bad += 1
    check(bad == 0, f"b={b}, K={K}: {cnt} non-b-adic r, ||b^i r|| >= b^-K and every K+1 consecutive i>=K has ||b^i r|| >= 1/(b+1)")
for b in (8, 16, 64, 1024):
    r = Fraction(1, b+1); x = r; ok = True
    for i in range(20):
        ok &= min(x % 1, 1 - x % 1) == Fraction(1, b+1); x = x*b
    check(ok, f"sharpness: r=1/(b+1), b={b}: ||b^i r|| = 1/(b+1) for all i (no tau > 1/(b+1) works)")

# ---------------------------------------------------------------- S8: Lemma U (local CLT for uniform digit sums)
print("== S8 Lemma U")
def dist(b, N):
    """exact counts of sums of N digits uniform on {0..b-1}: coefficients of (1+x+..+x^{b-1})^N"""
    bits = (b**N).bit_length() + 2
    slot = 8*((bits + 7)//8); B = slot//8
    base = sum(1 << (slot*i) for i in range(b))
    p = pow(base, N)
    L = N*(b-1) + 1
    raw = p.to_bytes(B*L + 8, 'little')
    return [int.from_bytes(raw[B*i:B*(i+1)], 'little') for i in range(L)]
ZETA4 = math.pi**4/90
def epsU(N, b): return 0.2001/N + (2 + 0.7237*b*math.sqrt(N))*math.exp(-0.4111*N)
check(abs(2*ZETA4/3*27/math.pi**4 - 0.2) < 1e-15 and 0.2*(4096/4095)**2 <= 0.2001,
      f"c4*27/pi^4 = (2 zeta(4)/3)*27/pi^4 = 1/5 exactly; 0.2*(4096/4095)^2 = {0.2*(4096/4095)**2:.6f} <= 0.2001")
check(math.pi**2/24*(1 - 1/4096) >= 0.4111 and math.sqrt(math.pi/6) <= 0.7237 and math.exp(-math.pi**2*(1-1/4096)/24) > 0.5,
      "pi^2(1-1/4096)/24 >= 0.4111, sqrt(pi/6) <= 0.7237, exp(-0.4111) > 1/2")
# sub-inequalities on D(theta) = sin(pi b theta)/(b sin(pi theta))
for b in (64, 65, 128, 1024, 2**20):
    a1 = math.pi**2*(b*b - 1)/6
    worst_up = worst_lo = worst_tail = -1.0
    for i in range(1, 20001):
        th = i/20000 * (1/b) * (1 - 1e-9)
        D = math.sin(math.pi*b*th)/(b*math.sin(math.pi*th))
        if D <= 0: worst_up = 1; continue
        worst_up = max(worst_up, math.log(D) + a1*th*th)            # must be <= 0
        x = b*th
        if x <= 0.5:
            worst_lo = max(worst_lo, -(math.log(D) + a1*th*th + (2*ZETA4/3)*x**4))   # must be <= 0
        if x >= 0.5:
            worst_tail = max(worst_tail, abs(D) - math.exp(-0.4111))
    for i in range(0, 20001):
        th = 1/b + i/20000*(0.5 - 1/b)
        D = math.sin(math.pi*b*th)/(b*math.sin(math.pi*th))
        worst_tail = max(worst_tail, abs(D) - math.exp(-0.4111))
    check(worst_up <= 1e-12 and worst_lo <= 1e-12 and worst_tail <= 0,
          f"b={b}: log D <= -zeta(2)(b^2-1)th^2 on |th|<1/b [{worst_up:.1e}], >= that - (2zeta(4)/3)(b th)^4 on |b th|<=1/2 [{worst_lo:.1e}], |D| <= e^-0.4111 on [1/(2b),1/2] [{worst_tail:.3f}]")
# the lemma itself, all y, against exact distributions
cases = [(64, N) for N in (4, 6, 8, 10, 12, 16, 20, 24, 32, 48, 64, 96, 128)] + \
        [(128, N) for N in (4, 8, 16, 32, 64)] + [(256, N) for N in (4, 8, 16, 32)] + [(100, N) for N in (4, 10, 50)]
for (b, N) in cases:
    cnt = dist(b, N); tot = b**N
    c = N*(b-1)//2; s2 = N*(b*b - 1)/12; sq = math.sqrt(2*math.pi*s2)
    dev = 0.0
    for y in range(-c, c + 1):
        u = cnt[c + y]/tot
        dev = max(dev, abs(sq*u - math.exp(-y*y/(2*s2))))
    centremax = all(cnt[c + y] <= cnt[c] for y in range(-c, c+1))
    eu = epsU(N, b)
    check(dev <= eu and centremax, f"Lemma U b={b} N={N}: max_y |sigma sqrt(2pi) U - gauss| = {dev:.3e} <= eps_U = {eu:.3e} (N*dev = {N*dev:.4f}); max at centre")
for (N, b) in ((64, 64), (64, 128), (128, 256), (1000, 2000)):
    check(epsU(N, b) <= 0.21/N, f"eps_U(N={N}, b={b}) = {epsU(N,b):.4e} <= 0.21/N")
check(all(math.log(2 + 0.7237*2*n**1.5) - 0.4111*n + math.log(n) >= math.log(2 + 0.7237*2*(n+1)**1.5) - 0.4111*(n+1) + math.log(n+1) for n in range(64, 5000)),
      "N*(2 + 0.7237*2N*sqrt N)*e^-0.4111N decreasing for N >= 64 (so eps_U(N, b<=2N) <= 0.21/N for all N >= 64)")
# edge-average lemma at its extreme points: P, U in [g0 e^-nm - eps, g0 e^np + eps]
mxr = 0
for _ in range(20000):
    g0 = rng.uniform(0.2, 1); nm = rng.uniform(0, 0.05); npl = rng.uniform(0, nm); eps = rng.uniform(0, 0.01)
    lo, hi = g0*math.exp(-nm) - eps, g0*math.exp(npl) + eps
    bound = (math.exp(npl) - math.exp(-nm) + 2*eps/g0)/(math.exp(-nm) - eps/g0)
    for (P, U) in ((lo, hi), (hi, lo), (lo, lo), (rng.uniform(lo, hi), rng.uniform(lo, hi))):
        mxr = max(mxr, abs(P/U - 1)/bound)
check(mxr <= 1 + 1e-12, f"edge-average ratio bound at the extreme points (max |R-1|/bound = {mxr:.6f})")
check(all(1 - math.exp(-l) <= l and math.exp(-l) >= 1 - l for l in (0, 1e-9, 1e-3, 0.5, 1)), "1 - e^-l <= l, e^-l >= 1 - l")
# centre estimate (b-1)U_b(c) against sqrt(6/(pi b)), exact
def U_centre_exact(b, N):
    s = N*(b-1)//2; tot = 0; j = 0
    while s - j*b >= 0 and j <= N:
        tot += (-1)**j * math.comb(N, j) * math.comb(s - j*b + N - 1, N - 1); j += 1
    return Fraction(tot, b**N)
check(U_centre_exact(64, 32) == Fraction(dist(64, 32)[32*63//2], 64**32), "inclusion-exclusion formula agrees with the polynomial power (b=64, N=32)")
exactU = {}
for b in (64, 128, 256, 512, 1024):
    U = U_centre_exact(b, b); exactU[b] = float(U*(b-1))
    ref = math.sqrt(6/(math.pi*b)); r = exactU[b]/ref
    lo = (1 - 1/b)*(1 - 0.21/b); hi = 1 + 0.21/b
    check(lo <= r <= hi, f"b={b}: (b-1)U_b(c)/sqrt(6/(pi b)) = {r:.7f} in [{lo:.7f}, {hi:.7f}]")
for b in (32,):
    exactU[b] = float(U_centre_exact(b, b)*(b-1))

# ---------------------------------------------------------------- S9: constants at k0 = 36369 (log domain)
print("== S9 constants")
k = 36369; lb = k*math.log(2)          # ln b
E = 2820; G = 2*lb + 4
check(776*math.log(G)/lb <= 1/3, f"(B2) at k={k}: kappa = {776*math.log(G)/lb:.6f} <= 1/3 (G <= b^(1/2328))")
# E_tot <= 174 b^(-2+28/2328) + 64 pi b^(-3+2358/2328) <= 376 b^-1.987
check(-2 + 28/2328 <= -1.987 and -3 + 2358/2328 <= -1.987 and 174 + 64*math.pi <= 376, "E_tot <= 376 b^-1.987")
# centre: A <= (lambda + 2 epsU(M'))/(1 - lambda - epsU(M')), lambda <= 1.5 E^2/M'
lam_coef = 1.5*E*E
check(lam_coef <= 11928600, f"1.5 E^2 = {lam_coef:.0f} <= 11928600")
# with M' = b - E >= b(1 - 1e-10000): A <= 11928601/M' * (1 + 1e-9000) <= 1.1929e7/b ; B <= 0.7238*376*b^-1.487 ; total <= 1.2e7/b
log10b = k*math.log10(2)
check(log10b > 10000, f"log10 b = {log10b:.1f} > 10000, so E/b, 1.2e7/b, b^-0.48 etc. are < 1e-10000")
check(11928601/(1 - 1e-9) <= 1.1929e7 and 0.7238*377/(1 - 0.21/64) <= 274 and math.log10(274) - 0.487*log10b < -5000,
      "centre: 11928601/(1-tiny) <= 1.1929e7; 0.7238*377/(1-0.21/b) <= 274; 274 b^-0.487 < 1e-5000 (so total <= 1.2e7/b)")
check(math.sqrt(math.pi/6)*math.sqrt(65/63) < 0.74 and math.sqrt(math.pi/6) < 0.72361, "sqrt(pi/6) = 0.723601 (x sqrt((b+1)/(b-1)) -> 0.7238 for huge b)")
check(0.0408*0.5*10**(log10b - 10900) > 3*lb and -math.log(0.96) > 0.0408, "b*0.96^(b/2) <= b^-2 at k0 (0.0408 b/2 >= 3 ln b)")
check(64*(2 + 1.4474*64**1.5)*math.exp(-0.4111*64) <= 0.0099 and 0.2*(4096/4095)**2 + 0.0099 <= 0.21, "Lemma U last claim at N=64")
check((1+1/64)**2 >= 1 - 0 and all(((b-1)/(b+1)) >= (1-1/b)**2 for b in (64, 128, 1024, 2**40)), "(b-1)/(b+1) >= (1-1/b)^2")
# (ii): A_s <= 33850 C/sqrt b + 2 b^-0.75, B_s <= 276 b^-1.246, total <= 3.4e4 (C+1)/sqrt b
check(1.0001*33842/(1 - 1e-12) <= 33850 and 377*0.7238/0.99 <= 276 and 1.5*E*E*(1 + 1e-9) <= 1.193e7, "(ii) constants 33850, 276, 1.193e7")
check(2.0001*16921*1.0001 <= 33850 and 6*2820*(1+1e-9) <= 16921, "(ii): 6E(1+d)^2 <= 16921, 2.0001*16921*1.0001 <= 33850")
check(6.01/25 <= 0.25, "(ii): 6.01 C^2 <= ln b/4 when C <= sqrt(ln b)/5")

# ---------------------------------------------------------------- S10: probe numbers vs (b-1)U_b(c)
print("== S10 probe sanity (no claim at these b)")
here = os.path.dirname(os.path.abspath(__file__))
for b in (32, 64, 128, 512):
    fn = os.path.join(here, f"probe_{b}.out")
    if not os.path.exists(fn): print(f"  probe_{b}.out missing"); continue
    txt = open(fn).read()
    m = re.search(r"P\(Sigma=b\(b-1\)/2\)=([0-9.]+) \(hits (\d+)\)", txt); n = int(re.search(r"N=(\d+)", txt).group(1))
    p = float(m.group(1)); se = math.sqrt(p*(1-p)/n)
    print(f"  b={b}: sampled P = {p:.5f} +- {se:.5f}; (b-1)U_b(c) = {exactU[b]:.5f}; ratio = {p/exactU[b]:.4f} +- {se/exactU[b]:.4f}")

print("FAILURES:", len(FAIL))
for f in FAIL: print("  ", f)
sys.exit(1 if FAIL else 0)
