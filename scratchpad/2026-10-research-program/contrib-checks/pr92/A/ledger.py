"""Referee A, PR 92 (unit-list): own recomputation of the whole ledger of PROOF.md sections 1-7,
in outward-rounded rational interval arithmetic.  Written from the text of PROOF.md (and TL = two-lifts),
not from the contributed scripts.  Usage: python3 -I ledger.py M [section...]
Every quantity Q of the ledger is carried as an interval [lo, hi] containing the exact value of the
expression the proof writes down; the decisions (caps, ratio < 1, resultant < M) use the safe endpoint."""
import sys, subprocess, os
from fractions import Fraction as Fr
from math import isqrt, gcd, lcm

G = 1 << 200
def rd(x):
    x = Fr(x); return Fr((x.numerator * G) // x.denominator, G)
def ru(x):
    x = Fr(x); return Fr(-((-x.numerator * G) // x.denominator), G)

class Iv:
    __slots__ = ('lo', 'hi')
    def __init__(s, lo, hi=None):
        if hi is None: hi = lo
        s.lo = Fr(lo); s.hi = Fr(hi)
        assert s.lo <= s.hi, (s.lo, s.hi)
    @staticmethod
    def c(x): return x if isinstance(x, Iv) else Iv(x)
    def __add__(s, o): o = Iv.c(o); return Iv(rd(s.lo + o.lo), ru(s.hi + o.hi))
    __radd__ = __add__
    def __neg__(s): return Iv(-s.hi, -s.lo)
    def __sub__(s, o): o = Iv.c(o); return Iv(rd(s.lo - o.hi), ru(s.hi - o.lo))
    def __rsub__(s, o): return Iv.c(o) - s
    def __mul__(s, o):
        o = Iv.c(o); p = [s.lo * o.lo, s.lo * o.hi, s.hi * o.lo, s.hi * o.hi]
        return Iv(rd(min(p)), ru(max(p)))
    __rmul__ = __mul__
    def __truediv__(s, o):
        o = Iv.c(o); assert o.lo > 0
        p = [s.lo / o.lo, s.lo / o.hi, s.hi / o.lo, s.hi / o.hi]
        return Iv(rd(min(p)), ru(max(p)))
    def __rtruediv__(s, o): return Iv.c(o) / s
    def __pow__(s, n):
        r = Iv(1)
        for _ in range(n): r = r * s
        return r
    def pos(s): return Iv(max(s.lo, 0), max(s.hi, 0))
    def __repr__(s): return '[%.9f, %.9f]' % (float(s.lo), float(s.hi))

def iroot(n, k):  # floor of n^(1/k), n >= 0 integer
    if n < 2: return n
    x = 1 << ((n.bit_length() + k - 1) // k)
    while True:
        y = ((k - 1) * x + n // x ** (k - 1)) // k
        if y >= x: break
        x = y
    while x ** k > n: x -= 1
    while (x + 1) ** k <= n: x += 1
    return x

def root(v, k):  # k-th root of a nonnegative interval
    v = Iv.c(v); assert v.lo >= 0
    lo = Fr(iroot((v.lo.numerator * G ** k) // v.lo.denominator, k), G)
    n = -((-v.hi.numerator * G ** k) // v.hi.denominator)
    r = iroot(n, k)
    if r ** k < n: r += 1
    return Iv(lo, Fr(r, G))
def sqrt(v): return root(v, 2)

# pi by Machin, alternating partial sums bracket each arctangent
def atan_inv(n, terms):
    return sum(Fr((-1) ** i, (2 * i + 1) * n ** (2 * i + 1)) for i in range(terms))
PI = Iv(16 * atan_inv(5, 40) - 4 * atan_inv(239, 13), 16 * atan_inv(5, 41) - 4 * atan_inv(239, 12))
assert PI.lo < Fr(314159265358979, 10 ** 14) + Fr(1, 10 ** 14) and PI.hi > Fr(314159265358979, 10 ** 14)
assert PI.hi - PI.lo < Fr(1, 10 ** 50)

def _sin_partial(th, nterms, upper):
    # alternating Taylor partial sum of sin at th in [0, 1.6] (terms decrease); directed rounding
    th = Fr(th); th2u = ru(th * th); th2d = rd(th * th)
    tu = ru(th); td = rd(th); s = Fr(0)
    for k in range(nterms):
        if k % 2 == 0: s += tu if upper else td
        else: s -= td if upper else tu
        tu = ru(tu * th2u / ((2 * k + 2) * (2 * k + 3))); td = rd(td * th2d / ((2 * k + 2) * (2 * k + 3)))
    return s
_sc = {}
def sinpi(p, q):
    """|sin(pi p/q)| for integers p, q > 0, as an interval."""
    s = p % q; s = min(s, q - s); g = gcd(s, q); key = (s // g, q // g)
    if key in _sc: return _sc[key]
    f = Fr(s, q)
    if f == 0: r = Iv(0)
    elif f == Fr(1, 2): r = Iv(1)
    else:
        th = PI * f
        hi = Fr(1) if th.hi >= PI.lo / 2 else _sin_partial(th.hi, 15, True)   # 15 terms: ends with + (k=14)
        lo = _sin_partial(th.lo, 14, False)                                   # 14 terms: ends with - (k=13)
        r = Iv(max(lo, 0), min(hi, 1))
    _sc[key] = r
    return r

# ---------------------------------------------------------------- parameters
M = int(sys.argv[1]) if len(sys.argv) > 1 else 16_000_000
SECTIONS = sys.argv[2:] or ['4', '5', '6']
T0 = Fr(M, 20) - 3
SQM = sqrt(Iv(M))
w, h = Fr(7, 100), Fr(29999, 10 ** 6)
assert w + h < Fr(1, 10) - Fr(5, M)
a = Fr(1, 2) - Fr(1, M)
Y = 1 / (2 * PI * PI * a * a)
Y0 = Fr(2, 3) * a
v = 1 - Iv(Y0)
NX = 4096
J, I = 128, 512
S = SQM / T0
b0 = 1 / (4 * sqrt(Iv(T0)))
A = 1 / root(Iv(M), 4)
pi2h = PI * PI * h
# x_j = |sin(pi w j) sin(pi h j)| / (pi^2 h j^2)
x = [Iv(w)] + [sinpi(7 * j, 100) * sinpi(29999 * j, 10 ** 6) / (pi2h * (j * j)) for j in range(1, NX + 1)]
sq = [Iv(0)] + [sqrt(Iv(j)) for j in range(1, NX + 5000)]
u = 2 * sum((x[j] for j in range(1, NX + 1)), Iv(0)) + 2 / (pi2h * NX)
H1 = 2 * sum((sq[j] * x[j] for j in range(1, NX + 1)), Iv(0)) + 4 / (pi2h * 64)
K = 2 * Y * (sum((1 / (Iv(j) * sq[j]) for j in range(1, 65)), Iv(0)) + Fr(2, 8))
base = S * (w + u - w * Y0)
# axes: through index n_ax the baseline covers them (sqrt(n/M) + b0 <= S); beyond, integral of j^(-3/2)
n_ax = 324 if M == 16_000_000 else None
if n_ax is None:
    n_ax = 1
    while (sqrt(Iv(Fr(n_ax + 1, M))) + b0).hi <= S.lo: n_ax += 1
assert (sqrt(Iv(Fr(n_ax, M))) + b0).hi <= S.lo
sn = sqrt(Iv(n_ax))
axes = (4 * Y * w + 4 * Y0 / pi2h) / (sn * SQM)
C = base + axes

def V(B):
    return (root(Iv(Fr(B ** 3, 4 * M * M)), 6) + b0 - S).pos()

def tails():
    Bk = 64
    blocks = list(range(J, NX, Bk))
    assert (NX - J) % Bk == 0
    m0 = sum((max((x[j] for j in range(k + 1, k + Bk + 1)), key=lambda z: z.hi) for k in blocks), Iv(0))
    m1 = sum((max((sq[j] * x[j] for j in range(k + 1, k + Bk + 1)), key=lambda z: z.hi) for k in blocks), Iv(0))
    # safe: max of intervals taken as [max lo, max hi]
    m0 = Iv(sum(max(x[j].lo for j in range(k + 1, k + Bk + 1)) for k in blocks),
            sum(max(x[j].hi for j in range(k + 1, k + Bk + 1)) for k in blocks))
    m1 = Iv(sum(max((sq[j] * x[j]).lo for j in range(k + 1, k + Bk + 1)) for k in blocks),
            sum(max((sq[j] * x[j]).hi for j in range(k + 1, k + Bk + 1)) for k in blocks))
    U0 = 2 * (m0 + (1 + Fr(NX, Bk)) / (pi2h * NX * NX))
    U1 = 2 * (m1 + (1 + Fr(2 * NX, Bk)) / (pi2h * NX * 64))
    up = 2 * sum((x[j] for j in range(J + 1, NX + 1)), Iv(0)) + 2 / (pi2h * NX)
    out = 2 * A * (U0 * K + U1 * v) + V(Bk) * up * v
    vi = 2 * Y / I
    ki = 4 * Y / sqrt(Iv(I))
    top = Iv(max((sq[j] * x[j]).lo for j in range(1, J + 1)), max((sq[j] * x[j]).hi for j in range(1, J + 1)))
    return out + 2 * A * (w * ki + top * vi) + V(2 * J) * u * vi

# ---------------------------------------------------------------- rows (section 2)
XS = 1 << 50
xhi = [-((-x[j].hi.numerator * XS) // x[j].hi.denominator) for j in range(J + 1)]
xlo = [(x[j].lo.numerator * XS) // x[j].lo.denominator for j in range(J + 1)]
HERE = os.path.dirname(os.path.abspath(__file__))
_bc = {}
def best_many(keys):
    need = [k for k in keys if k not in _bc]
    if need:
        for arr, tag in ((xhi, 1), (xlo, 0)):
            inp = '%d\n%s\n%d\n%s\n' % (J, ' '.join(map(str, arr)), len(need), '\n'.join('%d %d %d' % k for k in need))
            out = subprocess.run([os.path.join(HERE, 'rowdp')], input=inp, capture_output=True, text=True, check=True).stdout.split()
            assert len(out) == len(need)
            for k, o in zip(need, out):
                _bc.setdefault(k, [0, 0])[tag] = int(o)
    return {k: _bc[k] for k in keys}

MESH = 10 ** 12
def layers(small=0, D=0):
    t = ((S - b0).lo * MESH).__floor__()
    assert t == ((S - b0).hi * MESH).__floor__()
    levels = []
    while M * t ** 4 < (I * I + J * J) * MESH ** 4:
        end = (103 * t + 99) // 100
        d = min(2 * J + 1, 1 + (M * t ** 4) // MESH ** 4)
        e = 1
        while e <= 2 * J and e ** 3 * MESH ** 6 <= 4 * M * M * t ** 6: e += 1
        def ok(i, j):
            if (i * i + j * j) * MESH ** 4 <= M * t ** 4: return False
            if D and D * (i + j) * MESH ** 2 <= M * t * t: return False
            if small and (small * small * i ** 3 + j ** 3) * MESH ** 2 <= M * t * t: return False
            return True
        row = []
        jmin = J + 1
        for i in range(1, I + 1):
            while jmin > 1 and ok(i, jmin - 1): jmin -= 1
            row.append((d, e, jmin))
        levels.append((t, end, row))
        t = end
    assert M * t ** 4 >= (I * I + J * J) * MESH ** 4
    keys = set(k for _, _, row in levels for k in row if k[2] <= J)
    bm = best_many(sorted(keys))
    L2 = 1 << 40
    tot_hi = tot_lo = 0
    for t, end, row in levels:
        shi = slo = 0
        for i, k in enumerate(row, 1):
            if k[2] > J: continue
            bh, bl = bm[k][1], bm[k][0]
            shi += -((-bh * L2) // (i * i)); slo += (bl * L2) // (i * i)
        tot_hi += shi * (end - t); tot_lo += slo * (end - t)
    den = XS * L2 * MESH
    return 2 * Y * Iv(Fr(tot_lo, den), Fr(tot_hi, den))

def determinant(D):
    c = sqrt(Iv(Fr(D, M)))
    vi = 2 * Y / I; ki = 4 * Y / sqrt(Iv(I))
    total = c * (vi * H1 + ki * u + 2 * K / (pi2h * NX) + 4 * v / (pi2h * 64))
    QS = 1 << 60
    exc_hi, exc_lo = [], []
    for s in range(I + NX + 1):
        ex = (sqrt(Iv(Fr(s * D, M))) + b0 - S).pos()
        exc_hi.append(-((-ex.hi.numerator * QS) // ex.hi.denominator)); exc_lo.append((ex.lo.numerator * QS) // ex.lo.denominator)
    XH = [-((-x[j].hi.numerator * QS) // x[j].hi.denominator) for j in range(NX + 1)]
    XL = [(x[j].lo.numerator * QS) // x[j].lo.denominator for j in range(NX + 1)]
    L2 = 1 << 40; sh = sl = 0
    for i in range(1, I + 1):
        ih = sum(XH[j] * exc_hi[i + j] for j in range(1, NX + 1))
        il = sum(XL[j] * exc_lo[i + j] for j in range(1, NX + 1))
        sh += -((-ih * L2) // (i * i)); sl += (il * L2) // (i * i)
    return total + 4 * Y * Iv(Fr(sl, QS * QS * L2), Fr(sh, QS * QS * L2))

# ---------------------------------------------------------------- directions (4)
LIM = 64
wY6 = 6 * w * Y
nY = 2 * Y * Fr(7, 5) / pi2h
def mass(L, N, r):
    s = Iv(0)
    for k in range(1, LIM + 1):
        g = k if r == 0 else gcd(k, r)
        s = s + 2 * Y * x[k * N] / ((k * L) ** 2) * sq[g]
    return s + 4 * Y / (3 * PI * L * L * N * 64 * 8)

def directions(mu, cube=0, safe=True):
    """caps: safe=True uses mu.lo and mass.hi (rigorous); safe=False uses mu.hi and mass.lo (other end)."""
    m_ = mu.lo if safe else mu.hi
    assert m_ > 0
    assert m_ > max(wY6.hi, nY.hi) / (LIM + 1) ** 2
    cap = {}
    for L in range(1, LIM + 1):
        for N in range(1, LIM + 1):
            if cube and (L, N) != (1, cube * cube): continue
            if gcd(L, N) > 1: continue
            if m_ * L * L > wY6.hi or m_ * N * N > nY.hi: continue
            mk = lambda r: (mass(L, N, r).hi if safe else mass(L, N, r).lo)
            r = int((mk(0) / m_) ** 2)
            while r and ((cube and gcd(r, 10) > 1) or mk(r) ** 2 < r * m_ * m_): r -= 1
            if r: cap[L, N] = r
    return cap

def extra(Np):
    z = sum((x[k * Np] * sq[k] / (k * k) for k in range(1, 129)), Iv(0))
    z = z + Fr(2, 3) / (PI * Np) / (Iv(128) * sq[128])
    return 2 * Y * A * root(Iv(1 + Np * Np), 4) * z

def ppm(v): return '[%d, %d]' % (int(v.lo * 10 ** 6), -int(-v.hi * 10 ** 6))

E = tails()
print('M', M, 'S', S, 'b0', b0, 'u', u, 'H1', H1, 'K', K, 'Y', Y, flush=True)
print('C (baseline+axes) ppm', ppm(C), ' tails E ppm', ppm(E), ' n_ax', n_ax, flush=True)
FINALCAP = None
results = {}
for small in ((1, 8, 20) if '4' in SECTIONS else ()) + ((0,) if ('5' in SECTIONS or '6' in SECTIONS) else ()):
    if small:
        O = Iv(w * (2 * a * a - Y0))
    else:
        O = w * (a * a - (Y0 - a * a) * (Fr(M) / (42 * T0)) ** 2 - Fr(2, M * M) - 2 / (24 * PI ** 4 * a * a))
    print('small', small, 'O ppm', ppm(O), flush=True)
    W = E + layers(small)
    if small:
        mu = O - C - W
        print('  W ppm', ppm(W), ' mu ppm', ppm(mu), flush=True)
        if small in (1, 8):
            c = 1 if small == 1 else 2
            ex = extra(c * c)
            print('  surcharge ppm', ppm(ex), flush=True)
            if os.environ.get('SWEEP'):
                print('  (sweep: surcharge taken at its computed value, .001 rounding', 'holds' if ex.hi < Fr(1, 1000) else 'FAILS', ')', flush=True)
                alt = directions(mu - ex)
            else:
                assert ex.hi < Fr(1, 1000)
                alt = directions(mu - Fr(1, 1000))
            cap = directions(mu, c)
            capo = directions(mu, c, safe=False)
            print('  cube cap', cap, ' (other end of interval:', capo, ')', flush=True)
        else:
            alt = directions(mu)
        res = max(r * (L ** 3 * small ** 2 + N ** 3) for (L, N), r in alt.items())
        print('  alt pairs', len(alt), 'resultant bound', res, '< M' if res < M else 'NOT < M', flush=True)
        results[small] = (W, mu, res, alt)
        continue
    prev = 0
    for it in range(12):
        mu = O - C - W
        cap = directions(mu)
        D = max(r * max(L, N) for (L, N), r in cap.items())
        print('  pass', it + 1, 'W ppm', ppm(W), 'mu ppm', ppm(mu), 'D', D, 'pairs', len(cap), flush=True)
        if D == prev: break
        prev = D
        W1 = E + layers(0, D); W2 = determinant(D)
        print('    layers+tails ppm', ppm(W1), ' determinant ppm', ppm(W2), flush=True)
        # min of upper bounds; the interval of min(...) is [min lo, min hi]
        W = Iv(min(W.lo, W1.lo, W2.lo), min(W.hi, W1.hi, W2.hi))
    print('  final caps', cap, ' other end:', directions(mu, safe=False), flush=True)
    FINALCAP = cap

# ---------------------------------------------------------------- section 6
if '6' in SECTIONS and FINALCAP is not None:
    KMAX, RJ, H0 = 24, 80, 1500
    Hlim = {1: 100, 4: 64}
    if len(sys.argv) > 3 and sys.argv[-1].startswith('lim='):
        pass
    LIMS = os.environ.get('LIMS')
    if LIMS: a1, a4 = map(int, LIMS.split(',')); Hlim = {1: a1, 4: a4}
    assert 4 * H0 * H0 < M or os.environ.get('NOH0'), 'two signs argument needs 2c*H0^2 < M'
    QF = 1 << 64
    def fx(v): return ((v.lo.numerator * QF) // v.lo.denominator, -((-v.hi.numerator * QF) // v.hi.denominator))
    hatc = {}
    def hat(P, d):
        key = (P, d)
        if key not in hatc:
            if P == 0: hatc[key] = (QF // 2, QF // 2)
            else:
                s = sinpi(abs(P), 2 * d)
                hatc[key] = fx(2 * d * d * s * s / (PI * PI * P * P))
        return hatc[key]
    detc = {}
    def det(D):
        if D not in detc: detc[D] = determinant(D)
        return detc[D]
    wa2 = w * a * a
    fullc = {}
    def full(d):
        if d not in fullc: fullc[d] = fx(1 / sqrt(Iv(d)))
        return fullc[d]
    def rate(P, d, r, L, N):
        """(rate_lo, rate_hi) as fractions of QF, and key"""
        if P == 0: return QF, QF, 0
        sg = 1 if d % 2 else 2
        y = sg * P
        Dl = Fr(M - r * y * y * N ** 3, r * L ** 3)
        fac = (Fr(M, 2 * T0) * sg * d) ** 2
        rt = min(Fr(1), fac / Dl) if Dl > 0 else Fr(1)
        key = 0
        if (L, N) == (1, 9):
            rt = max(rt, min(Fr(1), fac / (27 * y) ** 2))
        if L == 1 and N in (1, 4):
            z = lcm(r, y)
            if z > H0: rt = Fr(1)
            else: key = z // r
        return (rt.numerator * QF) // rt.denominator, -((-rt.numerator * QF) // rt.denominator), key
    worst_all = None; count = 0; SCAN = []
    for (L, N), bound in sorted(FINALCAP.items()):
        start = 2 if (L == 1 and N <= 5) else 1
        tail = Y / (PI * N * L * L * KMAX * KMAX) + (w + u) * 2 / (3 * PI ** 4 * a * a * (RJ - KMAX * L - 1) ** 3)
        cases = []
        for r in range(start, bound + 1):
            Dr = next(k for k in (10, 18, 36, 60) + tuple(range(72, 10000, 12)) if k >= r * max(L, N))
            common = C + det(Dr) + tail
            for b in range(r):
                if gcd(b, r) > 1: continue
                chi = clo = 0
                dh = {}; dl = {}
                for k in range(KMAX + 1):
                    g = gcd(k, r); d = r // g; p = (k * b % r) // g
                    wk = Iv(w) if k == 0 else 2 * x[k * N]
                    wl, wh = fx(wk)
                    corr = Fr(100 + 53 * k * L, 100 * M)
                    cl = (corr.numerator * QF * QF) // corr.denominator
                    ch = -((-corr.numerator * QF * QF) // corr.denominator)
                    fl_, fh_ = full(d)
                    for j in range(-RJ, RJ + 1):
                        if k == 0 and j == 0: continue
                        P = j * d + p
                        h1l, h1h = hat(P, d); h2l, h2h = hat(k * L * d - P, d)
                        fh = wh * (h1h * h2h + ch)          # scale QF^3
                        fl = wl * (h1l * h2l + cl)
                        rl, rh, key = rate(abs(P), d, r, L, N)
                        chi += fh * fh_ * rh; clo += fl * fl_ * rl   # scale QF^5
                        if key and rh < QF:
                            dh[key] = dh.get(key, 0) + fh * fh_ * (QF - rl)
                            dl[key] = dl.get(key, 0) + fl * fl_ * (QF - rh)
                if dh and os.environ.get('LIMSCAN'):
                    SCAN.append((L, N, r, b, common, clo, chi, dict(dl), dict(dh)))
                if dh:
                    assert L == 1 and N in (1, 4)
                    lim = Hlim[N]
                    qs = range(lim // r + 1, H0 // r + 1)
                    chi += max((sum(vv for kk, vv in dh.items() if kk % q == 0) for q in qs), default=0)
                    clo += max((sum(vv for kk, vv in dl.items() if kk % q == 0) for q in qs), default=0)
                cost = Iv(Fr(clo, QF ** 5), Fr(chi, QF ** 5))
                ratio = (common + cost) / wa2
                cases.append((ratio.hi, ratio.lo, r, b))
        cases.sort(reverse=True)
        rh_, rl_, r, b = cases[0]
        print('phase L,N', L, N, 'cases', len(cases), 'worst r,u0', r, b, 'ratio ppm [%d, %d]' % (int(rl_ * 10 ** 6), -int(-rh_ * 10 ** 6)),
              'OK' if rh_ < 1 else 'FAIL', flush=True)
        count += len(cases)
        if worst_all is None or rh_ > worst_all[0]: worst_all = (rh_, rl_, L, N, r, b)
    print('phase cases', count, 'worst', worst_all[2:], 'ratio [%.7f, %.7f]' % (float(worst_all[1]), float(worst_all[0])), flush=True)

    if os.environ.get('LIMSCAN'):
        # smallest threshold lim (exceptions allowed only for H_Z = r q > lim) with every ratio < 1, per line
        for NN in (1, 4):
            rows = [z for z in SCAN if z[1] == NN]
            def worst(lim):
                wr = Fr(0)
                for (L, N, r, b, common, clo, chi, dl, dh) in rows:
                    qs = range(lim // r + 1, H0 // r + 1)
                    add = max((sum(vv for kk, vv in dh.items() if kk % q == 0) for q in qs), default=0)
                    ratio = (common + Iv(Fr(clo, QF ** 5), Fr(chi + add, QF ** 5))) / wa2
                    wr = max(wr, ratio.hi)
                return wr
            ok = [lim for lim in range(1, 201) if worst(lim) < 1]
            print('LIMSCAN line (1,%d): smallest lim with all ratios < 1:' % NN, min(ok) if ok else None, 'contiguous to 200:', bool(ok) and ok == list(range(min(ok), 201)),
                  ' worst ratio at lim-1: %.6f, at lim: %.6f' % (float(worst(min(ok) - 1)), float(worst(min(ok)))) if ok else '', flush=True)
