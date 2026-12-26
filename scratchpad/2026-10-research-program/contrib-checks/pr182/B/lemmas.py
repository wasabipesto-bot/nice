#!/usr/bin/env python3
"""PR 182, referee B: finite-form tests of the steps of matched-digits, with mutants.

Own code from the definitions (no contributed code reused). Integers/Fractions are exact; T4 and T6 use floats
(magnitudes of exponential sums / kernel values; tolerance 1e-9), T10 uses Decimal at 80 digits. Each test prints
its case count, its failure count, and for each mutant whether it was caught (a mutant must FAIL somewhere).
"""
import sys, random, cmath, math
from fractions import Fraction as Fr
from math import gcd
from itertools import product
from decimal import Decimal, getcontext

R = random.Random(18202)
out = []
def report(name, cases, fails, mutants):
    line = f"{name}: cases={cases} failures={fails} " + " ".join(f"[{k}: {'CAUGHT' if v else 'NOT caught'}]" for k, v in mutants.items())
    print(line, flush=True); out.append((name, fails, mutants))

def digs_hi(x, b, k):  # digits from the high end, index 0 = most significant
    return [x // b**(k - 1 - i) % b for i in range(k)]

# ---------------------------------------------------------------- T1 match condition and linear centre
def T1():
    cases = fails = 0; mut_zero = mut_free = mut_centre = False; nec_only = False
    for b, k in [(2, 7), (3, 5), (4, 4), (5, 3), (6, 3), (7, 3), (8, 2), (9, 2), (10, 2), (12, 2)]:
        Q = b**k
        D = [digs_hi(x, b, k) for x in range(Q)]
        cvec = [R.choice([c for c in range(1, b) if gcd(c, b) == 1]) for _ in range(k)]
        for Y in range(Q):
            for T in range(Q):
                for c0 in (0, 1):
                    Z = (Y + T + c0) % Q
                    y, t, z = D[Y], D[T], D[Z]
                    nu = c0  # carry into digit k-1 (lowest)
                    for i in reversed(range(k)):
                        cases += 1
                        u = t[i] + nu
                        # match at digit i  =>  t_i in {0, b-1}
                        if z[i] == y[i] and t[i] not in (0, b - 1): fails += 1
                        if z[i] == y[i] and t[i] != 0: mut_zero = True          # mutant: "digit must be 0"
                        if (z[i] == y[i]) != (t[i] == 0): mut_free = True       # mutant: "match iff t_i = 0"
                        if t[i] in (0, b - 1) and z[i] != y[i]: nec_only = True  # condition is necessary only
                        # exact centre: c(z^2 - y^2) = c(2 y u + u^2) mod b
                        c = cvec[i]
                        if (c * (z[i]**2 - y[i]**2) - c * (2 * y[i] * u + u * u)) % b: fails += 1
                        if (c * (z[i]**2 - y[i]**2) - c * (y[i] * u + u * u)) % b: mut_centre = True
                        nu = (y[i] + u) // b
        # measure of S for every J: exactly 2^g b^(k-g) words
        for mask in range(1 << k):
            J = [i for i in range(k) if mask >> i & 1]
            cnt = sum(all(D[T][i] in (0, b - 1) for i in J) for T in range(Q))
            cases += 1
            if cnt != len({0, b - 1}) ** len(J) * b**(k - len(J)): fails += 1
    report("T1 match condition, centre 2c(t_i+nu_i), |S|=2^g b^(k-g)", cases, fails,
           {"digit must be 0": mut_zero, "match iff t_i=0": mut_free, "centre c*u": mut_centre})
    print(f"   (condition is necessary only, not sufficient: {nec_only})")

# ---------------------------------------------------------------- T2 averaged gcd with divisor count
def tau(m):
    return sum(1 for e in range(1, m + 1) if m % e == 0)
def T2():
    cases = fails = 0; mutD = mut0 = mutfix = False
    taus = {m: tau(m) for m in range(1, 401)}
    for D in range(1, 13):
        for H in range(1, 61):
            for m in range(1, 401):
                cases += 1
                tot = sum(gcd(D * h, m) for h in range(1, H + 1))
                if tot > D * H * taus[m]: fails += 1
                if tot > H * taus[m]: mutD = True
                if sum(gcd(h, m) for h in range(1, H + 1)) > sum(e * (H // e) for e in range(1, m + 1) if m % e == 0): fails += 1
                h = R.randint(1, H)
                if gcd(D * h, m) > D * gcd(h, m): fails += 1
                # retained shifts h >= H/K: (1/H) sum gcd(Dh,m)/(Dh) <= K tau(m)/H
                K = 4
                if m % 7: continue
                lo = max(1, -(-H // K))
                lhs = sum(Fr(gcd(D * h, m), D * h) for h in range(lo, H + 1)) / H
                if lhs > Fr(K * taus[m], H): fails += 1
                # mutant: one fixed shift h=H/K alone, frequency a multiple of D*h
                hm = lo; mm = D * hm
                if Fr(gcd(D * hm, mm), D * hm) > Fr(K * tau(mm), H) and H >= 8: mutfix = True
            if sum(gcd(D * h, 0) for h in range(1, H + 1)) > D * H * 1 and H > 1: mut0 = True
    report("T2 averaged gcd sum_h gcd(Dh,m) <= D H tau(m) (+ retained-shift form)", cases, fails,
           {"no factor D": mutD, "m=0": mut0, "single shift, m=Dh": mutfix})

# ---------------------------------------------------------------- T3 cubes in a cyclic group, and the lift
def cube_count(X, n, l):
    Xs = set(X); cnt = 0
    for x in range(n):
        for hs in product(range(n), repeat=l):
            ok = True
            for mask in range(1 << l):
                if (x + sum(hs[i] for i in range(l) if mask >> i & 1)) % n not in Xs: ok = False; break
            cnt += ok
    return cnt
def T3():
    cases = fails = 0; mut = False
    for n, l in [(3, 2), (4, 2), (5, 2), (6, 2), (7, 2), (8, 2), (9, 2), (4, 3), (5, 3), (6, 3)]:
        for mask in range(1, 1 << n):
            X = [i for i in range(n) if mask >> i & 1]
            c = cube_count(X, n, l); cases += 1
            # proportion >= nu^(2^l)  <=>  c * n^(2^l) >= |X|^(2^l) * n^(l+1)
            if c * n**(2**l) < len(X)**(2**l) * n**(l + 1): fails += 1
            if c * n**(l + 1) < len(X)**(l + 1) * n**(l + 1): mut = True  # mutant nu^(l+1)
    # larger groups, random and Sidon-like sets, l = 2
    for n in (23, 31, 41):
        for trial in range(30):
            if trial < 10:
                X = sorted(R.sample(range(n), R.randint(2, n // 2)))
            else:  # greedy Sidon set from a random start
                X = []; sums = set()
                for x in R.sample(range(n), n):
                    new = {(x + y) % n for y in X} | {2 * x % n}
                    if not (new & sums) and len(new) == len(X) + 1:
                        X.append(x); sums |= new
            c = cube_count(X, n, 2); cases += 1
            if c * n**4 < len(X)**4 * n**3: fails += 1
            if c < len(X)**3: mut = True
    # the lift: cubes of Z_(4R) with all vertices in the block [0,R) are integer cubes j*+sum r_i
    lift_cases = lift_fails = 0; mut_lift = False
    for Rr in range(1, 9):
        for order, is_mut in ((4 * Rr, False), (Rr + 1, True)):
            for l in (2, 3):
                if Rr > 5 and l == 3: continue
                for x in range(Rr):
                    for hs in product(range(order), repeat=l):
                        verts = {}
                        okv = True
                        for mask in range(1 << l):
                            v = (x + sum(hs[i] for i in range(l) if mask >> i & 1)) % order
                            if v >= Rr: okv = False; break
                            verts[mask] = v
                        if not okv: continue
                        good = True; rs = []
                        for i in range(l):
                            diffs = {verts[m | 1 << i] - verts[m] for m in verts if not m >> i & 1}
                            if len(diffs) != 1: good = False; break
                            rs.append(diffs.pop())
                        if good:
                            for mask, v in verts.items():
                                if v != x + sum(rs[i] for i in range(l) if mask >> i & 1): good = False
                        if is_mut:
                            if not good: mut_lift = True
                        else:
                            lift_cases += 1
                            if not good: lift_fails += 1
    report("T3 cube count >= nu^(2^l) in Z_n; lift of block cubes in Z_(4R0)", cases + lift_cases, fails + lift_fails,
           {"nu^(l+1)": mut, "group order R0+1": mut_lift})

# ---------------------------------------------------------------- T4 formula (4): frequencies and majorant
def T4():
    cases = fails = 0; mut_c = mut_rev = False; worst = 0.0
    for b, k in [(3, 3), (4, 3), (5, 2), (5, 3), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2), (11, 2), (12, 2), (13, 2), (16, 2)]:
        Q = b**k
        D = [digs_hi(x, b, k) for x in range(Q)]
        cvec = [R.choice([c for c in range(1, b) if gcd(c, b) == 1]) for _ in range(k)]
        Ts = range(Q) if Q <= 64 else R.sample(range(Q), 40)
        for T in Ts:
            for c0 in (0, 1):
                # group Y by carry pattern (carry out of every digit), with nu_i the incoming carry of digit i
                groups = {}
                for Y in range(Q):
                    y, t = D[Y], D[T]; nu = c0; pat = []; ph = 0; nus = [0] * k
                    for i in reversed(range(k)):
                        nus[i] = nu; s_ = y[i] + t[i] + nu; z = s_ % b
                        ph += cvec[i] * (z * z - y[i] * y[i]); nu = s_ // b; pat.append(nu)
                    groups.setdefault(tuple(pat), []).append((Y, ph % b, tuple(nus)))
                for pat, lst in groups.items():
                    nus = lst[0][2]
                    vals = [0j] * Q
                    for Y, ph, _ in lst: vals[Y] = cmath.exp(2j * math.pi * ph / b)
                    for m in range(Q):
                        co = sum(vals[Y] * cmath.exp(-2j * math.pi * m * Y / Q) for Y, _, _ in lst) / Q
                        a = abs(co)
                        md = [m // b**i % b for i in range(k)]  # digits of m from the LOW end
                        def bound(centres, pairing):
                            p = 1.0
                            for i in range(k):
                                r = (md[pairing(i)] - centres[i]) % b
                                if r > b // 2: r -= b
                                p *= 2.0 / (1 + abs(r))
                            return p
                        good = [2 * cvec[i] * (D[T][i] + nus[i]) % b for i in range(k)]
                        bad = [cvec[i] * (D[T][i] + nus[i]) % b for i in range(k)]
                        bd = bound(good, lambda i: i)
                        cases += 1
                        if a > bd + 1e-9: fails += 1
                        worst = max(worst, a / bd)
                        if a > bound(bad, lambda i: i) + 1e-9: mut_c = True
                        if a > bound(good, lambda i: k - 1 - i) + 1e-9: mut_rev = True
    report("T4 formula (4): |coef| <= prod 2/(1+|r_i|) at centres 2c(t_i+nu_i), m-digit i (low end) <-> word digit i (high end)",
           cases, fails, {"centre c(t+nu)": mut_c, "digit pairing reversed": mut_rev})
    print(f"   (floats; worst ratio |coef|/bound = {worst:.4f})")

# ---------------------------------------------------------------- T5 zero frequency, even bases
def T5():
    cases = fails = 0; mut_nonunit = mut_1b = False
    for b in range(2, 201):
        for c in range(1, b):
            mult = {}
            for t in range(b):
                key = (2 * c * t) % b; mult[key] = mult.get(key, 0) + 1
            mx = max(mult.values())  # = max over v of #{t : 2ct + v = 0 mod b}
            if gcd(c, b) == 1:
                cases += 1
                if mx > 2: fails += 1
                if mx > 1: mut_1b = True
            elif mx > 2: mut_nonunit = True
    # joint probability conditional on t in S, adversarial offsets
    for b, k in [(4, 4), (5, 3), (6, 3), (8, 3), (9, 2), (10, 2), (12, 2)]:
        Q = b**k
        D = [digs_hi(x, b, k) for x in range(Q)]
        for trial in range(20):
            J = [i for i in range(k) if R.random() < 0.4]
            cvec = [R.choice([c for c in range(b) if gcd(c, b) == 1]) if R.random() < 0.7 else R.randrange(b) for _ in range(k)]
            units = [i for i in range(k) if i not in J and gcd(cvec[i], b) == 1]
            S = [T for T in range(Q) if all(D[T][i] in (0, b - 1) for i in J)]
            for vtrial in range(30):
                vp = [R.randrange(b) for _ in range(k)]
                if vtrial % 2:  # adversarial: make some word in S hit zero
                    w = D[R.choice(S)]; vp = [(-2 * cvec[i] * w[i]) % b for i in range(k)]
                zeros = sum(all((2 * cvec[i] * D[T][i] + vp[i]) % b == 0 for i in range(k)) for T in S)
                cases += 1
                if zeros * b**len(units) > len(S) * 2**len(units): fails += 1
    report("T5 zero frequency: <=2 solutions per unit digit (all b<=200), P(m=0 | t in S) <= (2/b)^#units",
           cases, fails, {"non-unit c": mut_nonunit, "1/b per digit (even b)": mut_1b})

# ---------------------------------------------------------------- T6 Fejer kernel facts used in the second translation
def T6():
    cases = fails = 0; worst = [0.0, 0.0, 0.0]; mut = False
    for M in (5, 17, 64, 200):
        def K(v):
            s = math.sin(math.pi * v)
            return float(M) if abs(s) < 1e-15 else math.sin(math.pi * M * v)**2 / (M * s * s)
        def dK(v):
            h = 1e-7 / M
            return (K(v + h) - K(v - h)) / (2 * h)
        def Ks(v):
            d = abs(v - round(v)); return M / (1 + M * d)**2
        for i in range(1, 20001):
            v = i / 40000.0
            cases += 1
            r1 = K(v) / Ks(v); r2 = abs(dK(v)) / (M * Ks(v))
            e = R.uniform(-1, 1) / M; r3 = Ks(v + e) / Ks(v)
            worst = [max(worst[0], r1), max(worst[1], r2), max(worst[2], r3)]
            if r3 > 4 + 1e-12: fails += 1
            if abs(dK(v)) > 4 * Ks(v) and M >= 17: mut = True  # mutant: |K'| << K* without the factor M
    report("T6 Fejer: K<=C1 K*, |K'|<=C2 M K*, K*(v+e)<=4K*(v) for |e|<=1/M", cases, fails, {"|K'|<=4K* (no M)": mut})
    print(f"   (floats; C1 max {worst[0]:.3f}, C2 max {worst[1]:.3f}, doubling max {worst[2]:.3f})")

# ---------------------------------------------------------------- T7 exact identities of §3-§4
def T7():
    cases = fails = 0; mut = mut2 = False
    for _ in range(3000):
        N = R.randint(10**6, 10**12); n = R.randint(N // 50, 2 * N); d = R.randint(1, 60)
        u = R.randint(1, 10**4); s = d * u; W = 3 * s; r = R.randint(0, 10**3)
        T = Fr((n + s)**3 - n**3, N * N)
        cases += 1
        if T != W * (Fr(2 * n + s, 2 * N)**2 + Fr(s * s, 12 * N * N)): fails += 1
        if T == W * (Fr(2 * n + s, 2 * N)**2 + Fr(s * s, 4 * N * N)): pass
        else: mut = True
        alpha = Fr(3 * d * n * n, N * N)
        if alpha != (T - Fr(3 * n * s * s + s**3, N * N)) / u: fails += 1
        z = lambda x: Fr(x**3, N * N)
        if z(n + d * r) - z(n) - r * alpha != Fr(3 * n * d * d * r * r + d**3 * r**3, N * N): fails += 1
        if z(n + s + d * r) - z(n + s) - r * alpha != Fr(3 * d * ((n + s)**2 - n * n) * r + 3 * (n + s) * d * d * r * r + d**3 * r**3, N * N): fails += 1
        # Delta P linear coefficient in r: gamma n + beta with gamma = 6 p3 d s, beta = 3 p3 d s^2 + 2 p2 d s
        p3, p2, p1 = (Fr(R.randint(-99, 99), R.randint(1, 99)) for _ in range(3))
        P = lambda x: p3 * x**3 + p2 * x**2 + p1 * x
        f = lambda rr: P(n + s + d * rr) - P(n + d * rr)
        c0, c1, c2 = f(0), None, None
        # fit quadratic through r=0,1,2 and check r=3 (degree 2 in r), then the linear coefficient
        A = (f(2) - 2 * f(1) + f(0)) / 2; Bc = f(1) - f(0) - A
        if f(3) != c0 + 3 * Bc + 9 * A: fails += 1
        if Bc != 6 * p3 * d * s * n + 3 * p3 * d * s * s + 2 * p2 * d * s: fails += 1
        if Bc != 6 * p3 * d * s * n + 2 * p2 * d * s: mut2 = True
    report("T7 identities: T(n)=W((n+s/2)^2/N^2+s^2/12N^2), alpha, Taylor errors, gamma_h/beta_h", cases, fails,
           {"s^2/4": mut, "beta without 3p3ds^2": mut2})

# ---------------------------------------------------------------- T8 (3): preimages of one grid cell on one branch
def T8():
    cases = fails = 0; mut = False; worst = Fr(0)
    for b, L, a, Dk in [(5, 7, 2, 1), (6, 6, 2, 1), (7, 6, 2, 0), (8, 5, 2, 1), (10, 5, 2, 0), (12, 5, 2, 1)]:
        N = b**L; Q = b**(L - a); d = b - 1; Dd = b**Dk
        for h in (1, 2, 3, 7, 25):
            u = Dd * h; s = d * u; W = 3 * s
            for _ in range(3):
                xi = Fr(R.randint(0, 10**6), 10**6)
                res = R.randrange(d)
                pop = {}
                for n in range(N // b + (res - N // b) % d, 2 * N + 1, d):
                    val = Fr((n + s)**3 - n**3, N * N) + xi
                    j = val.numerator // val.denominator
                    cell = int((val - j) * Q)
                    pop[(j, cell)] = pop.get((j, cell), 0) + 1
                for key, c in pop.items():
                    cases += 1
                    if c > 1 + Fr(b * N, W * Q): fails += 1
                    if c > Fr(b * N, W * Q): mut = True
                    worst = max(worst, Fr(c) / (1 + Fr(b * N, W * Q)))
    report("T8 (3): integers per (branch, cell) <= 1 + bN/(WQ), any xi, class step d", cases, fails, {"drop the 1+": mut})
    print(f"   (worst ratio {float(worst):.3f})")

# ---------------------------------------------------------------- T9 (10): linear rotation count
def T9():
    cases = fails = 0; mut = False
    for _ in range(4000):
        u = R.randint(1, 80); m = R.choice([x for x in range(-300, 301) if x != 0]); g = gcd(u, abs(m)); q = u // g
        Lj = R.randint(1, 15 * u); start = R.randint(-50, 50); Delta = Fr(1, R.randint(2, 400))
        c = Fr(R.randint(0, 10**6), 10**6)
        cnt = 0
        for j in range(start, start + Lj):
            x = Fr(m * j, u) + c; x -= (x.numerator // x.denominator)
            if min(x, 1 - x) <= Delta: cnt += 1
        cases += 1
        if cnt > (Fr(Lj, q) + 1) * (2 * Delta * q + 1): fails += 1
        W = max(u, Lj // 3)  # W >= u and Lj = O(W)
        if Fr(cnt, W) > 3 * (2 * Delta + Fr(g, u)) * 2 + Fr(3, W) * 2: fails += 1
        if cnt > (Fr(Lj, u) + 1) * (2 * Delta * u + 1): mut = True
    report("T9 (10): count <= (Lj/q'+1)(2 Delta q'+1), q' = u/gcd(u,m); count/W = O(Delta + gcd/u)", cases, fails,
           {"denominator u (gcd ignored)": mut})

# ---------------------------------------------------------------- T10 (9): l-th alternating difference of a square root
def T10():
    getcontext().prec = 80
    cases = fails = 0; mut = False
    for l in range(2, 8):
        for _ in range(60):
            W = R.randint(10**3, 10**6); c = Fr(R.randint(0, 100), 10**4)
            rs = [R.randint(1, W // (4 * l)) * R.choice((-1, 1)) for _ in range(l)]
            rs = [R.randint(1, W // (40 * l)) * R.choice((-1, 1)) for _ in range(l)]
            c = Fr(R.randint(0, 100), 10**5)
            y0 = Fr(R.randint(W // 20, W // 5)) - sum(min(0, r) for r in rs)
            def Z(y): return (Decimal((y / W - c).numerator) / Decimal((y / W - c).denominator)).sqrt()
            tot = Decimal(0); corners = []
            for mask in range(1 << l):
                y = y0 + sum(rs[i] for i in range(l) if mask >> i & 1); corners.append(y)
                tot += (-1)**(l - bin(mask).count("1")) * Z(y)
            coef = Decimal(1)
            for i in range(l): coef *= Decimal(1) / 2 - i
            prod = Decimal(1)
            for r in rs: prod *= abs(r)
            zs = [Z(y) for y in (min(corners), max(corners))]
            vals = [abs(coef) * Decimal(W) ** (-l) * zz ** (1 - 2 * l) * prod for zz in zs]
            lo, hi = min(vals), max(vals)
            cases += 1
            if not (lo * (1 - Decimal(10)**-40) <= abs(tot) <= hi * (1 + Decimal(10)**-40)): fails += 1
            mv = [abs(coef) * Decimal(W) ** (-l) * zz ** (1 - l) * prod for zz in zs]
            if not (min(mv) <= abs(tot) <= max(mv)): mut = True
    report("T10 (9): |l-th difference of A*Z| between min and max of |Z^(l)| prod|r_i| on the corner hull", cases, fails,
           {"Z^(1-l) instead of Z^(1-2l)": mut})

if __name__ == "__main__":
    which = sys.argv[1:] or ["T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8", "T9", "T10"]
    for w in which:
        globals()[w]()
    tf = sum(f for _, f, _ in out); missed = [(n, k) for n, _, m in out for k, v in m.items() if not v]
    print(f"TOTAL failures={tf}; mutants not caught={missed}")
