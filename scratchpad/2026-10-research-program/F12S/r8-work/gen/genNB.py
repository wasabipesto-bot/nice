# genNB.py (builder H, round 8, track N, leg N5): OUR generator of the seven NB rows (C12.66).
#
# Written from NB's text (contrib/lumen/nonunit-box/PROOF.md §§1-5; price.py, cap.py READ, never run) and from round 6's
# gen69.py (builder D). Every number it emits is produced by exactly the integer operations of the Lean checker
# `R8NCheck` (Mathlib-free): the address table is R6Enc's `coefU` rounded up to the grid DS = 2^64, the cell table is
# the envelope ceil(Yc/i^2) with Yc >= DS/(2 pi^2 a^2), square/fourth/sixth roots and log2 are integer certificates,
# rationals are exact (fractions.Fraction). Nothing here carries logical weight: Lean re-checks every number.
#
# usage: python3 genNB.py OUTDIR [k ...]     (rows k of ROWS; default all)
#   writes OUTDIR/rowNB_<g>_<d>.json and OUTDIR/summaryNB.txt; with --classes also OUTDIR/classesNB.json
import sys, json
from fractions import Fraction as Fr
from math import gcd, isqrt

sys.set_int_max_str_digits(0)

M = 16000000
DS = 1 << 64
NIDX = 4096
I = 64
QMAX = 2 * I * I
T0 = M // 20 - 3                     # 799997 = M/20 - 3 exactly
A_NUM, A_DEN = 7999999, 16000000     # a = 1/2 - 1/M
AQ = Fr(A_NUM, A_DEN)
Y0 = 2 * AQ / 3
PILO, PIHI, PIDEN = 314159265358979323846, 314159265358979323847, 10 ** 20
LOGM = 256
ROWS = [(3, 3), (4, 4), (4, 8), (7, 7), (8, 8), (9, 9), (9, 27)]

def cdiv(a, b):
    return -((-a) // b)
def tsub(a, b):
    return a - b if a > b else 0

# ---------- R6Enc.coefU, operation by operation (copied from gen69.py) ----------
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
def coefU(wn, wd, hn, hd, j):
    return cdiv(absSinHiN(wn * j, wd) * absSinHiN(hn * j, hd) * hd * (PIDEN * PIDEN),
                PILO * PILO * hn * (j * j))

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
def logup(x):
    return (x ** LOGM - 1).bit_length()
def loglo(x):
    return (x ** LOGM).bit_length() - 1

SQ = [0] + [isqrt_up(j * DS * DS) for j in range(1, NIDX + 1)]

# Yc >= DS / (2 pi^2 a^2): DS*PIDEN^2*A_DEN^2 <= Yc*2*PILO^2*A_NUM^2
YC = cdiv(DS * PIDEN ** 2 * A_DEN ** 2, 2 * PILO ** 2 * A_NUM ** 2)
YT = [0] + [cdiv(YC, i * i) for i in range(1, NIDX + 1)]

def primes_upto(n):
    fl = [1] * (n + 1); ps = []
    for p in range(2, n + 1):
        if fl[p]:
            ps.append(p)
            for q in range(p * p, n + 1, p):
                fl[q] = 0
    return ps
PRIMES = primes_upto(QMAX)
MINF = {}
def minfac(q):
    if q not in MINF:
        for p in PRIMES:
            if q % p == 0:
                MINF[q] = p; break
    return MINF[q]
def is_pp(q):
    p = minfac(q)
    while q % p == 0:
        q //= p
    return q == 1
PP = [q for q in range(2, QMAX + 1) if is_pp(q) and q % 5 != 0]
LP = {p: logup(p) for p in PRIMES}

PRIM = [(L, N) for L in range(1, I + 1) for N in range(1, I + 1) if gcd(L, N) == 1]
PIDX = {LN: i for i, LN in enumerate(PRIM)}

_tab = {}
def xtable(w, h):
    key = (w, h)
    if key not in _tab:
        wn, wd, hn, hd = w.numerator, w.denominator, h.numerator, h.denominator
        _tab[key] = [0] + [cdiv(coefU(wn, wd, hn, hd, j), DS) for j in range(1, NIDX + 1)]
    return _tab[key]

PIL2 = Fr(PIDEN * PIDEN, PILO * PILO)      # >= 1/pi^2

def tabsums(tb, K):
    """the checker's upper values from one table with envelope K/j^2 beyond 4096"""
    mass = 2 * Fr(sum(tb[1:]), DS) + 2 * K / NIDX
    mom = 2 * Fr(sum(tb[j] * SQ[j] for j in range(1, NIDX + 1)), DS * DS) + 4 * K / 64
    U = 0; Hm = 0
    for st in range(I + 1, NIDX + 1, I):
        U += max(tb[st:st + I])
        Hm += max(tb[j] * SQ[j] for j in range(st, st + I))
    bm = Fr(U, DS) + K / (64 * 4033)
    bms = Fr(Hm, DS * DS) + K / 2032
    up = 2 * Fr(sum(tb[I + 1:]), DS) + 2 * K / NIDX
    return mass, mom, bm, bms, up

def row(g, d):
    w = Fr(76 * g, 1000); h = Fr(23999 * g, 1000000)
    side = [0 < h, h <= w, w + h < g * Fr(1599995, M), w + h < 1]
    Z0 = M // d
    SN = isqrt_up(cdiv(Z0 * DS * DS, T0 * T0))
    bN = isqrt_up(cdiv(DS * DS, 16 * T0))
    assert bN < SN and SN * SN * T0 * T0 >= Z0 * DS * DS and 16 * bN * bN * T0 >= DS * DS
    sN = SN - bN
    iZ = isqrt_up(cdiv(DS * DS, Z0))
    A1 = iroot_up(cdiv(DS ** 4, Z0), 4)
    V3 = iroot_up(cdiv(DS ** 6 * I ** 3, 4 * Z0 * Z0), 6)
    lZ = logup(Z0)
    x = xtable(w, h); y = YT
    Kx = PIL2 / h; Ky = Fr(YC, DS)
    dirs = []
    for (L, N) in PRIM:
        K = min(I // L, I // N)
        X = L * L + N * N
        cP = iroot_up(cdiv(X * DS ** 4, Z0), 4)
        ua = loglo(Z0 * X)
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
    slopes = [e['C'] for e in dirs]
    big = max(slopes)
    Hraw = []
    for q in PP:
        pr = minfac(q)
        cls = {}
        for (L, N), C in zip(PRIM, slopes):
            if L % pr and N % pr:
                iv = pow(N, -1, q)
                u1 = (-L * iv) % q; u2 = (L * iv) % q
                cls[u1] = cls.get(u1, 0) + C
                cls[u2] = cls.get(u2, 0) + C
        Hraw.append(max(cls.values()) if cls else 0)
    def bill(th):
        return Fr(th, DS) * Fr(lZ, LOGM) + sum(Fr(tsub(Hq, th), DS) * Fr(LP[minfac(q)], LOGM)
                                               for q, Hq in zip(PP, Hraw))
    cands = [big] + sorted(set(Hq for Hq in Hraw if Hq > big))
    th = min(cands, key=bill)
    H = [max(Hq, th) for Hq in Hraw]
    Ux, Hx, BMx, BMsx, upx = tabsums(x, Kx)
    Vy, Kyy, BMy, BMsy, upy = tabsums(y, Ky)
    S = Fr(SN, DS)
    base = S * (w + Ux - w * Y0)
    def axs(tb, K):
        tot = sum(tb[j] * tsub(SQ[j] * iZ, sN * DS) for j in range(1, NIDX + 1))
        return 2 * Fr(tot, DS ** 3) + 4 * K / 64 * Fr(iZ, DS)
    axis = Y0 * axs(x, Kx) + w * axs(y, Ky)
    axisN = cdiv(axis.numerator * DS, axis.denominator)
    loss = w * ((Y0 - AQ * AQ / g) * Fr(M, 600 * T0) ** 2 +
                2 * g ** 3 * Fr(PIDEN ** 4, PILO ** 4) / (3 * AQ * AQ * 64 ** 3))
    lossN = cdiv(loss.numerator * DS, loss.denominator)
    A1f = Fr(A1, DS); V3f = Fr(V3, DS)
    tail = (2 * A1f * (2 * BMx * Kyy + 2 * BMsx * Vy) + V3f * upx * Vy) + \
           (2 * A1f * (2 * BMy * Hx + 2 * BMsy * Ux) + V3f * upy * Ux)
    tailN = cdiv(tail.numerator * DS, tail.denominator)
    joint = 2 * Fr(sum(e['B'] for e in dirs), DS) + Fr(th, DS) * Fr(lZ, LOGM) + \
        sum(Fr(tsub(Hq, th), DS) * Fr(LP[minfac(q)], LOGM) for q, Hq in zip(PP, H))
    main = w * AQ * AQ / g
    rest = main - base - Fr(lossN + axisN + tailN, DS) - joint
    muN = (rest.numerator * DS) // rest.denominator - 1 if rest > 0 else 0
    mu = Fr(muN, DS)
    far1 = 6 * w * Ky / 4225
    far2 = 2 * Ky * Fr(7, 5) * PIL2 / (h * 4225)
    caps = []
    for (L, N) in PRIM:
        ser = Fr(sum(SQ[k] * x[k * N] * y[k * L] for k in range(1, 65)), DS ** 3) + \
            4 * Ky * Fr(PIDEN, PILO) / (3 * L * L * N * 512)
        V = 2 * ser
        caps.append(int((V * V) / (mu * mu)) if mu > 0 else 0)
    for e, c in zip(dirs, caps):
        e['cap'] = c
    big_caps = [(L, N, c) for (L, N), c in zip(PRIM, caps) if c > 0]
    ppm = lambda v: float(v) * 1e6
    info = dict(main=ppm(main), loss=ppm(Fr(lossN, DS)), base=ppm(base), axis=ppm(Fr(axisN, DS)),
                tail=ppm(Fr(tailN, DS)), joint=ppm(joint), mu=ppm(mu),
                far_ok=bool(far1 < mu and far2 < mu), side=all(side), maxcap=max(caps),
                ncap0=sum(1 for c in caps if c == 0), maxLcap=max((L for L, N, c in big_caps), default=0),
                maxNcap=max((N for L, N, c in big_caps), default=0),
                maxCbits=max(slopes).bit_length(), npeaks=sum(1 for Hq in Hraw if Hq > th))
    return dict(g=g, d=d, wn=w.numerator, wd=w.denominator, hn=h.numerator, hd=h.denominator,
                S=SN, b0=bN, mu=muN, th=th, lossUb=lossN, axisUb=axisN, tailUb=tailN,
                iZ=iZ, A1=A1, V3=V3, lZ=lZ, Z0=Z0, dirs=dirs, H=H, info=info)

def class_stats():
    """membership counts of the shared class certificate (box 64, q <= 8192)"""
    allm = 0; multi = 0; multi_half = 0
    for q in PP:
        p = minfac(q)
        cnt = {}
        for (L, N) in PRIM:
            if L % p == 0 or N % p == 0:
                continue
            iv = pow(N, -1, q)
            for v in ((-L * iv) % q, (L * iv) % q):
                cnt[v] = cnt.get(v, 0) + 1
        allm += sum(cnt.values())
        for v, c in cnt.items():
            if c >= 2:
                multi += c
                if q < 3 or 2 * v <= q:
                    multi_half += c
    return allm, multi, multi_half

if __name__ == '__main__':
    out = sys.argv[1]
    args = sys.argv[2:]
    if args and args[0] == '--classes':
        a, m, mh = class_stats()
        print('prime powers', len(PP), 'directions (L,N>0)', len(PRIM), 'members all', a,
              'in classes >= 2', m, 'halved', mh, flush=True)
        sys.exit(0)
    ks = [int(a) for a in args] if args else range(len(ROWS))
    with open(out + '/summaryNB.txt', 'a') as fs:
        for k in ks:
            g, d = ROWS[k]
            r = row(g, d)
            with open(out + '/rowNB_%d_%d.json' % (g, d), 'w') as fj:
                json.dump(r, fj)
            fs.write('%d %s %s\n' % (k, (g, d), json.dumps(r['info'])))
            fs.flush()
            print(k, (g, d), r['info'], flush=True)
