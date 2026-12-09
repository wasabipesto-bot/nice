#!/usr/bin/env python3
"""C10S3 check_primes.py -- numerical checks for PROOF-PRIMES.md (Theorem S3 for prime-power bases b = p^j, and
Corollary F, the fixed-base statement).
Run: timeout 300 nice -n 19 python3 -I -u check_primes.py > check_primes_out.txt ; exits non-zero on any failure.
Sections follow PROOF-PRIMES.md:
  P  B0, the parameters with L = log2 b real, Prop. 7.3* (i)-(iii) and E_small/E_big for A up to 10^9 (Sec. 3, 4)
  F  Corollary F: the size bounds of FIXED-BASE.md steps (1)-(4) on a grid of A and L (Sec. 4)
  1  model identities and the exact inversion (Lemma 2.2) for odd b = 5, 7, 9 (Sec. 1)
  2  Lemma 3.1^p (envelope, odd b: G_* = 3 + H_{(b-3)/2}) and Lemma 3.2^p (|phi1| <= 0.8287 for ||t|| >= 1/(3b))
  3  Lemma 5.1* brute force at b = 3, 5, 7, 9
  4  Lemma 4.6's size 8 M_w^3 >= b^w for odd prime and prime-power b (exact integer Newton cube roots)
  5  Lemma 6.3^p (dichotomy, denominators a power of p) exhaustively for small p^j, sampled for large;
     and the failure of part (b) for b = 10 (Remark (a))
  6  Lemma 6.4 (Dirichlet kernel) and Lemma 3.3* (Lipschitz) at odd b
  7  Lemma U* at odd b (exact distributions)
  8  Sec. 8.4 (simplified epsilon) at extreme parameters incl. D up to 5.6e11 (A up to 1e9); Sec. 8.5 constants
  9  nu(s): (b-1) nu(s) in R(s)[1 -+ (b-1)/M] for odd b
  10 sampling sanity: b = 67, 127 (prime), 125 (prime power), w = 30 and 120: TV(sample, R(s) x Gaussian)
"""
import math, cmath, random, sys, time
from fractions import Fraction

T0 = time.time()
FAILS = []
def check(cond, msg):
    if not cond:
        FAILS.append(msg); print("  FAIL:", msg)
def e(x): return cmath.exp(2j*math.pi*x)
def nrm(x): return abs(x - round(x))
LN2 = math.log(2)
rng = random.Random(20261209)
SECTIONS = set(sys.argv[1:]) or {"P", "F", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10"}

def icbrt_floor(x):
    """floor(x^(1/3)) for an integer x >= 0 by integer Newton iteration from above (no floats)."""
    if x < 8: return 0 if x == 0 else 1
    r = 1 << ((x.bit_length() + 2)//3)          # r^3 >= x
    while True:
        t = (2*r + x//(r*r))//3
        if t >= r: break
        r = t
    while r**3 > x: r -= 1
    while (r + 1)**3 <= x: r += 1
    return r
def icbrt_ceil(x):
    r = icbrt_floor(x)
    return r if r**3 == x else r + 1
def interval(b, w):  # I_w = [N1, N2) = {n : b^(w-1) <= n^3 < b^w}
    return icbrt_ceil(b**(w - 1)), icbrt_ceil(b**w)
def digits(N, b, w): return [(N // b**i) % b for i in range(w)]
def phi1(t, b):
    s = 0
    for d in range(b): s += e(-d*t)
    return s/b
def phi1_abs(t, b):
    if nrm(t) < 1e-15: return 1.0
    return abs(math.sin(math.pi*b*t))/(b*abs(math.sin(math.pi*t)))
def is_ppow(n, p):
    while n % p == 0: n //= p
    return n == 1
def params(A):
    a = math.ceil(A); m0 = math.ceil(1.8*A) + 4
    K1 = 78*m0 + 1; K2 = 232*m0 + 1; D = 311*m0 + 3*a + 5
    c1 = 17*(m0/3 + 1.2*A + 2)
    return a, m0, K1, K2, D, c1

# ======================================================================== P
if "P" in SECTIONS:
    print("P. B0, and the standing hypotheses of Sec. 7 with L := log2 b real")
    f = lambda x: x - 1164*math.log(x + 4)          # (K) in x = ln b:  f(x) >= 0
    lo, hi = 1200.0, 20000.0                           # f < 0 at 1200, f > 0 at 20000, f increasing on x > 1160
    check(f(lo) < 0 < f(hi), "bracket")
    for _ in range(200):
        m = (lo + hi)/2
        if f(m) >= 0: hi = m
        else: lo = m
    x0 = hi
    print(f"  ln B0 = {x0:.9f}, log2 B0 = {x0/LN2:.6f}, log10 B0 = {x0/math.log(10):.6f}")
    check(f(15598.64*LN2) < 0 < f(15598.65*LN2), "2^15598.64 < B0 < 2^15598.65")
    check(f(15599*LN2) >= 0 and f(15598*LN2) < 0, "b = 2^k: b >= B0 iff k >= 15599")
    print(f"  margins: f(15598.64 ln2) = {f(15598.64*LN2):.5f} < 0 < f(15598.65 ln2) = {f(15598.65*LN2):.5f}")
    # f decreasing on (ln 2, 1160], increasing after: no root in [ln 2, x0) other than none (f(ln 2) < 0)
    check(f(LN2) < 0 and f(1160) < 0, "no b in [2, B0) satisfies (K)")
    # the 'least real' caveat: the set also contains (e^-4, e^-3.0026]
    check(f(-3.5) > 0, "(K) also holds for some B < 1: B0 must be defined as the least B >= 2")
    L0 = x0/LN2
    Ls = [L0, 15599.0, 15600.5, 2e4, 4e4, 1e6, 1e9]
    for A in [1, 1.0001, 1.3, 2, 3.7, 5, 10, 47.2, 100, 1e3, 1e4, 1e6, 1e9]:
        a, m0, K1, K2, D, c1 = params(A)
        check(D == K1 + K2 + 3*a + m0 + 3, "D identity")
        for L in Ls:
            lb = lambda x: math.log2(x)/L            # log_b
            G = L*LN2 + 4                            # G := ln b + 4
            check(1164*math.log(G) <= L*LN2 + 1e-9, "(K) for b >= B0")
            check(240/L + 78*m0 <= K1 and 714/L + 232*m0 <= K2, "Q_T0 <= b^K1, V_T0 <= b^K2")
            p0 = math.ceil(481/L + 156*m0); s0 = math.ceil(716/L + 232*m0)
            check(p0 <= 156*m0 + 1 and s0 <= 232*m0 + 1 and p0 <= D and s0 <= D and p0 + s0 <= 2*D, "p0, s0")
            check((481 + 716)/L + 2 <= 3, "p_T + s_T <= 3 + 388 log_b T")
            check(D >= K1 + K2 + 2 and D >= K2 + 4 and D >= K1 + 1, "D >= K1 + K2 + 2")
            # (i) with w <= b^A:  log_b(2 pi) + A + K2 - D <= -m0/3 - 1.2A - 2
            check(lb(2*math.pi) + A + K2 - D <= -m0/3 - 1.2*A - 2, f"(i) A={A} L={L}")
            # E_small: 13.62 G^3 b^(1 - 2 m0/3) <= b^(-1.2A - 3/2)
            check(lb(13.62) + 3*math.log(G)/(L*LN2) + 1 - 2*m0/3 <= -1.2*A - 1.5, "E_small")
            # E_big: 12 G^(388 m0 + 2) b^(-m0/3 - 1.2A - 2) <= b^(-1.2A - 3/2)
            check(lb(12) + (388*m0 + 2)*math.log(G)/(L*LN2) - m0/3 - 1.2*A - 2 <= -1.2*A - 1.5, "E_big")
            # (ii): ln(1/rho) c1 L >= ln2 (m0/3 + 1.2A + 2) L   (i.e. rho^ceil(c1 L) <= b^-(...))
            check(-math.log(0.96)*c1 >= LN2*(m0/3 + 1.2*A + 2), "(ii)")
            # (iii): (K1+2) ceil(c1 L) >= K1 + 4 + m0/3 + 1.2A
            check((K1 + 2)*math.ceil(c1*L) >= K1 + 4 + m0/3 + 1.2*A, "(iii)")
    print("  (K), K1/K2, p0/s0, (i), (ii), (iii), E_small, E_big: ok for A in [1, 1e9], L in [log2 B0, 1e9]")
    check(-math.log(0.96)*17 >= LN2 and 4*2**(1/3)/(1 - 2**(-2/3)) <= 13.62, "constants 17, 13.62")
    A = 1; a, m0, K1, K2, D, c1 = params(A)
    print(f"  W_low(1, B0) = {2*D + (K1 + 2)*math.ceil(c1*L0):.6e} (b = 2^15599: {2*D + (K1+2)*math.ceil(c1*15599):.6e})")

# ======================================================================== F
if "F" in SECTIONS:
    print("F. Corollary F (A = log_b w): FIXED-BASE.md steps (1)-(4), L = log2 b real >= log2 B0")
    L0 = 15598.64
    worst = {}
    As = [1 + i/1000 for i in range(0, 3001)] + [10**(i/50) for i in range(25, 451)]
    for A in As:
        a, m0, K1, K2, D, c1 = params(A)
        check(m0 <= 1.8*A + 5 and D <= 562.8*A + 1563 + 1e-9 and D <= 563*A + 1563, "D bound")
        check(K1 + 2 <= 140.4*A + 393 + 1e-9 and K1 + 2 <= 534*A, "K1 + 2 <= 534 A")
        check(c1 <= 30.6*A + 62.34 and c1 <= 93*A, "c1 <= 93 A")
        check(2*D <= 4252*A, "2D <= 4252 A")
        for L in [L0, 15599, 2e4, 1e5, 1e7]:
            Wlow = 2*D + (K1 + 2)*math.ceil(c1*L)
            check(Wlow <= 4252*A + 534*A*(93*A*L + 1) <= 5e4*A*A*L, "W_low <= 5e4 A^2 L")
            # 5e4 A^2 L <= b^A = 2^(L A): in logs
            check(math.log(5e4*A*A*L) <= L*A*LN2, "W_low <= w = b^A")
            # lambda <= (0.33 sqrt(ln w) + 1)(562.8A + 1563)/sqrt(w) <= 1e-3, in logs (w = 2^(LA))
            lnw = L*A*LN2
            loglam = math.log(0.33*math.sqrt(lnw) + 1) + math.log(562.8*A + 1563) - lnw/2
            check(loglam <= math.log(1e-3), "lambda <= 1e-3")
            worst[L] = max(worst.get(L, -1e300), loglam/math.log(10))
    for L in sorted(worst):
        print(f"  L={L:g}: max over A of log10(lambda bound) = {worst[L]:.1f}")
    # step (4): E_add/main <= (2/1.36) b^(-1.2A-1/2) w^1.1535 ; with w = b^A exactly: = (2/1.36) b^(-1/2) w^(-0.0465)
    check(2/1.36 <= 1.48 and abs(-1.2 + 1.1535 + 0.0465) < 1e-12, "step (4) exponent")
    # w < b with A = 1: b^(-1.2) w^1.1535 <= w^(-0.0465)  <=>  (w/b)^1.2 <= 1
    for r in [1e-6, 0.01, 0.5, 0.999999]:
        check(-1.2 + 1.1535*(1 + 0) <= 0 and (r**1.2) <= 1, "A = 1, w < b")
    print("  steps (1)-(4): ok; D <= 562.8 A + 1563 <= 563 log_b w + 1563, K1+2 <= 534A, c1 <= 93A, W_low <= 5e4 A^2 log2 b <= w")
    # the parenthetical of FIXED-BASE.md (W_low(1, b) <= w < b, A = 1): lambda <= 1e-3 is NOT automatic there
    a, m0, K1, K2, D1, c1 = params(1)
    wl = 2*D1 + (K1 + 2)*math.ceil(c1*15598.65)
    lam_lo = D1/math.sqrt(wl)                      # C = 0, the most favourable case
    check(lam_lo > 1e-3, "w < b: lambda <= 1e-3 fails at w = W_low(1, b)")
    print(f"  w < b, A = 1: at w = W_low(1, B0) = {wl:.4e}, C = 0: lambda = 1874/sqrt(w) = {lam_lo:.4f} > 1e-3; "
          f"(ii) needs w >= 1e6*1874^2*(C+1)^2 = {1e6*1874**2:.4e}*(C+1)^2")

# ======================================================================== 1
if "1" in SECTIONS:
    print("1. expansions of chi and chi_J, and the exact inversion identity (Lemma 2.2), odd b")
    def U_exact(b, N):
        dist = [1.0]
        for _ in range(N):
            Lh = len(dist); pre = [0.0]*(Lh + 1)
            for i in range(Lh): pre[i + 1] = pre[i] + dist[i]
            new = [0.0]*(Lh + b - 1)
            for x in range(Lh + b - 1):
                lo_ = max(0, x - b + 1); hi_ = min(Lh - 1, x)
                new[x] = (pre[hi_ + 1] - pre[lo_])/b
            dist = new
        return dist
    for (b, w, D) in [(5, 4, 1), (7, 4, 1), (9, 3, 1)]:
        N1, N2 = interval(b, w); ns = list(range(N1, N2)); M = len(ns)
        edge = list(range(D)) + list(range(w - D, w)); mid = list(range(D, w - D)); Mp = len(mid)
        BW = b**w; cubes = [n**3 for n in ns]
        Z = [sum(e(h*c/BW) for c in cubes)/M for h in range(BW)]
        def mu(y, b=b): return sum(e(y*d) for d in range(b))/b
        def Fhat(h, local):
            al = h/BW; pr = 1
            for i in range(w): pr *= local(i, (b**i*al) % 1.0)
            return pr
        worst = 0
        for trial in range(2):
            th = rng.random()
            chi_dir = sum(e(th*sum(digits(c, b, w))) for c in cubes)/M
            chi_fou = sum(Fhat(h, lambda i, t: phi1(t - th, b))*Z[h] for h in range(BW))
            worst = max(worst, abs(chi_dir - chi_fou))
            for J in [0, 1, b - 2]:
                xJ = J/(b - 1); muJ = mu(th - xJ)
                closed = muJ**Mp*sum(e((th - xJ)*sum(digits(c, b, w)[i] for i in edge))*e(J*c/(b - 1)) for c in cubes)/M
                fou = sum(Fhat(h, lambda i, t: phi1(t - th, b) if i in edge else muJ*phi1(t - xJ, b))*Z[h] for h in range(BW))
                worst = max(worst, abs(closed - fou))
        check(worst < 1e-9, f"expansions b={b}")
        UM = U_exact(b, Mp)
        sedge = [sum(digits(c, b, w)[i] for i in edge) for c in cubes]
        def chi_mod(th):
            tot = 0
            for J in range(b - 1):
                xJ = J/(b - 1)
                tot += mu(th - xJ)**Mp*sum(e((th - xJ)*v)*e(J*c/(b - 1)) for v, c in zip(sedge, cubes))/M
            return tot
        Ls_ = 2*w*(b - 1) + 3      # > (max frequency) + |s|: no aliasing onto frequency 0
        grid = [chi_mod(l/Ls_) for l in range(Ls_)]
        worst2 = 0
        for s in range(0, w*(b - 1) + 1):
            inv = sum(grid[l]*e(-l*s/Ls_) for l in range(Ls_))/Ls_
            rhs = (b - 1)*sum((UM[s - v] if 0 <= s - v < len(UM) else 0.0)
                              for v, c in zip(sedge, cubes) if (c - s) % (b - 1) == 0)/M
            worst2 = max(worst2, abs(inv - rhs))
        check(worst2 < 1e-9, f"inversion b={b}")
        print(f"  b={b} w={w} D={D}: expansions max err {worst:.1e}; inversion identity max err {worst2:.1e}")

# ======================================================================== 2
if "2" in SECTIONS:
    print("2. Lemma 3.1^p: envelope at odd b, G_* = 3 + H_{(b-3)/2} <= ln b + 3.31; Lemma 3.2^p: sup |phi1| on ||t|| >= 1/(3b)")
    def gam(j): return 1.0 if j <= 1 else 1/(2*(j - 1))
    def g_c(a, c, b):
        ac = math.floor(b*(c % 1.0)); j = (a - ac) % b; return gam(min(j, b - j))
    for b in [5, 7, 9, 27, 67, 81, 125, 127, 243, 257, 343, 1021]:
        Gs = sum(gam(min(j, b - j)) for j in range(b))
        H = sum(1/i for i in range(1, (b - 3)//2 + 1))
        check(abs(Gs - (3 + H)) < 1e-12 and 1 <= Gs <= math.log(b) + 3.31, f"G_* odd b={b}")
        worst = 0
        DEN = 10**15                       # exact rationals: cells computed without rounding
        for _ in range(3000 if b < 400 else 800):
            c = Fraction(rng.randrange(DEN), DEN); a = rng.randrange(b)
            x = rng.choice([Fraction(0), 1 - Fraction(1, DEN), Fraction(rng.randrange(DEN), DEN)])
            if rng.random() < 0.3: c = (math.floor(b*c) + rng.choice([Fraction(0), 1 - Fraction(1, DEN)]))/b
            t = (a + x)/b
            ac = math.floor(b*c); j = (a - ac) % b
            worst = max(worst, phi1_abs(float((t - c) % 1), b)/gam(min(j, b - j)))
        check(worst <= 1 + 1e-9, f"envelope b={b}")
        # Lemma 3.2^p: sup over t in [1/(3b), 1/2] on a fine grid in x = bt (dense near x = 1/3)
        if b >= 64:
            sup = 0
            for i in range(0, 20001):
                x = 1/3 + i*(5 - 1/3)/20000
                sup = max(sup, phi1_abs(x/b, b))
            for i in range(0, 4001):
                t = 5/b + i*(0.5 - 5/b)/4000
                sup = max(sup, phi1_abs(t, b))
            check(sup <= 0.8287, f"Lemma 3.2^p b={b}")
        else:
            sup = float('nan')
        print(f"  b={b}: G_*={Gs:.4f} <= ln b + 3.31 = {math.log(b) + 3.31:.4f}; max|phi1|/g = {worst:.4f}; "
              f"sup_(||t||>=1/(3b)) |phi1| = {sup:.5f}")
    print(f"  limit sin(pi/3)/(pi/3) = {math.sin(math.pi/3)/(math.pi/3):.6f}; bound used 0.8287 = that/0.998 rounded up "
          f"({math.sin(math.pi/3)/(0.998*math.pi/3):.6f})")
    check(math.sin(math.pi/3)/(0.998*math.pi/3) <= 0.8287 and 1 - (math.pi/32)**2/6 >= 0.998, "3.2^p constants")

# ======================================================================== 3
if "3" in SECTIONS:
    print("3. Lemma 5.1* by brute force at odd b")
    def arcset(b, w, Q, V):
        BW = b**w; S = set()
        for r in {Fraction(a, q) for q in range(1, Q + 1) for a in range(q)}:
            cen = r*BW
            for h in range(math.ceil(cen - V), math.floor(cen + V) + 1): S.add(h % BW)
        return S
    for (b, w, Q, V) in [(3, 7, 2, 1), (3, 8, 3, 2), (5, 5, 2, 1), (5, 5, 3, 3), (7, 4, 2, 1), (9, 4, 3, 2), (3, 9, 4, 4)]:
        S = arcset(b, w, Q, V)
        p = math.ceil(math.log(2*Q*Q, b) - 1e-12); s = math.ceil(math.log(2*V + 1, b) - 1e-12)
        # the counting claim: per prefix, (a_1..a_{w-s}) among <= 4 strings
        if p + s <= w:
            by = {}
            for h in S:
                ds = digits(h, b, w)[::-1]
                by.setdefault(tuple(ds[:p]), set()).add(tuple(ds[:w - s]))
            check(max(len(v) for v in by.values()) <= 4, "<= 4 strings per prefix")
        for trial in range(5):
            gs = [[rng.random()**3 if rng.random() < 0.8 else 1.0 for _ in range(b)] for _ in range(w)]
            for g in gs: g[rng.randrange(b)] = 1.0
            G = max(1.0, max(sum(g) for g in gs))
            tot = 0.0; tot2 = 0.0
            for h in S:
                ds = digits(h, b, w)[::-1]
                pr = 1.0
                for j in range(w): pr *= gs[j][ds[j]]
                tot += pr
                pr2 = 1.0
                for j in list(range(p)) + list(range(w - s, w)): pr2 *= gs[j][ds[j]]
                tot2 += pr2
            check(tot <= 4*G**(p + s) + 1e-9, f"5.1*(b) b={b}")
            if p + s <= w: check(tot2 <= 4*G**(p + s) + 1e-9, f"5.1*(a) b={b}")
        print(f"  b={b} w={w} Q={Q} V={V}: |A|={len(S)}, p+s={p + s}: ok")

# ======================================================================== 4
if "4" in SECTIONS:
    print("4. Lemma 4.6's size: 8 M_w^3 >= b^w (exact; integer Newton cube roots)")
    for b in [67, 81, 125, 127, 243, 257, 343, 1021, 3**20, 65537]:
        for w in range(1, 61):
            N1, N2 = interval(b, w); Mw = N2 - N1
            check(8*Mw**3 >= b**w, f"M size b={b} w={w}")
            check((N1 - 1)**3 < b**(w - 1) <= N1**3 and (N2 - 1)**3 < b**w <= N2**3, "interval ends")
    print("  ok for b in {67, 81, 125, 127, 243, 257, 343, 1021, 3^20, 65537}, w = 1..60")

# ======================================================================== 5
if "5" in SECTIONS:
    print("5. Lemma 6.3^p, b = p^j: y := r - x_J; den(y) a power of p => b^i r = x_J mod 1 for i >= K+1;")
    print("   else ||b^i r - x_J|| > b^(-K-1) for EVERY i >= 0 and every K+2 consecutive i >= 0 contain one with >= 1/(b+1);")
    print("   at most one J*; J* exists iff (b-1) r has p-power denominator")
    def check_r(b, p, K, a_, q, stats):
        den = q*(b - 1); hits = []
        for J in range(b - 1):
            num = (a_*(b - 1) - J*q) % den               # y = r - x_J = num/den mod 1
            g = math.gcd(num, den); d0 = den//g
            if is_ppow(d0, p):
                hits.append(J)
                # stabilisation index: least i with d0 | b^i; must be <= K+1
                i0 = 0
                while pow(b, i0, d0) * (num//g) % d0 != 0: i0 += 1
                check(i0 <= K + 1, f"p-adic case b={b} r={a_}/{q} J={J}")
                stats["imax"] = max(stats["imax"], i0)
                for i in range(K + 1, K + 4):
                    check((num*pow(b, i, den)) % den == 0, "b^i r = x_J")
            else:
                m = num; run = 0; longest = 0
                for i in range(0, 3*(K + 2) + 2):
                    dist = min(m, den - m)
                    check(dist*b**(K + 1) > den, f"lower bound b={b} r={a_}/{q} J={J} i={i}")
                    if (b + 1)*dist >= den: run = 0
                    else:
                        run += 1; longest = max(longest, run)
                    m = (m*b) % den                          # b^(i+1) r - x_J = b (b^i r - x_J) mod 1   (part (a))
                check(longest <= K + 1, f"K+2 window b={b} r={a_}/{q} J={J}")
                stats["run"] = max(stats["run"], longest)
        check(len(hits) <= 1, "J* unique")
        g = math.gcd(a_*(b - 1), q)
        check((len(hits) == 1) == is_ppow(q//g, p), "J* exists iff (b-1) r p-adic")
        stats["Jstar"] += len(hits)
    exhaustive = [(3, 3, 1), (3, 3, 2), (3, 3, 3), (3, 3, 4), (5, 5, 1), (5, 5, 2), (7, 7, 1), (7, 7, 2), (9, 3, 1),
                  (9, 3, 2), (11, 11, 1), (13, 13, 1), (25, 5, 1), (27, 3, 1), (49, 7, 1), (4, 2, 3), (8, 2, 2)]
    for (b, p, K) in exhaustive:
        stats = {"imax": 0, "run": 0, "Jstar": 0}; cnt = 0
        for q in range(1, b**K + 1):
            for a_ in range(q):
                if math.gcd(a_, q) == 1:
                    check_r(b, p, K, a_, q, stats); cnt += 1
        print(f"  b={b} K={K}: all {cnt} reduced r with q <= b^K, every J: ok; #(r, J*) = {stats['Jstar']}; "
              f"max stabilisation index {stats['imax']} (<= K+1 = {K + 1}); longest run below 1/(b+1): {stats['run']} (<= K+1)")
    for (b, p, K, n_s) in [(67, 67, 1, 300), (81, 3, 1, 300), (125, 5, 1, 250), (127, 127, 1, 250), (243, 3, 1, 120),
                           (343, 7, 1, 100), (257, 257, 1, 100), (1021, 1021, 1, 40), (81, 3, 2, 60), (125, 5, 2, 40)]:
        stats = {"imax": 0, "run": 0, "Jstar": 0}; cnt = 0
        qs = [rng.randrange(1, b**K + 1) for _ in range(n_s)]
        # J*-type rationals: r = (J + m/p^v)/(b-1) with denominator <= b^K, and the sharp example 1/(b+1)
        for _ in range(n_s):
            v = rng.randrange(0, max(1, int(K*math.log(b, p)) - 1) + 1)
            J = rng.randrange(b - 1); m_ = rng.randrange(p**v) if v else 0
            r = Fraction(J*p**v + m_, p**v*(b - 1)) % 1
            if r.denominator <= b**K: qs.append(("r", r))
        qs.append(("r", Fraction(1, b + 1)))
        for q in qs:
            if isinstance(q, tuple):
                r = q[1]; check_r(b, p, K, r.numerator, r.denominator, stats); cnt += 1
            else:
                for _ in range(3):
                    a_ = rng.randrange(q)
                    if math.gcd(a_, q) == 1:
                        check_r(b, p, K, a_, q, stats); cnt += 1
        print(f"  b={b} K={K}: {cnt} sampled r (incl. constructed J* cases and 1/(b+1)), every J: ok; "
              f"#(r, J*) = {stats['Jstar']}; max stab. index {stats['imax']}; longest run {stats['run']}")
    # sharpness of tau: r = 1/(b+1) has ||b^i r|| = 1/(b+1) for all i (b = -1 mod b+1)
    for b in [67, 81, 125]:
        check(all(min(pow(b, i, b + 1), b + 1 - pow(b, i, b + 1)) == 1 for i in range(10)), "sharpness 1/(b+1)")
    # Remark (a): b = 10 (not a prime power): a 10-smooth denominator q' < b^(K+1) need not divide b^(K+1)
    b, K = 10, 1
    worst_i = 0; ex = None
    for q in range(1, b**K + 1):
        for a_ in range(q):
            if math.gcd(a_, q) != 1: continue
            for J in range(b - 1):
                num = (a_*(b - 1) - J*q) % (q*(b - 1)); den = q*(b - 1)
                g = math.gcd(num, den); d0 = den//g
                dd = d0
                while dd % 2 == 0: dd //= 2
                while dd % 5 == 0: dd //= 5
                if dd == 1:
                    i0 = 0
                    while pow(b, i0) % d0 != 0: i0 += 1
                    if i0 > worst_i: worst_i, ex = i0, (a_, q, J)
    print(f"  Remark (a): b = 10, K = 1: largest stabilisation index {worst_i} > K + 1 = 2 (r = {ex[0]}/{ex[1]}, J = {ex[2]}): "
          f"part (b) fails for a base that is not a prime power")
    check(worst_i > K + 1, "b = 10 counterexample to (b)")

# ======================================================================== 6
if "6" in SECTIONS:
    print("6. Lemma 6.4 (Dirichlet kernel) and Lemma 3.3* (Lipschitz) at odd b")
    for (b, Dd, L) in [(3, 1, 4), (5, 2, 2), (7, 0, 3), (9, 1, 2), (25, 1, 2)]:
        for _ in range(15):
            y = rng.random()
            lhs = 1
            for i in range(Dd, Dd + L): lhs *= phi1(b**i*y, b)
            rhs = sum(e(-d*b**Dd*y) for d in range(b**L))/b**L
            check(abs(lhs - rhs) < 1e-9, "Dirichlet identity")
            check(abs(rhs) <= 1/(2*b**L*nrm(b**Dd*y)) + 1e-12, "Dirichlet bound")
    worstL = 0
    for b in [67, 81, 125]:
        for _ in range(200):
            x = rng.uniform(-1, 1); y = x + rng.uniform(-0.05, 0.05)
            worstL = max(worstL, abs(phi1(x, b) - phi1(y, b))/(math.pi*b*abs(x - y)))
    check(worstL <= 1, "Lipschitz")
    print(f"  ok; Lipschitz ratio max {worstL:.3f}")

# ======================================================================== 7
if "7" in SECTIONS:
    print("7. Lemma U* at odd b: |sigma_N sqrt(2 pi) U_N(x) - exp(-y^2/(2 sigma_N^2))| <= eps_U*(N), every x")
    def epsU(N):
        return 0.2001/N + (1 + 0.7237*math.sqrt(N))*math.exp(-0.4111*N) + 0.7237*math.sqrt(N)*2.0**(1 - N)/(N - 1)
    cases = [(67, list(range(4, 41)) + [64, 65, 101]), (81, [4, 5, 6, 7, 9, 16, 33]), (125, [4, 5, 7, 16, 31]),
             (127, [4, 5, 6, 9, 16, 64]), (243, [4, 5, 6, 8]), (343, [4, 5, 7]), (1021, [4, 5]), (65, [4, 5, 64, 65])]
    for b, Ns in cases:
        dist = [1.0]; cur = 0; rows = []
        for N in sorted(Ns):
            while cur < N:
                Lh = len(dist); pre = [0.0]*(Lh + 1)
                for i in range(Lh): pre[i + 1] = pre[i] + dist[i]
                new = [0.0]*(Lh + b - 1)
                for x in range(Lh + b - 1):
                    lo_ = max(0, x - b + 1); hi_ = min(Lh - 1, x)
                    new[x] = (pre[hi_ + 1] - pre[lo_])/b
                dist = new; cur += 1
            cN = N*(b - 1)/2; sig = math.sqrt(N*(b*b - 1)/12); fct = sig*math.sqrt(2*math.pi)
            err = max(abs(fct*dist[x] - math.exp(-(x - cN)**2/(2*sig*sig))) for x in range(len(dist)))
            check(err <= epsU(N), f"Lemma U* b={b} N={N}")
            rows.append(f"N={N}: {N*err:.4f}/{N*epsU(N):.4f}")
        print(f"  b={b} (N*err / N*eps_U*): " + "; ".join(rows[:4] + (["..."] + rows[-2:] if len(rows) > 6 else rows[4:])))

# ======================================================================== 8
if "8" in SECTIONS:
    print("8. Sec. 8.4: exact epsilon(b, w, s) <= 25 lambda + 0.43 w^(-1/3) at extreme parameters (b/(b+1) -> 1 for b >= B0)")
    def epsU(N):
        return 0.2001/N + (1 + 0.7237*math.sqrt(N))*math.exp(-0.4111*N) + 0.7237*math.sqrt(N)*2.0**(1 - N)/(N - 1)
    def eps_full(w, D, C):
        # b -> infinity limit of PROOF.md Sec. 0 (b-dependence only through b/(b+1), b^2/(b^2-1): |1 - .| < 1e-4695)
        N = w - 2*D; r = w/N
        u = 6*r*C*C; npl = 12*r*C*D/math.sqrt(w); nmi = npl + 6*r*D*D/w
        eU = epsU(N) if N < 1e12 else 0.2001/N
        den = math.exp(-nmi) - eU*math.exp(u)
        if den <= 0: return float('inf')
        return (math.expm1(npl) + (-math.expm1(-nmi)) + 2*eU*math.exp(u))/den
    worst = 0; nc = 0
    for D in [1874, 2500, 10**4, 10**6, 10**8, 562.8*1e9 + 1563]:
        for lam in [1e-3, 3e-4, 1e-5]:
            for Cmode in ["0", "1", "mid", "max"]:
                C = {"0": 0.0, "1": 1.0, "mid": 2.0}.get(Cmode)
                if Cmode == "max":
                    C = 1.0
                    for _ in range(80): C = 0.33*math.sqrt(math.log(((C + 1)*D/lam)**2))
                    C *= 0.999999
                w = ((C + 1)*D/lam)**2
                if C > 0.33*math.sqrt(math.log(w)): continue
                val = eps_full(w, D, C); simp = 25*lam + 0.43*w**(-1/3)
                worst = max(worst, val/simp); nc += 1
                check(val <= simp, f"simplified eps D={D} lam={lam} C={C}")
    print(f"  {nc} extreme cases, worst exact/simplified = {worst:.4f}")
    # Sec. 8.5 constants
    check(0.999*0.99/0.7237 >= 1.36 and 2/1.36 <= 1.48, "8.5 constants")
    check(21**(1/0.3465999) <= 6600, "w >= 6600 gives 0.21/w <= 0.01 w^-0.6534")
    print(f"  8.5: 0.999*0.99/0.7237 = {0.999*0.99/0.7237:.4f} >= 1.36; 2/1.36 = {2/1.36:.4f} <= 1.48")

# ======================================================================== 9
if "9" in SECTIONS:
    print("9. (b-1) nu(s) in R(s)[1 - (b-1)/M_w, 1 + (b-1)/M_w], odd b")
    for b in [67, 81, 125, 127, 343]:
        for w in [7, 8, 9, 10, 30]:
            N1, N2 = interval(b, w); Mw = N2 - N1
            nu = [0]*(b - 1); R = [0]*(b - 1)
            for r in range(b - 1):
                c = (N2 - 1 - r)//(b - 1) - (N1 - 1 - r)//(b - 1)
                nu[pow(r, 3, b - 1)] += c; R[pow(r, 3, b - 1)] += 1
            for s in range(b - 1):
                lhs = (b - 1)*nu[s]
                check(R[s]*(Mw - (b - 1)) <= lhs <= R[s]*(Mw + (b - 1)), "nu bound (exact integers)")
            check(Mw**3 * 8 >= b**w, "M_w >= b^(w/3)/2, so (b-1)/M_w <= 2 b^(1-w/3)")
        print(f"  b={b}: ok (w = 7..10, 30); cube residues mod {b - 1}: {sum(1 for x in R if x)} of {b - 1}")

# ======================================================================== 10
if "10" in SECTIONS:
    print("10. sampling sanity: s3(n), n uniform on I_w, against R(s) x Gaussian(c_w, sigma_w); TV and sampling floor")
    def dsum_factory(b, w):
        # digit sum of N < b^w in base b by recursive splitting (exact)
        pw = {}
        def ds(N, n):  # N < b^n
            if n <= 4:
                s = 0
                while N: N, d = divmod(N, b); s += d
                return s
            h = n//2
            if h not in pw: pw[h] = b**h
            hi_, lo_ = divmod(N, pw[h])
            return ds(hi_, n - h) + ds(lo_, h)
        return lambda N: ds(N, w)
    def run(b, w, Ns, seed):
        N1, N2 = interval(b, w); m1 = b - 1
        R = [0]*m1
        for x in range(m1): R[pow(x, 3, m1)] += 1
        ds = dsum_factory(b, w); r = random.Random(seed); hist = {}; bad = 0
        for _ in range(Ns):
            n = r.randrange(N1, N2); v = n**3; s = ds(v)
            if (s - v) % m1: bad += 1
            hist[s] = hist.get(s, 0) + 1
        check(bad == 0, "lattice: s3 = n^3 mod b-1")
        c = w*(b - 1)/2; var = w*(b*b - 1)/12; sd = math.sqrt(var)
        smin = int(c - 7*sd); smax = int(c + 7*sd) + 1
        tv = 0.0; tv0 = 0.0; floor_ = 0.0
        for s in range(smin, smax + 1):
            g = math.exp(-(s - c)**2/(2*var))/(sd*math.sqrt(2*math.pi))
            pm = R[s % m1]*g; ph = hist.get(s, 0)/Ns
            tv += abs(ph - pm); tv0 += abs(ph - g)
            floor_ += math.sqrt(2*pm*(1 - pm)/(math.pi*Ns))   # E|p_hat - p| for a binomial cell (normal approx.)
        out = sum(cc for s, cc in hist.items() if s < smin or s > smax)/Ns
        tv += out; tv0 += out
        floor_ /= 2                                          # approx. E TV of a sample against its own law
        mean = sum(s*cc for s, cc in hist.items())/Ns
        return tv/2, tv0/2, floor_, (mean - c)/sd, sum(1 for x in R if x)
    res = {}
    for (b, Ns) in [(67, 2000000), (127, 2000000), (125, 2000000)]:
        for w in [30, 120]:
            tv, tv0, fl, sh, ncr = run(b, w, Ns, 1000*b + w)
            res[(b, w)] = (tv, fl)
            print(f"  b={b} w={w} n_samples={Ns}: TV(sample, model)={tv:.4f} (sampling floor ~{fl:.4f}); "
                  f"TV without the cube-residue factor={tv0:.4f}; (mean - c_w)/sigma_w = {sh:+.3f}; "
                  f"cube residues {ncr} of {b - 1}   [{time.time() - T0:.0f}s]")
        # TV shrinks with w: compare the excess over the sampling floor
        ex30 = res[(b, 30)][0] - res[(b, 30)][1]; ex120 = res[(b, 120)][0] - res[(b, 120)][1]
        check(res[(b, 120)][0] < res[(b, 30)][0], f"TV decreases with w at b={b}")
        print(f"    excess over floor: w=30 {ex30:+.4f}, w=120 {ex120:+.4f}")

print()
print(f"elapsed {time.time() - T0:.0f}s")
if FAILS:
    print(f"{len(FAILS)} FAILURES"); sys.exit(1)
print("ALL CHECKS PASSED")
