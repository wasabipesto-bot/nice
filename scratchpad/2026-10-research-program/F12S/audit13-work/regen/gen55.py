# gen55.py (builder F, round 8, leg S6): OUR generator of the seven c12_55s rows (divisor-ranks PROOF.md 5.3 table,
# error bound (1) of 1), with every number produced by EXACTLY the integer operations of the Lean checker
# `R8SCheck` (Mathlib-free, on R6Enc's grid D = 2^64). The formulas are those of the contributor's bounds.py `cost`
# (read, never run), re-implemented; the sine bound is R6Enc's `coefU` (copied from builder D's gen69.py).
# Nothing here carries logical weight: Lean re-checks every number.
#
# The rank tail U*u*v + (V - U)*u*K (K = b2 + 2*b0, U = min(V, W)) is evaluated at the upper values, with
# Uup = min(Vup, Wup); this is sound when vB >= KB (then the coefficient of U is nonnegative), which is checked.
#
# usage: python3 gen55.py OUTDIR      writes OUTDIR/rows55.json and OUTDIR/summary55.txt
import sys, json
from fractions import Fraction as Fr
from math import isqrt

sys.set_int_max_str_digits(0)

DS = 1 << 64
NIDX = 4096
M55 = 9 * 10 ** 12
PILO, PIHI, PIDEN = 314159265358979323846, 314159265358979323847, 10 ** 20

def cdiv(a, b):
    return -((-a) // b)

# ---------- R6Enc.coefU, operation by operation (from gen69.py) ----------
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
def table(a, h):
    """xs[j] = ceil(coefU(j) / DS), j = 1..4096 (index 0 unused)"""
    key = (a, h)
    if key not in _tab:
        _tab[key] = [0] + [cdiv(coefU(a.numerator, a.denominator, h.numerator, h.denominator, j), DS)
                           for j in range(1, NIDX + 1)]
    return _tab[key]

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

SQ = [0] + [isqrt_up(j * DS * DS) for j in range(1, NIDX + 1)]     # >= sqrt(j) * DS
IPI2 = Fr(PIDEN * PIDEN, PILO * PILO)                              # >= 1/pi^2

# the 5.3 table, as in R8SDefs.table55: (tag, Q+, f, w, h, p, c)
TABLE = [(0, 1, Fr(424, 10000), Fr(45, 100), Fr(14, 100), Fr(25, 100), Fr(65, 1000)),
         (1, 1, Fr(4, 100000), Fr(78, 100), Fr(24, 1000), Fr(736, 1000), Fr(24, 1000)),
         (2, 3, Fr(4, 100000), Fr(56, 100), Fr(3, 100), Fr(52, 100), Fr(26, 1000)),
         (3, 80, Fr(1, 100000), Fr(50, 100), Fr(9, 100), Fr(43, 100), Fr(5, 100)),
         (4, 80, Fr(1, 100000), Fr(50, 100), Fr(9, 100), Fr(43, 100), Fr(5, 100)),
         (5, 8, Fr(2, 100000), Fr(6, 100), Fr(24, 1000), Fr(3, 100), Fr(2, 100)),
         (6, 1, Fr(2, 100000), Fr(50, 100), Fr(9, 100), Fr(43, 100), Fr(5, 100))]
a0 = Fr(26, 1000); e1 = 1 / (400 * Fr(424, 10000))
LAM = a0 * (1 - 10 * e1 ** 2 / 6) - (1 + 10 * e1 ** 2 / 4) / (3 * a0 * 80 ** 2)

def row(tag, Q, f, w, h, p, c):
    lhs = (w - p) * LAM if tag == 0 else w - p
    x = table(w, h); y = table(p, c)
    uB = Fr(2 * sum(x[1:]), DS) + 2 * IPI2 * Fr(h.denominator, h.numerator * NIDX)
    u1B = Fr(2 * sum(x[j] * SQ[j] for j in range(1, NIDX + 1)), DS * DS) + 4 * IPI2 * Fr(h.denominator, h.numerator * 64)
    vB = Fr(2 * sum(y[1:]), DS) + 2 * IPI2 * Fr(c.denominator, c.numerator * NIDX)
    v1B = Fr(2 * sum(y[j] * SQ[j] for j in range(1, NIDX + 1)), DS * DS) + 4 * IPI2 * Fr(c.denominator, c.numerator * 64)
    Y25 = cdiv(PIDEN * DS, 25 * PILO)
    yy = [0] + y[1:25] + [Y25]                                  # i = 0 .. 25, scale DS
    zs = [0] + [iroot_up(max((i * i + n * n) * yy[i] ** 4 for i in range(26)), 4) for n in range(1, NIDX + 1)]
    CB = Fr(2 * sum(x[n] * zs[n] for n in range(1, NIDX + 1)), DS * DS) + \
        4 * IPI2 * Fr(h.denominator, h.numerator * 64) * min(p, 1 - p) * Fr(NIDX * NIDX + 1600, NIDX * NIDX)
    b0B = Fr(sum(max(y[40 + 80 * b + l + 1] for l in range(80)) for b in range(50)), DS) + \
        IPI2 * Fr((80 + 4040) * c.denominator, 80 * c.numerator * 4040 * 4040)
    b1B = Fr(sum(max(SQ[40 + 80 * b + l + 1] * y[40 + 80 * b + l + 1] for l in range(80)) for b in range(50)), DS * DS) + \
        IPI2 * Fr((80 + 8080) * c.denominator, 80 * c.numerator * 4040 * 63)
    b2B = Fr(max(y[1:41]), DS)
    Ac = iroot_up(cdiv(7 * Q * Q * DS ** 4, M55), 4)
    Vc = iroot_up(cdiv(49 * Q ** 4 * 80 ** 3 * DS ** 6, 4 * M55 * M55), 6)
    Wc = iroot_up(cdiv(343 * Q ** 6 * 80 ** 6 * DS ** 8, 27 * M55 ** 3), 8)
    sc = isqrt_up(cdiv(M55 * DS * DS, 7))
    A = Fr(Ac, DS); V = Fr(Vc, DS); W = Fr(Wc, DS); s = Fr(sc, DS); U = min(V, W)
    err = A * A * (u1B * (1 - p) + v1B * w) + s * (w + uB) * (1 - p + vB) / (f * M55 - 1) + \
        2 * A * (CB + 2 * (b0B * u1B + b1B * uB)) + U * uB * vB + (V - U) * uB * (b2B + 2 * b0B)
    side = [vB >= b2B + 2 * b0B, 0 < h, h <= w, 0 < c, c <= p, w + h < 1, p + c < 1, 0 < f, 2 < f * M55]
    return dict(tag=tag, Q=Q, f=(f.numerator, f.denominator), w=(w.numerator, w.denominator),
                h=(h.numerator, h.denominator), p=(p.numerator, p.denominator), c=(c.numerator, c.denominator),
                lhs=(lhs.numerator, lhs.denominator), Ac=Ac, Vc=Vc, Wc=Wc, sc=sc, zs=zs[1:],
                side=all(side), ok=err < lhs, err=float(err), lhsf=float(lhs), ppm_err=float(err * 10 ** 6),
                ppm_lhs=float(lhs * 10 ** 6), margin=float((lhs - err) / lhs))

if __name__ == '__main__' and sys.argv[1] != 'emit':
    out = sys.argv[1]
    with open(out + '/rows55.json', 'w') as fj, open(out + '/summary55.txt', 'w') as fs:
        for e in TABLE:
            r = row(*e)
            fj.write(json.dumps(r) + '\n')
            fs.write('tag %d Q %d side=%s ok=%s err_ppm=%.1f lhs_ppm=%.1f rel_margin=%.4f\n' % (
                r['tag'], r['Q'], r['side'], r['ok'], r['ppm_err'], r['ppm_lhs'], r['margin']))
            fs.flush()

# ---------- Lean emission (mode `emit OUTDIR`) ----------
def RL(xs):
    return '[' + ', '.join('nat_lit %d' % x for x in xs) + ']'

def tabname(a, h):
    return 'tab55_%d_%d_%d_%d' % (a.numerator, a.denominator, h.numerator, h.denominator)

HDR = ('/-! Round 8, leg S6 (builder F): %s, generated by `gen/gen55.py` (not edited by hand). -/\n\n'
       'namespace F12S.R8.S.C55\n\nset_option maxRecDepth 100000\n\n')

def emit(out):
    keys = []
    for e in TABLE:
        for k in ((e[3], e[4]), (e[5], e[6])):
            if k not in keys:
                keys.append(k)
    with open(out + '/R8SData.lean', 'w') as f:
        f.write('import R8SCheck\n\n' + HDR % 'the square roots and the coefficient tables of the seven rows')
        f.write('/-- `⌈√j·D⌉`, j = 1 … 4096 -/\ndef sq55 : List Nat := %s\n\n' % RL(SQ[1:]))
        for (a, h) in keys:
            x = table(a, h)
            f.write('def %s : Tab55 where\n  an := %d\n  ad := %d\n  hn := %d\n  hd := %d\n  xs := %s\n\n' % (
                tabname(a, h), a.numerator, a.denominator, h.numerator, h.denominator, RL(x[1:])))
        f.write('end F12S.R8.S.C55\n')
    with open(out + '/R8SDataOK.lean', 'w') as f:
        f.write('import R8SData\n\n' + HDR % 'kernel checks of the shared data (written by `gen/gen55.py`)')
        f.write('theorem sq55_ok : sq55OK sq55 = true := by decide +kernel\n\n')
        f.write('end F12S.R8.S.C55\n')
    for i, (a, h) in enumerate(keys):
        with open(out + '/R8STab_%d.lean' % i, 'w') as f:
            f.write('import R8SData\n\n' + HDR % ('kernel check of table %s (written by `gen/gen55.py`)' % tabname(a, h)))
            f.write('theorem %s_ok : tab55OK %s = true := by decide +kernel\n\n' % (tabname(a, h), tabname(a, h)))
            f.write('end F12S.R8.S.C55\n')
    names = []
    for k, e in enumerate(TABLE):
        r = row(*e)
        assert r['side'] and r['ok']
        tag, Q, fq, w, h, p, c = e
        nm = 'row55_%d' % tag
        tx, ty = tabname(w, h), tabname(p, c)
        with open(out + '/R8SRows_%d.lean' % tag, 'w') as f:
            f.write('import R8SData\n\n' + HDR % ('row with tag %d of the 5.3 table' % tag))
            f.write(('def %s : Row55c where\n  tag := %d\n  Q := %d\n  fn := %d\n  fd := %d\n  wn := %d\n  wd := %d\n'
                     '  hn := %d\n  hd := %d\n  pn := %d\n  pd := %d\n  cn := %d\n  cd := %d\n  ln := %d\n  ld := %d\n'
                     '  Ac := %d\n  Vc := %d\n  Wc := %d\n  sc := %d\n  zs := %s\n\n') % (
                nm, tag, Q, r['f'][0], r['f'][1], r['w'][0], r['w'][1], r['h'][0], r['h'][1], r['p'][0], r['p'][1],
                r['c'][0], r['c'][1], r['lhs'][0], r['lhs'][1], r['Ac'], r['Vc'], r['Wc'], r['sc'], RL(r['zs'])))
            f.write(('theorem %s_a : (and (and (sideOK %s) (tabsMatch %s %s %s)) (and (certOK %s) '
                     '(Nat.beq (lenL %s.zs) 4096))) = true := by\n  decide +kernel\n\n') % (nm, nm, tx, ty, nm, nm, nm))
            f.write('end F12S.R8.S.C55\n')
        with open(out + '/R8SRows_%d_z.lean' % tag, 'w') as f:
            f.write('import R8SRows_%d\n\n' % tag + HDR % ('row %d, the central maxima' % tag))
            f.write('theorem %s_z : zsAux (takeN 24 %s.xs) 1 %s.zs = true := by decide +kernel\n\n' % (nm, ty, nm))
            f.write('end F12S.R8.S.C55\n')
        with open(out + '/R8SRows_%d_e.lean' % tag, 'w') as f:
            f.write('import R8SRows_%d\n\n' % tag + HDR % ('row %d, the error bound' % tag))
            f.write('theorem %s_e : errOK sq55 %s %s %s = true := by decide +kernel\n\n' % (nm, tx, ty, nm))
            f.write('end F12S.R8.S.C55\n')
        names.append(nm)
    print('emitted', len(keys), 'tables,', len(names), 'rows')

if __name__ == '__main__' and len(sys.argv) > 2 and sys.argv[1] == 'emit':
    emit(sys.argv[2])
