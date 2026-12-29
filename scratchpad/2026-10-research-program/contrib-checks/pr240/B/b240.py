#!/usr/bin/env python3
"""Referee B, pull request 240: own exact checks, built from the recorded definitions.

W   : the written continued draw (C4.36 §3.4, §5): letters exposed from the low end, square before cube,
      the bin forced by the word's class modulo R^(t+1), each letter uniform among the unused nonzero
      letters of that bin, no cap kill.
ROLL: C4.49's proposal average (a, b uniform in [0, p) per pair, endpoint by C4.47's shift formula
      v + b^t R^(m-t) a mod b^m), weighted by the product of C4.51's rates along the endpoint path.
RUN : C4.51's recursion (density of the pair after the shift, then the rest).
Exact rationals throughout; sizes capped inside the script (no shell limits).
"""
import sys, random
from fractions import Fraction as Q
from itertools import product
from math import gcd

CAP = 3_000_000  # largest enumeration allowed (memory and time bound by design)


class Setup:
    def __init__(s, p, R, m, k, x, w1, w2):
        s.p, s.R, s.m, s.k = p, R, m, k
        s.b = p * R
        s.x = list(x)
        s.r2 = len(x)
        s.w = (w1 % s.b**m, w2 % s.b**m)

    def avail(s, c, zero_spare=False):
        return s.p if (c != 0 or zero_spare) else s.p - 1

    def digit(s, v, t):
        return v // s.b**t % s.b

    def path(s, v1, v2):
        d = list(s.x)
        for t in range(s.m):
            d.append(s.digit(v1, t)); d.append(s.digit(v2, t))
        return d

    def history(s):
        return s.path(*s.w)[: s.r2 + 2 * s.k]

    def rate(s, d, n, z, mut=None):
        R = s.R
        c = z % R
        if z == 0 or z in d[:n]:
            return Q(0)
        nn = n
        if mut == 'cube_no_removal' and (n - s.r2) % 2 == 1:
            nn = n - 1  # cube's spare count without the square's removal
        used = sum(1 for j in range(nn) if d[j] % R == c)
        sp = s.avail(c, zero_spare=(mut == 'zero_spare')) - used
        return Q(s.p, sp) if sp > 0 else Q(0)

    def shift(s, v, t, a):
        return (v + s.b**t * s.R**(s.m - t) * a) % s.b**s.m

    def roll(s, l, mut=None, weight=True):
        """dict (v1, v2) -> mean over proposals of L_2l (or 1 if weight=False)."""
        p, k = s.p, s.k
        assert p**(2 * l) <= CAP
        out = {}
        j = s.r2 + 2 * k
        tot = Q(1, p**(2 * l))
        for av in product(range(p), repeat=l):
            v1 = s.w[0]
            for i, a in enumerate(av):
                v1 = s.shift(v1, k + i, a)
            for bv in product(range(p), repeat=l):
                v2 = s.w[1]
                for i, bb in enumerate(bv):
                    v2 = s.shift(v2, k + i, bb)
                if weight:
                    d = s.path(v1, v2)
                    L = Q(1)
                    for i in range(2 * l):
                        L *= s.rate(d, j + i, d[j + i], mut)
                        if L == 0:
                            break
                else:
                    L = Q(1)
                if L:
                    out[(v1, v2)] = out.get((v1, v2), 0) + L * tot
        return out

    def run(s, l, k=None, w=None):
        """C4.51 run as a measure on endpoints."""
        if k is None:
            k, w = s.k, s.w
        if l == 0:
            return {w: Q(1)}
        p = s.p
        out = {}
        j = s.r2 + 2 * k
        for a in range(p):
            for bb in range(p):
                v = (s.shift(w[0], k, a), s.shift(w[1], k, bb))
                d = s.path(*v)
                dens = s.rate(d, j, d[j]) * s.rate(d, j + 1, d[j + 1])
                if dens == 0:
                    continue
                for e, q in s.run(l - 1, k + 1, v).items():
                    out[e] = out.get(e, 0) + q * dens / (p * p)
        return out

    def written(s, l):
        """W: dict (block1, block2) -> probability; block = digits k..k+l-1 of each word."""
        p, R, b, k = s.p, s.R, s.b, s.k
        C = (s.w[0] % R**s.m, s.w[1] % R**s.m)
        low = (s.w[0] % b**k, s.w[1] % b**k)
        out = {}
        stats = {'lost': Q(0), 'cross': False, 'eqoff': False, 'maxrate': Q(0)}

        def rec(t, u, hist, blocks, prob):
            if t == k + l:
                out[blocks] = out.get(blocks, 0) + prob
                return
            offs = []
            for slot in (0, 1):
                pass
            # square then cube
            def step(slot, u, hist, blocks, prob, offs):
                if slot == 2:
                    rec(t + 1, u, hist, blocks, prob)
                    return
                M = R**(t + 1)
                cs = [c for c in range(R) if (u[slot] + b**t * c - C[slot]) % M == 0]
                assert len(cs) == 1
                c = cs[0]
                if slot == 1 and offs and offs[0] == c:
                    stats['eqoff'] = True
                spares = [z for z in range(c, b, R) if z != 0 and z not in hist]
                if not spares:
                    stats['lost'] += prob
                    return
                usedc = sum(1 for z in hist if z % R == c)
                if usedc + 1 > p // 2:
                    stats['cross'] = True
                rt = Q(p, len(spares))
                if rt > stats['maxrate']:
                    stats['maxrate'] = rt
                q = prob / len(spares)
                for z in spares:
                    nu = list(u); nu[slot] += b**t * z
                    nb = list(blocks); nb[slot] += b**(t - k) * z
                    step(slot + 1, tuple(nu), hist + [z], tuple(nb), q, offs + [c])

            step(0, u, hist, blocks, prob, [])

        rec(k, low, s.history(), (0, 0), Q(1))
        return out, stats

    def blocks_of(s, dist, l):
        out = {}
        b, k = s.b, s.k
        for (v1, v2), q in dist.items():
            key = (v1 // b**k % b**l, v2 // b**k % b**l)
            out[key] = out.get(key, 0) + q
        return out

    def hyps(s, n):
        p, R = s.p, s.R
        hist = s.history()
        h = n + 1
        legal = len(set(hist)) == len(hist) and 0 not in hist
        under = all(sum(1 for z in hist if z % R == c) <= p // 2 for c in range(R))
        return dict(coprime=gcd(p, R) == 1, room=s.k + h <= s.m, legal=legal, under=under,
                    spare=3 * (p // 2 + 2 * h) <= 2 * p, width=R <= p**n)


def words(p, R, l, D, A):
    b = p * R
    M = R**l * D
    return [v for v in range(A % M, b**l, M)]


def log(*a):
    print(*a, flush=True)


# ---------------------------------------------------------------- the draw checks
def draw_case(name, p, R, m, k, n, x, w1, w2, mutants=False, expect=None):
    s = Setup(p, R, m, k, x, w1, w2)
    h = n + 1
    b = p * R
    H = s.hyps(n)
    allh = all(H.values())
    W, st = s.written(h)
    RO = s.roll(h)
    RB = s.blocks_of(RO, h)
    ident = (RB == W) and st['lost'] == 0 or (RB == W)
    totW = sum(W.values())
    totR = sum(RO.values())
    # RUN vs ROLL on full endpoints (endpoint), only when small
    run_ok = None
    if p**(2 * h) <= 400_000:
        RU = s.run(h)
        run_ok = (RU == RO)
    # likelihood maximum on endpoint paths (coarse)
    j = s.r2 + 2 * k
    maxL = Q(0); maxrate = Q(0)
    for av in product(range(p), repeat=h):
        v1 = s.w[0]
        for i, a in enumerate(av):
            v1 = s.shift(v1, k + i, a)
        for bv in product(range(p), repeat=h):
            v2 = s.w[1]
            for i, bb in enumerate(bv):
                v2 = s.shift(v2, k + i, bb)
            d = s.path(v1, v2)
            L = Q(1)
            for i in range(2 * h):
                rt = s.rate(d, j + i, d[j + i])
                if rt > maxrate and all(d[j + e] != 0 and d[j + e] not in d[:j + e] for e in range(i)):
                    maxrate = rt
                L *= rt
            maxL = max(maxL, L)
    # final hits from W
    PX, PY = {}, {}
    for (B1, B2), q in W.items():
        X = B1 // b**n % b; Y = B2 // b**n % b
        PX[X] = PX.get(X, 0) + q; PY[Y] = PY.get(Y, 0) + q
    PXY = {}
    for (B1, B2), q in W.items():
        key = (B1 // b**n % b, B2 // b**n % b)
        PXY[key] = PXY.get(key, 0) + q
    mx = max(max(PX.values()), max(PY.values()))
    mj = max(PXY.values())
    C = Q(9)**h
    q2 = Q(2, b)
    single_ok = mx <= C * q2
    joint_ok = mj <= C * q2 * q2
    res = dict(name=name, p=p, R=R, m=m, k=k, n=n, hyps=H, all_hyps=allh,
               W_eq_ROLLblocks=(RB == W), RUN_eq_ROLL=run_ok, totW=str(totW), totROLL=str(totR),
               lostW=str(st['lost']), crossed=st['cross'], eq_last_offsets=st['eqoff'],
               maxL=str(maxL), bound3=str(Q(3)**(2 * h)), maxrate=str(maxrate),
               pairs=len(PXY), maxPsingle=str(mx), maxPjoint=str(mj),
               single_bound=str(C * q2), joint_bound=str(C * q2 * q2),
               single_ok=single_ok, joint_ok=joint_ok,
               room_single=float(mx / (Q(2, b))), room_joint=float(mj / (Q(4, b * b))))
    # mutant final-hit bounds
    res['mut_C9n_single_fails'] = mx > Q(9)**n * q2
    res['mut_joint_2C_over_b2_fails'] = mj > C * q2 / b
    res['mut_joint_C_over_b2_fails'] = mj > C / (b * b)
    res['wrap'] = any((s.w[i] + s.b**k * s.R**(m - k) * (p**h - 1)) >= s.b**m for i in (0, 1))
    if mutants:
        for mut in ('cube_no_removal', 'zero_spare'):
            RM = s.blocks_of(s.roll(h, mut=mut), h)
            res['mut_' + mut + '_fails'] = (RM != W)
            res['mut_' + mut + '_total'] = str(sum(RM.values()))
    log(res)
    if expect is not None:
        log('  expected pairs', expect, 'got', len(PXY), 'match' if expect == len(PXY) else 'MISMATCH')
    return res


def identity_only(name, p, R, m, k, l, x, w1, w2):
    """endpoint: RUN = ROLL as measures on endpoints, no hypotheses."""
    s = Setup(p, R, m, k, x, w1, w2)
    RU = s.run(l)
    RO = s.roll(l)
    hist = s.history()
    legal = len(set(hist)) == len(hist) and 0 not in hist
    under = all(sum(1 for z in hist if z % R == c) <= p // 2 for c in range(R))
    log(dict(name=name, p=p, R=R, m=m, k=k, l=l, legal=legal, under=under,
             RUN_eq_ROLL=(RU == RO), total=str(sum(RO.values()))))
    return RU == RO


# ---------------------------------------------------------------- blocks and counts
def blocks_case(p, R, m, k, l, w):
    s = Setup(p, R, m, k, [], w, w)
    b = p * R
    A = s.w[0] // b**k
    img = []
    for a in range(p**l):
        v = s.w[0]
        digs = []
        rem = a
        for i in range(l):
            digs.append(rem % p); rem //= p
        for i, ai in enumerate(digs):
            v = s.shift(v, k + i, ai)
        blk = v // b**k % b**l
        assert blk == (A + R**(m - k) * a) % b**l, ('actual', p, R, m, k, l, w, a)
        assert v % b**k == s.w[0] % b**k  # frozen prefix
        img.append(blk)
    cls = words(p, R, l, 1, A)
    ok = sorted(img) == cls and len(set(img)) == p**l
    # mutants
    no_prefix = sorted((R**(m - k) * a) % b**l for a in range(p**l)) == cls
    mod_next = sorted(img) == words(p, R, l, R, A)
    return ok, no_prefix, mod_next, A % R**l


def counts_case(p, R, n, rng, npred=3):
    b = p * R
    res = dict(cases=0, exact=0, window=0, mean=0, bound_claimed=0, bound_ok=0, mut_1b_fail=0,
               bound_unclaimed_viol=0)
    for C in range(R**(n + 1)):
        cls = words(p, R, n + 1, 1, C)
        assert len(cls) == p**(n + 1)
        preds = [lambda u: True, lambda u: u % b < b // 2,
                 lambda u: (u + C) // b**max(n - 1, 0) % 2 == 0]
        S = set(rng.sample(range(b**n), max(1, b**n // 3)))
        preds.append(lambda u, S=S: u in S)
        for z in range(b):
            res['cases'] += 1
            resid = (C - b**n * z) % R**(n + 1)
            for P in preds:
                lhs = sum(1 for v in cls if P(v % b**n) and v // b**n % b == z)
                rhs = sum(1 for u in words(p, R, n, R, resid) if P(u))
                res['exact'] += (lhs == rhs)
            N = len(words(p, R, n, R, resid))
            res['window'] += (N * R < p**n + R and p**n < (N + 1) * R)
            mean = Q(sum(1 for v in cls if v // b**n % b == z), len(cls))
            res['mean'] += (mean == Q(N, p**(n + 1)))
            if R <= p**n:
                res['bound_claimed'] += 1
                res['bound_ok'] += (mean <= Q(2, b))
                res['mut_1b_fail'] += (mean > Q(1, b))
            else:
                res['bound_unclaimed_viol'] += (mean > Q(2, b))
    return res


# ---------------------------------------------------------------- start generation
def make_start(p, R, m, k, r, rng, cap_bin=None, wrap=False, tries=20000):
    """random legal start under the cap; optionally put floor(p/2) letters of bin cap_bin in the history."""
    b = p * R
    for _ in range(tries):
        w = []
        for i in range(2):
            v = rng.randrange(b**m)
            if wrap:
                v = b**m - 1 - rng.randrange(b**k * R**(m - k) * 2)
            w.append(v)
        pre = [w[i] // b**t % b for t in range(k) for i in (0, 1)]
        if 0 in pre or len(set(pre)) != len(pre):
            continue
        pool = [z for z in range(1, b) if z not in pre]
        if cap_bin is not None:
            need = p // 2 - sum(1 for z in pre if z % R == cap_bin)
            cand = [z for z in pool if z % R == cap_bin]
            if need < 0 or need > 2 * r or need > len(cand):
                continue
            x = rng.sample(cand, need)
            rest = [z for z in pool if z not in x and z % R != cap_bin]
            if len(rest) < 2 * r - need:
                continue
            x += rng.sample(rest, 2 * r - need)
            rng.shuffle(x)
        else:
            x = rng.sample(pool, 2 * r)
        hist = x + pre
        if all(sum(1 for z in hist if z % R == c) <= p // 2 for c in range(R)):
            return x, w[0], w[1]
    raise RuntimeError('no start')


def main():
    part = sys.argv[1] if len(sys.argv) > 1 else 'all'
    rng = random.Random(240)
    if part in ('all', 'notes'):
        log('== notes table cases (inputs only), W pairs')
        draw_case('notes1', 9, 1, 1, 0, 0, [], 0, 0, mutants=True, expect=56)
        draw_case('notes2', 11, 4, 2, 1, 0, [2, 3], 1, 4, mutants=True, expect=72)
        draw_case('notes3', 23, 4, 4, 1, 1, list(range(4, 41, 4)), 92**4 - 4 * 92 + 44,
                  92**4 - 8 * 92 + 3, expect=6114)
        draw_case('notes4', 25, 6, 4, 2, 1, [7, 11], 1 + 2 * 150 + 31 * 150**2,
                  3 + 4 * 150 + 35 * 150**2, expect=20306)
    if part in ('all', 'draws'):
        log('== own draw cases')
        # h = 1
        for (p, R, m, k, r, cb, wr) in [(9, 1, 1, 0, 2, 0, False), (9, 1, 2, 1, 1, 0, True),
                                         (19, 1, 2, 1, 3, None, False), (19, 1, 3, 1, 4, 0, True),
                                         (11, 1, 2, 1, 2, 0, False), (12, 5, 2, 1, 3, 0, False),
                                         (13, 4, 3, 1, 3, 2, True), (9, 4, 2, 1, 2, 0, False)]:
            for rep in range(3):
                try:
                    x, w1, w2 = make_start(p, R, m, k, r, rng, cap_bin=cb, wrap=wr)
                except RuntimeError:
                    log('NO START', p, R, m, k, r, cb, wr); continue
                draw_case(f'h1 p{p} R{R} m{m} k{k} cap{cb} wrap{wr} #{rep}', p, R, m, k, 0, x, w1, w2,
                          mutants=(rep == 0))
        # h = 2
        for (p, R, m, k, r, cb, wr) in [(21, 1, 2, 0, 5, 0, False), (21, 4, 3, 1, 5, 0, True),
                                         (21, 8, 3, 1, 5, 0, False), (23, 8, 3, 1, 6, 3, True),
                                         (23, 6, 4, 1, 6, 0, True), (25, 6, 3, 1, 6, 5, False),
                                         (24, 5, 3, 0, 6, 0, True), (25, 4, 2, 0, 6, 0, False),
                                         (25, 7, 3, 1, 4, None, False), (23, 8, 3, 1, 4, None, True)]:
            for rep in range(3):
                try:
                    x, w1, w2 = make_start(p, R, m, k, r, rng, cap_bin=cb, wrap=wr)
                except RuntimeError:
                    log('NO START', p, R, m, k, r, cb, wr); continue
                draw_case(f'h2 p{p} R{R} m{m} k{k} cap{cb} wrap{wr} #{rep}', p, R, m, k, 1, x, w1, w2,
                          mutants=(rep == 0))
    if part in ('all', 'ident'):
        log('== endpoint identity without hypotheses')
        cases = 0; good = 0
        for (p, R, m, k, l) in [(3, 2, 2, 0, 2), (3, 2, 3, 1, 2), (5, 2, 2, 0, 2), (5, 3, 3, 1, 2),
                                (7, 4, 2, 0, 2), (5, 6, 2, 1, 1), (4, 3, 3, 1, 2), (9, 2, 2, 0, 2)]:
            b = p * R
            for rep in range(4):
                x = [rng.randrange(b) for _ in range(2 * rng.randrange(0, 4))]  # zeros, repeats allowed
                w1, w2 = rng.randrange(b**m), rng.randrange(b**m)
                cases += 1
                good += identity_only(f'id p{p} R{R} m{m} k{k} l{l} #{rep}', p, R, m, k, l, x, w1, w2)
        # the boundary example of C4.51 (p = 3, R = 2): retained path (2, 1)
        cases += 1
        good += identity_only('id boundary p3 R2', 3, 2, 2, 0, 1, [2, 1], 0, 0)
        log('identity cases', cases, 'equal', good)
    if part in ('all', 'blocks'):
        log('== uniform blocks')
        tot = ok = np_fail = mn_fail = 0
        for (p, R) in [(2, 1), (3, 1), (3, 2), (5, 4), (5, 6), (7, 4), (4, 9), (5, 3), (3, 8)]:
            for m in (1, 2, 3):
                for k in range(m):
                    for l in range(1, m - k + 1):
                        if p**l > 4000:
                            continue
                        for rep in range(3):
                            w = rng.randrange((p * R)**m)
                            if rep == 2:
                                w = (p * R)**m - 1 - rng.randrange(p * R)
                            o, npf, mnf, Ares = blocks_case(p, R, m, k, l, w)
                            tot += 1; ok += o
                            np_fail += (not npf) or (Ares == 0 and False)
                            mn_fail += (not mnf)
        log('blocks cases', tot, 'ok', ok, 'mutant no-prefix fails', np_fail, 'mutant mod R^(l+1) fails', mn_fail)
    if part in ('all', 'counts'):
        log('== exact count')
        for (p, R, n) in [(3, 1, 0), (5, 1, 1), (3, 2, 1), (5, 4, 1), (5, 6, 1), (7, 4, 1), (3, 4, 2),
                          (5, 3, 2), (4, 9, 1), (3, 8, 2), (2, 3, 2), (11, 4, 0), (7, 9, 1)]:
            log(dict(p=p, R=R, n=n, **counts_case(p, R, n, rng)))


if __name__ == '__main__':
    main()
