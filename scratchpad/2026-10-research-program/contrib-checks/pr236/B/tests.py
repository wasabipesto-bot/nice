# PR 236 referee B: exact tests of the named statements and the mutants. Usage: python3 -I tests.py <part>
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from core import Setup, Fr, LIMIT, killed_step, free_step, payoff

# ---------------------------------------------------------------- generic recursions (value form)

def val(S, x, w, k, l, step, f):
    """sum over a,b in [0,p)^2 per pair, weight/p^2 each, of the step weights times f at the end (f of words)."""
    if l == 0:
        return f(w)
    tot = Fr(0)
    for a in range(S.p):
        for bb in range(S.p):
            g, w2 = step(x, w, k, a, bb)
            if g != 0:
                tot += g * val(S, x, w2, k + 1, l - 1, step, f)
    return tot / (S.p * S.p)


def lean_rate(S, d, n, z, cap_strict=False):
    """`rate` as the Lean source defines it: fresh -> p / (available - used) (natural subtraction, total division)."""
    if not S.fresh(d, n, z):
        return Fr(0)
    c = z % S.R
    den = S.avail(c) - S.used(d, n, c)
    return Fr(S.p, den) if den > 0 else Fr(0)


def run_step(S):
    def st(x, w, k, a, bb):
        w2 = S.turn(w, k, a, bb)
        d = S.path(x, w2)
        n = 2 * S.r + 2 * k
        return lean_rate(S, d, n, d[n]) * lean_rate(S, d, n + 1, d[n + 1]), w2
    return st


def survives(S, x, w, k, strict=False):
    return S.under(S.path(x, w), 2 * S.r + 2 * k, strict=strict)


def survives_every_time(S, x, w, k):
    d = S.path(x, w)
    return all(S.under(d, t) for t in range(2 * S.r + 2 * k + 1))


def onpath(S, x, F):
    return lambda w: F(S.path(x, w))


def mask(S, x, j, f, strict=False, every=False):
    if every:
        return lambda w: f(w) if survives_every_time(S, x, w, j) else Fr(0)
    return lambda w: f(w) if survives(S, x, w, j, strict) else Fr(0)


def random_start(S, rng, cap_bias=True):
    """arbitrary x (2r letters) and words w mod b^m: half of the time built to sit near the cap."""
    x = tuple(rng.randrange(S.b) for _ in range(2 * S.r))
    if cap_bias and S.r > 0 and rng.random() < 0.6:
        c = rng.randrange(S.R)
        pool = [z for z in range(1, S.b) if z % S.R == c]
        rng.shuffle(pool)
        x = tuple(pool[:2 * S.r]) if len(pool) >= 2 * S.r else x
    w = (rng.randrange(S.Bm), rng.randrange(S.Bm))
    return x, w


out = []
def say(*a):
    s = ' '.join(str(t) for t in a)
    out.append(s)
    print(s, flush=True)

# ---------------------------------------------------------------- part 1: free law, normalisation, bijection

def part_law():
    rng = random.Random(1)
    cases = [(3, 2), (5, 2), (7, 2), (9, 2), (4, 3), (5, 3), (5, 4), (9, 4), (5, 6), (7, 6), (8, 3), (11, 2)]
    nm = nlegal = nroom = nmass1 = nroomfail = nroom_not1 = 0
    for (p, R) in cases:
        for (r, m) in [(1, 2), (2, 1), (1, 1), (0, 2)]:
            S = Setup(p, R, r, m)
            for trial in range(6):
                x, w = random_start(S, rng)
                for k in range(m):
                    for l in range(0, m - k + 1):
                        if p ** (2 * l) > 20000:
                            continue
                        S.check_bin(x, w, k) if k < m else None
                        d = S.path(x, w)
                        u = 2 * r + 2 * k
                        leg = S.legal(d, u)
                        # Lean-form run vs my spare-count law, as path measures (payoffs = several random ones)
                        for seed in range(2):
                            f = onpath(S, x, payoff(seed + 10 * trial, None))
                            A = val(S, x, w, k, l, run_step(S), f)
                            B = val(S, x, w, k, l, free_step(S), f)
                            nm += 1
                            if leg:
                                nlegal += 1
                                assert A == B, ('law differs', p, R, r, m, x, w, k, l)
                        tot = val(S, x, w, k, l, run_step(S), lambda v: Fr(1))
                        room = leg and all(S.used(d, u, c) + 2 * l <= S.avail(c) for c in range(R))
                        if room:
                            nroom += 1
                            assert tot == 1, ('normalized fails', p, R, x, w, k, l, tot)
                        retained_h = leg and S.under(d, u) and (p // 2 + 2 * l + 1 <= p)
                        if retained_h:
                            assert room, 'retained hypotheses but no room'
                        if leg and not room:
                            nroomfail += 1
                            if tot != 1:
                                nroom_not1 += 1
    say('law: evaluations', nm, 'on legal starts (Lean run == spare-count law)', nlegal,
        '| room starts with mass 1:', nroom, '| legal starts without room:', nroomfail, 'of which mass != 1:', nroom_not1)

    # the notes' boundary example: p=3, R=2, history (2,1), both next digits in bin zero
    S = Setup(3, 2, 1, 1)
    x = (2, 1)
    found = []
    for w1 in range(S.Bm):
        for w2 in range(S.Bm):
            w = (w1, w2)
            if S.digit(w1, 0) % 2 == 0 and S.digit(w2, 0) % 2 == 0:
                tot = val(S, x, w, 0, 1, run_step(S), lambda v: Fr(1))
                found.append(tot)
    say('boundary p=3 R=2 x=(2,1), both next digits in bin 0: masses', sorted(set(found)),
        '| room(2)?', all(S.used(x, 2, c) + 2 <= S.avail(c) for c in range(2)),
        '| floor(p/2)+2h+1<=p?', 3 // 2 + 2 + 1 <= 3, '| mutant floor(p/2)+2h<=p holds?', 3 // 2 + 2 <= 3)
    # is (2,1) a retained root path at p=3, R=2? (depth 1, all y)
    S1 = Setup(3, 2, 1, 1)
    roots = set()
    for y in range(3):
        xx, ww = S1.root(y)
        roots.add((xx, S1.digit(ww[0], 0) % 2, S1.digit(ww[1], 0) % 2))
    say('p=3 R=2 r=1 m=1 roots: (lower path, next offsets)', sorted(roots))

    # mutant: rate with the whole bin as denominator is not normalised under room
    bad = 0
    for (p, R) in [(5, 2), (7, 2), (5, 3)]:
        S = Setup(p, R, 1, 1)
        for trial in range(20):
            x, w = random_start(S, rng)
            d = S.path(x, w)
            if S.legal(d, 2) and all(S.used(d, 2, c) + 2 <= S.avail(c) for c in range(R)):
                t = val(S, x, w, 0, 1, free_step(S, whole_bin=True), lambda v: Fr(1))
                if t != 1:
                    bad += 1
    say('mutant whole-bin denominator: room starts with mass != 1:', bad, '(must be > 0)')

# ---------------------------------------------------------------- part 2: cut_at, drop_last, mutants

def part_cut():
    rng = random.Random(2)
    cases = [(5, 2, 1, 3), (5, 2, 2, 2), (3, 2, 1, 2), (4, 3, 1, 2), (5, 4, 1, 2), (7, 2, 1, 2), (5, 6, 1, 2),
             (9, 2, 2, 2), (7, 6, 2, 1), (9, 4, 1, 2), (5, 3, 2, 3)]
    ncut = ncross = nabove = nill = 0
    mut_strict = mut_every = 0
    ndrop = nstrict = 0
    mut_neg = mut_cube = 0
    for (p, R, r, m) in cases:
        S = Setup(p, R, r, m)
        for trial in range(8):
            x, w = random_start(S, rng)
            d0 = S.path(x, w)
            for k in range(m):
                for n in range(0, m - k + 1):
                    for l in range(0, m - k - n + 1):
                        if p ** (2 * (n + l)) > 60000:
                            continue
                        f = onpath(S, x, payoff(trial * 7 + n + 3 * l, None))
                        lhs = val(S, x, w, k, n + l, run_step(S), mask(S, x, k + n, f))
                        inner = lambda v, l=l, k=k, n=n: val(S, x, v, k + n, l, run_step(S), f)
                        J0 = 1 if survives(S, x, w, k) else 0
                        rhs = J0 * val(S, x, w, k, n, killed_step(S), inner)
                        assert lhs == rhs, ('cut_at fails', p, R, r, m, x, w, k, n, l)
                        ncut += 1
                        if not J0:
                            nabove += 1
                        if not S.legal(d0, 2 * r + 2 * k):
                            nill += 1
                        # J as survival at every letter time: same value
                        lhs2 = val(S, x, w, k, n + l, run_step(S), mask(S, x, k + n, f, every=True))
                        assert lhs2 == lhs
                        # did any path cross the cap inside the cut?  (mass of J_n = 0 paths)
                        crossed = val(S, x, w, k, n, run_step(S),
                                      lambda v, k=k, n=n: Fr(0) if survives(S, x, v, k + n) else Fr(1))
                        if J0 and crossed != 0:
                            ncross += 1
                            # mutant: strict cap (count < p//2 passes) in J
                            lm = val(S, x, w, k, n + l, run_step(S), mask(S, x, k + n, f, strict=True))
                            J0m = 1 if survives(S, x, w, k, strict=True) else 0
                            if lm != J0m * val(S, x, w, k, n, killed_step(S), inner):
                                mut_strict += 1
                        # drop_last with n -> n+1 pairs, needs k+n < m
                        if k + n < m and J0 and p ** (2 * (n + 1)) <= 60000:
                            g = onpath(S, x, payoff(trial + 99, None, 0, 6))   # >= 0
                            Lk = val(S, x, w, k, n + 1, killed_step(S), g)
                            Rr = val(S, x, w, k, n + 1, run_step(S), mask(S, x, k + n, g))
                            assert Lk <= Rr, ('drop_last fails', p, R, x, w, k, n)
                            ndrop += 1
                            if Lk < Rr:
                                nstrict += 1
                            h = onpath(S, x, payoff(trial + 199, None, -6, 1))   # mostly negative
                            if val(S, x, w, k, n + 1, killed_step(S), h) > val(S, x, w, k, n + 1, run_step(S), mask(S, x, k + n, h)):
                                mut_neg += 1
                        # mutant: cube rate without the square removed, in place of run, in cut_at
                        if J0 and n >= 1:
                            lc = val(S, x, w, k, n + l, free_step(S, cube_sees_square=False), mask(S, x, k + n, f))
                            if lc != rhs:
                                mut_cube += 1
    say('cut_at: identities', ncut, 'all equal; starts above the cap', nabove, '; illegal starts', nill,
        '; with a cap crossing inside the cut', ncross)
    say('cut_at with J tested at every letter time: equal in all', ncut)
    say('drop_last: inequalities', ndrop, 'all hold; strict in', nstrict)
    say('mutants: strict cap fails in', mut_strict, '| negative payoff violates drop_last in', mut_neg,
        '| cube without square removed fails cut_at in', mut_cube)

# ---------------------------------------------------------------- part 3: across at roots, both splits

def paid(S, y, c, steps, k, F, step=None):
    x, w = S.root(y, c)
    M = S.mass(S.path(x, w), 2 * S.r + 2 * k)
    if M == 0:
        return Fr(0), x, w, M
    return M * val(S, x, w, k, steps, step or killed_step(S), onpath(S, x, F)), x, w, M


def part_across():
    rng = random.Random(3)
    # (p, R, j, n) ; splits: r' = r (m = m' + 1) and r' = r - 1 (m = m')
    cases = [(9, 2, 2, 1), (11, 2, 2, 1), (9, 4, 2, 1), (11, 6, 1, 1), (5, 2, 2, 0), (7, 2, 3, 0), (13, 2, 2, 1),
             (9, 2, 3, 1), (15, 2, 1, 1), (7, 4, 2, 0)]
    tot = holds = strict = 0
    mJ = mG = mW = mC = mS = 0
    olds = 0
    for (p, R, j, n) in cases:
        assert p // 2 + 2 * (n + 1) + 1 <= p
        for r in range(0, j + 1):
            k = j - r
            m = k + n + 1
            for r2 in ([r, r - 1] if r >= 1 else [r]):
                k2 = j - r2
                m2 = k2 + n
                SL = Setup(p, R, r, m)
                SS = Setup(p, R, r2, m2)
                i, q = r + m, r2 + m2
                assert i == j + n + 1 and q == j + n
                c, c2 = SL.inverse(i), SS.inverse(q)
                if p ** (2 * (n + 1)) > 60000:
                    continue
                ys = [rng.randrange(p ** i) for _ in range(6)] + [2 + p * h for h in range(min(p ** max(j - 1, 0), 6))]
                for y in ys:
                    F = payoff(y % 97, None, 0, 9)          # Re F >= 0, any function of the whole path
                    G = payoff(y % 89 + 1000, 2 * q)        # function of the first 2q letters
                    Lv, x, w, M = paid(SL, y, c, n + 1, k, F)
                    Sv, _, _, _ = paid(SS, y, c2, n, k2, G)
                    diff = lambda v, x=x: F(SL.path(x, v)) - G(SL.path(x, v))
                    rhs = M * val(SL, x, w, k, n + 1, run_step(SL), mask(SL, x, k + n, diff)) if M else Fr(0)
                    assert Lv - Sv <= rhs, ('across fails', p, R, r, k, r2, k2, n, y)
                    tot += 1
                    if Lv - Sv < rhs:
                        strict += 1
                    # old_value: S(G) = M * run(mask G)(n+1)
                    og = M * val(SL, x, w, k, n + 1, run_step(SL), mask(SL, x, k + n, onpath(SL, x, G))) if M else Fr(0)
                    assert og == Sv, ('old_value fails', p, R, y)
                    olds += 1
                    if M == 0:
                        continue
                    # mutant: J at n+1 on the right
                    rJ = M * val(SL, x, w, k, n + 1, run_step(SL), mask(SL, x, k + n + 1, diff))
                    if Lv - Sv > rJ:
                        mJ += 1
                    # mutant: G depending on the last pair (whole path): S(G') computed by the short process
                    G2 = payoff(y % 89 + 1000, None)
                    Sv2, _, _, _ = paid(SS, y, c2, n, k2, G2)
                    d2 = lambda v, x=x: F(SL.path(x, v)) - G2(SL.path(x, v))
                    r2v = M * val(SL, x, w, k, n + 1, run_step(SL), mask(SL, x, k + n, d2))
                    og2 = M * val(SL, x, w, k, n + 1, run_step(SL), mask(SL, x, k + n, onpath(SL, x, G2)))
                    if og2 != Sv2:
                        mG += 1
                    # mutants of the law on the right: whole-bin denominator, cube without square, strict cap
                    for which, st in (('W', free_step(SL, whole_bin=True)), ('C', free_step(SL, cube_sees_square=False))):
                        o = M * val(SL, x, w, k, n + 1, st, mask(SL, x, k + n, onpath(SL, x, G)))
                        if o != Sv:
                            if which == 'W':
                                mW += 1
                            else:
                                mC += 1
                    o = M * val(SL, x, w, k, n + 1, run_step(SL), mask(SL, x, k + n, onpath(SL, x, G), strict=True))
                    if o != Sv:
                        mS += 1
    say('across: roots', tot, 'inequality holds in all; strict in', strict, '| old_value equal in', olds)
    say('mutants in across/old_value: J_(n+1):', mJ, '| G of the last pair (old_value fails):', mG,
        '| whole-bin rate:', mW, '| cube without square:', mC, '| strict cap:', mS)

# ---------------------------------------------------------------- part 4: survival examples, ranges

def surv_probs(S, x, w, k, h):
    outp = []
    for t in range(h + 1):
        outp.append(val(S, x, w, k, h, run_step(S), mask(S, x, k + t, lambda v: Fr(1))))
    return tuple(outp)


def part_survival():
    rng = random.Random(4)
    for p in [int(t) for t in os.environ.get('PS', '9,11').split(',')]:
        S = Setup(p, 2, 2, 2)
        seen = {}
        # roots first, then arbitrary starts
        for y in range(0, min(p ** 4, int(os.environ.get('NROOTS', '7000')))):
            if len(seen) > 40:
                break
            x, w = S.root(y)
            d = S.path(x, w)
            if not (S.legal(d, 4) and S.under(d, 4)):
                continue
            pr = surv_probs(S, x, w, 0, 2)
            seen.setdefault(pr, ('root', y))
        say('p=%d R=2 r=2 two pairs, survival (J0,J1,J2) at roots:' % p, sorted(seen, reverse=True)[:12])
        seen2 = {}
        for trial in range(int(os.environ.get('NTRIALS', '400'))):
            x, w = random_start(S, rng)
            d = S.path(x, w)
            if not (S.legal(d, 4) and S.under(d, 4)):
                continue
            pr = surv_probs(S, x, w, 0, 2)
            seen2.setdefault(pr, (x, w))
        target = (Fr(1), Fr(1), Fr(1, 5)) if p == 9 else (Fr(1), Fr(1), Fr(2, 7))
        say('  arbitrary starts: distinct triples', len(seen2), '| target', target, 'reached:',
            target in seen2 or target in seen, '| (1,0,0) reached:', (Fr(1), Fr(0), Fr(0)) in seen2 or (Fr(1), Fr(0), Fr(0)) in seen)
        for key in ((Fr(1), Fr(0), Fr(0)),):
            ex = seen2.get(key) or seen.get(key)
            if ex and ex[0] != 'root':
                x, w = ex
                say('  (1,0,0) start: total mass of the continued draw =', val(S, x, w, 0, 2, run_step(S), lambda v: Fr(1)))
    # the hypotheses on the recorded ranges
    for n in (800, 1129):
        pmin = min(p for p in range(1, 10 ** 6) if p // 2 + 2 * (n + 1) + 1 <= p)
        pmin3 = min(p for p in range(1, 10 ** 6) if 3 * (p // 2 + 2 * n) <= 2 * p)
        say('n=%d: least p with floor(p/2)+2(n+1)+1<=p: %d; least p with 3(floor(p/2)+2n)<=2p: %d; 20(n+1)=%d'
            % (n, pmin, pmin3, 20 * (n + 1)))
    bad = [(n, p) for n in range(0, 200) for p in range(20 * (n + 1), 20 * (n + 1) + 400)
           if not (p // 2 + 2 * (n + 1) + 1 <= p and 3 * (p // 2 + 2 * (n + 1)) <= 2 * p)]
    say('20(n+1) <= p implies both hypotheses (with h = n+1): violations for n<200, p in [20(n+1), +400):', len(bad))


if __name__ == '__main__':
    part = sys.argv[1]
    {'law': part_law, 'cut': part_cut, 'across': part_across, 'survival': part_survival}.get(part, lambda: None)()


def part_extra():
    rng = random.Random(5)
    # (1) what run computes off the room condition: legal above-cap starts with room; illegal starts
    above_room = above_room1 = ill = ill_gt1 = 0
    for (p, R) in [(5, 2), (7, 2), (5, 3), (9, 2), (4, 3), (7, 6)]:
        S = Setup(p, R, 2, 1)
        for trial in range(150):
            x, w = random_start(S, rng)
            if rng.random() < 0.3:
                x = (x[0], x[0]) + x[2:]
            d = S.path(x, w)
            tot = val(S, x, w, 0, 1, run_step(S), lambda v: Fr(1))
            if S.legal(d, 4) and not S.under(d, 4) and all(S.used(d, 4, c) + 2 <= S.avail(c) for c in range(R)):
                above_room += 1
                above_room1 += (tot == 1)
            if not S.legal(d, 4):
                ill += 1
                ill_gt1 += (tot > 1)
    say('run off the room condition: legal starts above the cap with room', above_room, 'mass 1 in', above_room1,
        '| illegal starts', ill, 'with run(1) > 1 in', ill_gt1)
    # (2) mutant G of the last pair in across itself
    viol = tot = 0
    for (p, R, j, n) in [(9, 2, 2, 1), (11, 2, 2, 1), (5, 2, 2, 0), (7, 2, 3, 0), (9, 4, 2, 1)]:
        for r in range(1, j + 1):
            k = j - r; m = k + n + 1; r2 = r; k2 = j - r2; m2 = k2 + n
            SL, SS = Setup(p, R, r, m), Setup(p, R, r2, m2)
            c, c2 = SL.inverse(r + m), SS.inverse(r2 + m2)
            for y in [rng.randrange(p ** (r + m)) for _ in range(12)]:
                for seed in range(3):
                    F = payoff(seed, None, 0, 9)
                    G2 = payoff(seed + 50, None, 0, 9)     # depends on the last pair too
                    Lv, x, w, M = paid(SL, y, c, n + 1, k, F)
                    if M == 0:
                        continue
                    Sv, _, _, _ = paid(SS, y, c2, n, k2, G2)
                    d2 = lambda v, x=x: F(SL.path(x, v)) - G2(SL.path(x, v))
                    rhs = M * val(SL, x, w, k, n + 1, run_step(SL), mask(SL, x, k + n, d2))
                    tot += 1
                    viol += (Lv - Sv > rhs)
    say('mutant G of the last pair: across inequality violated in', viol, 'of', tot)


if __name__ == '__main__' and sys.argv[1] == 'extra':
    part_extra()
