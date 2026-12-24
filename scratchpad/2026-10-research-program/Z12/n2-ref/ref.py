#!/usr/bin/env python3
"""Referee checks for Z12/N2-ODD-PRIME-POWERS.md section 2 (Lemmas 2.1-2.10).
Written independently of Z12/n2/check.py.  Usage: python3 ref.py PART [PART ...]
Parts: L21 L22 L23 L24 L25 L26 L27 L28 L29 L210 MUT.  Exact integer arithmetic except L26 and L210."""
import sys, math, random, bisect, cmath
from fractions import Fraction
from math import gcd

def out(*a):
    print(*a, flush=True)

def primes_upto(n):
    s = bytearray([1]) * (n + 1); s[0] = s[1] = 0
    for i in range(2, int(n ** 0.5) + 1):
        if s[i]:
            s[i * i::i] = bytearray(len(s[i * i::i]))
    return [i for i in range(n + 1) if s[i]]

def vp(n, p):
    if n == 0:
        return 10 ** 9
    n = abs(n); e = 0
    while n % p == 0:
        n //= p; e += 1
    return e

def prime_power(b):
    for p in primes_upto(b):
        if b % p == 0:
            a = 0; c = b
            while c % p == 0:
                c //= p; a += 1
            return (p, a) if c == 1 else None
    return None

# ---------------------------------------------------------------- Lemma 2.1
def L21():
    fails = 0; cases = 0
    for p in primes_upto(5000)[1:]:          # odd primes
        for a in range(1, 61):
            cases += 1
            b4, b5 = pow(p, a, 4), pow(p, a, 5)
            adm = (b4 != 3) and (b5 != 1)
            # (i)
            if (b4 != 3) != (p % 4 == 1 or a % 2 == 0): fails += 1; out("L21 (i) FAIL", p, a)
            if b4 != 3 and b4 != 1: fails += 1; out("L21 (i) b mod 4", p, a)
            # (ii)
            ii = (p == 5) or (p % 5 == 4 and a % 2 == 1) or (p % 5 in (2, 3) and a % 4 != 0)
            if (b5 != 1) != ii: fails += 1; out("L21 (ii) FAIL", p, a)
            # (iii) table
            r = p % 20
            if p == 5: pred, pm5 = True, {0}
            elif r in (1, 11, 19): pred, pm5 = False, None
            elif r == 9: pred, pm5 = (a % 2 == 1), {4}
            elif r in (13, 17): pred, pm5 = (a % 4 != 0), ({2, 3} if a % 2 else {4})
            elif r in (3, 7): pred, pm5 = (a % 4 == 2), {4}
            else: raise SystemExit("residue")
            if pred != adm: fails += 1; out("L21 (iii) FAIL", p, a)
            if adm and b5 not in pm5: fails += 1; out("L21 (iii) b mod 5 FAIL", p, a, b5)
            if adm and b5 == 0 and p != 5: fails += 1
    out(f"L21: odd primes < 5000, 1 <= a <= 60: {cases} pairs, {fails} failures")
    # which odd primes are admissible bases themselves
    bad = [p for p in primes_upto(5000)[1:] if ((p % 4 != 3 and p % 5 != 1) != (p == 5 or p % 20 in (9, 13, 17)))]
    out(f"L21: odd prime p < 5000 admissible as a base <=> p = 5 or p mod 20 in {{9,13,17}}: {len(bad)} exceptions")

# ---------------------------------------------------------------- Lemma 2.2
def icbrt_ceil(N):
    lo, hi = 0, 1
    while hi ** 3 < N: hi *= 2
    while lo < hi:
        mid = (lo + hi) // 2
        if mid ** 3 >= N: hi = mid
        else: lo = mid + 1
    return lo

def isqrt_ceil(N):
    r = math.isqrt(N)
    return r if r * r == N else r + 1

def band_actual(b):
    """Integers n >= 1 with len(n^2)+len(n^3) = b, found by bisection on the monotone f, without using L."""
    T = b // 5 + 2
    pw = [b ** t for t in range(3 * T + 3)]
    def ln(m):  # number of base-b digits, m >= 1: smallest t with b^t > m
        return bisect.bisect_right(pw, m)
    def f(n):
        return ln(n * n) + ln(n * n * n)
    def first_ge(target):
        lo, hi = 1, pw[T]            # f(b^T) = 5T+2 > b
        while lo < hi:
            mid = (lo + hi) // 2
            if f(mid) >= target: hi = mid
            else: lo = mid + 1
        return lo
    n1, n2 = first_ge(b), first_ge(b + 1)
    if n1 >= n2 or f(n1) != b:
        return None
    return n1, n2, (ln(n1 * n1), ln(n1 ** 3)), (ln((n2 - 1) ** 2), ln((n2 - 1) ** 3)), ln(n1), ln(n2 - 1)

def band_pred(b, four=True):
    L = (b + 3) // 5
    r = b % 5
    if r == 1 or (r == 0 and not four):
        return None
    if r == 2: lo, hi, t, u = b ** (L - 1), icbrt_ceil(b ** (3 * L - 2)), 2 * L - 1, 3 * L - 2
    if r == 3: lo, hi, t, u = icbrt_ceil(b ** (3 * L - 2)), isqrt_ceil(b ** (2 * L - 1)), 2 * L - 1, 3 * L - 1
    if r == 4: lo, hi, t, u = isqrt_ceil(b ** (2 * L - 1)), icbrt_ceil(b ** (3 * L - 1)), 2 * L, 3 * L - 1
    if r == 0: lo, hi, t, u = icbrt_ceil(b ** (3 * L - 1)), b ** L, 2 * L, 3 * L
    if lo >= hi:
        return ("empty", L)
    return lo, hi, (t, u), L

def compare_band(b, four=True):
    act, pr = band_actual(b), band_pred(b, four)
    if act is None:
        return pr is None or pr[0] == "empty"
    if pr is None or pr[0] == "empty":
        return False
    n1, n2, ls1, ls2, l1, l2 = act
    lo, hi, tu, L = pr
    return (n1, n2) == (lo, hi) and ls1 == tu and ls2 == tu and l1 == L and l2 == L and sum(tu) == b

def L22(bmax=1200):
    fails = []; nonempty = 0
    for b in range(2, bmax + 1):
        if not compare_band(b): fails.append(b)
        if band_actual(b): nonempty += 1
    out(f"L22 bisection: 2 <= b <= {bmax}: {bmax-1} bases, {nonempty} with I_b non-empty, {len(fails)} failures {fails[:20]}")
    # every b = 1 mod 5 empty; every other b >= 6 non-empty?
    e1 = [b for b in range(2, bmax + 1) if b % 5 == 1 and band_actual(b)]
    emp = [b for b in range(2, bmax + 1) if b % 5 != 1 and not band_actual(b)]
    out(f"L22: b = 1 mod 5 with I_b non-empty: {e1}; b != 1 mod 5 with I_b empty: {emp}")
    # brute force small b
    bf = 0
    for b in range(2, 17):
        T = b // 5 + 1   # f(b^T) = 5T + 2 > b
        S = [n for n in range(1, b ** T) if len(dig(n * n, b)) + len(dig(n ** 3, b)) == b]
        pr = band_pred(b)
        exp = [] if (pr is None or pr[0] == "empty") else list(range(pr[0], pr[1]))
        if S != exp: bf += 1; out("L22 brute FAIL", b, S[:5], exp[:5])
    out(f"L22 brute force over all n < b^(b//5+1), 2 <= b <= 16: {bf} failures")
    # ratio beta/alpha claim
    out("L22: interval ratios are exact by construction (exponents L-1, L-2/3, L-1/2, L-1/3, L)")

def dig(m, b):
    d = []
    while m:
        d.append(m % b); m //= b
    return d

# ---------------------------------------------------------------- Lemma 2.3
def L23():
    f = 0; c = 0
    for b in range(5, 200002, 4):
        m = b - 1; r = (b - 3) // 2; c += 1
        if (r * r + r ** 3 - b * (b - 1) // 2) % m: f += 1
    out(f"L23: b = 1 mod 4, 5 <= b <= 200001: {c} bases, {f} failures")
    f3 = 0
    for b in range(3, 2004, 4):
        m = b - 1; tgt = (b * (b - 1) // 2) % m
        if any((n * n + n ** 3) % m == tgt for n in range(m)): f3 += 1
    out(f"L23: b = 3 mod 4, 3 <= b <= 2003: residues n mod b-1 meeting the class: {f3} bases with one")

# ---------------------------------------------------------------- Lemma 2.4
def L24(bmax=1200):
    f = 0; c = 0; worst = None; small = []
    for b in range(5, bmax + 1, 4):
        if b % 5 == 1: continue
        act = band_actual(b)
        n1, n2 = act[0], act[1]
        m = b - 1; tgt = (b * (b - 1) // 2) % m
        R = [r for r in range(m) if (r * r + r ** 3) % m == tgt]
        full, rem = divmod(n2 - n1, m)
        cnt = full * len(R)
        s0 = n1 % m
        cnt += sum(1 for r in R if (r - s0) % m < rem)
        L = (b + 3) // 5
        bound = Fraction(b) ** (L - 2)          # L = 1 for b < 7: a fraction
        ratio = cnt / bound
        if b >= 64:
            c += 1
            if cnt < bound: f += 1; out("L24 FAIL", b)
            if worst is None or ratio < worst[0]: worst = (ratio, b)
        elif cnt < bound:
            small.append(b)
    out(f"L24: b = 1 mod 4, b != 1 mod 5, 64 <= b <= {bmax}: {c} bases, {f} failures; smallest |A_b|/b^(L-2) = {float(worst[0]):.4f} at b = {worst[1]}")
    out(f"L24: below 64 (hypothesis b >= 64 not met) bases where |A_b| < b^(L-2): {small}")

# ---------------------------------------------------------------- Lemma 2.5
def inF(u1, u2, H, p):
    return 0 <= u1 < u2 <= H and gcd(u1, u2) == 1 and u2 % p != 0

def L25():
    fb = fc = fd = 0; nb = nc = nd = 0
    for p in (3, 5, 7):
        for d in range(1, 400):
            if d % p == 0: continue
            for i in range(d):
                nb += 1
                fr = Fraction(i, d)
                if not inF(fr.numerator, fr.denominator, d, p): fb += 1
        for a in (1, 2, 3):
            b = p ** a
            for i in range(b - 1):
                nc += 1
                fr = Fraction(i, b - 1)
                if not inF(fr.numerator, fr.denominator, b - 1, p): fc += 1
            for k in (0, 1, 2):
                bk = b ** k
                for H in range(1, min(bk, 120) + 1):
                    for q in range(1, H + 1):
                        for r in range(-25, 26):
                            nd += 1
                            x = Fraction(r * bk, q)
                            th = x - math.floor(x)
                            if not inF(th.numerator, th.denominator, H, p): fd += 1
    out(f"L25: (b) {nb} cases p in 3,5,7, d < 400: {fb} failures; (c) {nc} cases b = p^a <= 343: {fc} failures; "
        f"(d) {nd} cases (b = p^a <= 343, k <= 2, H <= min(b^k,120), q <= H, |r| <= 25): {fd} failures")

# ---------------------------------------------------------------- Lemma 2.6
def L26():
    worst = (0, None); c = 0
    bound_c = math.cos(math.pi / 20)
    for b in list(range(2, 301)) + [343, 625, 729, 1001, 2187]:
        xs = set()
        lo = 1 / (10 * b)
        for i in range(4001):
            xs.add(lo + (0.5 - lo) * i / 4000)
        for t in range(1, 50):
            xs.add(min(0.5, t / (10 * b)))
        for x in xs:
            for s in (1, -1):
                y = s * x
                S = abs(math.sin(math.pi * b * y) / math.sin(math.pi * y))
                if b <= 40:
                    S2 = abs(sum(cmath.exp(2j * math.pi * y * dd) for dd in range(b)))
                    if abs(S - S2) > 1e-9: out("L26 closed form mismatch", b, y)
                c += 1
                r = S / (bound_c * b)
                if r > worst[0]: worst = (r, (b, y))
    out(f"L26: {c} (b, x) points, 2 <= b <= 300 and 5 larger b, x in [1/(10b), 1/2] both signs: max |S|/(cos(pi/20) b) = {worst[0]:.9f} at b, x = {worst[1]}")
    out(f"L26: cos(pi/20) = {bound_c:.7f} < 199/200 = 0.995")

# ---------------------------------------------------------------- Lemma 2.7
def L27_base(b, Fs, cap):
    p, a = prime_power(b)
    j = -(-a // 3); q = p ** j
    res = {}
    # first-digit sub-claims
    reg = [x for x in range(b) if x % q != 0 and (x - 1) % q != 0 and (3 * x - 2) % q != 0]
    nirr = b - len(reg)
    sqf = {}; cuf = {}; eq = 0
    for x in reg:
        sqf[x * x % b] = sqf.get(x * x % b, 0) + 1
        cuf[x ** 3 % b] = cuf.get(x ** 3 % b, 0) + 1
        if (x * x - x ** 3) % b == 0: eq += 1
    msq, mcu = max(sqf.values()), max(cuf.values())
    sub = dict(irregular=nirr, irr_bound=3 * b // q, eq=eq, sqfib=msq, sq_bound=2 * p ** (j - 1),
               cufib=mcu, cu_bound=3 * p ** (2 * j - 2))
    ok_sub = nirr * q <= 3 * b and eq == 0 and msq <= 2 * p ** (j - 1) and mcu <= 3 * p ** (2 * j - 2)
    worst = 0.0; viol = 0; stepviol = 0; finviol = 0; ncase = 0
    for Fname, F in Fs:
        m = len(F); Fset = set(F)
        # level 1
        good = []
        for x in range(b):
            d2, d3 = x * x % b, x ** 3 % b
            if d2 != d3 and d2 not in Fset and d3 not in Fset:
                good.append((x, (d2, d3)))
        k = 1; bk = b
        while True:
            nbad = bk - len(good)
            C = 4 * k * k - 3 * k + 2 + (4 * k + 1) * m
            ncase += 1
            r = q * nbad / (bk * C)
            worst = max(worst, r)
            if q * nbad > bk * C:
                viol += 1; out(f"L27 FAIL b={b} k={k} F={Fname} q*bad={q*nbad} > {bk*C}")
            if bk * b > cap:
                break
            ng = []
            for x, W in good:
                x0 = x % b
                regular = x0 % q != 0 and (x0 - 1) % q != 0 and (3 * x0 - 2) % q != 0
                Dset = set(W) | Fset
                badz = 0
                for z in range(b):
                    n = x + bk * z
                    n2 = n * n; n3 = n2 * n
                    d2 = (n2 // bk) % b; d3 = (n3 // bk) % b
                    if d2 == d3 or d2 in Dset or d3 in Dset:
                        badz += 1
                    else:
                        ng.append((n, W + (d2, d3)))
                if regular:
                    D = len(Dset)
                    if q * badz > b * (4 * D + 1): stepviol += 1
                    fine = D * gcd(2 * x0, b) + D * gcd(3 * x0 * x0, b) + gcd(x0 * (3 * x0 - 2), b)
                    if badz > fine: finviol += 1
            good = ng; k += 1; bk *= b
    return p, a, j, q, sub, ok_sub, worst, viol, stepviol, finviol, ncase

def L27(cap=1_500_000):
    bases = [3, 5, 7, 9, 11, 13, 17, 19, 23, 25, 27, 29, 37, 49, 81, 121, 125, 169, 243, 289, 343, 625, 729, 2187]
    rnd = random.Random(20261224)
    tot_viol = tot_step = tot_fin = tot_case = 0; gworst = (0, None); subfail = 0
    for b in bases:
        # adversarial F: digits with largest first-level square/cube fibres, plus 0, 1
        freq = {}
        for x in range(b):
            for d in (x * x % b, x ** 3 % b):
                freq[d] = freq.get(d, 0) + 1
        top = sorted(freq, key=lambda d: -freq[d])
        Fs = [("empty", []), ("{0}", [0]), ("{0,1}", [0, 1]),
              ("top3", top[:3]), ("topb/4", top[:max(1, b // 4)]),
              ("rand3", rnd.sample(range(b), min(3, b))), ("randb/2", rnd.sample(range(b), b // 2))]
        p, a, j, q, sub, ok_sub, worst, viol, stepviol, finviol, ncase = L27_base(b, Fs, cap)
        if not ok_sub: subfail += 1
        tot_viol += viol; tot_step += stepviol; tot_fin += finviol; tot_case += ncase
        if worst > gworst[0]: gworst = (worst, b)
        out(f"L27 b={b}=({p}^{a}) j={j} q={q}: sub {sub} ok={ok_sub}; (k,F) cases {ncase}; max q*bad/(b^k C) = {worst:.4f}; "
            f"violations {viol}; step-bound violations {stepviol}; fine-step violations {finviol}")
    out(f"L27 TOTAL: {len(bases)} bases, {tot_case} (b,k,F) cases, {tot_viol} violations of the lemma, "
        f"{tot_step} of the one-more-digit bound, {tot_fin} of the gcd form, {subfail} bases failing a first-digit sub-claim; "
        f"largest ratio {gworst[0]:.4f} at b = {gworst[1]}")
    # factor-2 comparison with startCost
    bad = [(k, m) for k in range(1, 200) for m in range(0, 400)
           if 4 * k * k - 3 * k + 2 + (4 * k + 1) * m > 2 * (2 * k * k + k + (2 * k + 3) * m)]
    out(f"L27: C(k,m) <= 2 startCost(k,m) for 1<=k<200, 0<=m<400: {len(bad)} failures; "
        f"C/startCost max = {max((4*k*k-3*k+2+(4*k+1)*m)/(2*k*k+k+(2*k+3)*m) for k in range(1,200) for m in range(0,400)):.4f}")
    # 2^floor(s/3) <= p^ceil(a/3) for odd prime powers
    bad2 = []
    for p in primes_upto(200)[1:]:
        for a in range(1, 40):
            b = p ** a
            if b > 10 ** 60: break
            s = b.bit_length() - 1
            if 2 ** (s // 3) > p ** (-(-a // 3)): bad2.append((p, a))
    out(f"L27: 2^floor(log2 b / 3) <= q for odd p < 200, b <= 1e60: {len(bad2)} failures")

# ---------------------------------------------------------------- Lemma 2.8
def L28():
    f = {k: 0 for k in "abcdefgh"}; n = {k: 0 for k in "abcdefgh"}
    for p in (2, 3, 5, 7):
        pows = [p ** i for i in range(6)]
        # (a)
        for P in pows:
            for Q in pows:
                n['a'] += 1
                if P <= Q and Q % P: f['a'] += 1
                if not (Q % P == 0 or P % Q == 0): f['a'] += 1
                pq = P * Q
                if pq != p ** vp(pq, p): f['a'] += 1
            for d in range(1, P + 1):
                if P % d == 0 and d != p ** vp(d, p): f['a'] += 1
        # (b)
        for al in range(4):
            for ga in range(4):
                for x in range(-60, 61):
                    for y in range(-60, 61):
                        n['b'] += 1
                        if (x * y) % (p ** (al + ga)) == 0 and x % p ** al and y % p ** ga: f['b'] += 1
        # (c)
        for i in range(3):
            qq = p ** i
            for t in (-2, -1, 0, 1, 2, 3):
                B = qq ** 3 * t
                for x in range(-20, 21):
                    if x % qq == 0: continue
                    for y in range(-20, 21):
                        if y % qq == 0: continue
                        for z in range(-30, 31):
                            n['c'] += 1
                            xyz = x * y * z
                            div = (xyz == 0) if B == 0 else (xyz % B == 0)
                            if div and z % qq: f['c'] += 1
        # (d)
        for M in pows[:4]:
            for R in pows[:4]:
                for u in range(-40, 41):
                    if u % R == 0: continue
                    for a_ in range(-40, 41):
                        n['d'] += 1
                        if (a_ * u) % M == 0 and (a_ * R) % M: f['d'] += 1
        # (e)
        for M in pows[:5]:
            for R in pows[:5]:
                for A in range(1, 300):
                    n['e'] += 1
                    if not (R * gcd(M, A) <= M or (A * R) % M == 0): f['e'] += 1
        # (f)
        for W in pows[:5]:
            for T in pows[:5]:
                for A in range(1, W + 1):
                    if W % (A * T): continue
                    for a_ in range(-60, 61):
                        if a_ % A == 0: continue
                        for m in range(1, T):
                            n['f'] += 1
                            if (a_ * m) % W == 0: f['f'] += 1
        # (g)
        for T in pows[:5]:
            for q in range(1, T):
                for a_ in range(0, 200):
                    n['g'] += 1
                    if Fraction(T * a_, q).denominator % p == 0: f['g'] += 1
        # (h) valuation form: G = R^15 is the extreme case; m, d with v < e, any j, q in [1, R^2]
        for e in range(1, 4):
            R = p ** e
            if R < 4: continue
            for vm in range(e):
                for vd in range(e):
                    for jq in range(1, R * R + 1):
                        for qq in range(1, R * R + 1, max(1, R * R // 40)):
                            n['h'] += 1
                            if vp(3 * qq * jq, p) + vm + vd >= 15 * e: f['h'] += 1
    out("L28: " + "; ".join(f"({k}) {n[k]} cases {f[k]} failures" for k in "abcdefgh") + " (p in 2,3,5,7)")

# ---------------------------------------------------------------- Lemma 2.9 and Corollary 2.9'
def L29():
    mods = [(3, 1), (3, 2), (3, 3), (3, 4), (3, 5), (5, 1), (5, 2), (5, 3), (7, 1), (7, 2), (11, 1), (11, 2),
            (13, 1), (13, 2), (17, 1), (19, 1), (23, 1), (29, 1), (31, 1)]
    tf = 0; tc = 0; cf = 0; cc = 0; worst = 0; mut = 0; mutc = 0; loose = 0
    for p, t in mods:
        P = p ** t
        cnt = [[0] * P for _ in range(P)]
        for x in range(P):
            ax = (2 * x) % P; bx = (3 * x * x) % P
            for u in range(P):
                base = (u * ax) % P
                row = cnt[u]
                # solve base + v*bx == 0 (mod P) over v: loop
                vv = base
                for v in range(P):
                    if vv == 0: row[v] += 1
                    vv += bx
                    if vv >= P: vv -= P
        bound = 2 * p ** (t // 2) if p >= 5 else 6 * 3 ** ((t - 1) // 2)
        mx = 0
        for u in range(P):
            for v in range(P):
                if u % p == 0 and v % p == 0: continue
                N = cnt[u][v]; tc += 1
                mx = max(mx, N)
                if N > bound: tf += 1
                if N * N > 12 * P: tf += 1   # N/P <= sqrt12 P^-1/2  <=>  N^2 <= 12 P
                worst = max(worst, N / math.sqrt(12 * P))
                if p == 3:
                    mutc += 1
                    if N > 2 * 3 ** (t // 2): mut += 1
        out(f"L29 p^t = {p}^{t}: max N over primitive (u,v) = {mx}, bound {bound}")
        # Corollary 2.9': B = P, K = p^kappa, X = p^(kappa/2) (largest allowed)
        for kap in range(0, t + 2):
            K = p ** kap
            for u in range(P):
                for v in range(P):
                    if (u * K) % P == 0 and (v * K) % P == 0: continue
                    cc += 1
                    N = cnt[u][v]
                    # X*N <= 2B  <=>  N^2 * K <= 4 P^2  (X^2 = K)
                    if N * N * K > 4 * P * P: cf += 1
                    # weaker hypothesis X^2 = p*K (should be able to fail at p = 3)
                    if N * N * K * p > 4 * P * P: loose += 1
    out(f"L29: {tc} primitive (u,v) over the moduli above: {tf} failures; largest N/sqrt(12 p^t) = {worst:.4f}")
    out(f"L29': {cc} (p^e, kappa, u, v) cases with X^2 = K: {cf} failures; with X^2 = p*K instead: {loose} violations")
    out(f"MUT L29 (p=3 with the p>=5 bound 2*3^floor(t/2)): {mut} violations in {mutc} cases (must be > 0)")

# ---------------------------------------------------------------- Lemma 2.10, Steps 1 and 2 on instances
def L210():
    rnd = random.Random(7)
    worst = 0.0; c = 0; f = 0
    for b in range(3, 61):
        for D in range(1, min(6, b) + 1):
            nb = b // D
            blocks = [list(range(i * D, (i + 1) * D)) for i in range(nb - 1)] + [list(range((nb - 1) * D, b))]
            S = 2 * D - 1
            assert max(len(B) for B in blocks) <= S and len(blocks) <= b / D
            for trial in range(4):
                C = rnd.uniform(0.5, 3)
                M = [[cmath.rect(rnd.uniform(0, C / b), rnd.uniform(0, 6.3)) for y in range(b)] for x in range(b)]
                g = [cmath.rect(rnd.uniform(0, 1), rnd.uniform(0, 6.3)) for y in range(b)]
                T = [0j] * b
                code = [0j] * b
                for B in blocks:
                    best = None
                    Es = []
                    for a0 in B:
                        E = [sum(M[x][y] * g[y] for y in B) - len(B) * M[x][a0] * g[a0] for x in range(b)]
                        Es.append((a0, E))
                    for a0, E in Es:
                        ip = sum((T[x].conjugate() * E[x]).real for x in range(b))
                        if ip <= 1e-12: best = (a0, E); break
                    if best is None: f += 1; best = Es[0]
                    a0, E = best
                    T = [T[x] + E[x] for x in range(b)]
                    code[a0] = len(B) * g[a0]
                diff = [sum(M[x][y] * (g[y] - code[y]) for y in range(b)) for x in range(b)]
                if max(abs(diff[x] - T[x]) for x in range(b)) > 1e-9: f += 1
                l1 = sum(abs(v) for v in diff)
                r = l1 / (2 * S * C * math.sqrt(b)); c += 1
                worst = max(worst, r)
                if r > 1 + 1e-12: f += 1
    out(f"L210 step 2: {c} random instances, 3 <= b <= 60, 1 <= D <= 6: {f} failures (incl. no admissible greedy choice); "
        f"largest l1/(2SC sqrt b) = {worst:.4f}")
    # Step 1: matrix form of one column for j = 2, s = all non-empty subsets, small b
    fails = 0; cs = 0
    for b in (3, 4, 5, 6):
        subsets = [(1,), (2,), (1, 2)]
        for w0 in range(3):
            gs = [[cmath.rect(rnd.uniform(0, 1), rnd.uniform(0, 6.3)) for _ in range(b)] for _ in range(3)]
            for x in range(b):
                cs += 1
                phi = 0
                for h1 in range(b):
                    for h2 in range(b):
                        h = {1: h1, 2: h2}
                        pr = 1
                        for wi, w in enumerate(subsets):
                            pr *= gs[wi][(x + sum(h[i] for i in w)) % b]
                        phi += pr
                phi /= b * b
                tot = 0
                for y in range(b):
                    Mxy = 0; cntt = 0
                    for h1 in range(b):
                        for h2 in range(b):
                            h = {1: h1, 2: h2}
                            if (x + sum(h[i] for i in subsets[w0])) % b != y: continue
                            cntt += 1
                            pr = 1
                            for wi, w in enumerate(subsets):
                                if wi != w0: pr *= gs[wi][(x + sum(h[i] for i in w)) % b]
                            Mxy += pr
                    Mxy /= b * b
                    if cntt != b: fails += 1
                    if abs(Mxy) > 1 / b + 1e-12: fails += 1
                    tot += Mxy * gs[w0][y]
                if abs(tot - phi) > 1e-9: fails += 1
    out(f"L210 step 1: {cs} (b, omega0, x) cases, b in 3..6, j = 2: {fails} failures")

# ---------------------------------------------------------------- mutations
def MUT():
    # M1: three bands only (no case 4): must fail at b = 0 mod 5
    bad = [b for b in range(2, 201) if not compare_band(b, four=False)]
    out(f"MUT L22 three-band variant: rejected at {len(bad)} bases in 2..200, first {bad[:8]} (must be > 0, all = 0 mod 5: {all(b % 5 == 0 for b in bad)})")
    # M2: cube fibre bound 2 p^(2j-2) instead of 3 p^(2j-2): must fail somewhere
    hits = []
    for b in (7, 13, 19, 9, 27, 81, 49, 125, 243):
        p, a = prime_power(b); j = -(-a // 3); q = p ** j
        reg = [x for x in range(b) if x % q and (x - 1) % q and (3 * x - 2) % q]
        cuf = {}
        for x in reg: cuf[x ** 3 % b] = cuf.get(x ** 3 % b, 0) + 1
        if max(cuf.values()) > 2 * p ** (2 * j - 2): hits.append(b)
    out(f"MUT L27 cube fibre <= 2p^(2j-2): rejected at b in {hits} (must be non-empty)")
    # M3: L23 class with r = (b-1)/2 instead of (b-3)/2: must fail
    f = sum(1 for b in range(5, 2002, 4) if ((b - 1) // 2) ** 2 * ((b - 1) // 2 + 1) % (b - 1) != (b * (b - 1) // 2) % (b - 1))
    out(f"MUT L23 r = (b-1)/2: rejected at {f} of 500 bases (must be > 0)")

if __name__ == "__main__":
    for part in sys.argv[1:]:
        globals()[part]()
    out("END")
