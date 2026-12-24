# gen63.py (builder F, round 7, leg 4): OUR generator of the rows at M = 10^9 (copy of builder D's gen69.py,
# round 6; changes: the side conditions SideOK stay at M16 = 16e6, the costs Z0, T = fM - 1, S, b0 and the
# elimination bound use MC = 10^9; design DESIGN-ROUND7.md 2.1).
#
# Original header (gen69.py):
#
# Derived from referee A's contrib-checks/pr102/A/ledger.py (our program's code), rewritten so that every number
# it emits is produced by EXACTLY the integer operations of the Lean checker `R6Check69` (Mathlib-free): the
# coefficient tables are the checker's `coefU` (R6Enc) rounded up to the grid DS = 2^64, square roots, fourth and
# sixth roots and log2 are integer certificates, and every rational is exact (fractions.Fraction). Nothing here
# carries logical weight: Lean re-checks every number. Input: choices.txt (the contributor's DATA, read only).
#
# usage: python3 gen69.py CHOICES OUTDIR [lo hi]      (rows lo..hi-1; default all)
#   writes OUTDIR/rows.json (one JSON object per row) and OUTDIR/summary.txt
import sys, json
from fractions import Fraction as Fr
from math import gcd, isqrt, lcm

sys.set_int_max_str_digits(0)

M16 = 16000000        # SideOK (PG (3)) stays at 16e6
MC = 1000000000       # the cost bound M9
DS = 1 << 64            # the grid of R6Enc (Enc.D)
NIDX = 4096
I = 32
QMAX = 2 * I * I
PILO, PIHI, PIDEN = 314159265358979323846, 314159265358979323847, 10 ** 20
LOGM = 256              # log2 certificates a/256

def cdiv(a, b):
    return -((-a) // b)

# ---------- R6Enc.coefU, mirrored operation by operation ----------
FACT = [51090942171709440000, 8515157028618240000, 425757851430912000, 10137091700736000, 140792940288000,
        1279935820800, 8204716800, 39070080, 143640, 420, 1]
def pe8(n):
    return sum(FACT[i] * DS ** (20 - 2 * i) * n ** (2 * i + 1) for i in (0, 2, 4, 6, 8))
def pe10(n):
    return pe8(n) + n ** 21
def po(n):
    return sum(FACT[i] * DS ** (20 - 2 * i) * n ** (2 * i + 1) for i in (1, 3, 5, 7, 9))
SDEN = FACT[0] * DS ** 20
def redN(m, b):
    return b - m if b < 2 * m else m
def xLo(m, b):
    return (PILO * m * DS) // (PIDEN * b)
def xHi(m, b):
    return cdiv(PIHI * m * DS, PIDEN * b)
def sinHiX(l, h):
    return cdiv(max(pe10(h) - po(l), 0), SDEN)
def absSinHiN(a, b):
    m = redN(a % b, b)
    return sinHiX(xLo(m, b), xHi(m, b))
def coefU(wn, wd, hn, hd, j):          # scale DS^2
    return cdiv(absSinHiN(wn * j, wd) * absSinHiN(hn * j, hd) * hd * (PIDEN * PIDEN),
                PILO * PILO * hn * (j * j))

_tab = {}
def table(fr_w, fr_h):
    """xt[j] = ceil(coefU(j) / DS), j = 1..4096 (index 0 unused, 0)"""
    key = (fr_w, fr_h)
    if key not in _tab:
        wn, wd, hn, hd = fr_w.numerator, fr_w.denominator, fr_h.numerator, fr_h.denominator
        _tab[key] = [0] + [cdiv(coefU(wn, wd, hn, hd, j), DS) for j in range(1, NIDX + 1)]
    return _tab[key]

# ---------- certificates ----------
def isqrt_up(n):
    r = isqrt(n)
    return r if r * r >= n else r + 1
def iroot_floor(n, k):
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + k - 1) // k)
    while True:
        y = ((k - 1) * x + n // x ** (k - 1)) // k
        if y >= x:
            break
        x = y
    while x ** k > n:
        x -= 1
    while (x + 1) ** k <= n:
        x += 1
    return x
def iroot_up(n, k):
    r = iroot_floor(n, k)
    return r if r ** k >= n else r + 1
def logup(x):          # least a with x^256 <= 2^a (x >= 1 integer)
    return (x ** LOGM - 1).bit_length()
def loglo(x):          # largest a with 2^a <= x^256
    return (x ** LOGM).bit_length() - 1

SQ = [0] + [isqrt_up(j * DS * DS) for j in range(1, NIDX + 1)]       # >= sqrt(j) * DS

def primes_upto(n):
    fl = [1] * (n + 1); ps = []
    for p in range(2, n + 1):
        if fl[p]:
            ps.append(p)
            for q in range(p * p, n + 1, p):
                fl[q] = 0
    return ps
PRIMES = primes_upto(QMAX)
def minfac(q):
    for p in PRIMES:
        if q % p == 0:
            return p
def is_pp(q):
    p = minfac(q)
    while q % p == 0:
        q //= p
    return q == 1
PP = [q for q in range(2, QMAX + 1) if is_pp(q) and q % 5 != 0]          # ascending
LP = {p: logup(p) for p in PRIMES}                                         # log2 p <= LP[p]/256

PRIM = [(L, N) for L in range(1, I + 1) for N in range(1, I + 1) if gcd(L, N) == 1]
DIRS = []                     # canonical box directions: (L, n), both signs, in PRIM order
for (L, N) in PRIM:
    DIRS.append((L, N)); DIRS.append((L, -N))
PIDX = {LN: i for i, LN in enumerate(PRIM)}

def class_data():
    """per q in PP: (sorted list of (v, dir index) over classed directions, non-singleton groups as PRIM indices)"""
    out = []
    for q in PP:
        p = minfac(q)
        ent = []
        for di, (L, n) in enumerate(DIRS):
            if L % p == 0 or n % p == 0:
                continue
            v = (-L * pow(n, -1, q)) % q
            assert (L + n * v) % q == 0
            ent.append((v, di))
        ent.sort()
        groups = []; gv = []
        i = 0
        while i < len(ent):
            j = i
            while j < len(ent) and ent[j][0] == ent[i][0]:
                j += 1
            if j - i >= 2:
                groups.append([PIDX[(DIRS[di][0], abs(DIRS[di][1]))] for _, di in ent[i:j]]); gv.append(ent[i][0])
            i = j
        out.append((q, ent, groups, gv))
    return out

PIL2 = Fr(PIDEN * PIDEN, PILO * PILO)      # >= 1/pi^2
def tsub(a, b):
    return a - b if a > b else 0

# ---------- one row ----------
def row(g, d, Q, t, wq, pq, cq):
    w = g * Fr(wq, 10000); p = Fr(pq, 10000); c = Fr(cq, 10000)
    h = g * Fr(99999, 1000000) - w
    a = (1 - p - c) / g - Fr(1, 100000)
    f = min(Fr(49999, 1000000) / Q, a / t, (a - (1 - Fr(99999, 1000000) * t) / (2 * Q)) / (2 * t))
    alpha = Fr(1, 10) - 2 * Q * f - Fr(9, M16)
    side = [2 < f * M16, 0 < alpha, w + h < g * (Fr(1, 10) - Fr(5, M16)), 0 < h, h <= w, 0 < c, c <= p,
            w + h < 1, p + c < 1, f * Q < Fr(1, 20),
            g * (max(Fr(0), 1 - alpha * t) / (2 * Q) + Fr(t, 2 * M16) + t * f) + Fr(2 * g, M16) < 1 - p - c]
    B = gcd(Q, t); em = lcm(d, B); ep = gcd(d * B * B, g * Q * t)
    Z0 = MC // ep
    T = f * MC - 1
    # S >= sqrt(M/em)/T  <=>  (S*T)^2 >= M/em ;  S = SN/DS
    q1 = Fr(MC * DS * DS, em) / (T * T)
    SN = isqrt_up(cdiv(q1.numerator, q1.denominator))
    q2 = Fr(DS * DS) / (16 * T)
    bN = isqrt_up(cdiv(q2.numerator, q2.denominator))
    assert bN < SN
    sN = SN - bN
    iZ = isqrt_up(cdiv(DS * DS, Z0))
    A1 = iroot_up(cdiv(DS ** 4, Z0), 4)
    V3 = iroot_up(cdiv(DS ** 6 * I ** 3, 4 * Z0 * Z0), 6)
    lZ = logup(Z0)
    x = table(w, h); y = table(p, c)
    # chords
    dirs = []
    for (L, N) in PRIM:
        K = min(I // L, I // N)
        cP = iroot_up(cdiv((L * L + N * N) * DS ** 4, Z0), 4)
        ua = loglo(Z0 * (L * L + N * N))
        B0 = 0; E0 = 0
        for k in range(1, K + 1):
            wt = 2 * x[k * N] * y[k * L]
            B0 += wt * tsub(SQ[k] * iZ, sN * DS)
            E0 += wt * tsub(SQ[k] * cP, sN * DS)
        BN_ = cdiv(B0, DS ** 3)
        num = 512 * E0 - 512 * BN_ * DS ** 3
        CN = cdiv(num, ua * DS ** 3) if num > 0 else 0
        assert 512 * E0 <= (512 * BN_ + CN * ua) * DS ** 3 and ua > 0
        dirs.append(dict(L=L, N=N, B=BN_, C=CN, ua=ua, cP=cP))
    slopes = {(e['L'], e['N']): e['C'] for e in dirs}
    big = max(slopes.values())
    # classes (both signs)
    Hraw = []
    for q in PP:
        pr = minfac(q)
        cls = {}
        for (L, N), C in slopes.items():
            if L % pr and N % pr:
                u1 = (-L * pow(N, -1, q)) % q; u2 = (L * pow(N, -1, q)) % q
                cls[u1] = cls.get(u1, 0) + C
                cls[u2] = cls.get(u2, 0) + C
        Hraw.append(max(cls.values()) if cls else 0)
    def bill(th):
        return Fr(th, DS) * Fr(lZ, LOGM) + sum(Fr(tsub(Hq, th), DS) * Fr(LP[minfac(q)], LOGM)
                                               for q, Hq in zip(PP, Hraw))
    cands = [big] + [Hq for Hq in Hraw if Hq > big]
    th = min(cands, key=bill)
    H = [max(Hq, th) for Hq in Hraw]
    # sums (all exact rationals from the rounded tables)
    def sums(tb, hh):
        s1 = 2 * Fr(sum(tb[1:]), DS) + 2 * PIL2 / (hh * NIDX)
        hs = 2 * Fr(sum(tb[j] * SQ[j] for j in range(1, NIDX + 1)), DS * DS) + 4 * PIL2 / (hh * 64)
        return s1, hs
    Ux, Hx = sums(x, h); Vy, Ky = sums(y, c)
    S = Fr(SN, DS); b0 = Fr(bN, DS); s = Fr(sN, DS)
    base = S * ((w + Ux) * (p + Vy) - w * p)
    def axs(tb, hh):
        tot = sum(tb[j] * tsub(SQ[j] * iZ, sN * DS) for j in range(1, NIDX + 1))
        return 2 * Fr(tot, DS ** 3) + 4 * PIL2 / (hh * 64) * Fr(iZ, DS)
    axis = p * axs(x, h) + w * axs(y, c)
    joint = 2 * Fr(sum(e['B'] for e in dirs), DS) + Fr(th, DS) * Fr(lZ, LOGM) + \
        sum(Fr(tsub(Hq, th), DS) * Fr(LP[minfac(q)], LOGM) for q, Hq in zip(PP, H))
    def blocks(tb, hh):
        U = 0; Hm = 0
        for st in range(I + 1, NIDX + 1, I):
            U += max(tb[st:st + I])
            Hm += max(tb[j] * SQ[j] for j in range(st, st + I))
        BM = Fr(U, DS) + PIL2 / hh * (Fr(1, NIDX * NIDX) + Fr(1, I * NIDX))
        BMs = Fr(Hm, DS * DS) + PIL2 / hh * (Fr(1, 64 * NIDX) + Fr(2, I * 64))
        up = 2 * Fr(sum(tb[I + 1:]), DS) + 2 * PIL2 / (hh * NIDX)
        return BM, BMs, up
    BMx, BMsx, upx = blocks(x, h); BMy, BMsy, upy = blocks(y, c)
    A1f = Fr(A1, DS); V3f = Fr(V3, DS)
    tail = (2 * A1f * (2 * BMx * Ky + 2 * BMsx * Vy) + V3f * upx * Vy) + \
           (2 * A1f * (2 * BMy * Hx + 2 * BMsy * Ux) + V3f * upy * Ux)
    tailN = cdiv(tail.numerator * DS, tail.denominator)
    rest = w * p - base - axis - joint - Fr(tailN, DS)
    muN = (rest.numerator * DS) // rest.denominator - 1 if rest > 0 else 0
    mu = Fr(muN, DS)
    # lines
    outside = 10 * Fr(PIDEN ** 3, PILO ** 3) / (3 * min(h, c) * 33 * 33)
    caps = []
    for (L, N) in PRIM:
        ser = Fr(sum(SQ[k] * x[k * N] * y[k * L] for k in range(1, 65)), DS ** 3) + \
            4 * Fr(PIDEN ** 4, PILO ** 4) / (5 * h * c * (L * N) ** 2 * 64 * 64 * 8)
        V = 2 * ser
        cap = int((V * V) / (mu * mu)) if mu > 0 else 0       # floor(V^2/mu^2): V^2 < mu^2 (cap+1)
        caps.append(cap)
    # elimination
    surv = []
    for i, (L, N) in enumerate(PRIM):
        for n in (N, -N):
            poly = L ** 3 * t * t + g * n ** 3 * Q * Q
            if not (poly != 0 and ep * caps[i] * abs(poly) < MC):
                surv.append((L, n))
    for i, e in enumerate(dirs):
        e['cap'] = caps[i]
    return dict(g=g, d=d, Q=Q, t=t, prm=(wq, pq, cq),
                w=(w.numerator, w.denominator), h=(h.numerator, h.denominator), p=(p.numerator, p.denominator),
                c=(c.numerator, c.denominator), f=(f.numerator, f.denominator),
                S=SN, b0=bN, mu=muN, th=th, tailUb=tailN, iZ=iZ, A1=A1, V3=V3, lZ=lZ, Z0=Z0, ep=ep, em=em,
                dirs=dirs, H=H, surv=surv,
                side=all(side), muf=float(rest), outside_ok=mu > outside, outside_margin=float(mu - outside),
                parts=[float(base), float(axis), float(joint), float(tail)], maxCbits=max(e['C'] for e in dirs).bit_length(),
                maxcap=max(caps))

if __name__ == '__main__':
    rows = [tuple(map(int, l.split())) for l in open(sys.argv[1]) if l.strip()]
    out = sys.argv[2]
    lo, hi = (int(sys.argv[3]), int(sys.argv[4])) if len(sys.argv) > 4 else (0, len(rows))
    with open(out + '/rows.json', 'w') as fj, open(out + '/summary.txt', 'w') as fs:
        for k in range(lo, hi):
            r = row(*rows[k])
            fj.write(json.dumps(r) + '\n')
            fs.write('%d %s side=%s mu=%.9f out_ok=%s out_m=%.6f parts=%s Cbits=%d maxcap=%d surv=%s\n' % (
                k, rows[k], r['side'], r['muf'], r['outside_ok'], r['outside_margin'],
                ['%.6f' % v for v in r['parts']], r['maxCbits'], r['maxcap'], r['surv']))
            fs.flush()
