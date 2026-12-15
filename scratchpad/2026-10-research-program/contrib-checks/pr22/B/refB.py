"""Referee B, PR 22 (run-deficit): own exact checks, written from the mathematics (no contributed code read)."""
import random, math, sys
from fractions import Fraction as Fr
from math import comb, gcd

random.seed(22)
out = []
def say(*a):
    s = " ".join(str(x) for x in a); out.append(s); print(s)

# ---------- 1. ledger: exponents of H (H >= 10^20, every inequality monotone in H once exponents compare) ----------
say("== 1. exponent ledger (log10 H >= 20)")
lh = 20  # minimal log10 H
fails = 0
def chk(name, lhs_log, rhs_log):
    global fails
    ok = lhs_log < rhs_log
    if not ok: fails += 1
    say(f"  {name}: {float(lhs_log):.3f} < {float(rhs_log):.3f} {'ok' if ok else 'FAIL'}")
L = lambda a: Fr(a) * lh  # log10 of H^a
lg = lambda x: Fr(math.log10(x)).limit_denominator(10**6) + Fr(1, 10**5)  # upper bound for log10 of small const
V142 = 142
chk("V^12 <= m (G,A<=m^1/12), H^{142*12}<H^10000", L(142*12), L(10000))
chk("300 H^23 V^3 < m", lg(300) + L(23 + 3*142), L(10000))
chk("lift uniqueness 4H^{4*569+143} < b", lg(4) + L(4*569+143), L(10000))
chk("3S lifts 3H^{3*569+143} <= H^2000", lg(3) + L(3*569+143), L(2000))
chk("a=142: r<=16H V^2 <= H^569", lg(16) + L(1+284), L(569) + Fr(1,10**9))
chk("a=5:  r<=16H^11 <= H^21", lg(16) + L(11), L(21))
chk("a=4: t=2|p|<=256 H^13 <= H^22", lg(256) + L(13), L(22))
chk("a=4: |tau|<=32 H^13 <= H^22", lg(32) + L(13), L(22))
# hoelder anchor: (6H^3)^(-101/99) >= 2H^-4  <=> log
chk("Hoelder: 2H^-4 <= (6H^3)^(-101/99)", lg(2) - L(4), -(Fr(101,99))*(lg(6) + L(3)))
# sec 4
V = Fr(142)
chk("(8): 2D/m <= V^-8 i.e. 2V^24 <= m", lg(2) + L(24*142), L(10000))
chk("R0*D <= q (exceptional count): V^18 < H^10000", L(18*142), L(10000))
chk("short lift: 4H^2000 V^22 < H^10000", lg(4) + L(2000 + 22*142), L(10000))
chk("H^2000/g <= 2V^-8: H^2000 H^-10000 <= V^-8", L(2000-10000), lg(2) - L(8*142))
# 12/V^2 sum: 8/R0 + pi/(2R0) + 2R0/J0 <= 12/V^2 ; 16/V^2 <= 1/(2V)
v = 10**(20*142)
say("  rounding const 8+pi/2+2/V^2 =", 8 + math.pi/2, "<= 12 ok")
chk("16/V^2 <= 1/(2V): 32 <= V", lg(32), L(142))
# B coefficient sum: (R-1)/2 H^-142 + H^-9990 <= H^-141 needs R <= H
# sec 5
eta = Fr(-140)
wp = (1 - Fr(101,100)) * eta * lh + Fr(101,100) * (lg(2) + L(4))
chk("W(P) <= eta^(1-a)(2H^4)^a <= H^6", wp, L(6))
q1 = max(lg(2) + L(-134), Fr(99,101) * L(-140) + L(4), L(-140))
chk("||Q^||_inf <= 3*max(...) <= H^-132", lg(3) + q1, L(-132))
chk("W(Q) <= H^12+H^6 <= H^13", lg(2) + L(12), L(13))
chk("||Q||_2^2 <= H^-132 * H^13 = H^-119", L(-119), L(-119) + Fr(1, 10**9))
chk("||U||_inf <= H^6/c, c>=H^-2 -> H^8", L(8), L(8) + Fr(1, 10**9))
chk("||U-U^2||_2 <= H^-59.5 H^4 <= H^-55", L(Fr(-119, 2) + 4), L(-55))
chk("||D||_2^2 <= 8H^23 H^6 H^4 <= H^34", lg(8) + L(33), L(34))
chk("RHS 6||D||_2||U-U^2||_2 <= 6H^-38", L(17 - 55), L(-38) + Fr(1,10**9))
chk("|L(U-G(U))| <= (1+2H^8)H^-55 <= H^-46", lg(3) + L(8 - 55), L(-46))
chk("LHS >= H^-21 (2H^-4 - H^-46) > 6H^-38", lg(6) + L(-38), L(-25))
# E budget: (32+21R)/H^10000 < H^-9990 : need 32+21R < H^10, with R <= H/100
chk("A-block count: |A^|/R - H^-9990 >= |A^|/(2H) at |A^|>=H^-140", L(-9990), L(-141))
say("  ledger fails:", fails)

# ---------- 2. constants of the statement ----------
say("== 2. statement constants")
for k in range(1, 9):
    K = k + 1; R = comb(K + 2, 3)
    llz = 4 * R + math.log10(10 * K)          # log10 log10 Z = log10(10^R... )  : log10 Z = 10K * 10000^R
    assert 15 * 5**k < 10**(10*K) and 100 * R <= 10**(10*K)
    ok94 = Fr(4*R) + K <= Fr(9,4) * K**3   # uses log10(10K) <= K
    say(f"  k={k} K={K} R={R} loglogZ={llz:.4f} (9/4)K^3={9*K**3/4} ok94={ok94} 30K^3={30*K**3} (2/3)K^3={2*K**3/3:.2f}")
# 19K^2-24K-28 >= 0 for K>=2 and equivalence
for K in range(2, 200):
    assert (19*K*K - 24*K - 28 >= 0) == (Fr(2,3)*K*(K+1)*(K+2) + K <= Fr(9,4)*K**3)
say("  19K^2-24K-28>=0 <=> 4R+K<=9K^3/4 for K=2..199; value at K=2:", 19*4-48-28)
say("  k=2 vs Lean 10^5592406+1: loglog(Lean)=", math.log10(5592406), "<", 4*10+math.log10(30))
say("  pigeonhole: entries <= R-1 (cube gaps), intervals R (j=0..R-1), top H^10000 = T^(10000^R) = Z")

# ---------- 3. anchor recurrence ----------
say("== 3. anchor: if every l_i <= 4 t_i + a then total <= 5^k (u + a/4) - a/4")
bad = 0
for _ in range(20000):
    k = random.randint(1, 6); a = random.randint(0, 50); u = random.randint(0, 30)
    # build intervals adversarially: each l_i up to 4 t_i + a, with gaps among the u outside positions
    outside = sorted(random.randint(0, k) for _ in range(u))  # outside position counts before interval i
    gaps = [outside.count(i) for i in range(k + 1)]
    t = gaps[0]; total_sel = 0
    for i in range(k):
        l = random.randint(1, 4 * t + a) if 4 * t + a >= 1 else 0
        if l == 0: break
        t_i = t
        assert l <= 4 * t_i + a
        total_sel += l; t = t + l + gaps[i + 1]
    Ltot = u + total_sel
    if 4 * Ltot + a > 5**k * (4 * u + a): bad += 1
say("  violations:", bad)

# ---------- 4. cluster model on actual digits ----------
say("== 4. cluster model, merged cluster counts, anchor X = x^p, zero phase")
def digits(x, b):
    d = []
    while x: d.append(x % b); x //= b
    return d
def model_check(b, word, sel):
    """word: high-end digits a_1..a_L; sel: list of (s,t) selected intervals positions s+1..t (1-based)"""
    m = b - 1; Lw = len(word)
    a = [0] + word + [0]
    n = 0
    for dgt in word: n = n * b + dgt
    # change indices retained: all j in 0..L not strictly inside a selected interval
    inside = set()
    for (s, t) in sel:
        for j in range(s + 1, t): inside.add(j)
    # check vanishing
    for j in inside: assert a[j + 1] - a[j] == 0
    # closed integer intervals of retained indices (contiguous runs of retained j)
    ret = [j for j in range(Lw + 1) if j not in inside]
    ivs = []
    for j in ret:
        if ivs and ivs[-1][1] == j - 1: ivs[-1][1] = j
        else: ivs.append([j, j])
    K = len(sel) + 1
    res = {}
    for p in (2, 3):
        # exponent-coordinate intervals: e = L - j
        eiv = [(Lw - hi, Lw - lo) for lo, hi in ivs]
        sums = set()
        def rec(start, cnt, lo, hi):
            if cnt == p: sums.add((lo, hi)); return
            for r in range(start, len(eiv)): rec(r, cnt + 1, lo + eiv[r][0], hi + eiv[r][1])
        rec(0, 0, 0, 0)
        assert len(sums) <= comb(K + p - 1, p) or len(ivs) > K
        merged = []
        for lo, hi in sorted(sums):
            if merged and lo <= merged[-1][1] + 1: merged[-1][1] = max(merged[-1][1], hi)
            else: merged.append([lo, hi])
        res[p] = (len(ivs), len(sums), len(merged))
        # Z_e of (mn)^p
        coef = {}
        for j in ret:
            c = a[j + 1] - a[j]
            if c: coef[Lw - j] = coef.get(Lw - j, 0) + c
        Zp = {0: 1}
        for _ in range(p):
            nz = {}
            for e1, c1 in Zp.items():
                for e2, c2 in coef.items(): nz[e1 + e2] = nz.get(e1 + e2, 0) + c1 * c2
            Zp = nz
        for e, c in Zp.items():
            if c: assert any(lo <= e <= hi for lo, hi in merged), "exponent outside clusters"
        assert sum(c * b**e for e, c in Zp.items()) == (m * n)**p
        dg = digits(n**p, b); dg += [0] * (p * Lw - len(dg))
        mism = zp = pos = 0
        for g_i in range(len(merged) - 1):
            lo_, hi_ = merged[g_i][1], merged[g_i + 1][0]
            for i in range(lo_ + 2 * p + 1, hi_):
                X = sum(c for e, c in Zp.items() if e > i)
                W = sum(e * c for e, c in Zp.items() if e > i)
                P0 = sum(c * comb(e - i - 1, 2) for e, c in Zp.items() if e > i)
                if p == 2: F = Fr(X, m) + W - (i + 1) * X
                else: F = P0 + Fr(W - (i + 1) * X, m) + Fr(X, m * m)
                ph = (F / m) % 1
                d = math.floor(b * ph); pos += 1
                if ph == 0:
                    zp += 1
                    if dg[i] not in (0, m): mism += 1
                elif d != dg[i]: mism += 1
        res[p] += (pos, zp, mism)
    return res, Zp
tot = {"pos": 0, "zp": 0, "mism": 0, "words": 0, "clusterviol": 0, "anch": 0, "anchbad": 0}
for _ in range(120):
    b = random.randint(20, 180); m = b - 1
    Lw = -(-b // 5)
    k = random.randint(1, 4)
    # outside positions u small but with many changes; selected intervals
    u = random.randint(0, max(0, Lw // 6))
    lens = [1] * k
    rest = Lw - u - k
    if rest < 0: continue
    for _ in range(rest): lens[random.randrange(k)] += 1
    outs = [0] * (k + 1)
    for _ in range(u): outs[random.randrange(k + 1)] += 1
    word = []; sel = []
    for i in range(k):
        word += [random.choice([0, m, 1, random.randint(0, m)]) for _ in range(outs[i])]
        x = random.choice([0, 1, m, random.randint(0, m)])
        s = len(word); word += [x] * lens[i]; sel.append((s, s + lens[i]))
    word += [random.randint(0, m) for _ in range(outs[k])]
    if word[0] == 0: word[0] = random.randint(1, m)
    # selected interval digits must be constant: if word[0] changed inside interval, fix
    for (s, t) in sel:
        for j in range(s, t): word[j] = word[s]
    if word[0] == 0: continue
    res, _ = model_check(b, word, sel)
    K = k + 1; R = comb(K + 2, 3)
    if res[3][2] > R or res[2][2] > comb(K + 1, 2): tot["clusterviol"] += 1
    for p in (2, 3):
        tot["pos"] += res[p][3]; tot["zp"] += res[p][4]; tot["mism"] += res[p][5]
    tot["words"] += 1
    # anchor: every selected interval with l > 2t+1 (so (pt,t+l) nonempty for p=3): no potential exponent there, X=x^p
    a = [0] + word + [0]
    n = 0
    for dgt in word: n = n * b + dgt
    for (s, t) in sel:
        l = t - s; tpre = s
        if l <= 2 * tpre + 2: continue
        x = word[s]
        for p in (2, 3):
            Z = {}
            coef = {Lw - j: a[j + 1] - a[j] for j in range(Lw + 1) if a[j + 1] != a[j]}
            Zp = {0: 1}
            for _ in range(p):
                nz = {}
                for e1, c1 in Zp.items():
                    for e2, c2 in coef.items(): nz[e1 + e2] = nz.get(e1 + e2, 0) + c1 * c2
                Zp = nz
            # high-end gap (p*tpre, tpre+l) -> exponents e with p*Lw - e in that open range
            for hi_idx in range(p * tpre + 1, tpre + l):
                e = p * Lw - hi_idx
                if Zp.get(e, 0) != 0: tot["anchbad"] += 1
                Xv = sum(c for ee, c in Zp.items() if ee > e)
                tot["anch"] += 1
                if Xv != x**p: tot["anchbad"] += 1
say("  words", tot["words"], "gap positions", tot["pos"], "zero-phase", tot["zp"], "mismatches", tot["mism"],
    "cluster-count violations", tot["clusterviol"], "anchor positions", tot["anch"], "anchor failures", tot["anchbad"])

# ---------- 5. sec 4 identities ----------
say("== 5. section 4: rounding identity, Fejer bounds, d_nu, short-lift forcing")
bad = 0
for _ in range(3000):
    b = random.randint(3, 400); m = b - 1
    num = random.randint(0, m**3 - 1); phi = Fr(num, m**3)
    h = random.randint(-(b // 2), b // 2)
    d = math.floor(b * (phi % 1))
    lhs = Fr(h * d, b) % 1
    rhs = (h * phi - Fr(h, b) * ((b * phi) % 1)) % 1
    if lhs != rhs: bad += 1
say("  e(hd/b)=e(h phi) f(b phi) exact mismatches:", bad)
def fejer(n, t):
    s = math.sin(math.pi * t)
    if abs(s) < 1e-15: return n
    return math.sin(math.pi * n * t)**2 / (n * s * s)
bad = 0
for n in (2, 5, 16, 100, 1000):
    for i in range(1, 2001):
        t = i / 2000 / (2 * n)
        if fejer(n, t) < 4 * n / math.pi**2 * (1 - 1e-12): bad += 1
    # tail mass beyond 1/(2R0) for K_J0, compare R0/J0
for R0, J0 in ((4, 64), (8, 512), (16, 4096)):
    N = 400000; s = 0.0
    for i in range(N):
        t = -0.5 + (i + 0.5) / N
        if abs(t) > 1 / (2 * R0): s += fejer(J0, t) / N
    if s > R0 / J0: bad += 1
    say(f"  tail K_{J0} beyond 1/(2*{R0}) = {s:.3e} <= R0/J0 = {R0/J0:.3e}")
say("  Fejer bound failures:", bad)
bad = 0; forced = 0
for _ in range(100000):
    q = random.randint(2, 3000); g = random.randint(1, 50); m = q * g; b = m + 1
    X = g * random.randint(1, 10 * q)
    if gcd(X, m) != g: continue
    nu = random.randint(-10**6, 10**6)
    if nu == 0: continue
    dnu = m // gcd(nu * X, m)
    if dnu != q // gcd(nu, q): bad += 1
    # short lift forcing: R h = -P + l b, nu = h + j b ; if d_nu small and |d(-P+l+Rj)|<q then R nu = P m
    Rr = random.randint(1, 5); P = random.randint(-5, 5); h = random.randint(-(b // 2), b // 2)
    if (Rr * h + P) % b: continue
    l = (Rr * h + P) // b; j = random.randint(-5, 5); nu = h + j * b
    if nu == 0: continue
    dn = q // gcd(nu, q)
    if (dn * (-P + l + Rr * j)) % q: bad += 1
    if abs(dn * (-P + l + Rr * j)) < q:
        forced += 1
        if Rr * nu != P * m: bad += 1
say("  d_nu identity / divisibility / forcing failures:", bad, "forced cases:", forced)

# ---------- 6. cleaning rule ----------
say("== 6. cleaning: AC=A, AB=0, |E|_1 <= missing+deleted-only + excess")
bad = 0
for _ in range(3000):
    b = random.randint(5, 60)
    lab = lambda: random.randrange(b)
    lin = [lab() for _ in range(random.randint(0, b))]
    Am = [lab() for _ in range(random.randint(0, b // 2))]
    Bm = [lab() for _ in range(random.randint(0, b // 3))]
    dele = [lab() for _ in range(random.randint(0, 5))]
    allpos = lin + Am + Bm + dele
    excess = len(allpos) - len(set(allpos))
    missing = b - len(set(allpos))
    ell = [lin.count(d) for d in range(b)]
    A = [1 if ell[d] == 0 and d in Am else 0 for d in range(b)]
    B = [1 if ell[d] == 0 and not A[d] and d in Bm else 0 for d in range(b)]
    C = [1 - ell[d] for d in range(b)]
    E = [C[d] - A[d] - B[d] for d in range(b)]
    onlydel = sum(1 for d in range(b) if d in dele and ell[d] == 0 and d not in Am and d not in Bm)
    lost = len(Am) + len(Bm) - sum(A) - sum(B)
    if any(A[d] * C[d] != A[d] or A[d] * B[d] for d in range(b)): bad += 1
    if sum(abs(e) for e in E) > missing + onlydel + excess: bad += 1
    if lost > excess: bad += 1
say("  cleaning failures:", bad)
