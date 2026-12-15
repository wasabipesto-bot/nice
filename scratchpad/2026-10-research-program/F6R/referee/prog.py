# Referee transcription of F6R/scratch-6rb-snapshot/F6R/Prog.lean (registers, blocks, segs) and of
# Machine.lean's compiler (Seg.code, compileFrom).  Transcribed from the Lean text, not from the blueprint.
# Instructions are tuples: ('const', d, v), ('add'|'sub'|'mul'|'div'|'mod', d, x, y), ('jz', x, t), ('jmp', t).

class R:
    b = 0; zero = 1; k = 2; e2 = 3; r4 = 4; pp = 5; LL = 6; mu = 7; gam = 8; jj = 9; p2 = 10; mm = 11
    FF = 12; ss = 13; EE = 14; VV = 15; JJ = 16; DD = 17; v0 = 18; v2 = 19; hh = 20; zz = 21; k0P = 22
    k0N = 23; kap2 = 24; bet = 25; aa = 26; cc = 27; tn = 28; X = 29; cst = 30; Bm = 31; H = 32; Rr = 33
    S = 34; n1 = 35; d3 = 36; i = 37; ne = 38; t1 = 39; t2 = 40; t3 = 41; aP = 42; aN = 43; aR = 44
    t = 45; u = 46; v = 47; w = 48; x = 49; flag = 50
    c1 = 51; c2 = 52; c3 = 53; c4 = 54; c5 = 55; c6 = 56; c7 = 57; c10 = 58; c11 = 59; c12 = 60; c15 = 61
    c30 = 62; c36 = 63; c45 = 64; c90 = 65
    top = 66

def const(d, v): return ('const', d, v)
def add(d, x, y): return ('add', d, x, y)
def sub(d, x, y): return ('sub', d, x, y)
def mul(d, x, y): return ('mul', d, x, y)
def div(d, x, y): return ('div', d, x, y)
def mod(d, x, y): return ('mod', d, x, y)
def cp(d, x): return add(d, x, R.zero)

bConsts = [const(R.c1, 1), const(R.c2, 2), const(R.c3, 3), const(R.c4, 4), const(R.c5, 5), const(R.c6, 6),
           const(R.c7, 7), const(R.c10, 10), const(R.c11, 11), const(R.c12, 12), const(R.c15, 15),
           const(R.c30, 30), const(R.c36, 36), const(R.c45, 45), const(R.c90, 90)]

bLogInit = [cp(R.x, R.b), sub(R.flag, R.x, R.c1)]
bLogBody = [div(R.x, R.x, R.c2), add(R.k, R.k, R.c1), sub(R.flag, R.x, R.c1)]

bBasic = [mod(R.e2, R.k, R.c2), mod(R.r4, R.k, R.c4), sub(R.ne, R.c1, R.e2),
          sub(R.pp, R.b, R.c1),
          add(R.t, R.b, R.c3), div(R.LL, R.t, R.c5),
          mul(R.t, R.e2, R.c10), sub(R.mu, R.c15, R.t),
          mul(R.t, R.e2, R.c6), add(R.gam, R.c3, R.t),
          mod(R.t1, R.r4, R.c2), div(R.t2, R.r4, R.c2), mul(R.t3, R.t1, R.t2),
          sub(R.u, R.c2, R.t1), sub(R.u, R.u, R.t3),
          div(R.t, R.k, R.c12), mul(R.t, R.c4, R.t), sub(R.jj, R.t, R.u),
          sub(R.t, R.t1, R.t3), sub(R.tn, R.c2, R.t), sub(R.t, R.t2, R.t3), add(R.tn, R.tn, R.t),
          cp(R.p2, R.c1), cp(R.i, R.jj)]

def bPowBody(y, B): return [mul(y, y, B), sub(R.i, R.i, R.c1)]

bThird = [mod(R.t, R.aP, R.pp), add(R.t, R.t, R.pp), mod(R.u, R.aN, R.pp), sub(R.t, R.t, R.u),
          mod(R.t, R.t, R.pp),
          add(R.u, R.t, R.t), mod(R.u, R.u, R.c3), mod(R.v, R.pp, R.c3), mul(R.u, R.u, R.v),
          mul(R.u, R.u, R.pp),
          add(R.u, R.t, R.u), div(R.aR, R.u, R.c3)]

bParams = ([mul(R.mm, R.mu, R.p2),
            div(R.t, R.b, R.p2), mul(R.t, R.gam, R.t), sub(R.t, R.pp, R.t), div(R.FF, R.t, R.c5),
            div(R.ss, R.FF, R.mm), mul(R.EE, R.ss, R.mm), mod(R.VV, R.FF, R.mm),
            mul(R.t, R.c2, R.mm), add(R.t, R.pp, R.t), mod(R.t, R.t, R.c3), add(R.t, R.t, R.c1),
            div(R.t, R.t, R.c2),
            add(R.JJ, R.t, R.c1),
            mul(R.t, R.JJ, R.pp), sub(R.t, R.t, R.mm), div(R.DD, R.t, R.c3),
            mul(R.t, R.c6, R.VV), sub(R.u, R.t, R.c36), add(R.w, R.pp, R.ss), add(R.w, R.w, R.t),
            add(R.w, R.w, R.u),
            sub(R.w, R.w, R.c30), add(R.w, R.w, R.c11), div(R.w, R.w, R.c12),
            mod(R.t, R.w, R.c3), sub(R.t, R.c3, R.t), mod(R.t, R.t, R.c3), mul(R.t, R.t, R.ne),
            add(R.v0, R.w, R.t),
            sub(R.v2, R.v0, R.VV),
            cp(R.aP, R.v0), cp(R.aN, R.zero)] + bThird +
           [cp(R.hh, R.aR),
            cp(R.aP, R.zero), add(R.aN, R.v2, R.mm)] + bThird +
           [cp(R.zz, R.aR),
            mul(R.t, R.c3, R.hh), sub(R.u, R.t, R.v0), div(R.k0P, R.u, R.pp),
            sub(R.u, R.v0, R.t), add(R.u, R.u, R.pp), sub(R.u, R.u, R.c1), div(R.k0N, R.u, R.pp),
            add(R.t, R.v2, R.mm), mul(R.u, R.c3, R.zz), add(R.t, R.t, R.u), div(R.kap2, R.t, R.pp),
            sub(R.t, R.mm, R.c1), mul(R.t, R.mm, R.t), div(R.bet, R.t, R.c2),
            mul(R.t, R.c4, R.pp), add(R.t, R.t, R.c45), div(R.w, R.t, R.c90),
            mod(R.u, R.k0P, R.c3), add(R.u, R.u, R.c3), add(R.v, R.k0N, R.w), mod(R.v, R.v, R.c3),
            sub(R.u, R.u, R.v),
            mod(R.u, R.u, R.c3), mul(R.u, R.u, R.ne), add(R.aa, R.w, R.u),
            mul(R.t, R.c7, R.pp), add(R.t, R.t, R.c45), div(R.w, R.t, R.c90),
            add(R.u, R.c1, R.c3), add(R.v, R.ss, R.kap2), add(R.v, R.v, R.w), mod(R.v, R.v, R.c3),
            sub(R.u, R.u, R.v),
            mod(R.u, R.u, R.c3), mul(R.u, R.u, R.ne), add(R.cc, R.w, R.u),
            cp(R.X, R.c1), cp(R.i, R.tn)])

bFlag = [add(R.t, R.cst, R.c1), mul(R.u, R.t, R.t), mul(R.u, R.u, R.u), mul(R.u, R.u, R.t),
         add(R.v, R.X, R.c1), sub(R.v, R.v, R.u), add(R.w, R.b, R.c1), sub(R.w, R.w, R.t),
         mul(R.flag, R.v, R.w)]
bCstarBody = [add(R.cst, R.cst, R.c1)] + bFlag

bPow1 = [cp(R.Bm, R.c1), cp(R.i, R.mm)]
bPow2 = [cp(R.H, R.c1), sub(R.i, R.LL, R.c3)]
bPow3 = [cp(R.Rr, R.c1), cp(R.i, R.ss)]

bHorner0 = ([add(R.aP, R.aa, R.k0N), mul(R.t, R.hh, R.hh), mul(R.t, R.c3, R.t), add(R.aN, R.k0P, R.t)]
            + bThird +
            [mul(R.t, R.pp, R.aR), add(R.S, R.hh, R.t),
             mul(R.t, R.mm, R.v0), add(R.n1, R.c2, R.t), add(R.n1, R.n1, R.bet), add(R.n1, R.n1, R.JJ),
             mul(R.t, R.c6, R.hh), mul(R.t, R.t, R.DD), add(R.n1, R.n1, R.t),
             mul(R.t, R.DD, R.DD), mul(R.d3, R.c3, R.t),
             sub(R.i, R.ss, R.c1)])

bHornerBody = ([cp(R.aP, R.zero), cp(R.aN, R.n1)] + bThird +
               [mul(R.t, R.pp, R.aR), add(R.t, R.DD, R.t), mul(R.S, R.S, R.Bm), add(R.S, R.S, R.t),
                add(R.n1, R.n1, R.d3), sub(R.i, R.i, R.c1)])

bLast = ([mul(R.t, R.zz, R.zz), mul(R.t, R.c3, R.t), add(R.aP, R.c1, R.t),
          add(R.aN, R.ss, R.kap2), mul(R.t, R.mm, R.v2), add(R.aN, R.aN, R.t), add(R.aN, R.aN, R.bet),
          add(R.aN, R.aN, R.cc)] + bThird +
         [mul(R.t, R.pp, R.aR), add(R.t, R.zz, R.t), mul(R.S, R.S, R.Bm), add(R.S, R.S, R.t),
          mul(R.t, R.pp, R.pp), mul(R.t, R.cst, R.t), mul(R.t, R.t, R.H),
          sub(R.u, R.Rr, R.c1), div(R.u, R.u, R.pp), add(R.t, R.t, R.u), add(R.b, R.t, R.S)])

# ('ops', list) | ('loop', x, body)
segs = [('ops', bConsts + bLogInit),
        ('loop', R.flag, bLogBody),
        ('ops', bBasic),
        ('loop', R.i, bPowBody(R.p2, R.c2)),
        ('ops', bParams),
        ('loop', R.i, bPowBody(R.X, R.b)),
        ('ops', bFlag),
        ('loop', R.flag, bCstarBody),
        ('ops', bPow1),
        ('loop', R.i, bPowBody(R.Bm, R.b)),
        ('ops', bPow2),
        ('loop', R.i, bPowBody(R.H, R.b)),
        ('ops', bPow3),
        ('loop', R.i, bPowBody(R.Rr, R.Bm)),
        ('ops', bHorner0),
        ('loop', R.i, bHornerBody),
        ('ops', bLast)]

accs = [[], [R.k], [], [R.p2], [], [R.X], [], [R.cst], [], [R.Bm], [], [R.H], [], [R.Rr], [], [R.S, R.n1], []]

def seg_len(s):
    return len(s[1]) if s[0] == 'ops' else len(s[2]) + 2

def seg_code(o, s):
    if s[0] == 'ops':
        return list(s[1])
    _, x, body = s
    return [('jz', x, o + len(body) + 2)] + list(body) + [('jmp', o)]

def compile_segs(P):
    out, o, offs = [], 0, []
    for s in P:
        offs.append(o)
        out += seg_code(o, s)
        o += seg_len(s)
    return out, offs

prog, seg_offsets = compile_segs(segs)

if __name__ == '__main__':
    nops = sum(len(s[1]) if s[0] == 'ops' else len(s[2]) for s in segs)
    consts = sum(1 for ins in prog if ins[0] == 'const')
    print('instructions', len(prog), 'operations', nops, 'const', consts,
          'jz', sum(1 for i in prog if i[0] == 'jz'), 'jmp', sum(1 for i in prog if i[0] == 'jmp'))
    print('len bParams', len(bParams), 'bHorner0', len(bHorner0), 'bLast', len(bLast), 'bBasic', len(bBasic))
    print('offsets', seg_offsets)
    dests = sorted({ins[1] for ins in prog if ins[0] not in ('jz', 'jmp')})
    print('max dest', max(dests), 'cell 1 written?', R.zero in dests)
