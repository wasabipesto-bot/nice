"""Referee B, PR 210: own transcription of the pinned definitions; instances of `rectangle`; mutants; control.
Python standard library only. Usage: python3 sel.py PART   (PART in: e, small, b90, ctrl)."""
import sys, random, itertools, resource, time

MEM = 2_500_000_000
try:
    resource.setrlimit(resource.RLIMIT_AS, (MEM, MEM))
except Exception:
    pass
def memcheck():
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss  # bytes on macOS
    if r > MEM:
        raise MemoryError("rss bound")

# ---------- pinned definitions (Basic.lean, Statements.lean), transcribed ----------
def digits(b, n):
    out = []
    while n > 0:
        out.append(n % b); n //= b
    return out
def ln(b, x): return len(digits(b, x))
def dig(b, x, i): return x // b**i % b
def lowDigits(b, x, k): return [dig(b, x, i) for i in range(k)]
def rootLen(b): return (b + 3) // 5
def rootBound(b, e1, e2): return max(b - 2, 0) // (e1 + e2) + 1
def modeq(n, a, c): return a % n == c % n if n else a == c
def inA(b, n):
    return (n < b ** rootBound(b, 2, 3) and ln(b, n**2) + ln(b, n**3) == b
            and modeq(b - 1, n**2 + n**3, b * (b - 1) // 2))
def commonTop(b, u, v, k):
    if ln(b, u) != ln(b, v):
        return []
    out = []
    for p, q in zip(digits(b, u)[::-1], digits(b, v)[::-1]):
        if p != q: break
        out.append(p)
    return out[:k]
def forcedDigits(b, x, y):
    s = rootLen(b) // 2; B = b**s; n = x * B + y
    return (lowDigits(b, n**2, s) + lowDigits(b, n**3, s)
            + commonTop(b, (x*B)**2, (x*B + B - 1)**2, s) + commonTop(b, (x*B)**3, (x*B + B - 1)**3, s))
def joinWindow(b, x, y, shift=0, power=3):
    s = rootLen(b) // 2; n = x * b**s + y
    return [dig(b, n**power, rootLen(b) + shift + i) for i in range(s)]
def nodup(l): return len(set(l)) == len(l)
def JoinPasses(b, x, y):
    f = forcedDigits(b, x, y); w = joinWindow(b, x, y)
    return inA(b, x * b**(rootLen(b)//2) + y) and nodup(f) and all(d not in w for d in f)
def JoinInput(b, X, Y):
    s = rootLen(b) // 2; L = rootLen(b)
    return (nodup(X) and nodup(Y) and all(b**max(L - s - 1, 0) <= x < b**max(L - s, 0) for x in X)
            and all(y < b**s for y in Y))
# ---------- objects of the contribution (Join.lean, Selected.lean), transcribed ----------
def leftWord(b, x, s, pw=(2, 3)):
    return [d for k in pw for d in digits(b, (x * b**s)**k)[::-1][:s]]
def low(b, y, s): return lowDigits(b, y**2, s) + lowDigits(b, y**3, s)
def common(b, x, s, pw=(2, 3)):
    B = b**s
    return [d for k in pw for d in commonTop(b, (x*B)**k, (x*B + B - 1)**k, s)]
def key(b, s, x): return frozenset(common(b, x, s))

def out(*a):
    print(*a, flush=True)

# ---------- point (e): band, lengths, residue, keys ----------
def part_e():
    out("== (e) band: lengths 4s, 6s at the band ends; target sum; rootBound ==")
    bad = 0
    for s in range(1, 13):
        b = 10 * s; B = b**s
        assert rootBound(b, 2, 3) == 2 * s and rootLen(b) == 2 * s and (b * (b-1)) // 2 == (b-1) * 5 * s
        cases = [(-(-B // 2), 0), (-(-B // 2), B - 1), (B - 1, B - 1), (B - 1, 0)]
        rng = random.Random(s)
        cases += [(rng.randrange(-(-B // 2), B), rng.randrange(B)) for _ in range(50)]
        for x, y in cases:
            n = x * B + y
            if not (ln(b, n**2) == 4*s and ln(b, n**3) == 6*s and n < b**(2*s)): bad += 1
            r = (x + y) % (b - 1)
            if (n - r) % (b - 1): bad += 1
            # n in A iff residue 0 class passes the digit-sum test: check the sieve agrees with band+residue
            if inA(b, n) != ((n**2 + n**3) % (b-1) == (b*(b-1)//2) % (b-1)): bad += 1
            if (x + y) % (b - 1) == 0 and not inA(b, n): bad += 1
    out("band/length/residue failures over s = 1..12 (b = 10..120):", bad)
    # just outside the band: x = B/2 - 1 (lengths may or may not hold; the theorem does not claim it)
    for s in (1, 2, 3, 6):
        b = 10*s; B = b**s; x = B//2 - 1
        n = x*B
        out(f" outside band b={b}: x=B/2-1, y=0: len n^2={ln(b,n**2)} (4s={4*s}), len n^3={ln(b,n**3)} (6s={6*s})")
    # full_length side condition 2^k <= b: b = 10s >= 10 > 8; the smallest base where it would bind is b < 8
    out(" side condition 2^3 <= b holds for every b = 10s, s >= 1 (smallest b = 10)")

# ---------- the selection, exactly as Lean's proof does it ----------
def select(b, s, X, Y, L, win):
    keys = {}
    for x in X:
        keys.setdefault(key(b, s, x), []).append(x)
    D = 2**b
    good = []
    for K, xs in keys.items():
        C = [y for y in Y if not (K & win[y])]
        if L <= 2 * D * len(xs) and len(Y) * L <= 2 * len(X) * len(C):
            good.append((K, xs, C))
    inc = sum(len(xs) * sum(1 for y in Y if not (K & win[y])) for K, xs in keys.items())
    return keys, good, inc

def instance(b, P, Q, rng, max_eta=None, max_x=None, tag=""):
    s = b // 10; B = b**s; Lr = rootLen(b)
    assert b == P * Q == 10 * s
    # suffixes y = Q^s eta, all eta < P^s (or a sample)
    etas = range(P**s) if max_eta is None or P**s <= max_eta else rng.sample(range(P**s), max_eta)
    groups = {}
    nV = 0
    for eta in etas:
        y = Q**s * eta
        E = low(b, y, s); W = joinWindow(b, 0, y)
        if nodup(E) and not (set(E) & set(W)):
            nV += 1
            groups.setdefault((frozenset(E), y % (b - 1)), []).append(y)
    memcheck()
    sizes = sorted((len(v) for v in groups.values()), reverse=True)
    out(f"-- {tag} b={b} P={P} Q={Q} s={s}: eta scanned {len(etas)}, V-suffixes {nV}, groups {len(groups)}, largest {sizes[:5]}")
    # prefix rows: x multiple of P^(2s), B <= 2x < 2B; grouped by residue
    M = P**(2*s)
    lo = -(-B // 2); lo = -(-lo // M) * M
    nx = max(0, (B - lo + M - 1) // M)
    out(f"   prefix rows in band (multiples of P^(2s)): {nx}")
    if nx == 0:
        return None
    xs_all = range(lo, B, M) if (max_x is None or nx <= max_x) else sorted(rng.sample(range(lo, B, M), max_x))
    byres = {}
    lwm = {}
    for x in xs_all:
        lw = leftWord(b, x, s)
        if nodup(lw):
            lwm[x] = frozenset(lw)
            byres.setdefault(x % (b - 1), []).append(x)
    best = []
    for (Eset, t), Y in groups.items():
        r = (-t) % (b - 1)
        cand = byres.get(r, [])
        X = [x for x in cand if not (lwm[x] & Eset)]
        if not X: continue
        win = {y: frozenset(joinWindow(b, 0, y)) for y in Y}
        Lv = min(sum(1 for x in X if not (lwm[x] & win[y])) for y in Y)
        if Lv >= 1:
            best.append((len(Y), Lv, len(X), Eset, t, r, Y, X, win))
    memcheck()
    out(f"   groups admitting an instance with L >= 1: {len(best)}")
    return best

def check_instance(b, P, Q, inst, verbose=True):
    nY, Lv, nX, Eset, t, r, Y, X, win = inst
    s = b // 10; B = b**s
    # every hypothesis of `rectangle`, read from the Lean text
    hyp = [b == P*Q, b == 10*s, s > 0, modeq(b-1, r + t, 0), len(X) > 0, len(Y) > 0, Lv > 0]
    for x in X:
        lw = leftWord(b, x, s)
        hyp += [x % P**(2*s) == 0, B <= 2*x, x < B, modeq(b-1, x, r), nodup(lw), not (set(lw) & Eset)]
    for y in Y:
        lo_ = low(b, y, s)
        hyp += [y % Q**s == 0, y < B, modeq(b-1, y, t), nodup(lo_), set(lo_) == set(Eset),
                all(d not in joinWindow(b, 0, y) for d in lo_)]
        hyp += [Lv <= sum(1 for x in X if not (set(leftWord(b, x, s)) & set(joinWindow(b, 0, y))))]
    assert all(hyp), "hypothesis fails"
    keys, good, inc = select(b, s, X, Y, Lv, win)
    res = dict(keys=len(keys), good=len(good), inc=inc, need=len(Y)*Lv, pairs=0, passfail=0, inputfail=0,
               strongloss=0, keyfail=0, forced_eq_fail=0)
    assert all(max(K, default=-1) < b for K in keys)
    for K, xs, C in good:
        if not JoinInput(b, sorted(xs), sorted(C)): res["inputfail"] += 1
        for x in xs:
            if key(b, s, x) != K: res["keyfail"] += 1
            for y in C:
                res["pairs"] += 1
                if forcedDigits(b, x, y) != low(b, y, s) + common(b, x, s): res["forced_eq_fail"] += 1
                if not JoinPasses(b, x, y): res["passfail"] += 1
                if set(leftWord(b, x, s)) & set(joinWindow(b, 0, y)): res["strongloss"] += 1
    return res, good

# ---------- mutants on all pairs of a class ----------
def mutants(b, P, Q, X, Ys, s):
    B = b**s
    cnt = dict(pairs=0, swap_order=0, swap_win_sq=0, win_m1=0, win_p1=0, y_not_Qs=0, y_not_Qs_window=0)
    for x in X:
        for y in Ys:
            cnt["pairs"] += 1
            f = forcedDigits(b, x, y)
            if f != low(b, y, s) + common(b, x, s, pw=(3, 2)): cnt["swap_order"] += 1
            # window from the square, and at a shifted position: does it still equal the y-only window?
            if joinWindow(b, x, y, power=2) != joinWindow(b, 0, y, power=2): cnt["swap_win_sq"] += 1
            if joinWindow(b, x, y, shift=-1) != joinWindow(b, 0, y, shift=-1): cnt["win_m1"] += 1
            if joinWindow(b, x, y, shift=+1) != joinWindow(b, 0, y, shift=+1): cnt["win_p1"] += 1
            y2 = y + Q**(s - 1) * (1 + (y % 7))  # divisible by Q^(s-1) only (y2 < B checked)
            if y2 < B and y2 % Q**s:
                if joinWindow(b, x, y2) != joinWindow(b, 0, y2): cnt["y_not_Qs_window"] += 1
    return cnt

def part_small():
    rng = random.Random(210)
    for (b, P, Q) in [(30, 3, 10), (60, 3, 20), (60, 4, 15), (60, 5, 12), (90, 2, 45), (90, 5, 18), (90, 9, 10),
                      (120, 8, 15)]:
        t0 = time.time()
        best = instance(b, P, Q, rng, max_eta=200000, max_x=20000)
        if not best:
            out("   no instance"); continue
        best.sort(key=lambda z: (z[0], z[1], z[2]), reverse=True)
        tot = dict(inst=0, pairs=0, passfail=0, inputfail=0, keyfail=0, forced_eq_fail=0, strongloss=0, nogood=0)
        shown = 0
        for inst in best[:150]:
            res, good = check_instance(b, P, Q, inst)
            tot["inst"] += 1
            if res["good"] == 0: tot["nogood"] += 1
            for k in ("pairs", "passfail", "inputfail", "keyfail", "forced_eq_fail", "strongloss"):
                tot[k] += res[k]
            if shown < 3:
                nY, Lv, nX, Eset, t, r, Y, X, win = inst
                out(f"   instance |Y|={nY} L={Lv} |X|={nX} t={t} r={r} keys={res['keys']} (2^b={2**b}) "
                    f"incidence {res['inc']} >= |Y|L={res['need']}; keys passing both bounds {res['good']}; "
                    f"pairs {res['pairs']} passfail {res['passfail']} strong-test losses {res['strongloss']}")
                if shown == 0:
                    out(f"     Y={Y[:3]} X[:3]={X[:3]} E={sorted(Eset)}")
                shown += 1
            memcheck()
        out(f"   all {tot['inst']} instances: {tot}")
        # mutants on one class: X of the first instance, Y = many V-suffixes of any residue (window identities only)
        nY, Lv, nX, Eset, t, r, Y, X, win = best[0]
        s = b // 10
        Ys = [Q**s * e for e in rng.sample(range(P**s), min(40, P**s))]
        out(f"   mutants (X of first instance, {len(Ys)} suffixes): {mutants(b, P, Q, X[:40], Ys, s)}")
        out(f"   time {time.time()-t0:.1f}s")

def part_ctrl():
    P, Q, s = 3, 20, 6; b = P*Q; B = b**s
    x, y = 31733404992, 8 * Q**s
    H = leftWord(b, x, s); D = common(b, x, s); E = low(b, y, s); W = joinWindow(b, 0, y)
    out("== (g) control b=60 ==")
    out(f"x % 3^12 = {x % P**(2*s)}, B <= 2x: {B <= 2*x}, x < B: {x < B}, x/B = {x/B:.6f}, (x+y) mod 59 = {(x+y) % 59}")
    out(f"H = {H}\nD = {D}\nE = {E}\nW (low-first) = {W}")
    out(f"W(x,y) == W(0,y): {joinWindow(b, x, y) == W}; forced == E ++ D: {forcedDigits(b, x, y) == E + D}")
    out(f"|set(E+H)| = {len(set(E+H))} (4s = {4*s}); H nodup {nodup(H)}; H misses E {not (set(H)&set(E))}")
    out(f"H ∩ W = {sorted(set(H)&set(W))}; D ∩ W = {sorted(set(D)&set(W))}; E ∩ W = {sorted(set(E)&set(W))}")
    out(f"JoinInput [x],[y]: {JoinInput(b, [x], [y])}; JoinPasses: {JoinPasses(b, x, y)}")
    out(f"strong test (E ++ H misses W, join_of_left's hw): {all(d not in W for d in E+H)}")
    out(f"len D = {len(D)}: square part {len(commonTop(b,(x*B)**2,(x*B+B-1)**2,s))}, cube part {len(commonTop(b,(x*B)**3,(x*B+B-1)**3,s))}")
    # select_key, synthetic: random bipartite instances, D = image size
    out("== (e) select_key on random synthetic data ==")
    rng = random.Random(7); fails = 0; runs = 0
    for _ in range(3000):
        nX = rng.randint(1, 12); nY = rng.randint(1, 8); bb = rng.randint(2, 5)
        g = {x: frozenset(rng.sample(range(bb), rng.randint(0, bb))) for x in range(nX)}
        win = {y: frozenset(rng.sample(range(bb), rng.randint(0, bb))) for y in range(nY)}
        cnts = [sum(1 for x in g if not (g[x] & win[y])) for y in win]
        Lv = min(cnts)
        if Lv == 0: continue
        runs += 1
        Dk = len(set(g.values()))
        ok = any(Lv <= 2*Dk*sum(1 for x in g if g[x] == K) and nY*Lv <= 2*nX*sum(1 for y in win if not (K & win[y]))
                 for K in set(g.values()))
        fails += not ok
    out(f"select_key: {runs} random instances with L >= 1, failures {fails}")

# ---------- selection-level mutants: build instances with a mutated test, then check the PINNED join ----------
def mut_run(b, P, Q, rng, mode, max_eta=60000, max_x=20000):
    s = b // 10; B = b**s
    def W(y):
        if mode == "win_sq": return joinWindow(b, 0, y, power=2)
        if mode == "win_m1": return joinWindow(b, 0, y, shift=-1)
        if mode == "win_p1": return joinWindow(b, 0, y, shift=+1)
        return joinWindow(b, 0, y)
    if mode == "y_Qs1":
        cands = [Q**(s-1) * e for e in rng.sample(range(B // Q**(s-1)), min(max_eta, B // Q**(s-1))) if e % Q]
    else:
        cands = [Q**s * e for e in (range(P**s) if P**s <= max_eta else rng.sample(range(P**s), max_eta))]
    groups = {}
    for y in cands:
        E = low(b, y, s); w = W(y)
        if nodup(E) and not (set(E) & set(w)):
            groups.setdefault((frozenset(E), y % (b-1)), []).append(y)
    M = P**(2*s); lo = -(-B // 2); lo = -(-lo // M) * M
    nx = max(0, (B - lo + M - 1) // M)
    xs_all = range(lo, B, M) if nx <= max_x else sorted(rng.sample(range(lo, B, M), max_x))
    lwm = {}; byres = {}
    for x in xs_all:
        lw = leftWord(b, x, s)
        if nodup(lw):
            lwm[x] = frozenset(lw); byres.setdefault(x % (b-1), []).append(x)
    stats = dict(instances=0, pairs=0, pinned_fail=0, strong_pairs_kept=0)
    for (Eset, t), Y in groups.items():
        X = [x for x in byres.get((-t) % (b-1), []) if not (lwm[x] & Eset)]
        if not X: continue
        win = {y: frozenset(W(y)) for y in Y}
        if mode == "strong":
            pass
        Lv = min(sum(1 for x in X if not (lwm[x] & win[y])) for y in Y)
        if Lv < 1: continue
        stats["instances"] += 1
        keys, good, inc = select(b, s, X, Y, Lv, win)
        for K, xs, C in good:
            for x in xs:
                for y in C:
                    stats["pairs"] += 1
                    if not JoinPasses(b, x, y): stats["pinned_fail"] += 1
                    if not (lwm[x] & win[y]): stats["strong_pairs_kept"] += 1
        memcheck()
    out(f"   mutant {mode} b={b} P={P}: {stats}")

def part_mut():
    rng = random.Random(2101)
    for (b, P, Q) in [(60, 3, 20), (60, 4, 15), (90, 5, 18)]:
        for mode in ("none", "win_sq", "win_m1", "win_p1", "y_Qs1"):
            mut_run(b, P, Q, rng, mode)

def part_inst():
    P, Q, s = 3, 20, 6; b = P*Q; B = b**s; M = P**(2*s)
    y = 8 * Q**s; t = y % (b-1); r = (-t) % (b-1)
    E = frozenset(low(b, y, s)); W = frozenset(joinWindow(b, 0, y))
    lo = -(-(-(-B // 2)) // M) * M
    rows = [x for x in range(lo, B, M) if x % (b-1) == r]
    X = [x for x in rows if nodup(leftWord(b, x, s)) and not (set(leftWord(b, x, s)) & E)]
    Lv = sum(1 for x in X if not (set(leftWord(b, x, s)) & W))
    out(f"== explicit instance b=60 (P,Q)=(3,20) s=6: Y={{{y}}}, t={t}, r={r}, rows of class {len(rows)}, |X|={len(X)}, L={Lv}")
    res, good = check_instance(b, P, Q, (1, Lv, len(X), E, t, r, [y], X, {y: W}))
    out(f"   {res}")
    for K, xs, C in good:
        for x in xs:
            out(f"   K={sorted(K)} A={xs} C={C} H∩W={sorted(set(leftWord(b,x,s))&W)} D∩W={sorted(K&W)} pass={JoinPasses(b,x,y)}")
    out(f"   control x=31733404992 in X: {31733404992 in X}")

if __name__ == "__main__":
    try:
        {"e": part_e, "small": part_small, "ctrl": part_ctrl, "mut": part_mut, "inst": part_inst}[sys.argv[1]]()
    except Exception as ex:
        print("STOPPED:", type(ex).__name__, str(ex)[:200])
