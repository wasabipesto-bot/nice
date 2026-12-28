# PR 214 referee B: own transcription of the pinned definitions and tests of cube-lifts.
# Python standard library only. Usage: python3 b214.py <part> [args]
import sys, random, resource, itertools, collections

def memcheck(limit_gb=2.5):
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    gb = r / 2**30 if sys.platform == 'darwin' else r / 2**20
    if gb > limit_gb:
        print('ABORT rss', gb); sys.exit(3)

# ---------- pinned definitions (Basic.lean, Statements.lean), transcribed ----------
def digits(b, x):
    out = []
    while x > 0:
        out.append(x % b); x //= b
    return out
def ln(b, x): return len(digits(b, x))
def dig(b, x, i): return x // b**i % b
def lowDigits(b, x, k): return [dig(b, x, i) for i in range(k)]
def rootLen(b): return (b + 3) // 5
def rootBound(b, e1, e2): return (b - 2) // (e1 + e2) + 1
def inA(b, n):
    if not n < b ** rootBound(b, 2, 3): return False
    if ln(b, n**2) + ln(b, n**3) != b: return False
    return (n**2 + n**3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)
def commonTop(b, u, v, k):
    if ln(b, u) != ln(b, v): return []
    out = []
    for q1, q2 in zip(digits(b, u)[::-1], digits(b, v)[::-1]):
        if q1 != q2: break
        out.append(q1)
    return out[:k]
def forcedDigits(b, x, y):
    s = rootLen(b) // 2; B = b**s; n = x * B + y
    return (lowDigits(b, n**2, s) + lowDigits(b, n**3, s) +
            commonTop(b, (x*B)**2, (x*B + B - 1)**2, s) +
            commonTop(b, (x*B)**3, (x*B + B - 1)**3, s))
def joinWindow(b, x, y):
    s = rootLen(b) // 2; n = x * b**s + y
    return [dig(b, n**3, rootLen(b) + i) for i in range(s)]
def JoinPasses(b, x, y):
    s = rootLen(b) // 2
    f = forcedDigits(b, x, y); w = set(joinWindow(b, x, y))
    return inA(b, x * b**s + y) and len(set(f)) == len(f) and not (set(f) & w)
def JoinInput(b, X, Y):
    L = rootLen(b); s = L // 2
    return (len(set(X)) == len(X) and len(set(Y)) == len(Y) and
            all(b**(L - s - 1) <= x < b**(L - s) for x in X) and all(y < b**s for y in Y))
# Join.lean / Selected.lean helpers (their definitions, my code)
def leftWord(b, x, s):
    B = b**s
    return digits(b, (x*B)**2)[::-1][:s] + digits(b, (x*B)**3)[::-1][:s]
def low(b, y, s): return lowDigits(b, y**2, s) + lowDigits(b, y**3, s)
def common(b, x, s):
    B = b**s
    return commonTop(b, (x*B)**2, (x*B+B-1)**2, s) + commonTop(b, (x*B)**3, (x*B+B-1)**3, s)

# ---------- the contribution's window formula (4), my transcription ----------
def win_formula(b, p, Q, s, eta, h, qexp=None, three=3, pos=0):
    B = b**s; y = Q**s * eta
    A = y**3 // B**2
    qe = s if qexp is None else qexp
    v = A + Q**qe * three * eta**2 * h
    return [dig(b, v, i + pos) for i in range(s)]

def capok(p, Q, E):
    c = collections.Counter(d % Q for d in E)
    return all(v <= p // 2 for v in c.values())

def admissible(p, Q, b, s, eta, cap=True):
    if not eta < p**s: return False
    from math import gcd
    if gcd(p, 3 * eta * eta) != 1: return False
    E = low(b, Q**s * eta, s)
    if len(set(E)) != len(E): return False
    return capok(p, Q, E) if cap else True

SPLITS = [(5, 6), (5, 8), (2, 15), (2, 25), (3, 10), (5, 12), (7, 10)]

def part_window():
    random.seed(214)
    for p, Q in SPLITS:
        b = p * Q; s = b // 10; B = b**s
        assert b == 10 * s and rootLen(b) == 2 * s
        exhaustive = p**(2*s) <= 400000
        pairs = ([(e, h) for e in range(p**s) for h in range(p**s)] if exhaustive else
                 [(random.randrange(p**s), random.randrange(p**s)) for _ in range(20000)])
        nt = 0; bad = 0; badE = 0; mut = collections.Counter()
        for eta, h in pairs:
            y = Q**s * eta
            # t values: 0, 1, eta+h+1, and one t putting x in the band
            tband = max(0, (B // 2 - p**s * h + p**(2*s) - 1) // p**(2*s))
            for t in sorted({0, 1, eta + h + 1, tband}):
                x = p**s * h + p**(2*s) * t
                jw = joinWindow(b, x, y); nt += 1
                if jw != win_formula(b, p, Q, s, eta, h): bad += 1
                n = x * B + y
                if lowDigits(b, n**2, s) + lowDigits(b, n**3, s) != low(b, y, s): badE += 1
                if t == tband:
                    if jw != win_formula(b, p, Q, s, eta, h, qexp=s-1): mut['Q^(s-1)'] += 1
                    if jw != win_formula(b, p, Q, s, eta, h, qexp=s+1): mut['Q^(s+1)'] += 1
                    if jw != win_formula(b, p, Q, s, eta, h, three=1): mut['no 3'] += 1
                    jw1 = [dig(b, n**3, 2*s + 1 + i) for i in range(s)]
                    if jw1 != win_formula(b, p, Q, s, eta, h): mut['window at 2s+1'] += 1
                    if jw != win_formula(b, p, Q, s, eta, 0) and h % p**s: mut['h dropped'] += 1
        npair = len(pairs)
        print(f'(p,Q)=({p},{Q}) b={b} s={s} {"exhaustive" if exhaustive else "random"} pairs={npair} '
              f'tests={nt} window-formula failures={bad} low-list failures={badE} | mutants (pairs failing, of {npair}): {dict(mut)}')
        memcheck()

def good_h_count(p, Q, b, s, eta, E):
    # DFS over base-p digits of h from the low end; digit j of the window depends on h mod p^(j+1)
    Eset = set(E); B = b**s; y = Q**s * eta
    A = y**3 // B**2; K = Q**s * 3 * eta**2
    cnt = 0; minchild = p; stack = [(0, 0)]
    while stack:
        u, i = stack.pop()
        if i == s:
            cnt += 1; continue
        ch = 0
        for z in range(p):
            hv = u + p**i * z
            if dig(b, A + K * hv, i) not in Eset:
                ch += 1; stack.append((hv, i + 1))
        minchild = min(minchild, ch)
    return cnt, minchild

def part_lifts():
    for p, Q, etas in [(5, 6, None), (5, 8, None), (5, 12, 300), (7, 10, 300)]:
        b = p * Q; s = b // 10; k = p - p // 2
        rng = random.Random(7)
        cand = range(p**s) if etas is None else rng.sample(range(p**s), min(20000, p**s))
        adm = []; unc = []
        for e in cand:
            if admissible(p, Q, b, s, e, cap=True): adm.append(e)
            elif admissible(p, Q, b, s, e, cap=False): unc.append(e)
        if etas is not None: adm = adm[:etas]; unc = unc[:etas]
        res = [good_h_count(p, Q, b, s, e, low(b, Q**s*e, s)) for e in adm]
        mn = min(r[0] for r in res) if res else None
        mc = min(r[1] for r in res) if res else None
        resu = [good_h_count(p, Q, b, s, e, low(b, Q**s*e, s)) for e in unc]
        mnu = min(r[0] for r in resu) if resu else None
        mcu = min(r[1] for r in resu) if resu else None
        nbelow = sum(1 for r in resu if r[0] < k**s)
        print(f'(p,Q)=({p},{Q}) b={b} s={s} k^s={k**s}: capped admissible eta={len(adm)} '
              f'min #good h={mn} min children per node={mc} (bound k={k}); total incidences={sum(r[0] for r in res)}')
        print(f'   MUTANT cap removed: uncapped eta={len(unc)} min #good h={mnu} min children={mcu}; '
              f'eta with #good h < k^s: {nbelow}')
        if etas is None and p**(2*s) <= 400000:
            # per-shift column counts (compare with check.py's rows): count admissible eta good at h
            col = [0] * p**s
            for e in adm:
                E = set(low(b, Q**s*e, s))
                for h in range(p**s):
                    if not (E & set(win_formula(b, p, Q, s, e, h))): col[h] += 1
            print(f'   zero-shift column count={col[0]} max over shifts={max(col)} '
                  f'avg={sum(col)/len(col):.2f} averaging bound |S|k^s/p^s={len(adm)*k**s/p**s:.2f}')
        memcheck()

def part_band():
    random.seed(5)
    for p, Q in [(5, 12), (2, 25), (7, 10), (5, 8)]:
        b = p * Q; s = b // 10; B = b**s
        bad = 0; ok = 0; badI = 0
        for _ in range(3000):
            h = random.randrange(p**s); eta = random.randrange(p**s); y = Q**s * eta
            r = (-y) % (b - 1)
            # random translated row in the band, in class r
            for _try in range(200):
                t = random.randrange(B // (2 * p**(2*s)), B // p**(2*s) + 1)
                x = p**s * h + p**(2*s) * t
                if B <= 2 * x and x < B: break
            # move within class r by adding multiples of p^(2s) (unit mod b-1)
            inv = pow(p**(2*s), -1, b - 1)
            dt = ((r - x) * inv) % (b - 1)
            x2 = x + p**(2*s) * dt
            if not (B <= 2 * x2 < 2 * B):
                x2 = x2 - p**(2*s) * (b - 1)
            if not (B <= 2 * x2 < 2 * B): continue
            assert (x2 - p**s * h) % p**(2*s) == 0 and (x2 + y) % (b - 1) == 0
            n = x2 * B + y
            if inA(b, n): ok += 1
            else: bad += 1
            if not JoinInput(b, [x2], [y]): badI += 1
        print(f'(p,Q)=({p},{Q}) b={b}: translated rows in the band, class -y: in A_b {ok}, not in A_b {bad}, JoinInput failures {badI}')

if __name__ == '__main__' and sys.argv[1] != 'product':
    {'window': part_window, 'lifts': part_lifts, 'band': part_band}[sys.argv[1]]()

# ---------- products on the translated progression, and an instance of from_counts ----------
def fast_lw(b, s, x):
    # top s digits of x^2 and x^3 (equal to leftWord when x is in the band; checked on a sample)
    a = x * x // b**s; c = x**3 // b**(2*s)
    return [a // b**(s-1-i) % b for i in range(s)] + [c // b**(s-1-i) % b for i in range(s)]

def bm(L):
    m = 0
    for d in L: m |= 1 << d
    return m

def rows_by_h(p, Q, s, hs):
    b = p * Q; B = b**s; M = p**(2*s); R = {}
    chk = 0
    for h in hs:
        d = collections.defaultdict(list)
        t0 = max(0, -(-(B - 2 * p**s * h) // (2 * M)))
        t = t0
        while True:
            x = p**s * h + M * t
            if x >= B: break
            if 2 * x >= B:
                lw = fast_lw(b, s, x)
                if chk < 300 and random.random() < 0.01:
                    assert lw == leftWord(b, x, s); chk += 1
                if len(set(lw)) == 2 * s:
                    d[x % (b - 1)].append((x, bm(lw)))
            t += 1
        R[h] = d
    memcheck()
    return R

def verify_product(b, s, X, Y, K, E, W, r, t):
    allpass = all(JoinPasses(b, x, y) for x in X for y in Y)
    wins = {frozenset(joinWindow(b, x, y)) for x in X for y in Y}
    keys = {frozenset(common(b, x, s)) for x in X}
    lows = {frozenset(low(b, y, s)) for y in Y}
    resx = {x % (b - 1) for x in X}; resy = {y % (b - 1) for y in Y}
    return dict(allpass=allpass, JoinInput=JoinInput(b, X, Y), window_sets=len(wins),
                window_is_W=(wins == {frozenset(W)}), keys=len(keys), lows=len(lows),
                res=(sorted(resx), sorted(resy), (r + t) % (b - 1)),
                disjoint=(not (set(K) & set(E)) and not (set(K) & set(W)) and not (set(E) & set(W))))

def part_product():
    p, Q = int(sys.argv[2]), int(sys.argv[3]); hlim = int(sys.argv[4]) if len(sys.argv) > 4 else None
    random.seed(11)
    b = p * Q; s = b // 10; B = b**s; k = p - p // 2
    adm = [e for e in range(p**s) if admissible(p, Q, b, s, e)]
    hs = list(range(p**s)) if hlim is None else [0] + random.sample(range(1, p**s), hlim)
    print(f'(p,Q)=({p},{Q}) b={b} s={s}: admissible eta {len(adm)} of {p**s}; shifts examined {len(hs)}')
    R = rows_by_h(p, Q, s, hs)
    print('  rows per shift (band, leftWord nodup): min', min(sum(len(v) for v in R[h].values()) for h in hs),
          'max', max(sum(len(v) for v in R[h].values()) for h in hs))
    Em = {e: bm(low(b, Q**s*e, s)) for e in adm}
    best = None; goodcount = {}
    Lmin = {e: None for e in adm}
    for h in hs:
        groups = collections.defaultdict(list); g = 0
        for e in adm:
            W = win_formula(b, p, Q, s, e, h); Wm = bm(W)
            y = Q**s * e; r = (-y) % (b - 1)
            forb = Em[e] | Wm
            nrows = sum(1 for (x, m) in R[h].get(r, []) if not (m & forb))
            Lmin[e] = nrows if Lmin[e] is None else min(Lmin[e], nrows)
            if Em[e] & Wm: continue
            g += 1
            groups[(y % (b - 1), Em[e], Wm)].append(e)
        goodcount[h] = g
        for (ry, Emk, Wm), es in groups.items():
            r = (-ry) % (b - 1)
            byk = collections.defaultdict(list)
            for (x, m) in R[h].get(r, []):
                if not (m & (Emk | Wm)):
                    byk[frozenset(common(b, x, s))].append(x)
            for K, xs in byk.items():
                score = (min(len(xs), len(es)), len(xs) * len(es))
                if best is None or score > best[0]:
                    best = (score, h, xs, es, K, Emk, Wm, r, ry)
    print('  good columns at h=0:', goodcount.get(0), ' max over shifts:', max(goodcount.values()),
          ' mean:', round(sum(goodcount.values()) / len(goodcount), 2),
          ' bound |S|k^s/p^s:', round(len(adm) * k**s / p**s, 2))
    if best is None:
        print('  no nonempty single-mask product found'); return
    score, h, xs, es, K, Emk, Wm, r, ry = best
    X = xs; Y = [Q**s * e for e in es]
    E = [d for d in range(b) if Emk >> d & 1]; W = [d for d in range(b) if Wm >> d & 1]
    print(f'  best product at h={h}: |X|={len(X)} |Y|={len(Y)} K={sorted(K)} E={E} W={W} r={r} t={ry}')
    print('   X[:5]=', X[:5], ' eta=', es[:8])
    print('   pinned check:', verify_product(b, s, X, Y, sorted(K), E, W, r, ry))
    # what happens at h = 0 for the same columns
    e0 = [e for e in es if not (Em[e] & bm(win_formula(b, p, Q, s, e, 0)))]
    labels0 = {(Em[e], bm(win_formula(b, p, Q, s, e, 0))) for e in es}
    X0 = [x for x in range(0, B, p**(2*s)) if B <= 2 * x and x % (b - 1) == r]
    pass0 = sum(1 for x in X0 for y in Y if JoinPasses(b, x, y))
    print(f'   same columns at h=0: windows missing E for {len(e0)} of {len(es)}; distinct (E,W) labels {len(labels0)}; '
          f'h=0 rows in class r: {len(X0)}, passing pairs with these columns {pass0} of {len(X0)*len(Y)}')
    # instance of from_counts (only meaningful when every shift was examined)
    if hlim is None:
        S = [e for e in adm if Lmin[e] and Lmin[e] > 0]
        print(f'  from_counts: eta with >= 1 row at EVERY shift: {len(S)}; L = min rows = {min((Lmin[e] for e in S), default=0)}')
        if S:
            L = min(Lmin[e] for e in S)
            # columns: shift maximising good members of S, then largest label fibre (as Pick.columns), then rows of a representative
            gc = {}
            for h in range(p**s):
                gc[h] = [e for e in S if not (Em[e] & bm(win_formula(b, p, Q, s, e, h)))]
            hstar = max(range(p**s), key=lambda h: len(gc[h]))
            lab = collections.defaultdict(list)
            for e in gc[hstar]:
                lab[((Q**s*e) % (b - 1), Em[e], bm(win_formula(b, p, Q, s, e, hstar)))].append(e)
            T = max(lab.values(), key=len); a = T[0]
            ra = (-(Q**s*a)) % (b - 1); forb = Em[a] | bm(win_formula(b, p, Q, s, a, hstar))
            U = [x for (x, m) in R[hstar].get(ra, []) if not (m & forb)]
            byk = collections.defaultdict(list)
            for x in U: byk[frozenset(common(b, x, s))].append(x)
            Kz, Xs = max(byk.items(), key=lambda kv: len(kv[1]))
            Ys = [Q**s * e for e in T]
            E = [d for d in range(b) if Em[a] >> d & 1]; W = win_formula(b, p, Q, s, a, hstar)
            print(f'   h*={hstar} |T|={len(T)} |U|={len(U)} |X|={len(Xs)} |Y|={len(Ys)} keys={len(byk)}')
            print(f'   (6) checks: L <= 2^b|X|: {L <= 2**b * len(Xs)};  |S|k^s <= p^s*b*4^b*|Y|: {len(S)*k**s <= p**s * b * 4**b * len(Ys)};'
                  f' |S|k^s/p^s = {len(S)*k**s/p**s:.2f}, |Y| = {len(Ys)}')
            print('   pinned check:', verify_product(b, s, Xs, Ys, sorted(Kz), E, sorted(set(W)), ra, (Q**s*a) % (b - 1)))
            # every hypothesis of row(...) for every x of U, by the pinned/Join definitions
            okrow = all((x - p**s*hstar) % p**(2*s) == 0 and B <= 2*x < 2*B and (x + Q**s*a) % (b - 1) == 0 and
                        len(set(leftWord(b, x, s))) == 2*s and not (set(leftWord(b, x, s)) & (set(E) | set(W))) for x in U)
            print('   row() hypotheses hold on U for (h*, a):', okrow)
    memcheck()

if __name__ == '__main__' and sys.argv[1] == 'product':
    part_product()
