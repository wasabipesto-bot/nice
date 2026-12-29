# Referee B's own checks of Theorem D (W3/C4-FW.md), written from the pinned definitions in
# Z12/src-df752ab/conjectures/lean/NicenessConjectures/{Basic,Statements}.lean. Nothing is taken from the
# author's scripts. Usage: python3 -I refb_check.py p Q seed [reps]
# Base b = p*Q with 10 | b; s = rootLen(b)/2 and the window are the PINNED ones (not a free s).
import sys, random

# ---------- pinned definitions, transcribed ----------
_pw = {}
def pw(b, e):
    k = (b, e)
    if k not in _pw:
        _pw[k] = b ** e
    return _pw[k]

def todig(x, b, n):            # n low base-b digits of x, least significant first (zeros included)
    if n <= 48:
        out = []
        for _ in range(n):
            x, r = divmod(x, b); out.append(r)
        return out
    h = n // 2
    hi, lo = divmod(x, pw(b, h))
    return todig(lo, b, h) + todig(hi, b, n - h)

def natlen(b, x):              # len b x = (Nat.digits b x).length
    if x == 0:
        return 0
    n = 1
    while pw(b, n) <= x:
        n *= 2
    lo, hi = n // 2, n         # b^lo <= x < b^hi (lo may be 0)
    while hi - lo > 1:
        m = (lo + hi) // 2
        if pw(b, m) <= x: lo = m
        else: hi = m
    return hi

def natdigits(b, x):           # Nat.digits b x
    return todig(x, b, natlen(b, x))

def rootLen(b): return (b + 3) // 5
def dig(b, x, i): return x // pw(b, i) % b
def lowDigits(b, x, k): return todig(x % pw(b, k), b, k)

def commonTop(b, u, v, k):
    if natlen(b, u) != natlen(b, v):
        return []
    du, dv = natdigits(b, u)[::-1], natdigits(b, v)[::-1]
    out = []
    for a, c in zip(du, dv):
        if a != c: break
        out.append(a)
    return out[:k]

def forcedDigits(b, x, y):
    s = rootLen(b) // 2; B = pw(b, s); n = x * B + y
    return (lowDigits(b, n**2, s) + lowDigits(b, n**3, s)
            + commonTop(b, (x*B)**2, (x*B + B - 1)**2, s) + commonTop(b, (x*B)**3, (x*B + B - 1)**3, s))

def joinWindow(b, x, y):
    s = rootLen(b) // 2; n = x * pw(b, s) + y
    return todig(n**3 // pw(b, rootLen(b)) % pw(b, s), b, s)   # = [dig b (n^3) (L+i) | i < s]

def inA(b, n):                 # A b = sieveRoots b 2 3: length condition and digit-sum condition
    rb = (b - 2) // 5 + 1
    if not n < pw(b, rb): return False
    if natlen(b, n**2) + natlen(b, n**3) != b: return False
    return (n**2 + n**3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)

def JoinPasses(b, x, y, parts=False):
    s = rootLen(b) // 2
    f = forcedDigits(b, x, y); w = set(joinWindow(b, x, y))
    c = (inA(b, x * pw(b, s) + y), len(set(f)) == len(f), all(d not in w for d in f))
    return c if parts else all(c)

# ---------- the instance ----------
p, Q, seed = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
reps = int(sys.argv[4]) if len(sys.argv) > 4 else 2
rng = random.Random(seed)
b = p * Q; assert b % 10 == 0 and Q % p != 0
L = rootLen(b); s = L // 2; B = pw(b, s); assert L == 2 * s
dl = 0
while Q**dl * p**(3*dl) < b * p**(2*s): dl += 1
k = s - dl; M = p**(2*s) * Q**(2*dl); P2, QD = p**(2*s), Q**(2*dl)
ineq = dict(least_delta=dl, three_d_lt_s=3*dl < s, two_k_ge_s=2*k >= s, zoneL=s - 3*dl)
print(f"p={p} Q={Q} b={b} L={L} s={s} delta={dl} k={k} {ineq}", flush=True)
assert 3*dl < s and 2*k >= s

def crt(a, m, c, n):
    return (a + m * ((c - a) * pow(m, -1, n) % n)) % (m * n)

def setd(v, depth, z):         # set base-p digit of v at depth to z
    q = pw(p, depth)
    return v - (v // q % p) * q + z * q

def window_of(h, y, t=None, r=None):   # pinned window for x in the progression x = h (mod M), in the band
    x = x_of(h, r, t)
    return joinWindow(b, x, y), x

def x_of(h, r, t=None):
    m = M * (b - 1)
    x0 = crt(h % M, M, (-r) % (b - 1), b - 1) if r is not None else h % M
    step = m if r is not None else M
    jlo = -(-(B // 2 - x0) // step); jhi = (199 * B // 200 - x0) // step
    assert jhi > jlo
    j = rng.randrange(jlo, jhi) if t is None else jlo + t
    x = x0 + j * step
    assert B // 2 <= x < 199 * B // 200
    return x

def E_of(y): return lowDigits(b, y**2, s) + lowDigits(b, y**3, s)

fails = {}
def chk(name, ok):
    fails.setdefault(name, [0, 0]); fails[name][0] += 1; fails[name][1] += (not ok)

# toy public data: d markers, background Z, T the rest (sizes chosen so a plain random walk finds clean low words;
# the prefix trial is NOT simulated)
for rep in range(reps):
    perm = list(range(b)); rng.shuffle(perm)
    d = 10; zsz = b // 50   # toy: small Z (the prefix is not simulated) so the plain walk survives
    Mk = perm[:d]; Zs = set(perm[d:d + zsz]); T = set(perm[d + zsz:])
    r = rng.randrange(b - 1)
    # step (1'): low-word walk on eta' mod p^s for y' = Q^s eta' (C4.44 sec. 2 shape: start 2 mod p,
    # each depth one child among p, both new letters distinct, nonzero, in T u V; V letters at random slots)
    # toy simplification: marker letters may sit in any slot; the vector V is then E(y) & markers (post hoc)
    allowedL = T | set(Mk)
    for attempt in range(2000):
        et, used, ok = rng.randrange(1, p), set(), True
        y0 = Q**s * et
        first = [dig(b, y0**2, 0), dig(b, y0**3, 0)]
        if len(set(first)) < 2 or 0 in first or not set(first) <= allowedL: continue
        used |= set(first)
        for i in range(1, s):
            cands = []
            for t_ in range(p):
                e2 = et + pw(p, i) * t_; yy = Q**s * e2
                a2, a3 = dig(b, yy**2, i), dig(b, yy**3, i)
                if a2 != a3 and 0 not in (a2, a3) and not ({a2, a3} & used) and {a2, a3} <= allowedL:
                    cands.append((e2, a2, a3))
            if not cands: ok = False; break
            et, a2, a3 = rng.choice(cands); used |= {a2, a3}
        if ok: break
    else:
        print("step (1') failed; toy data too tight"); sys.exit(1)
    V = set(Mk) & used; Uo = set(Mk) - V
    U = set(rng.sample(sorted(Uo), 2)) if rng.random() < .5 or not V else set(rng.sample(sorted(Uo), 1)) | {min(V)}
    etap = et % pw(p, s); E1 = E_of(Q**s * etap)
    assert len(set(E1)) == 2*s and V <= set(E1) <= T | V
    T0 = T - set(E1)
    bins_ok = all(any((c + Q*j) in T0 for j in range(p)) for c in range(Q))
    # SUF+ steps (2)-(4), h uniform mod M
    h = rng.randrange(M); hp = h % P2
    a = (Q**dl * etap) % pw(p, s)
    e = a + pw(p, s) * rng.randrange(pw(p, s))
    for i in range(s - 3*dl):
        rows = []
        for z in range(p):
            ez = setd(e, 2*s + i, z)
            # a random completion above depth 2s+i, a random h_Q and random top digits of h_p: digit i must not move
            ws = []
            for _ in range(2):
                comp = ez + pw(p, 2*s + i + 1) * rng.randrange(pw(p, s - 3*dl - i))
                hh = crt(hp % pw(p, 2*s - 3*dl) + pw(p, 2*s - 3*dl) * rng.randrange(pw(p, 3*dl)), P2, rng.randrange(QD), QD)
                ws.append(window_of(hh, Q**k * comp, r=r)[0])
            chk('D3 digit i is a function of (e, h_p mod p^(2s-3d))', ws[0][:i+1] == ws[1][:i+1])
            rows.append(ws[0])
        chk('D3 digits below i fixed over z', all(rw[:i] == rows[0][:i] for rw in rows))
        chk('D3 digit i keeps its residue mod Q', len({rw[i] % Q for rw in rows}) == 1)
        chk('D3 digit i runs over a whole bin (p distinct)', len({rw[i] for rw in rows}) == p)
        # mutant: depth 2s+i+1 instead of 2s+i must NOT sweep digit i
        mrows = [window_of(h, Q**k * setd(e, 2*s + i + 1, z), r=r)[0][i] for z in range(p)]
        chk('MUTANT depth 2s+i+1 sweeps (must FAIL)', len(set(mrows)) == p)
        good = [z for z in range(p) if rows[z][i] in T0]
        if not good:
            chk('D3 step (3) has a child', False); break
        e = setd(e, 2*s + i, rng.choice(good))
    # step (4)
    u = 0
    while (Q**k * (e + pw(p, 3*s - 3*dl) * u) - r) % (b - 1): u += 1
    eta = e + pw(p, 3*s - 3*dl) * u; y = Q**k * eta
    chk('D5 u < b-1', u < b - 1); chk('D5 eta < p^s Q^d', eta < pw(p, s) * Q**dl); chk('D5 y < B', y < B)
    chk('D5 p does not divide eta', eta % p != 0); chk('(2) y = r mod b-1', (y - r) % (b - 1) == 0)
    chk('D2 E(Q^k eta) = E(Q^s eta\') as ordered lists', E_of(y) == E1)
    chk('MUTANT D2 without the factor Q^d (must FAIL)', E_of(Q**k * ((e - a + etap) )) == E1)
    # item 7 / D1: window independent of t (direct, pinned), and the mutant modulus p^(2s) Q^(2d-1)
    w0, x0 = window_of(h, y, t=0, r=r)
    for t_ in (1, 5, 17):
        chk('D1 window independent of t', window_of(h, y, t=t_, r=r)[0] == w0)
    xm = x0 + p**(2*s) * Q**(2*dl - 1) * (b - 1)
    chk('MUTANT modulus Q^(2d-1) keeps window (must FAIL)', joinWindow(b, xm, y) == w0)
    chk('zone L of the output in T\\E (pinned window)', all(c in T0 for c in w0[:s - 3*dl]))
    # D4: each zone-T position swept by the h_p digit at depth 2s-3d+j, bins of ALL digits fixed
    hq = h % QD; base = w0
    for j in range(3*dl):
        i = s - 3*dl + j
        rows = []
        for z in range(p):
            hz = crt(setd(hp, 2*s - 3*dl + j, z), P2, hq, QD)
            rows.append(window_of(hz, y, t=0, r=r)[0])
        chk('D4 digits below i fixed', all(rw[:i] == rows[0][:i] for rw in rows))
        chk('D4 report wording: residues mod Q of ALL s digits fixed', all([c % Q for c in rw] == [c % Q for c in rows[0]] for rw in rows))
        Wv = [sum(c * pw(b, m) for m, c in enumerate(rw)) % Q**s for rw in rows]
        chk('D4 W mod Q^s fixed', len(set(Wv)) == 1)
        chk('D4 digit i keeps its residue mod Q', len({rw[i] % Q for rw in rows}) == 1)
        chk('D4 digit i runs over a whole bin', len({rw[i] for rw in rows}) == p)
        if j < 3:   # mutant: vary h_Q instead -> bins must move somewhere
            rowsq = [window_of(crt(hp, P2, rng.randrange(QD), QD), y, t=0, r=r)[0] for _ in range(3)]
            chk('MUTANT h_Q change keeps all bins (must FAIL)',
                all([c % Q for c in rw] == [c % Q for c in rowsq[0]] for rw in rowsq))
    # referee's FIRST.md claim: top block T_v mod Q^d is fixed by the read data (unread: h_Q and top 3d digits of h_p)
    def Tv(wl):
        return sum(c * pw(b, m) for m, c in enumerate(wl[s - 3*dl:]))
    tvs = []
    for _ in range(4):
        hh = crt(hp % pw(p, 2*s - 3*dl) + pw(p, 2*s - 3*dl) * rng.randrange(pw(p, 3*dl)), P2, rng.randrange(QD), QD)
        tvs.append(Tv(window_of(hh, y, t=0, r=r)[0]) % Q**dl)
    chk('FIRST T_v mod Q^d fixed under the unread shift', len(set(tvs)) == 1)
    # test-only completion of zone T: choose the top h_p digits greedily (NOT part of the trial) -> full window
    hpc = hp; okT = True
    for j in range(3*dl):
        i = s - 3*dl + j
        cand = [z for z in range(p)
                if window_of(crt(setd(hpc, 2*s - 3*dl + j, z), P2, hq, QD), y, t=0, r=r)[0][i] in T0]
        if not cand: okT = False; break
        hpc = setd(hpc, 2*s - 3*dl + j, rng.choice(cand))
    hc = crt(hpc, P2, hq, QD)
    wf, xf = window_of(hc, y, t=3, r=r)
    full = okT and all(c in T0 for c in wf)
    chk('test completion: whole window in T\\E(y)', full)
    jp = JoinPasses(b, xf, y, parts=True)
    Dx = forcedDigits(b, xf, y)[2*s:]
    chk('pinned: n in A_b', jp[0])
    chk('pinned: E(y) part of forcedDigits has no repeat', len(set(forcedDigits(b, xf, y)[:2*s])) == 2*s)
    chk('pinned: window misses E(y)', all(c not in set(wf) for c in E1))
    print(f"rep {rep}: bins_ok={bins_ok} u={u} |T0|={len(T0)} full={full} JoinPasses parts={jp} "
          f"|D(x)|={len(Dx)} distinct(D(x))={len(set(Dx))} D(x) meets window={len(set(Dx) & set(wf))}", flush=True)

for kname, (n, f) in fails.items():
    print(f"{kname}: {n} checks, {f} false")
