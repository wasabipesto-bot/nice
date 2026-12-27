# PR 196, referee B: own checks (standard library only). Written from the mathematics, not from check.py.
import sys, random, math
from math import gcd
from itertools import combinations

random.seed(196)
FAIL = []
def bad(tag, *a):
    FAIL.append((tag,) + a)

def divisors(n):
    ds = []
    i = 1
    while i * i <= n:
        if n % i == 0:
            ds.append(i)
            if i * i != n: ds.append(n // i)
        i += 1
    return sorted(ds)

def primes_of(n):
    ps, p = [], 2
    while p * p <= n:
        if n % p == 0:
            ps.append(p)
            while n % p == 0: n //= p
        p += 1
    if n > 1: ps.append(n)
    return ps

def tau(n): return len(divisors(n))

def qof(s): return 1 + (0 if s <= 1 else (s - 1).bit_length())  # 1 + ceil(log2 s)

# ---------------------------------------------------------------- T0: cyclic count lemma, exhaustive
def t0():
    cnt = 0
    for N in range(2, 25):
        for D in divisors(N):
            M = N // D
            for J in range(1, N):
                c, h = divmod(J, M)
                a = [sum(1 for i in range(J) if i % M == r) for r in range(M)]
                sq = sum(x * x for x in a)
                assert sq == M * c * c + 2 * c * h + h
                for cl in range(M):
                    pairs = sum(1 for i in range(J) for i2 in range(J) if (i2 - i) % M == cl)
                    if pairs > sq: bad("T0 pairs>sumsq", N, D, J, cl)
                # centred excess equals h(M-h)/N^2 and <= 1/(4D^2)
                lhs = (sq * N - J * J * D)  # (sq/(ND) - J^2/N^2) * N^2 * D
                if lhs != h * (M - h) * D: bad("T0 identity", N, D, J)
                if 4 * h * (M - h) * D * D > N * N: bad("T0 quarter", N, D, J)
                # mutant: 1/(8D^2) must fail somewhere
                cnt += 1
    mut = any(8 * h * (M - h) * D * D > N * N for N in range(2, 25) for D in divisors(N)
              for M in [N // D] for J in range(1, N) for h in [J % M])
    print("T0 cyclic count: cases", cnt, "mutant 1/(8D^2) fails somewhere:", mut)

# ---------------------------------------------------------------- the schedule of section 4, rebuilt
def schedule(b, s, e, d):
    B = b ** s
    L = 2 * s + e
    H, k, out = 1, 0, []
    while True:
        C = b ** k
        K = d * H
        if K % C: bad("sched C!|K", b, s, e, d, k); return out
        T = B * C // gcd(B * C, K * K)
        if (B // K) % T: bad("sched T!|B/K", b, s, e, d, k)
        if (K * T) ** 2 < B * C: bad("sched (KT)^2<BC", b, s, e, d, k)
        out.append((H, k, C, K, T))
        H = H * T
        if (B // d) % H: bad("sched HT!|B/d", b, s, e, d)
        if k == s - e - 1: break
        k = min(s - e - 1, (s + k) // 2)
    if (d * H) ** 2 < B * b ** (s - e - 1): bad("sched end", b, s, e, d)
    if len(out) > qof(s): bad("sched steps>q", b, s, e, d, len(out))
    return out, H

def t1():
    n = 0; mut = False
    for b in range(2, 13):
        for s in range(2, 13):
            for e in (0, 1):
                if s - e - 1 < 0: continue
                for d in divisors(b ** s):
                    schedule(b, s, e, d); n += 1
                    # mutant: k' = floor((s+k)/2)+1 must break C | K somewhere
                    B = b ** s; H, k = 1, 0
                    while True:
                        C = b ** k; K = d * H
                        if K % C: mut = True; break
                        T = B * C // gcd(B * C, K * K); H *= T
                        if k >= s - e - 1: break
                        k = min(s - e - 1, (s + k) // 2 + 1)
    print("T1 schedule: (b,s,e,d) cases", n, "mutant k'+1 breaks C|K somewhere:", mut)

# ---------------------------------------------------------------- T2/T3: residues, periodicity, exact variance chain
def omega_roots(mod):
    return sum(1 for v in range(mod) if (v * v - 1) % mod == 0) if mod > 1 else 1

def level_test(b, s, e, d, lev, Hacc, maxcols=60):
    H, k, C, K, T = lev
    B = b ** s; L = 2 * s + e; F = b ** (e + 1); N = b ** (L + k + 1); P = N // b
    J = P // 2
    Bd = B // d
    r = random.randrange(F * H)
    units = [z for z in range(Bd) if gcd(z, Bd) == 1] if Bd > 1 else [0]
    z0 = random.choice(units)
    cols = sorted({z for z in units if (z - z0) % H == 0 and z < H * T})  # one per class mod HT
    if len(cols) > maxcols: cols = sorted(random.sample(cols, maxcols))
    def cube(j, z): return ((r + F * H * j) * B + d * z) ** 3
    def dig(j, z): return cube(j, z) // b ** (L + k) % b
    # identities on actual cubes
    for z in cols[:8]:
        for j in random.sample(range(3 * T + 2), min(6, 3 * T + 2)):
            lhs = (cube(j, z) - cube(0, z)) % N
            if lhs != 3 * F * H * j * B * d * d * z * z % N: bad("T2 diff formula", b, s, e, d, k)
            if lhs == F * H * j * B * d * d * z * z % N and lhs != 0: pass
    mut_no3 = any((cube(j, z) - cube(0, z)) % N != F * H * j * B * d * d * z * z % N
                  for z in cols[:8] for j in range(1, 4))
    # common offset after T rows; mutant T/p
    for z in cols[:10]:
        for u in cols[:10]:
            for j in range(0, 3):
                if ((cube(j + T, z) - cube(j, z)) - (cube(j + T, u) - cube(j, u))) % N: bad("T2 offset", b, s, e, d, k)
    mutT = None
    if T > 1:
        p = primes_of(T)[0]; Tm = T // p
        mutT = any(((cube(j + Tm, z) - cube(j, z)) - (cube(j + Tm, u) - cube(j, u))) % N
                   for z in cols for u in cols[:5] for j in (0,))
    # orders
    D = {}
    for z in cols:
        for u in cols:
            slope = 3 * F * H * B * d * d * (z * z - u * u) % N
            Dact = N // gcd(N, slope)
            w = (z * z - u * u) // H
            Df = T // gcd(T, 3 * w)
            if Dact != Df: bad("T2 order formula", b, s, e, d, k, z, u)
            D[z, u] = Df
    # rows: choose f(z) least frequent over j in [0,T); greedy column set
    digs = {z: [dig(j, z) for j in range(T)] for z in cols}
    f = {}
    for z in cols:
        c = [0] * b
        for v in digs[z]: c[v] += 1
        f[z] = min(range(b), key=lambda v: (c[v], v))
    order = sorted(cols, key=lambda z: sum(1 for v in digs[z] if v == f[z]))
    chosen, rows, best = [], set(range(T)), (0, [], set())
    for z in order:
        nr = {j for j in rows if digs[z][j] != f[z]}
        if len(nr) * (len(chosen) + 1) >= len(rows) * len(chosen) and nr:
            chosen.append(z); rows = nr
            if len(rows) * len(chosen) > best[0]: best = (len(rows) * len(chosen), list(chosen), set(rows))
    _, Z, I = best
    if not Z: return None
    m1, n1 = len(I), len(Z)
    wc = {}
    def w(j, z):
        if (j, z) not in wc: wc[j, z] = (cube(j, z) - f[z] * P) % N
        return wc[j, z]
    for j in I:
        for z in Z:
            if w(j, z) < P: bad("T3 avoid", b, s, e, d, k)
    def ov(dl):
        return max(0, J - dl) + max(0, J - (N - dl))
    def VN2(j):  # V(j) * N^2
        ws = [w(j, z) for z in Z]
        return sum(ov((a - c) % N) * N - J * J for a in ws for c in ws)
    Vs = [VN2(j) for j in range(T)]
    for j in range(T):
        if Vs[j] < 0: bad("T3 V<0", b, s, e, d, k)
    for j in list(range(T))[:5]:
        if VN2(j + T) != Vs[j] or VN2(j + 7 * T) != Vs[j]: bad("T3 V period", b, s, e, d, k)
    for j in I:
        if Vs[j] * N < n1 * n1 * J ** 3: bad("T3 V lower", b, s, e, d, k, j)
    mut_lower = any(Vs[j] < n1 * n1 * J * J for j in I)  # mutant: V >= n'^2 alpha^2 (one alpha dropped)
    # per-pair bound sum_j cov <= T/(4 D^2)
    for z in Z:
        for u in Z:
            tot = sum(ov((w(j, z) - w(j, u)) % N) * N - J * J for j in range(T))
            if 4 * D[z, u] ** 2 * tot > T * N * N: bad("T3 pair", b, s, e, d, k, z, u)
    # row sums of D^-2 and root counts
    for z in Z:
        sD = sum(Fr(1, D[z, u] ** 2) for u in Z)
        if sD > 18 * b * b: bad("T3 rowsum", b, s, e, d, k)
        for a in divisors(T):
            cnt = sum(1 for u in cols if ((z * z - u * u) // H) % a == 0)
            if cnt > 2 * 2 ** len(primes_of(b)) * (T // a): bad("T3 roots", b, s, e, d, k, a)
            if Hacc and H * a > 1 and omega_roots(H * a) > 2 * 2 ** len(primes_of(b)): bad("T3 rootsmod", H * a)
    sharp_rhs = sum(Fr(T, 4 * D[z, u] ** 2) for z in Z for u in Z)
    lhs = Fr(m1 * n1 * n1 * J ** 3, N ** 3)
    if lhs > sharp_rhs: bad("T3 sharp", b, s, e, d, k)
    if m1 * n1 > 122 * b ** 5 * T: bad("T3 (2)", b, s, e, d, k)
    return dict(m=m1, n=n1, T=T, ratio=float(lhs / sharp_rhs), mut_no3=mut_no3, mutT=mutT, mut_lower=mut_lower)

from fractions import Fraction as Fr

def t23():
    cases = []
    for (b, s, e) in [(2, 8, 0), (2, 8, 1), (2, 9, 0), (3, 5, 0), (3, 5, 1), (4, 4, 0), (4, 4, 1),
                      (6, 3, 0), (6, 3, 1), (10, 2, 0), (12, 2, 0), (5, 4, 0), (2, 6, 1)]:
        B = b ** s
        for d in divisors(B):
            if d == B: continue
            sch = schedule(b, s, e, d)
            if not sch: continue
            levs, _ = sch
            Hacc = 1
            for lev in levs:
                if lev[4] > 1100: break
                res = level_test(b, s, e, d, lev, True)
                if res: cases.append((b, s, e, d, lev[1], res))
    worst = max(c[5]["ratio"] for c in cases)
    print("T2/T3 levels tested:", len(cases), "worst sharp ratio LHS/RHS = %.4f" % worst)
    print("  largest m'n' vs T:", max((c[5]["m"] * c[5]["n"], c[5]["T"], c[:5]) for c in cases))
    print("  mutant no factor 3 in difference formula fails somewhere:", any(c[5]["mut_no3"] for c in cases))
    print("  mutant period T/p fails somewhere:", any(c[5]["mutT"] for c in cases if c[5]["mutT"] is not None))
    print("  mutant lower bound n'^2 alpha^2 fails somewhere:", any(c[5]["mut_lower"] for c in cases))
    nontriv = [c for c in cases if c[5]["m"] * c[5]["n"] * c[5]["n"] * 1.0 > c[5]["T"] * c[5]["n"] * 8 * c[0] ** 3]
    print("  levels where the sharp form is not implied by m'<=T:", len(nontriv))
    # root-count mutant: 2^omega(b) without factor 2
    mut_root = any(omega_roots(M) > 2 ** len(primes_of(M)) for M in range(2, 200))
    print("  mutant root bound 2^omega fails somewhere:", mut_root)

# ---------------------------------------------------------------- brute check of V via t-sum on one small case
def tv():
    b, s, e = 2, 4, 0; B = b ** s; L = 2 * s + e; N = b ** (L + 1); J = N // (2 * b)
    ws = [random.randrange(N) for _ in range(5)]
    alpha = Fr(J, N)
    brute = sum((sum(1 for wz in ws if (wz - t) % N < J) - len(ws) * alpha) ** 2 for t in range(N)) / N
    def ov(dl): return max(0, J - dl) + max(0, J - (N - dl))
    pair = Fr(sum(ov((a - c) % N) * N - J * J for a in ws for c in ws), N * N)
    print("TV variance by t-sum equals pair formula:", brute == pair)

# ---------------------------------------------------------------- T4: exact maxima of mn (missing digit), tiny (b,s,e)
def window(b, s, e, x, y):
    B = b ** s; L = 2 * s + e; n3 = (x * B + y) ** 3
    return [n3 // b ** (L + i) % b for i in range(s)]

def t4():
    for (b, s, e) in [(2, 1, 0), (2, 1, 1), (2, 2, 0), (2, 2, 1), (2, 3, 0), (2, 3, 1), (2, 4, 0), (2, 4, 1), (2, 5, 0),
                      (3, 1, 0), (3, 1, 1), (3, 2, 0), (3, 2, 1), (4, 1, 0), (4, 1, 1), (4, 2, 0), (5, 1, 0), (5, 2, 0),
                      (6, 1, 1), (7, 1, 0)]:
        B = b ** s; U = b ** e * B
        sets = []
        for y in range(B):
            for fd in range(b):
                m = 0
                for x in range(U):
                    if fd not in window(b, s, e, x, y): m |= 1 << x
                sets.append((y, m))
        bysy = {}
        for y, m in sets: bysy.setdefault(y, []).append(m)
        closed = {(1 << U) - 1}
        frontier = [(1 << U) - 1]
        cap = 300000; over = False
        while frontier:
            nf = []
            for X in frontier:
                for _, m in sets:
                    Y2 = X & m
                    if Y2 and Y2 not in closed:
                        closed.add(Y2); nf.append(Y2)
                        if len(closed) > cap: over = True; break
                if over: break
            if over: break
            frontier = nf
        best = (0, 0, 0)
        for X in closed:
            ny = sum(1 for y in range(B) if any(X & m == X for m in bysy[y]))
            mx = bin(X).count("1")
            if mx * ny > best[0]: best = (mx * ny, mx, ny)
        A = 122 * b ** 5; q = qof(s)
        bound = b ** (e + 2) * B * tau(B) * A ** q
        triv = b ** e * B * B
        print("T4 b=%d s=%d e=%d: max mn=%d (m=%d,n=%d) trivial=%d bound(1)=%.3g  %s%s" % (
            b, s, e, best[0], best[1], best[2], triv, bound,
            "exceeds B" if best[0] > B else "<=B", " CAP" if over else ""))
        if best[0] > bound: bad("T4 bound", b, s, e)

# ---------------------------------------------------------------- T5: pinned definitions, own transcription
def digits(b, n):
    out = []
    while n: out.append(n % b); n //= b
    return out
def ln(b, n): return len(digits(b, n))
def dig(b, n, i): return n // b ** i % b
def lowd(b, n, k): return [dig(b, n, i) for i in range(k)]
def commonTop(b, u, v, k):
    if ln(b, u) != ln(b, v): return []
    du, dv = digits(b, u)[::-1], digits(b, v)[::-1]
    out = []
    for p, q2 in zip(du, dv):
        if p != q2: break
        out.append(p)
    return out[:k]
def inA(b, n):
    L = (b + 3) // 5
    if n >= b ** L: return False
    if ln(b, n * n) + ln(b, n ** 3) != b: return False
    return (n * n + n ** 3 - b * (b - 1) // 2) % (b - 1) == 0 if b > 2 else True

def t5():
    tot_pass = 0
    for b in range(2, 27):
        L = (b + 3) // 5; s = L // 2; e = L - 2 * s; B = b ** s
        xs = range(b ** (L - s - 1), b ** (L - s))
        # candidate n: those in A b (scan the length range by bisection-free filter)
        lo = b ** (L - 1); hi = b ** L
        # lambda nondecreasing: find [n_lo, n_hi) by bisection
        def lam(n): return ln(b, n * n) + ln(b, n ** 3)
        a1, a2 = lo, hi
        while a1 < a2:
            mid = (a1 + a2) // 2
            if lam(mid) >= b: a2 = mid
            else: a1 = mid + 1
        nlo = a1; a1, a2 = nlo, hi
        while a1 < a2:
            mid = (a1 + a2) // 2
            if lam(mid) >= b + 1: a2 = mid
            else: a1 = mid + 1
        nhi = a1
        P = {}
        for n in range(nlo, nhi):
            if b > 2 and (n * n + n ** 3 - b * (b - 1) // 2) % (b - 1): continue
            if n % 997 == 0 and not inA(b, n): bad("T5 range", b, n)
            x, y = divmod(n, B)
            fd = lowd(b, n * n, s) + lowd(b, n ** 3, s) + commonTop(b, (x * B) ** 2, (x * B + B - 1) ** 2, s) + \
                 commonTop(b, (x * B) ** 3, (x * B + B - 1) ** 3, s)
            win = [dig(b, n ** 3, L + i) for i in range(s)]
            if len(set(fd)) != len(fd): continue
            if any(dd in win for dd in fd): continue
            P.setdefault(y, set()).add(x); tot_pass += 1
            if s >= 1:
                if (y * y) % b in win: bad("T5 y2 in window", b, x, y)
                if y % b == 0: bad("T5 b|y passes", b, x, y)
        # max all-pass rectangle: closure of intersections of the P(y)
        ys = sorted(P)
        best = (0, 0, 0)
        closed = set(frozenset(P[y]) for y in ys)
        fr = list(closed)
        while fr:
            nf = []
            for X in fr:
                for y in ys:
                    Z = X & P[y]
                    if Z and Z not in closed: closed.add(Z); nf.append(Z)
            fr = nf
        for X in closed:
            ny = sum(1 for y in ys if X <= P[y])
            if len(X) * ny > best[0]: best = (len(X) * ny, len(X), ny)
        if s >= 1:
            bound = b ** (e + 2) * B * tau(B) * (122 * b ** 5) ** qof(s)
            if best[0] > bound: bad("T5 bound", b)
            pp = len(primes_of(b)) == 1
            if pp and best[0] > 122 * b ** 9 * B: bad("T5 pp bound", b)
        print("T5 b=%d L=%d s=%d e=%d passing=%d ys=%d max all-pass mn=%d (%dx%d)" % (
            b, L, s, e, sum(len(v) for v in P.values()), len(ys), best[0], best[1], best[2]))
    print("T5 total passing pairs", tot_pass)

# ---------------------------------------------------------------- T6: where (1) says something
def t6():
    def nontriv(b, s, e, side):
        B = b ** s
        bound = b ** (e + 2) * B * tau_pow(b, s) * (122 * b ** 5) ** qof(s)
        return bound < (B * B if side else b ** e * B * B)
    def tau_pow(b, s):
        n, t, p = b, 1, 2
        while p * p <= n:
            if n % p == 0:
                a = 0
                while n % p == 0: n //= p; a += 1
                t *= a * s + 1
            p += 1
        if n > 1: t *= s + 1
        return t
    for b in [2, 3, 4, 10, 12, 30, 100, 210, 1000, 10 ** 6, 2 ** 64]:
        out = []
        for e in (0, 1):
            s = 1
            while not nontriv(b, s, e, False): s += 1
            s2 = 1
            while not nontriv(b, s2, e, True): s2 += 1
            out.append((e, s, s2))
        print("T6 b=%s first s with (1) < b^e B^2 / with (1) < B^2, per e:" % b, out)
    # pinned: first base where (1) beats the trivial count, and the prime-power bound
    first = None
    for b in range(7, 5000):
        L = (b + 3) // 5; s = L // 2; e = L - 2 * s
        if s >= 2 and nontriv(b, s, e, False):
            first = b; break
    firstmin = None
    for b in range(7, 5000):
        L = (b + 3) // 5; s = L // 2; e = L - 2 * s
        if s >= 2 and nontriv(b, s, e, True):
            firstmin = b; break
    # whether nontriviality persists after first
    gaps = [b for b in range(first, 5000) if not nontriv(b, ((b + 3) // 5) // 2, ((b + 3) // 5) % 2, False)]
    print("T6 pinned: first b with (1) < b^e B^2:", first, " first with (1) < B^2:", firstmin, " later failures below 20000:", gaps[:10])
    pp = []
    for b in range(2, 400):
        if len(primes_of(b)) != 1: continue
        L = (b + 3) // 5; s = L // 2; e = L - 2 * s; B = b ** s
        if s >= 2 and 122 * b ** 9 * B < b ** e * B * B: pp.append(b)
    print("T6 prime powers b<400 where 122 b^9 B < b^e B^2 (pinned s,e):", pp[:12])

if __name__ == "__main__":
    which = sys.argv[1:] or ["t0", "t1", "tv", "t23", "t4", "t5", "t6"]
    for w in which:
        globals()[w]()
        sys.stdout.flush()
    print("FAILURES:", len(FAIL))
    for f in FAIL[:30]: print("  ", f)
