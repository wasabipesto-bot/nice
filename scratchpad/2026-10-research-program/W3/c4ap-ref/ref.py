#!/usr/bin/env python3
"""C4AP-REF: the referee's own program (independent of W3/c4ap/).

Pinned definitions transcribed from Statements.lean / Basic.lean (src-df752ab):
  len, dig, lowDigits, commonTop, forcedDigits, joinWindow, A b (sieveRoots b 2 3), JoinPasses.
Subcommands: fz, zw, scan, tz3 <b>, sf, g, misc. Every subcommand prints its own counts and mutant results.
"""
import sys, random, math
from math import gcd

# ---------------- pinned definitions ----------------
def ilen(b, x):
    """len b x = length of Nat.digits b x (0 for x = 0)."""
    if x == 0:
        return 0
    k = max(1, int(x.bit_length() / math.log2(b)) - 1)
    while b ** k <= x:
        k += 1
    while k > 0 and b ** (k - 1) > x:
        k -= 1
    return k

def dig(b, x, i):
    return x // b ** i % b

def lowDigits(b, x, k):
    out = []
    x %= b ** k
    for _ in range(k):
        x, d = divmod(x, b)
        out.append(d)
    return out

def topdigits(b, u, ln, k):
    """most significant first, the top min(k, ln) digits of u (ln = len b u)."""
    k = min(k, ln)
    t = u // b ** (ln - k)
    out = []
    for _ in range(k):
        t, d = divmod(t, b)
        out.append(d)
    return out[::-1]

def commonTop(b, u, v, k):
    lu, lv = ilen(b, u), ilen(b, v)
    if lu != lv:
        return []
    tu, tv = topdigits(b, u, lu, k), topdigits(b, v, lv, k)
    out = []
    for p, q in zip(tu, tv):
        if p != q:
            break
        out.append(p)
    return out

def params(b):
    L = (b + 3) // 5
    s = L // 2
    return L, s, L - 2 * s, b ** s, b ** (L - s)

def Dlist(b, x):
    L, s, e, B, U = params(b)
    lo, hi = x * B, x * B + B - 1
    return commonTop(b, lo ** 2, hi ** 2, s) + commonTop(b, lo ** 3, hi ** 3, s)

def Elist(b, y):
    L, s, e, B, U = params(b)
    return lowDigits(b, y * y, s) + lowDigits(b, y ** 3, s)

def forcedDigits(b, x, y):
    L, s, e, B, U = params(b)
    n = x * B + y
    return (lowDigits(b, n ** 2, s) + lowDigits(b, n ** 3, s)
            + commonTop(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            + commonTop(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))

def joinWindow(b, x, y):
    L, s, e, B, U = params(b)
    n = x * B + y
    m = n ** 3 // b ** L
    return lowDigits(b, m, s)

def inA(b, n):
    rb = (b - 2) // 5 + 1          # rootBound b 2 3
    if not n < b ** rb:
        return False
    if ilen(b, n * n) + ilen(b, n ** 3) != b:
        return False
    return (n * n + n ** 3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)

def joinPasses(b, x, y):
    L, s, e, B, U = params(b)
    n = x * B + y
    if not inA(b, n):
        return False
    F = forcedDigits(b, x, y)
    if len(set(F)) != len(F):
        return False
    W = set(joinWindow(b, x, y))
    return not any(d in W for d in F)

def validInput(b, X, Y):
    L, s, e, B, U = params(b)
    return (len(set(X)) == len(X) and len(set(Y)) == len(Y)
            and all(b ** (L - s - 1) <= x < b ** (L - s) for x in X) and all(0 <= y < B for y in Y))

# ---------------- helpers ----------------
def factor(n):
    f, p = {}, 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f

def v3(p):
    return 1 if p == 3 else 0

def lam(b, n):
    return ilen(b, n * n) + ilen(b, n ** 3)

def band(b):
    """n_lo, n_hi as in C4-PROVE §1 (least n <= b^L with lam >= b, resp. >= b+1)."""
    L = (b + 3) // 5
    def least(t):
        lo, hi = 0, b ** L
        while lo < hi:
            mid = (lo + hi) // 2
            if lam(b, mid) >= t:
                hi = mid
            else:
                lo = mid + 1
        return lo
    return least(b), least(b + 1)

def icbrt(m):
    """floor of the cube root, integer Newton from an upper bound."""
    if m < 8:
        return 1 if m >= 1 else 0
    x = 1 << ((m.bit_length() + 2) // 3)
    while True:
        y = (2 * x + m // (x * x)) // 3
        if y >= x:
            break
        x = y
    while x ** 3 > m:
        x -= 1
    while (x + 1) ** 3 <= m:
        x += 1
    return x

import resource
MEMCAP = 1_500_000_000          # the script's own memory bound (macOS refuses ulimit -v)
_guard_n = [0]
def guard():
    _guard_n[0] += 1
    if _guard_n[0] % 256 == 0:
        r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
        if sys.platform == "darwin" and r > MEMCAP or sys.platform != "darwin" and r * 1024 > MEMCAP:
            print("MEMCAP reached, abort", flush=True)
            sys.exit(3)

def family_ok(b, Mx, My):
    """separated-family conditions of C4-Q §3 (with v_p(3)), prime by prime."""
    L, s, e, B, U = params(b)
    for p, a in factor(b).items():
        al = vp(Mx, p)
        ga = vp(My, p)
        if not (3 * al >= a * e and 2 * al + ga + v3(p) >= a * (s + e) and al + 2 * ga + v3(p) >= a * (2 * s + e)):
            return False
    return True

def vp(n, p):
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k

def lemmaS_conds(b, x, y):
    L, s, e, B, U = params(b)
    return (x ** 3) % b ** e == 0 and (3 * x * x * y) % b ** (s + e) == 0 and (3 * x * y * y) % b ** (2 * s + e) == 0

# ---------------- T1: Lemma FZ ----------------
def cmd_fz():
    rnd = random.Random(1)
    print("Lemma FZ: b^a | x, valid x; count x with 0 not in D(x) (square part / whole D)")
    print("b s e a  2a-(s+e)  tested  exhaustive  zero_free_sq  zero_free_D")
    viol = 0
    mutant_hits = 0
    for b in list(range(32, 71)) + [84, 100, 129, 147, 200]:
        L, s, e, B, U = params(b)
        for a in range(1, s + e):
            if 2 * a < s + e + 1:
                continue
            lo = -(-(U // b) // b ** a)       # x' range: x = b^a x', U/b <= x < U
            hi = (U - 1) // b ** a
            cnt = hi - lo + 1
            if cnt <= 300000:
                xs = range(lo, hi + 1)
                exh = True
            else:
                xs = [rnd.randint(lo, hi) for _ in range(3000)]
                exh = False
            zf_sq = zf = 0
            tested = 0
            for xp in xs:
                x = xp * b ** a
                lo2, hi2 = x * B, x * B + B - 1
                sq = commonTop(b, lo2 ** 2, hi2 ** 2, s)
                D = sq + commonTop(b, lo2 ** 3, hi2 ** 3, s)
                tested += 1; guard()
                if 0 not in sq:
                    zf_sq += 1
                if 0 not in D:
                    zf += 1
            print(b, s, e, a, 2 * a - (s + e), tested, exh, zf_sq, zf)
            if 2 * a >= s + e + 2 and zf_sq > 0:
                viol += 1
            if 2 * a == s + e + 1 and zf_sq > 0:
                mutant_hits += 1
    print("FZ violations (2a >= s+e+2 with a zero-free square list):", viol)
    print("mutant 2a >= s+e+1: (b,a) cases with a zero-free square list (mutant fails if > 0):", mutant_hits)

# ---------------- T2: zero-window reduction on separated families ----------------
def min_alpha(b, p, a, ga):
    L, s, e, B, U = params(b)
    v = v3(p)
    return max(0, -(-(a * e) // 3), -(-(a * (s + e) - ga - v) // 2), a * (2 * s + e) - 2 * ga - v)

def families(b, cap_fy=None):
    L, s, e, B, U = params(b)
    f = factor(b)
    ps = sorted(f)
    out = []
    def rec(i, Mx, My):
        if i == len(ps):
            out.append((Mx, My))
            return
        p, a = ps[i], f[ps[i]]
        for ga in range(0, a * (2 * s + e) + 1):
            if My * p ** ga >= B:          # F_y = {0}: no family with |F_y| >= 2 beyond this
                break
            al = min_alpha(b, p, a, ga)
            rec(i + 1, Mx * p ** al, My * p ** ga)
    rec(0, 1, 1)
    return out

def count_mult(M, lo, hi):
    """multiples of M in [lo, hi)."""
    return (hi - 1) // M - (lo - 1) // M if hi > lo else 0

def cmd_zw():
    rnd = random.Random(2)
    print("Zero-window reduction on separated families: pinned JoinPasses vs prediction")
    tot_pairs = tot_pass = mism = 0
    win_nonzero = 0
    mutA_pairs = mutA_mism = 0      # y above the cube-root bound: window 0^s claimed (mutant)
    mutB_pairs = mutB_mism = 0      # alpha lowered by one at one prime (Lemma S broken)
    for b in range(30, 131):
        if len(factor(b)) < 2:
            continue
        L, s, e, B, U = params(b)
        C = icbrt(b ** L - 1)
        fams = families(b)
        rnd.shuffle(fams)
        used = 0
        for Mx, My in fams:
            nx = count_mult(Mx, U // b, U)
            ny = C // My            # y = My*m, 1 <= m <= C/My
            if nx < 1 or ny < 1 or nx * ny > 4000:
                continue
            assert family_ok(b, Mx, My)
            used += 1
            xs = [Mx * k for k in range(-(-(U // b) // Mx), (U - 1) // Mx + 1)]
            ys = [My * m for m in range(1, ny + 1)]
            Dc = {x: Dlist(b, x) for x in xs}
            for y in ys:
                E = Elist(b, y)
                for x in xs:
                    assert lemmaS_conds(b, x, y)
                    W = joinWindow(b, x, y)
                    if any(W):
                        win_nonzero += 1
                    D = Dc[x]
                    pred = (inA(b, x * B + y) and len(set(D)) == len(D) and len(set(E)) == len(E)
                            and not (set(D) & set(E)) and 0 not in D and 0 not in E)
                    jp = joinPasses(b, x, y)
                    tot_pairs += 1; guard()
                    tot_pass += jp
                    if jp != pred:
                        mism += 1
            # mutant A: suffixes of F_y just above the zero window
            ys2 = [My * m for m in range(ny + 1, min((B - 1) // My, ny + 40) + 1)]
            for y in ys2:
                for x in xs[:20]:
                    mutA_pairs += 1
                    if any(joinWindow(b, x, y)):
                        mutA_mism += 1
            # mutant B: lower alpha at the first prime with alpha > 0 by one
            for p in factor(b):
                if Mx % p == 0:
                    Mx2 = Mx // p
                    break
            xs2 = [Mx2 * k for k in range(-(-(U // b) // Mx2), (U - 1) // Mx2 + 1)][:60]
            for y in ys[:20]:
                for x in xs2:
                    mutB_pairs += 1
                    if any(joinWindow(b, x, y)):
                        mutB_mism += 1
            if used >= 6:
                break
    print("pairs", tot_pairs, "passing", tot_pass, "mismatches", mism, "nonzero windows", win_nonzero)
    print("mutant A (y^3 >= b^L, claim window 0^s): pairs", mutA_pairs, "nonzero windows", mutA_mism)
    print("mutant B (Mx/p, Lemma S broken, claim window 0^s): pairs", mutB_pairs, "nonzero windows", mutB_mism)

# ---------------- T3: TZ3 ----------------
def cdiv(a, b):
    return -(-a // b)

def tz3_splits(b):
    """all (P1, P2, Q) from full prime-power parts, pairwise coprime, P1 >= 3."""
    f = factor(b)
    parts = [p ** a for p, a in f.items()]
    out = []
    k = len(parts)
    for code in range(3 ** k):
        g = [1, 1, 1]
        c = code
        for pp in parts:
            g[c % 3] *= pp
            c //= 3
        if g[0] >= 3 and g[1] >= 2 and g[2] >= 2:
            out.append(tuple(g))
    return out

def tz3_params(b, P1, P2, Q):
    L, s, e, B, U = params(b)
    g2 = cdiv(s, 2)
    a2 = max(cdiv(e, 3), cdiv(s + e - g2, 2), 2 * s + e - 2 * g2)
    a0 = (s + e + 1) // 2
    gQ = max(cdiv(s, 2), cdiv(2 * s + e - a0, 2))
    Mx = P1 ** (2 * s + e) * P2 ** a2 * Q ** a0
    My = P2 ** g2 * Q ** gQ
    return Mx, My, a0, a2, g2, gQ

def tz3_sizes(b, P1, P2, Q):
    L, s, e, B, U = params(b)
    Mx, My, *_ = tz3_params(b, P1, P2, Q)
    nx = count_mult(Mx, U // b, U)
    C = icbrt(b ** L - 1)
    M = C // My
    ny_lb = (M - P1 ** s + 1) // P1 ** s + 1 if M >= P1 ** s - 1 else 0
    return nx, ny_lb

def cmd_scan(bmax=4000):
    first1 = first64 = None
    n1 = 0
    for b in range(7, bmax + 1):
        if b % 5 == 1 or b % 4 == 3 or len(factor(b)) < 3:
            continue
        for (P1, P2, Q) in tz3_splits(b):
            nx, ny = tz3_sizes(b, P1, P2, Q)
            if nx >= 1 and ny >= 1:
                n1 += 1; guard()
                if first1 is None:
                    first1 = (b, P1, P2, Q, nx, ny)
                if first64 is None and nx >= 2 ** 64 and ny >= 2 ** 64:
                    first64 = (b, P1, P2, Q, nx, ny)
                print("both>=1", b, P1, P2, Q, nx, ny)
    print("first both >= 1:", first1)
    print("first both >= 2^64:", first64)
    print("splits with both >= 1 up to", bmax, ":", n1)

def y0_search(b, P1, cap=10 ** 6, rnd=None):
    """DFS over eta mod P1^s by P1-adic digits; labels at level k = digit k of (R^s eta)^2, ^3."""
    L, s, e, B, U = params(b)
    R = b // P1
    Rs = R ** s
    nodes = 0
    stack = [(0, 0, 1, ())]  # level, eta partial, P1^level, labels so far
    while stack:
        k, eta, pk, labs = stack.pop()
        if k == s:
            return eta, nodes
        ts = list(range(P1))
        if rnd:
            rnd.shuffle(ts)
        for t in ts:
            if k == 0 and gcd(t, P1) != 1:
                continue
            et = eta + t * pk
            y = Rs * et
            l2 = dig(b, y * y, k)
            l3 = dig(b, y ** 3, k)
            nodes += 1
            if nodes > cap:
                return None, nodes
            if l2 == 0 or l3 == 0 or l2 == l3 or l2 in labs or l3 in labs:
                continue
            stack.append((k + 1, et, pk * P1, labs + (l2, l3)))
    return None, nodes

def cmd_tz3(b, nx_all_cap=30000):
    rnd = random.Random(b)
    L, s, e, B, U = params(b)
    print("b", b, "L s e", L, s, e, "factor", factor(b))
    nlo, nhi = band(b)
    rb = [r for r in range(b - 1) if (r * r + r ** 3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)]
    print("R_b size", len(rb))
    C = icbrt(b ** L - 1)
    for (P1, P2, Q) in tz3_splits(b):
        nx, ny = tz3_sizes(b, P1, P2, Q)
        if not (nx >= 1 and ny >= 1):
            continue
        Mx, My, a0, a2, g2, gQ = tz3_params(b, P1, P2, Q)
        print("split P1 P2 Q", P1, P2, Q, "a0 a2 g2 gQ", a0, a2, g2, gQ, "|F_x|", nx, "|Y| lower bound", ny)
        print("family conditions hold:", family_ok(b, Mx, My))
        print("v_b(Mx) =", min(vp(Mx, p) // a for p, a in factor(b).items()), " 2*v_b(Mx) - (s+e) =",
              2 * min(vp(Mx, p) // a for p, a in factor(b).items()) - (s + e))
        eta0, nodes = y0_search(b, P1, rnd=rnd)
        print("(Y0) search: eta0 found" if eta0 is not None else "(Y0) search: none", "nodes", nodes)
        if eta0 is None:
            continue
        R = b // P1
        y0 = R ** s * eta0
        E0 = Elist(b, y0)
        print("E0 distinct", len(set(E0)) == 2 * s, "0 in E0", 0 in E0)
        # class: y = My*m, m == m0 mod P1^s, 1 <= m <= C // My
        Ps = P1 ** s
        m0 = (y0 % Ps) * pow(My, -1, Ps) % Ps
        M = C // My
        nY = (M - m0) // Ps + 1 if M >= m0 else 0
        print("|Y(eta0)| exact", nY)
        if nY <= 200000:
            ys = [My * (m0 + Ps * t) for t in range(nY)]
            res = {}
            for y in ys:
                res[y % (b - 1)] = res.get(y % (b - 1), 0) + 1
            print("residues mod b-1 hit", len(res), "min per residue", min(res.get(r, 0) for r in range(b - 1)))
            ysample = rnd.sample(ys, min(60, len(ys)))
        else:
            ysample = [My * (m0 + Ps * rnd.randrange(nY)) for _ in range(60)]
        badE = sum(Elist(b, y) != E0 for y in ysample)
        badW = sum(any(lowDigits(b, y ** 3 // b ** L, s)) for y in ysample)
        print("sample suffixes", len(ysample), "E != E0:", badE, " win(y) != 0^s:", badW)
        # prefixes
        k0, k1 = cdiv(U // b, Mx), (U - 1) // Mx
        if k1 - k0 + 1 <= nx_all_cap:
            ks = range(k0, k1 + 1)
            exh = True
        else:
            ks = [rnd.randint(k0, k1) for _ in range(2000)]
            exh = False
        Z0 = set(range(1, b)) - set(E0)
        stats = dict(tested=0, inI=0, nodup=0, zero=0, inZ0=0, X=0)
        Xr = {}
        xsI = []
        for k in ks:
            x = Mx * k
            D = Dlist(b, x)
            stats["tested"] += 1; guard()
            I_ok = nlo <= x * B and x * B + B - 1 < nhi
            stats["inI"] += I_ok
            nd = len(set(D)) == len(D)
            stats["nodup"] += nd
            stats["zero"] += (0 in D)
            stats["inZ0"] += set(D) <= Z0
            if I_ok:
                xsI.append(x)
                if nd and set(D) <= Z0:
                    stats["X"] += 1
                    Xr.setdefault(x % (b - 1), []).append(x)
        print("prefixes exhaustive" if exh else "prefixes sampled", stats)
        # pairs: random pairs of F_x cap I x Y(eta0): pinned components
        nb = dict(pairs=0, win=0, E=0, forced=0, jp_mism=0, jp=0, A_mism=0)
        for _ in range(400 if b < 2000 else 120):
            if not xsI:
                break
            x = rnd.choice(xsI)
            y = rnd.choice(ysample)
            n = x * B + y
            nb["pairs"] += 1; guard()
            nb["win"] += any(joinWindow(b, x, y))
            D = Dlist(b, x)
            nb["forced"] += forcedDigits(b, x, y) != E0 + D
            nb["E"] += Elist(b, y) != E0
            a_pred = ((x + y) % (b - 1)) in rb
            nb["A_mism"] += inA(b, n) != a_pred
            pred = a_pred and len(set(D)) == len(D) and not (set(D) & (set(E0) | {0}))
            jp = joinPasses(b, x, y)
            nb["jp"] += jp
            nb["jp_mism"] += jp != pred
        print("pair checks", nb)
        print("Theorem TZ rectangle X (all residues):", sum(len(v) for v in Xr.values()))

def cmd_tz3all(b):
    """every pair (x, y), x in F_x cap I, y in Y(eta0), (x+y) mod (b-1) in R_b: pinned pieces per pair."""
    rnd = random.Random(b)
    L, s, e, B, U = params(b)
    nlo, nhi = band(b)
    rb = set(r for r in range(b - 1) if (r * r + r ** 3) % (b - 1) == (b * (b - 1) // 2) % (b - 1))
    C = icbrt(b ** L - 1)
    bL = b ** L
    for (P1, P2, Q) in tz3_splits(b):
        nx, ny = tz3_sizes(b, P1, P2, Q)
        if not (nx >= 1 and ny >= 1):
            continue
        Mx, My, *_ = tz3_params(b, P1, P2, Q)
        eta0, nodes = y0_search(b, P1, rnd=rnd)
        R = b // P1
        y0 = R ** s * eta0
        E0 = Elist(b, y0)
        Ps = P1 ** s
        m0 = (y0 % Ps) * pow(My, -1, Ps) % Ps
        M = C // My
        ys = [My * (m0 + Ps * t) for t in range((M - m0) // Ps + 1)]
        byres = {}
        for y in ys:
            byres.setdefault(y % (b - 1), []).append(y)
        Z0 = set(range(1, b)) - set(E0)
        cnt = dict(pairs=0, passes=0, pred_pass=0, mism=0, E_bad=0, win_bad=0, A_bad=0)
        for k in range(cdiv(U // b, Mx), (U - 1) // Mx + 1):
            x = Mx * k
            if not (nlo <= x * B and x * B + B - 1 < nhi):
                continue
            D = Dlist(b, x)
            dfree = len(set(D)) == len(D) and not (set(D) & (set(E0) | {0}))
            for r in rb:
                for y in byres.get((r - x) % (b - 1), []):
                    n = x * B + y
                    n2, n3 = n * n, n ** 3
                    F = lowDigits(b, n2, s) + lowDigits(b, n3, s) + D
                    W = lowDigits(b, n3 // bL, s)
                    a_ok = inA(b, n)
                    jp = a_ok and len(set(F)) == len(F) and not (set(F) & set(W))
                    cnt["pairs"] += 1; guard()
                    cnt["passes"] += jp
                    cnt["pred_pass"] += dfree
                    cnt["mism"] += jp != dfree
                    cnt["E_bad"] += F[:2 * s] != E0
                    cnt["win_bad"] += any(W)
                    cnt["A_bad"] += not a_ok
        print("b", b, "split", P1, P2, Q, "eta0 nodes", nodes, "|Y|", len(ys), cnt, flush=True)

# ---------------- T4: Proposition SF ----------------
def cmd_sf(bmax=200):
    worst = (0, None)
    nfam = 0
    mut = 0
    best_min = [0, None]
    sharp_fail = []
    for b in range(7, bmax + 1):
        L, s, e, B, U = params(b)
        for Mx, My in families(b):
            fx = count_mult(Mx, U // b, U)
            fy = (B - 1) // My + 1
            if fx < 2 or fy < 2:
                continue
            nfam += 1; guard()
            r = fx * fy * fy / (24 * b ** s)
            if r > worst[0]:
                worst = (r, (b, Mx, My, fx, fy))
            if fx * fy * fy > b ** s:
                mut += 1
            mn = min(fx, fy) ** 3 / b ** s
            if mn > best_min[0]:
                best_min[0] = mn
                best_min[1] = (b, fx, fy)
        # sharpness family: alpha = 2s+e-2g, g = ceil(2s/3) at every prime (in units)
        g = cdiv(2 * s, 3)
        al = 2 * s + e - 2 * g
        Mx, My = b ** al, b ** g
        if s >= 3:
            ok = family_ok(b, Mx, My)
            fx = count_mult(Mx, U // b, U)
            fy = (B - 1) // My + 1
            thr = b ** s
            if not ok or fx ** 3 * b ** 3 < thr or fy ** 3 * b ** 3 < thr:
                sharp_fail.append((b, ok, fx, fy))
    print("families with both sides >= 2:", nfam, " worst ratio to 24 b^s:", worst)
    print("mutant 'fx*fy^2 <= b^s' (constant 1 for 24): violations", mut)
    print("largest min(fx,fy)^3 / b^s:", best_min, "(claim: < 24)")
    print("sharpness family (both >= b^(s/3)/b, family ok) failures at s>=3:", sharp_fail[:10], len(sharp_fail))

# ---------------- T7: Lemma G ----------------
def greedy_y0(b, P, rnd, force_23=False):
    L, s, e, B, U = params(b)
    R = b // P
    Rs = R ** s
    eta, pk, labs = 0, 1, set()
    for k in range(s):
        good = []
        for t in range(P):
            if k == 0:
                if t == 0:
                    continue
                y = Rs * t % P
                if force_23:
                    if (3 * y - 2) % P != 0:
                        continue
                elif y % P == 1 or (3 * y - 2) % P == 0:
                    continue
            et = eta + t * pk
            yy = Rs * et
            l2, l3 = dig(b, yy * yy, k), dig(b, yy ** 3, k)
            if l2 and l3 and l2 != l3 and l2 not in labs and l3 not in labs:
                good.append((t, l2, l3))
        if not good:
            return False, k
        t, l2, l3 = rnd.choice(good)
        eta += t * pk
        pk *= P
        labs |= {l2, l3}
    y0 = Rs * eta
    E = Elist(b, y0)
    assert len(set(E)) == 2 * s and 0 not in E
    return True, s

def cmd_g():
    rnd = random.Random(7)
    for P in [53, 61, 73, 83, 101, 131, 151]:
        b = 2 * P
        L, s, e, B, U = params(b)
        assert P >= max(5, 4 * s)
        runs = 300
        stuck = sum(not greedy_y0(b, P, rnd)[0] for _ in range(runs))
        stuck23 = sum(not greedy_y0(b, P, rnd, force_23=True)[0] for _ in range(runs))
        print("b=2P", b, "s", s, "4s", 4 * s, "random greedy runs", runs, "stuck", stuck,
              "| mutant y=2/3 at level 0: stuck", stuck23)
    # mutant: P < 4s (b = 6P, 10P): does random greedy get stuck?
    for P, R in [(7, 30), (11, 18), (13, 14), (17, 12), (19, 10), (23, 8), (29, 6)]:
        b = P * R
        if gcd(P, R) != 1:
            continue
        L, s, e, B, U = params(b)
        runs = 200
        stuck = sum(not greedy_y0(b, P, rnd)[0] for _ in range(runs))
        print("mutant P<4s: b", b, "P", P, "s", s, "4s", 4 * s, "stuck", stuck, "of", runs)

# ---------------- T5/T6: C4.13 columns, family G windows ----------------
def cmd_misc():
    dead = alive = 0
    for b in range(12, 200, 3):
        L, s, e, B, U = params(b)
        if s < 2:
            continue
        for k in (1, 2):
            E = Elist(b, k * B // 3)
            if len(set(E)) < len(E):
                dead += 1
            else:
                alive += 1
    print("C4.13 columns kB/3 (3|b, s>=2, b<200): E with a repeat", dead, "without", alive)
    # family G at b = 66 = 6*11 (P = 6, Q = 11) and b = 70 = 7*10
    for b, P, Q in [(66, 6, 11), (70, 7, 10), (130, 10, 13)]:
        L, s, e, B, U = params(b)
        Mx, My = P ** (2 * s + e) * Q ** e, Q ** s
        ok = family_ok(b, Mx, My)
        C = icbrt(b ** L - 1)
        xs = [Mx * k for k in range(cdiv(U // b, Mx), (U - 1) // Mx + 1)]
        ys = [My * m for m in range(0, C // My + 1)]
        nz = sum(any(joinWindow(b, x, y)) for x in xs for y in ys)
        print("family G b", b, "P Q", P, Q, "family ok", ok, "|X|", len(xs), "|Y|", len(ys),
              "valid", validInput(b, xs, ys), "pairs with nonzero window", nz)

if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "fz":
        cmd_fz()
    elif cmd == "zw":
        cmd_zw()
    elif cmd == "scan":
        cmd_scan(int(sys.argv[2]) if len(sys.argv) > 2 else 4000)
    elif cmd == "tz3":
        cmd_tz3(int(sys.argv[2]))
    elif cmd == "tz3all":
        cmd_tz3all(int(sys.argv[2]))
    elif cmd == "sf":
        cmd_sf(int(sys.argv[2]) if len(sys.argv) > 2 else 200)
    elif cmd == "g":
        cmd_g()
    elif cmd == "misc":
        cmd_misc()
    elif cmd == "selftest":
        # Z = number of passing pairs over complete valid lists, small bases (record: 0,1,1,13,5,23,27 at 7,8,9,10,12,13,14)
        for b in (7, 8, 9, 10, 12, 13, 14):
            L, s, e, B, U = params(b)
            Z = sum(joinPasses(b, x, y) for x in range(U // b, U) for y in range(B))
            print(b, Z)
