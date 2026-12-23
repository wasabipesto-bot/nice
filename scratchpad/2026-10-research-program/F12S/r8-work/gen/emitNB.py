# emitNB.py (builder H, round 8, leg N5): emits the Lean data of the seven NB rows for the checker `R8NCheck`.
# Mirrors the checker's integer operations exactly (budget with builder B's N5b constants and a round-6 table `t6`).
# usage: python3 emitNB.py OUTDIR [--rows] [--shared] [--cls NBLK] [--test]
import sys, json, os
from fractions import Fraction as Fr
from math import gcd
sys.set_int_max_str_digits(0)
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import genNB as G

DS = G.DS; M = G.M; T0 = G.T0; I = 64
PILO, PIDEN = G.PILO, G.PIDEN
ANUM, ADEN = G.A_NUM, G.A_DEN
cdiv = G.cdiv; tsub = G.tsub
SQ = G.SQ
YC = G.YC
IPI2 = Fr(PIDEN * PIDEN, PILO * PILO)
PRIM = G.PRIM
PIDX = G.PIDX
PP = G.PP
minfac = G.minfac

# ---------- builder B's constants (R8NYwDefs) ----------
YE = Fr(PIDEN * PIDEN * 16000000 * 16000000, PILO * PILO * 2 * 7999999 * 7999999)
YE1 = PIDEN * PIDEN * 16000000 * 16000000
YE2 = PILO * PILO * 2 * 7999999 * 7999999
KY = Fr(6 * YE1, YE2); VY = Fr(16000001, 24000000); VP = Fr(4 * YE1, 129 * YE2); BY = Fr(YE1, 2112 * YE2)
RS16 = [8, 11, 13, 16, 17, 19, 21, 22, 24, 25, 26, 27, 28, 29, 31, 32]
BYSn = sum(DS // ((65 + 64 * b) * RS16[b]) + 1 for b in range(16)) + DS // 1024 + 1
BYS = Fr(YE1 * BYSn, YE2 * DS)

def tab69(x, hn, hd):
    """round 6's Tab69 from a 4096-table x (index 0 unused)"""
    xs = x[1:]
    st = [[x[(k + 1) * s] for k in range(64)] for s in range(1, 33)]
    bm = [max(x[33 + 32 * b: 65 + 32 * b]) for b in range(127)]
    bms = [max(x[j] * SQ[j] for j in range(33 + 32 * b, 65 + 32 * b)) for b in range(127)]
    return dict(xs=xs, st=st, bm=bm, bms=bms, sx=sum(xs), sxq=sum(x[j] * SQ[j] for j in range(1, 4097)),
                sx33=sum(xs[32:]), sbm=sum(bm), sbms=sum(bms))

def tabN(x):
    xs = x[1:]
    st = [[x[(k + 1) * s] for k in range(64)] for s in range(1, 65)]
    bm = [max(x[65 + 64 * b: 129 + 64 * b]) for b in range(63)]
    bms = [max(x[j] * SQ[j] for j in range(65 + 64 * b, 129 + 64 * b)) for b in range(63)]
    return dict(xs=xs, st=st, bm=bm, bms=bms, sx=sum(xs), sxq=sum(x[j] * SQ[j] for j in range(1, 4097)),
                sx65=sum(xs[64:]), sbm=sum(bm), sbms=sum(bms))

def row(g, d):
    w = Fr(76 * g, 1000); h = Fr(23999 * g, 1000000)
    wn, wd, hn, hd = w.numerator, w.denominator, h.numerator, h.denominator
    # keep the generator's own (unreduced) numerators: the checker reads wn/wd as given; use reduced forms
    Z0 = M // d
    SN = G.isqrt_up(cdiv(Z0 * DS * DS, T0 * T0))
    bN = G.isqrt_up(cdiv(DS * DS, 16 * T0))
    sDv = (SN - bN) * DS
    iZ = G.isqrt_up(cdiv(DS * DS, Z0))
    A1 = G.iroot_up(cdiv(DS ** 4, Z0), 4)
    V3 = G.iroot_up(cdiv(DS ** 6 * I ** 3, 4 * Z0 * Z0), 6)
    lZ = G.logup(Z0)
    N0 = ((SN - bN) ** 2 * Z0) // (DS * DS)
    qA = G.isqrt_up(cdiv(DS * DS, (N0 + 1) * Z0))
    assert N0 * DS * DS <= (SN - bN) ** 2 * Z0 and DS * DS <= qA * qA * (N0 + 1) * Z0
    x = G.xtable(w, h); y = G.YT
    t6 = tab69(x, hn, hd)
    dirs = []
    for (L, N) in PRIM:
        K = min(I // L, I // N)
        X = L * L + N * N
        cP = G.iroot_up(cdiv(X * DS ** 4, Z0), 4)
        ua = G.loglo(Z0 * X)
        B0 = 0; E0 = 0
        for k in range(1, K + 1):
            wt = 2 * x[k * N] * y[k * L]
            B0 += wt * tsub(SQ[k] * iZ, sDv)
            E0 += wt * tsub(SQ[k] * cP, sDv)
        BN_ = cdiv(B0, DS ** 3)
        num = 512 * E0 - 512 * BN_ * DS ** 3
        CN = cdiv(num, ua * DS ** 3) if num > 0 else 0
        assert CN < 2 ** 64
        dirs.append([L, N, BN_, ua, cP, CN])
    slopes = [e[5] for e in dirs]
    big = max(slopes)
    Hraw = []
    for q in PP:
        pr = minfac(q); cls = {}
        for (L, N), C in zip(PRIM, slopes):
            if L % pr and N % pr:
                iv = pow(N, -1, q)
                for u in ((-L * iv) % q, (L * iv) % q):
                    cls[u] = cls.get(u, 0) + C
        Hraw.append(max(cls.values()) if cls else 0)
    LP = G.LP
    def billN(th):
        return sum(tsub(Hq, th) * LP[minfac(q)] for q, Hq in zip(PP, Hraw))
    def billF(th):
        return Fr(th * lZ + billN(th), DS * 256)
    cands = [big] + sorted(set(Hq for Hq in Hraw if Hq > big))
    th = min(cands, key=billF)
    H = [max(Hq, th) for Hq in Hraw]
    # budget, as the checker
    Ux = Fr(2 * t6['sx'], DS) + IPI2 * Fr(2 * hd, hn * 4096)
    Hx = Fr(2 * t6['sxq'], DS * DS) + IPI2 * Fr(4 * hd, hn * 64)
    up64 = Fr(2 * sum(t6['xs'][64:]), DS) + IPI2 * Fr(2 * hd, hn * 4096)
    sbm64 = sum(max(t6['bm'][2 * b + 1], t6['bm'][2 * b + 2]) for b in range(63))
    sbms64 = sum(max(t6['bms'][2 * b + 1], t6['bms'][2 * b + 2]) for b in range(63))
    bm64 = Fr(sbm64, DS) + IPI2 * Fr(hd, hn * 64 * 4065)
    bms64 = Fr(sbms64, DS * DS) + IPI2 * Fr(hd, hn * 2016)
    A1f = Fr(A1, DS); V3f = Fr(V3, DS)
    tail = (2 * A1f * (2 * bm64 * KY + 2 * bms64 * VY) + V3f * up64 * VY) + \
           (2 * A1f * (2 * BY * Hx + 2 * BYS * Ux) + V3f * VP * Ux)
    tailN = cdiv(tail.numerator * DS, tail.denominator)
    axs = sum(x[j] * tsub(SQ[j] * iZ, sDv) for j in range(1, 4097))
    axX = Fr(2 * axs, DS ** 3) + IPI2 * Fr(4 * hd, hn * 64) * Fr(iZ, DS)
    y0 = Fr(2 * ANUM, 3 * ADEN)
    axis = y0 * axX + w * 6 * YE * Fr(qA, DS)
    axisN = cdiv(axis.numerator * DS, axis.denominator)
    a = Fr(ANUM, ADEN)
    assert a * a / g <= y0
    loss = w * ((y0 - a * a / g) * Fr(M, 600 * T0) ** 2 +
                Fr(2 * g ** 3, 3 * 262144) * Fr(PIDEN ** 4, PILO ** 4) * Fr(ADEN * ADEN, ANUM * ANUM))
    lossN = cdiv(loss.numerator * DS, loss.denominator)
    S = Fr(SN, DS)
    base = S * max(Fr(0), w + Ux - w * y0)
    joint = Fr(2 * sum(e[2] for e in dirs), DS) + Fr(th * lZ, DS * 256) + Fr(billN(th), DS * 256)
    main = w * a * a / g
    rest = main - base - joint - Fr(lossN + axisN + tailN, DS)
    assert rest > 0
    muN = (rest.numerator * DS) // rest.denominator - 1
    # recheck the final inequality exactly as the checker
    assert base + joint + Fr(lossN + axisN + tailN + muN, DS) <= main
    mu = Fr(muN, DS)
    assert 6 * wn * YC < muN * wd * 4225
    assert 14 * YC * PIDEN * PIDEN * hd < muN * 5 * PILO * PILO * hn * 4225
    for e in dirs:
        L, N = e[0], e[1]
        a3 = sum(SQ[k] * x[k * N] * y[k * L] for k in range(1, 65))
        V = 2 * (Fr(a3, DS ** 3) + Fr(4 * YC * PIDEN, DS * 3 * PILO * L * L * N * 512))
        cap = int((V * V) / (mu * mu))
        assert V * V < mu * mu * (cap + 1)
        e.append(cap)
    info = dict(g=g, d=d, mu_ppm=float(mu) * 1e6, tail_ppm=float(tail) * 1e6, axis_ppm=float(axis) * 1e6,
                maxcap=max(e[6] for e in dirs), th=th, npk=sum(1 for v in Hraw if v > th))
    return dict(g=g, d=d, wn=wn, wd=wd, hn=hn, hd=hd, S=SN, b0=bN, mu=muN, th=th, lossUb=lossN, axisUb=axisN,
                tailUb=tailN, iZ=iZ, A1=A1, V3=V3, lZ=lZ, N0=N0, qA=qA, dirs=dirs, H=H, t6=t6, x=x, info=info)

# ---------- Lean emission ----------
def packed(vals, W):
    """`unpackL W [(c, p), ...]` with chunks of at most 64 fields"""
    chunks = []
    for i in range(0, len(vals), 64):
        ch = vals[i:i + 64]
        p = 0
        for k, v in enumerate(ch):
            assert 0 <= v < (1 << W)
            p |= v << (W * k)
        chunks.append('(%d, %d)' % (len(ch), p))
    return '(unpackL %d [%s])' % (W, ', '.join(chunks))

def natlist(vals):
    return '[' + ', '.join('nat_lit %d' % v for v in vals) + ']'

def wbits(vals):
    return max(1, max(vals).bit_length())

def lean_tabN(name, t):
    W1 = wbits(t['xs']); W2 = wbits(t['bms'])
    st = '[' + ', '.join(natlist(s) for s in t['st']) + ']'
    return ('def %s : TabN := ⟨%s,\n  %s,\n  %s, %s,\n  %d, %d, %d, %d, %d⟩\n'
            % (name, packed(t['xs'], W1), st, natlist(t['bm']), natlist(t['bms']), t['sx'], t['sxq'], t['sx65'],
               t['sbm'], t['sbms']))

def lean_tab69(name, t, wn, wd, hn, hd):
    W1 = wbits(t['xs'])
    st = '[' + ', '.join(natlist(s) for s in t['st']) + ']'
    return ('def %s : Tab69 := ⟨%d, %d, %d, %d, %s,\n  %s,\n  %s, %s,\n  %d, %d, %d, %d, %d⟩\n'
            % (name, wn, wd, hn, hd, packed(t['xs'], W1), st, natlist(t['bm']), natlist(t['bms']), t['sx'], t['sxq'],
               t['sx33'], t['sbm'], t['sbms']))

HDR = '''import R8NCheck

/-! Round 8, track N, leg N5 (builder H): %s, generated by `gen/emitNB.py` (not edited by hand). -/

namespace F12S.R8.NC

open F12S.R6.Enc F12S.R6.C69

set_option maxRecDepth 100000
set_option maxHeartbeats 0

'''

def emit_shared(out):
    ty = tabN(G.YT)
    s = HDR % 'shared data: square roots, `Yc`, prime powers, the index table, the cell table'
    s += 'def sqN : List Nat := %s\n\n' % packed(SQ[1:], 72)
    s += 'def sq64N : List Nat := %s\n\n' % natlist(SQ[1:65])
    s += 'def YcN : Nat := %d\n\n' % YC
    pp = [(q, minfac(q), G.LP[minfac(q)]) for q in PP]
    s += 'def ppN : List (Nat × Nat × Nat) := [%s]\n\n' % ', '.join('(%d, %d, %d)' % e for e in pp)
    tab = [[PIDX.get((L, N), 4095) for N in range(1, 65)] for L in range(1, 65)]
    s += 'def pidxTabN : List (List Nat) := [%s]\n\n' % ', '.join(natlist(r) for r in tab)
    s += lean_tabN('tyN', ty) + '\nend F12S.R8.NC\n'
    open(out + '/R8NDataS.lean', 'w').write(s)

GS = [3, 4, 7, 8, 9]

def emit_tables(out):
    for g in GS:
        w = Fr(76 * g, 1000); h = Fr(23999 * g, 1000000)
        x = G.xtable(w, h)
        s = HDR % ('the address tables of g = %d' % g)
        s += lean_tabN('txN_%d' % g, tabN(x)) + '\n'
        s += lean_tab69('t6N_%d' % g, tab69(x, h.numerator, h.denominator), w.numerator, w.denominator,
                        h.numerator, h.denominator) + '\nend F12S.R8.NC\n'
        open(out + '/R8NDataT_%d.lean' % g, 'w').write(s)

def class_blocks(nblk):
    """per prime power: the certificate classes [(v, [codes])] (all classes, v increasing, codes increasing) and the
    emitted runs (classes with >= 2 members, q < 3 or 2v <= q, as indices closed by 4095)"""
    cert = []; runs = []
    for q in PP:
        p = minfac(q)
        cl = {}
        for (L, N) in PRIM:
            if L % p == 0 or N % p == 0:
                continue
            iv = pow(N, -1, q)
            for sgn, v in ((0, (-L * iv) % q), (1, (L * iv) % q)):
                m = ((L - 1) * 64 + (N - 1)) * 2 + sgn
                cl.setdefault(v, []).append(m)
        cls_ = sorted((v, sorted(ms)) for v, ms in cl.items())
        cert.append(cls_)
        r = []
        for v, ms in cls_:
            if len(ms) >= 2 and (q < 3 or 2 * v <= q):
                r += [PIDX[(m // 128 + 1, (m // 2) % 64 + 1)] for m in ms] + [4095]
        runs.append(r)
    return cert, runs

if __name__ == '__main__':
    out = sys.argv[1]; args = sys.argv[2:]
    if '--shared' in args:
        emit_shared(out); emit_tables(out); print('shared + tables done', flush=True)
    if '--rows' in args:
        for k, (g, d) in enumerate(G.ROWS):
            r = row(g, d)
            json.dump({kk: vv for kk, vv in r.items() if kk not in ('t6', 'x')}, open(out + '/rowE_%d.json' % k, 'w'))
            print(k, r['info'], flush=True)

def emit_cls_block(out, name, idxs, cert, runs, W=13):
    """one block of prime powers (indices `idxs` into PP): the runs `clsB` and the certificate theorem"""
    s = HDR.replace('import R8NCheck', 'import R8NDataS') % ('class data, prime powers %d..%d' % (idxs[0], idxs[-1]))
    s += 'def %s : List (List Nat) := [%s]\n\n' % (name, ',\n  '.join(packed(runs[i], 12) if runs[i] else '[]' for i in idxs))
    for i in idxs:
        stream = []
        for v, ms in cert[i]:
            stream += [v, len(ms)] + ms
        s += 'def %s_c%d : List (Nat × List Nat) := parseClN %d %s\n' % (name, i, len(cert[i]), packed(stream, W))
    s += '\nend F12S.R8.NC\n'
    open(out + '/%s.lean' % name, 'w').write(s)

if __name__ == '__main__' and '--test' in sys.argv:
    out = sys.argv[1]
    cert, runs = class_blocks(0)
    json.dump([sum(len(ms) for v, ms in c) for c in cert], open(out + '/certsizes.json', 'w'))
    emit_cls_block(out, 'R8NClsT_a', list(range(0, 10)), cert, runs)
    emit_cls_block(out, 'R8NClsT_b', list(range(1000, 1010)), cert, runs)
    print('test blocks done', [len(cert[i]) for i in range(0, 10)], [len(cert[i]) for i in range(1000, 1010)], flush=True)

# ======================= full emission (stream files and glue) =======================
CERT_TARGET = 80000      # stream fields per certificate piece (measured ~1 ms per field: ~80-90 s)
NWALK = 4                # walk groups per row

def plan_blocks(cert, runs):
    blocks = []; cur = []; cnt = 0; cntw = 0
    for i, c in enumerate(cert):
        sz = sum(len(ms) + 2 for v, ms in c); szw = len(runs[i])
        if cur and (cnt + sz > CERT_TARGET or cntw + szw > WALK_TARGET):
            blocks.append(cur); cur = []; cnt = 0; cntw = 0
        cur.append(i); cnt += sz; cntw += szw
    if cur: blocks.append(cur)
    return blocks

WALK_TARGET = 25000       # run members per walk piece (a 150k-member piece passed 2.4 GB at 63 s)

def plan_walk(blocks, runs):
    groups = []; cur = []; cnt = 0
    for b, idxs in enumerate(blocks):
        sz = sum(len(runs[i]) for i in idxs)
        if cur and cnt + sz > WALK_TARGET:
            groups.append(cur); cur = []; cnt = 0
        cur.append(b); cnt += sz
    if cur: groups.append(cur)
    return groups

def rapp(names):
    return names[0] if len(names) == 1 else '%s ++ (%s)' % (names[0], rapp(names[1:]))

def emit_all(out):
    cert, runs = class_blocks(0)
    blocks = plan_blocks(cert, runs)
    groups = plan_walk(blocks, runs)
    order = ['R8NDataT_%d' % g for g in GS]
    # class data
    for b, idxs in enumerate(blocks):
        s = HDR.replace('import R8NCheck', 'import R8NDataS') % ('class data, block %d (prime powers %d..%d)' % (b, idxs[0], idxs[-1]))
        s += 'def clsB_%d : List (List Nat) := [%s]\n\n' % (b, ',\n  '.join(packed(runs[i], 12) if runs[i] else '[]' for i in idxs))
        parts = []
        for i in idxs:
            stream = []
            for v, ms in cert[i]:
                stream += [v, len(ms)] + ms
            parts.append('parseClN %d %s' % (len(cert[i]), packed(stream, 13)))
        s += 'def certB_%d : List (List (Nat × List Nat)) := [%s]\n\nend F12S.R8.NC\n' % (b, ',\n  '.join(parts))
        open(out + '/R8NClsD_%d.lean' % b, 'w').write(s)
        order.append('R8NClsD_%d' % b)
    for j, grp in enumerate(groups):
        s = ''.join('import R8NClsD_%d\n' % b for b in grp)
        s += '\n/-! Round 8, track N, leg N5 (builder H): class lists, walk group %d. -/\n\nnamespace F12S.R8.NC\n\n' % j
        s += 'def clsW_%d : List (List Nat) := %s\n\nend F12S.R8.NC\n' % (j, rapp(['clsB_%d' % b for b in grp]))
        open(out + '/R8NClsW_%d.lean' % j, 'w').write(s)
        order.append('R8NClsW_%d' % j)
    s = ''.join('import R8NClsW_%d\n' % j for j in range(len(groups)))
    s += '\n/-! Round 8, track N, leg N5 (builder H): the class lists. -/\n\nnamespace F12S.R8.NC\n\n'
    s += '\ndef clsN : List (List Nat) := %s\n\nend F12S.R8.NC\n' % rapp(['clsW_%d' % j for j in range(len(groups))])
    open(out + '/R8NClsAll.lean', 'w').write(s)
    order.append('R8NClsAll')
    # certificate pieces
    for b, idxs in enumerate(blocks):
        s = ('import R8NClsAll\n\n/-! Round 8, track N, leg N5 (builder H): certificate piece %d, kernel. -/\n\n'
             'namespace F12S.R8.NC\n\nopen F12S.R6.C69\n\nset_option maxRecDepth 100000\n\n'
             'theorem certN_%d : certBlockN pidxTabN ppN clsN %d certB_%d = true := by decide +kernel\n\nend F12S.R8.NC\n'
             % (b, b, idxs[0], b))
        open(out + '/R8NCert_%d.lean' % b, 'w').write(s)
    # rows
    rows_order = []
    for k, (g, d) in enumerate(G.ROWS):
        r = row(g, d)
        dirs = r['dirs']
        Cpk = 0
        for i, e in enumerate(dirs):
            Cpk |= e[5] << (64 * i)
        s = HDR.replace('import R8NCheck', 'import R8NDataS\nimport R8NDataT_%d' % g) % ('row %d, (g, d) = (%d, %d)' % (k, g, d))
        Hs = []
        for j, grp in enumerate(groups):
            idx = [i for b in grp for i in blocks[b]]
            s += 'def rowH_%d_%d : List Nat := %s\n' % (k, j, natlist([r['H'][i] for i in idx]))
            Hs.append('rowH_%d_%d' % (k, j))
        s += ('\ndef rowN_%d : RowNc := ⟨%d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d, %d,\n'
              '  mkDirs (primAllN 64) %s %s %s %s,\n  %d,\n  %s⟩\n\nend F12S.R8.NC\n'
              % (k, g, d, r['wn'], r['wd'], r['hn'], r['hd'], r['S'], r['b0'], r['mu'], r['th'], r['lossUb'],
                 r['axisUb'], r['tailUb'], r['iZ'], r['A1'], r['V3'], r['lZ'], r['N0'], r['qA'],
                 packed([e[2] for e in dirs], 64), packed([e[3] for e in dirs], 16),
                 packed([e[4] for e in dirs], 70), packed([e[6] for e in dirs], 16), Cpk, rapp(Hs)))
        open(out + '/R8NRowD_%d.lean' % k, 'w').write(s)
        order.append('R8NRowD_%d' % k)
        th = ('import R8NRowD_%d\n\n/-! Round 8, track N, leg N5 (builder H): row %d, %s, kernel. -/\n\n'
              'namespace F12S.R8.NC\n\nopen F12S.R6.C69\n\nset_option maxRecDepth 100000\n\n')
        pieces = [('a', 'dirsEqN rowN_%d.dirs (primAllN 64) = true' % k),
                  ('b', 'sideOKN rowN_%d = true' % k),
                  ('c', 'forceN (Z0N rowN_%d) (certOKN rowN_%d) = true' % (k, k)),
                  ('d', 'chordsOKN sq64N txN_%d tyN rowN_%d = true' % (g, k)),
                  ('e0', 'farOKN YcN rowN_%d = true' % k),
                  ('e1', 'linesAuxN sq64N YcN txN_%d tyN rowN_%d (List.take 420 rowN_%d.dirs) = true' % (g, k, k)),
                  ('e2', 'linesAuxN sq64N YcN txN_%d tyN rowN_%d (List.take 420 (List.drop 420 rowN_%d.dirs)) = true' % (g, k, k)),
                  ('e3', 'linesAuxN sq64N YcN txN_%d tyN rowN_%d (List.take 420 (List.drop 420 (List.drop 420 rowN_%d.dirs))) = true' % (g, k, k)),
                  ('e4', 'linesAuxN sq64N YcN txN_%d tyN rowN_%d (List.take 420 (List.drop 420 (List.drop 420 (List.drop 420 rowN_%d.dirs)))) = true' % (g, k, k)),
                  ('e5', 'linesAuxN sq64N YcN txN_%d tyN rowN_%d (List.take 420 (List.drop 420 (List.drop 420 (List.drop 420 (List.drop 420 rowN_%d.dirs))))) = true' % (g, k, k)),
                  ('e6', 'linesAuxN sq64N YcN txN_%d tyN rowN_%d (List.drop 420 (List.drop 420 (List.drop 420 (List.drop 420 (List.drop 420 rowN_%d.dirs))))) = true' % (g, k, k)),
                  ('f', 'budgetOKN sqN ppN t6N_%d rowN_%d = true' % (g, k))]
        for tag, stmt in pieces:
            s = th % (k, k, 'check piece %s' % tag) + \
                'theorem rowC_%d_%s : %s := by decide +kernel\n\nend F12S.R8.NC\n' % (k, tag, stmt)
            open(out + '/R8NRowC_%d_%s.lean' % (k, tag), 'w').write(s)
            rows_order.append('R8NRowC_%d_%s' % (k, tag))
        for j in range(len(groups)):
            s = th.replace('import R8NRowD_%d', 'import R8NRowD_%d\nimport R8NClsW_' + str(j)) % (k, k, 'class walk %d' % j) + \
                'theorem rowW_%d_%d : n4Aux rowN_%d.Cpk rowN_%d.th rowH_%d_%d clsW_%d = true := by decide +kernel\n\nend F12S.R8.NC\n' % (k, j, k, k, k, j, j)
            open(out + '/R8NRowW_%d_%d.lean' % (k, j), 'w').write(s)
            rows_order.append('R8NRowW_%d_%d' % (k, j))
        print('row', k, r['info'], flush=True)
    # shared kernel facts
    s = ('import R8NClsAll\n' + ''.join('import R8NDataT_%d\n' % g for g in GS) +
         '\n/-! Round 8, track N, leg N5 (builder H): the shared checks, kernel. -/\n\nnamespace F12S.R8.NC\n\nopen F12S.R6.C69\n\nset_option maxRecDepth 100000\n\n'
         'theorem sqN_ok : sqOK sqN = true := by decide +kernel\n'
         'theorem sq64N_ok : sq64OK sq64N = true := by decide +kernel\n'
         'theorem YcN_ok : ycOK YcN = true := by decide +kernel\n'
         'theorem ppN_ok : ppOKN ppN = true := by decide +kernel\n'
         'theorem pidxTabN_ok : pidxCheckN pidxTabN = true := by decide +kernel\n'
         'theorem primAllN_len : (primAllN 64).length ≤ 4095 := by decide +kernel\n'
         'theorem tyN_ok : tabNOK (yP YcN) sqN tyN = true := by decide +kernel\n'
         'theorem clsN_len : clsN.length = ppN.length := by decide +kernel\n\nend F12S.R8.NC\n')
    open(out + '/R8NShared.lean', 'w').write(s)
    tab_order = ['R8NShared']
    for g in GS:
        w = Fr(76 * g, 1000); h = Fr(23999 * g, 1000000)
        s = ('import R8NDataT_%d\nimport R8NDataS\n\n/-! Round 8, track N, leg N5 (builder H): the tables of g = %d, kernel. -/\n\n'
             'namespace F12S.R8.NC\n\nopen F12S.R6.C69\n\nset_option maxRecDepth 100000\n\n'
             'theorem txN_%d_ok : tabNOK (xP %d %d %d %d) sqN txN_%d = true := by decide +kernel\n'
             'theorem t6N_%d_ok : tabOK sqN t6N_%d = true := by decide +kernel\n\nend F12S.R8.NC\n'
             % (g, g, g, w.numerator, w.denominator, h.numerator, h.denominator, g, g, g))
        open(out + '/R8NTabOK_%d.lean' % g, 'w').write(s)
        tab_order.append('R8NTabOK_%d' % g)
    open(out + '/order_data.txt', 'w').write('\n'.join(order) + '\n')
    open(out + '/order_kernel.txt', 'w').write('\n'.join(tab_order + rows_order + ['R8NCert_%d' % b for b in range(len(blocks))]) + '\n')
    json.dump(dict(blocks=blocks, groups=groups), open(out + '/plan.json', 'w'))
    print('blocks', len(blocks), 'groups', groups, flush=True)

if __name__ == '__main__' and '--all' in sys.argv:
    emit_all(sys.argv[1])

def py_certQ(q, p, cl, runs_q):
    """Python mirror of R8NCheck.certQN (with pidxN via PIDX): memOK, ordering, count, emitted runs"""
    prev = 0; tot = 0; emitted = []
    for v, ms in cl:
        if not (prev <= v < q): return False
        prev = v + 1; pm = 0
        for m in ms:
            if not (pm <= m and m < 8192): return False
            pm = m + 1
            L = m // 128 + 1; N = (m // 2) % 64 + 1; s = m % 2
            if gcd(L, N) != 1 or L % p == 0 or N % p == 0: return False
            if s == 0 and (L + N * v) % q != 0: return False
            if s == 1 and (L % q) != (N * v) % q: return False
        tot += len(ms)
        if len(ms) >= 2 and (q < 3 or 2 * v <= q):
            emitted += [PIDX[(m // 128 + 1, (m // 2) % 64 + 1)] for m in ms] + [4095]
    ncl = 2 * sum(1 for (L, N) in PRIM if L % p and N % p)
    return tot == ncl and emitted == runs_q

if __name__ == '__main__' and '--pycheck' in sys.argv:
    cert, runs = class_blocks(0)
    bad = [i for i, q in enumerate(PP) if not py_certQ(q, minfac(q), cert[i], runs[i])]
    print('certificate python check: prime powers', len(PP), 'failures', bad, flush=True)
