# Referee B, PR 198: own checks (stdlib only). Run: nice -n 19 python3 -I check_b.py
import sys, random, math, itertools
from math import gcd
from fractions import Fraction as Fr

random.seed(198)
out = []
def say(*a):
    s = " ".join(str(x) for x in a); print(s); sys.stdout.flush()

def factor(n):
    f = {}; p = 2
    while p * p <= n:
        while n % p == 0: f[p] = f.get(p, 0) + 1; n //= p
        p += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

def divisors_from(f):
    ds = [1]
    for p, e in f.items():
        ds = [d * p**k for d in ds for k in range(e + 1)]
    return ds

def vp(n, p):
    if n == 0: return 10**9
    k = 0
    while n % p == 0: n //= p; k += 1
    return k

# ---------- T1: R = 385 example (old exclusions alone fail) ----------
R = 385; m = 5**15; d = 77**15 * (R**10 + 1); G = R**15
ok = (m % R != 0 and d % R != 0 and 1 <= m <= R**100 and R**20 <= d < R**25 and (3 * m * d) % G == 0)
say("T1 R=385 old rule fails:", ok, "| new K(m):", gcd(R**15, m) < R**5, "K(d):", gcd(R**15, d) < R**5)

# ---------- T2: exclusion, exhaustive by capped valuations ----------
def exclusion(R, thr_exp=5, qmax_exp=2, need_Rndiv=True, factor3=3):
    N = R**15; f = factor(N)
    hs = [h for h in divisors_from(f) if h < R**thr_exp and (not need_Rndiv or h % R != 0)]
    qj = set()
    Q = R**qmax_exp
    for q in range(1, Q + 1):
        for j in range(1, R**2 + 1):
            qj.add(gcd(N, factor3 * q * j))
    hs2 = sorted(set(hs))
    for g in qj:
        for h1 in hs2:
            for h2 in hs2:
                if (g * h1 * h2) % N == 0:
                    return (g, h1, h2)
    return None

Rs = [4, 6, 8, 9, 10, 12, 14, 15, 16, 18, 20, 24, 30, 36]
bad = [(R, exclusion(R)) for R in Rs]
say("T2 exclusion holds at", [R for R, w in bad if w is None], "fails at", [(R, w) for R, w in bad if w is not None])
# mutants that must fail somewhere
mut = {}
mut["thr R^6"] = [R for R in Rs[:8] if exclusion(R, thr_exp=6) is not None]
mut["old rule (no gcd clause)"] = [R for R in [6, 10, 12] if exclusion(R, thr_exp=15) is not None]
mut["q<=R^3"] = [R for R in [4, 6, 8, 9, 10] if exclusion(R, qmax_exp=3) is not None]
mut["R=3 (below range), thr 5"] = [3] if exclusion(3) is not None else []
say("T2 mutants (lists of R where the mutant FAILS, must be non-empty except R=3 note):", mut)

# ---------- T3: bad-value counts, exact (Moebius) and brute ----------
def bad_upto(R, X):
    """#{0 <= t <= X : R | t or gcd(R^15, t) >= R^5} exactly."""
    N = R**15; fN = factor(N)
    cnt = X // R + 1  # multiples of R incl. 0
    for h in divisors_from(fN):
        if h < R**5 or h % R == 0: continue
        M = N // h; primes = list(factor(M).keys()) if M > 1 else []
        s = 0
        for k in range(len(primes) + 1):
            for c in itertools.combinations(primes, k):
                e = 1
                for p in c: e *= p
                s += (-1)**k * (X // (h * e))
        cnt += s
    return cnt
def bad_brute(R, X):
    return sum(1 for t in range(X + 1) if t % R == 0 or gcd(R**15, t) >= R**5)
for R, X in [(4, 4**7), (6, 6**6), (10, 10**6), (12, 12**6), (6, 123457)]:
    assert bad_upto(R, X) == bad_brute(R, X), (R, X)
say("T3 Moebius formula = brute at 5 cases")
worst_shift = Fr(0); worst_mult = Fr(0); worst_cost = Fr(0)
for R in range(4, 61):
    D = R**20 + (bad_upto(R, R**25 - 1) - bad_upto(R, R**20 - 1))
    Vm = bad_upto(R, R**100) - 1  # values 1..R^100 (t=0 excluded: m_a >= 1)
    assert D <= 5 * R**24 and Vm <= 4 * R**99, R
    worst_shift = max(worst_shift, Fr(D, 5 * R**24)); worst_mult = max(worst_mult, Fr(Vm, 4 * R**99))
    A = Vm * 6 * R**110
    cost = Fr(2 * A, R**210) + Fr(2 * D, R**25)
    assert cost <= Fr(58, R)
    worst_cost = max(worst_cost, cost * R)
say("T3 R=4..60: D/(5R^24) max %.4f; bad multiplier values/(4R^99) max %.4f; R*cost(value-count x 6E) max %.3f <= 58"
    % (float(worst_shift), float(worst_mult), float(worst_cost)))
# mutant: count with threshold R^4 would exceed 4R^(k+4)?
R = 6; v = bad_upto(R, R**8)
say("T3 note R=6, X=R^8: exact bad", v, "bound 4R^7 =", 4 * R**7)

# ---------- T4: strip count (any z choice, ties) ----------
def strip(N, E, c):
    cnt = 0; zout = 0
    for a in range(N):
        z0 = c * a // N; hit = False
        for z in (z0 - 2, z0 - 1, z0, z0 + 1, z0 + 2):
            if abs(c * a - z * N) <= E:
                hit = True
                if not (0 <= z <= c): zout += 1
        cnt += hit
    return cnt, zout
worst = Fr(0); viol = 0
for N in [50, 97, 128, 200]:
    for E in range(1, N, max(1, N // 12)):
        for c in range(1, E + 1):
            cntA, zo = strip(N, E, c)
            viol += zo
            if cntA > (c + 1) * (2 * E // c + 1) or cntA > 6 * E: viol += 1
            worst = max(worst, Fr(cntA, 6 * E))
say("T4 strip: violations", viol, "max count/(6E) %.3f" % float(worst))
mv = 0
for N in [50, 97]:
    for E in range(1, 10):
        for c in range(E + 1, N):
            if strip(N, E, c)[0] > 6 * E: mv += 1
say("T4 mutant c > E: cases exceeding 6E:", mv)

# ---------- T5: low start (§3) with components at 2 and 3 ----------
def ceil_div(a, b): return -(-a // b)
def low_start_checks(b, p, jfun=lambda a: ceil_div(a, 3), ks=(1, 2), tsets=None):
    a = vp(b, p); j = jfun(a); Q = p**j; pa = p**a
    reg = [x for x in range(b) if x % Q and (x - 1) % Q and (3 * x - 2) % Q]
    res = {}
    res["irreg"] = (b - len(reg)) * Q <= 3 * b
    sq = {}; cu = {}
    for x in reg:
        sq[x * x % b] = sq.get(x * x % b, 0) + 1; cu[x**3 % b] = cu.get(x**3 % b, 0) + 1
    res["roots"] = max(sq.values(), default=0) * Q <= 4 * b and max(cu.values(), default=0) * Q <= 3 * b
    res["sqcube_differ"] = all((x * x - x**3) % pa for x in reg)
    res["gcds"] = all(gcd(2 * x, pa) <= 2 * p**(j - 1) and gcd(3 * x * x, pa) <= 3 * p**(2 * j - 2)
                      and gcd(x * (2 - 3 * x) % pa, pa) <= p**(2 * j - 2) for x in reg)
    # full recurrence on exact failure counts
    regset = set(reg); rec = True
    for F in (tsets or [set()]):
        t = len(F); prevQf = None
        for k in range(1, max(ks) + 1):
            f = 0
            for n in range(b**k):
                if n % b not in regset: f += 1; continue
                s2, s3 = n * n, n**3; ds = []
                for i in range(k):
                    ds.append(s2 // b**i % b); ds.append(s3 // b**i % b)
                if len(set(ds)) < 2 * k or any(x in F for x in ds): f += 1
            S = 2 * k * k + k + (2 * k + 3) * t
            if Q * f > 3 * b**k * S: rec = False
            if k == 1 and Q * f > b * (3 + 7 * t): rec = False
            if k > 1 and Q * f > b * prevQf + b**k * (5 * (2 * (k - 1) + t) + 1): rec = False
            prevQf = Q * f
    res["recurrence"] = rec
    return res
bases = [(12, 2), (12, 3), (24, 2), (24, 3), (18, 2), (18, 3), (36, 2), (36, 3), (48, 2), (54, 3), (72, 2), (72, 3),
         (40, 2), (80, 2), (96, 2), (108, 3), (16 * 9, 2), (16 * 9, 3), (45, 3), (45, 5), (63, 3), (20, 5), (64 * 3, 2),
         (27 * 4, 3), (81 * 2, 3), (128 * 3, 2)]
allok = True; fails = []
for b, p in bases:
    Fs = [set(), {1}, set(random.sample(range(b), 3)), set(random.sample(range(b), 5))]
    ks = (1, 2) if b <= 110 else (1,)
    r = low_start_checks(b, p, ks=ks, tsets=Fs)
    if not all(r.values()): allok = False; fails.append((b, p, r))
say("T5 (Q=2 or 3 cases have no regular digit; bounds then trivial) low start, %d (base, component) cases: all bounds hold:" % len(bases), allok, fails)
# mutants: Q = whole component p^a, and j = ceil(a/2)
mf = []
for b, p in bases:
    if b > 200: continue
    r1 = low_start_checks(b, p, jfun=lambda a: a, ks=(1,), tsets=[set()])
    r2 = low_start_checks(b, p, jfun=lambda a: ceil_div(a, 2), ks=(1,), tsets=[set()])
    if not all(r1.values()) or not all(r2.values()):
        mf.append((b, p, [k for k, v in r1.items() if not v], [k for k, v in r2.items() if not v]))
say("T5 mutants (Q=p^a ; j=ceil(a/2)) failing cases:", mf)

# ---------- T6: §4 kernel and survival ----------
kviol = 0; kmax = 0; kmut = 0
for p, c in [(2, 1), (2, 2), (2, 3), (2, 4), (2, 5), (3, 1), (3, 2), (3, 3), (3, 4), (5, 2), (7, 2)]:
    L = p**c
    for u in range(L):
        for v in range(L):
            sols = sum(1 for a in range(L) if (2 * u + 3 * v * a) % L == 0)
            if gcd(L, gcd(u, v)) == 1:
                kmax = max(kmax, sols)
                if sols > 6: kviol += 1
            elif sols > 6: kmut += 1
say("T6 kernel: primitive (u,v): max solutions", kmax, "violations", kviol, "| non-primitive cases > 6 (mutant):", kmut)

def survival(b, mm):
    B = b**mm; fb = factor(b); worst = 0.0; viol = 0
    for u0 in range(B):
        for v0 in range(B):
            if u0 % b == 0 and v0 % b == 0: continue
            cnt = sum(1 for a in range(B) if (a * (2 * u0 + 3 * a * v0)) % B == 0)
            g = gcd(gcd(u0, v0), B); D = B // g
            for p, e in fb.items():
                if min(vp(u0, p), vp(v0, p)) < e:
                    beta = vp(D, p); L = p**ceil_div(beta, 2)
                    assert beta >= (mm - 1) * e + 1
                    if cnt * L > 7 * B: viol += 1
                    worst = max(worst, cnt * L / (7 * B))
    return viol, worst
for b, mm in [(6, 2), (10, 2), (12, 2), (4, 3), (6, 3)]:
    v, w = survival(b, mm)
    say("T6 survival b=%d m=%d: violations %d, max Pr*L/7 = %.3f" % (b, mm, v, w))

# ---------- T7: §4 Parseval chain E_unif Psi = sum |f^|^2 Pr <= 16*max Pr ----------
import cmath
def parseval(b, mm, phi):
    B = b**mm; top = b**(mm - 1)
    # phi~ : average over (top Z/B)^2
    def phit(w1, w2):
        s = 0.0
        for t1 in range(b):
            for t2 in range(b): s += phi[(w1 + t1 * top) % B][(w2 + t2 * top) % B]
        return s / b**2
    f = [[phi[w1][w2] - phit(w1, w2) for w2 in range(B)] for w1 in range(B)]
    # direct E over a, C uniform of |E_z f(C + (2a,3a^2) z)|^2
    lhs = 0.0
    for a in range(B):
        s1, s2 = 2 * a % B, 3 * a * a % B
        for c1 in range(B):
            for c2 in range(B):
                e = sum(f[(c1 + s1 * z) % B][(c2 + s2 * z) % B] for z in range(B)) / B
                lhs += e * e
    lhs /= B**3
    # Fourier side
    rhs = 0.0; mx = 0.0
    for u in range(B):
        for v in range(B):
            co = sum(f[w1][w2] * cmath.exp(-2j * math.pi * (u * w1 + v * w2) / B) for w1 in range(B) for w2 in range(B)) / B**2
            if abs(co) < 1e-12: continue
            if u % b == 0 and v % b == 0: mx = max(mx, abs(co)); continue
            pr = sum(1 for a in range(B) if (a * (2 * u + 3 * a * v)) % B == 0) / B
            rhs += abs(co)**2 * pr
    return lhs, rhs, mx
for b, mm in [(6, 2), (4, 2)]:
    B = b**mm
    for name, phi in [("random", [[random.uniform(0, 4) for _ in range(B)] for _ in range(B)]),
                      ("top-parity", [[4.0 * (((w1 // b**(mm - 1)) + w1) % 2) for w2 in range(B)] for w1 in range(B)])]:
        lhs, rhs, mx = parseval(b, mm, phi)
        say("T7 b=%d m=%d %s: E_unif Psi %.6f, Fourier sum %.6f, killed-mode residue %.1e" % (b, mm, name, lhs, rhs, mx))

# ---------- T8: refresh identity and split identity ----------
def digits_word(n, b, i):
    w = []
    for k in range(i):
        w.append(n * n // b**k % b); w.append(n**3 // b**k % b)
    return w
def weight(word, mu):
    # injections of positions into tokens with matching letters: prod over letters of falling factorial
    cnt = {}
    for x in word: cnt[x] = cnt.get(x, 0) + 1
    r = 1
    for x, c in cnt.items():
        mx = mu.get(x, 0)
        for t in range(c): r *= (mx - t)
        if r <= 0: return 0
    return r
def falling(s, k):
    r = 1
    for t in range(k): r *= (s - t)
    return r
for b, mu in [(6, {0: 1, 1: 2, 2: 1, 3: 1, 5: 2}), (10, {0: 1, 1: 1, 2: 2, 4: 1, 5: 1, 7: 2, 8: 1, 9: 1}), (12, {i: 1 for i in range(12) if i != 7})]:
    s0 = sum(mu.values())
    for i in [2, 3]:
        if b**i > 2_000_000: continue
        mean_prev = Fr(sum(weight(digits_word(n, b, i - 1), mu) for n in range(b**(i - 1))), b**(i - 1))
        # top pair replaced by uniform pair
        tot = Fr(0)
        for n in range(b**(i - 1)):
            w = digits_word(n, b, i - 1)
            for x in range(b):
                for y in range(b): tot += weight(w + [x, y], mu)
        refreshed = tot / (b**(i - 1) * b * b)
        ident = refreshed == mean_prev * Fr(falling(s0 - 2 * i + 2, 2), b * b)
        say("T8 refresh identity b=%d i=%d: %s" % (b, i, ident))
# split identity: 4^i E_split[G phi] = weight, at b=6, i=2 (positions: low r=1 pair, high m=1 pair)
b = 6; mu = {0: 1, 1: 2, 2: 1, 3: 1, 5: 2}
toks = [x for x, c in mu.items() for _ in range(c)]; s0 = len(toks)
def inj(word, tok_list):
    # number of injections of word positions into tok_list with matching letters
    sub = {}
    for x in tok_list: sub[x] = sub.get(x, 0) + 1
    return weight(word, sub)
okc = True
for n in range(b**2):
    w = digits_word(n, b, 2)
    tot = Fr(0)
    for mask in range(2**s0):
        A = [toks[k] for k in range(s0) if mask >> k & 1]; Bt = [toks[k] for k in range(s0) if not mask >> k & 1]
        tot += inj(w[:2], A) * inj(w[2:], Bt)
    if tot * 4**2 / 2**s0 != weight(w, mu): okc = False
say("T8 split identity 4^i E[G phi] = weight at b=6, i=2, all n < 36:", okc)
say("done")
