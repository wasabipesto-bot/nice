"""Referee B, pull request 250: exact enumeration of the continued square-first draw (any R, small p).

Written from the record (C4.36 sec. 4-5.2, C4.44 sec. 2 and 3.2, C4.51 to C4.57), not from the contributed check.py.
Words: w in [0, b^m), w = C mod R^m, base-b digits from the units. Digit k has its residue mod R forced by
C and the lower digits (e_k recursion below); the letter is uniform among the unused nonzero letters of that bin.
Depth = number of pairs. A coordinate with letter x and deadline d is present at depth l iff x != 0 and x is not
among the letters of the first min(l, d) pairs. Exact fractions throughout.
"""
import sys, itertools
from fractions import Fraction as Fr
from math import gcd

LIMIT_PATHS = 3_000_000  # size limit inside the script

class Word:
    def __init__(s, p, R, m, C):
        s.p, s.R, s.m = p, R, m
        s.mod = R ** m
        s.e = C % s.mod  # residue still to be matched, scaled
        s.k = 0
    def offset(s):
        p, R = s.p, s.R
        if R == 1:
            return 0
        inv = pow(pow(p, s.k, R), -1, R)
        return (s.e * inv) % R
    def push(s, d):
        p, R = s.p, s.R
        t = Word.__new__(Word)
        t.p, t.R, t.m, t.k = p, R, s.m, s.k + 1
        rem = R ** (s.m - s.k - 1)
        num = s.e - d * p ** s.k
        assert num % R == 0
        t.mod = rem
        t.e = (num // R) % rem
        return t

def bin_letters(p, R, o):
    return [o + R * i for i in range(p)]

def draw(p, R, used, words, npairs, letter_pair_index0, tracked):
    """All paths of npairs pairs (square, cube), projected: untracked letters -> None.
    Returns dict projected_path -> probability, and the per-path cap data is not needed here."""
    out = {}
    count = [0]
    eq = [Fr(0)]
    def rec(ws, used, path, prob, offs=()):
        t = len(path)
        if t == 2 * npairs:
            if offs[-1] == offs[-2]:
                eq[0] += prob
            key = tuple(path)
            out[key] = out.get(key, 0) + prob
            count[0] += 1
            if count[0] > LIMIT_PATHS:
                raise RuntimeError("size limit")
            return
        side = t % 2
        w = ws[side]
        o = w.offset()
        spare = [x for x in bin_letters(p, R, o) if x != 0 and x not in used]
        if not spare:
            raise RuntimeError("no spare letter")
        q = prob / len(spare)
        for x in spare:
            nw = list(ws); nw[side] = w.push(x)
            rec(nw, used | {x}, path + [x], q, offs + (o,))
    rec(list(words), frozenset(used), [], Fr(1))
    # project
    proj = {}
    for key, pr in out.items():
        k2 = tuple(x if x in tracked else None for x in key)
        proj[k2] = proj.get(k2, 0) + pr
    return proj, count[0], eq[0]

def present(x, d, l, hist_pairs, newpath, j):
    """x present at depth l with deadline d. hist_pairs: list of pairs (pair index 0..j-1). newpath: letters of
    new pairs (pair index j + t//2)."""
    if x == 0:
        return False
    lim = min(l, d)
    for idx in range(min(lim, j)):
        if x in hist_pairs[idx]:
            return False
    for t, y in enumerate(newpath):
        if j + t // 2 < lim and y == x:
            return False
    return True

def word_tests_D(p, R, n, S, u):
    """max over classes mod R^n and R^(n+1) of |fraction of length-n words (digits distinct, all in S) - u^n|.
    Empty class counts as fraction 0."""
    b = p * R
    worst = Fr(0)
    for M in (R ** n, R ** (n + 1)):
        tot = [0] * M; good = [0] * M
        for w in range(b ** n):
            c = w % M
            tot[c] += 1
            ds = [(w // b ** t) % b for t in range(n)]
            if len(set(ds)) == n and all(d in S for d in ds):
                good[c] += 1
        for c in range(M):
            f = Fr(good[c], tot[c]) if tot[c] else Fr(0)
            worst = max(worst, abs(f - u ** n))
    return worst

def windows(p, R, n):
    b = p * R; P = R ** (n + 1)
    sub = lambda a, c: max(a - c, 0)
    for l in range(n + 1):
        for t in range(n + 1):
            if 2 * P <= b ** n and P * p ** sub(n, l) <= b ** n and P <= b ** sub(n, t) \
               and P * p ** sub(n, t) <= b ** sub(n, l):
                return True
    return False

def Kn(n):
    T = 2 * (n + 1)
    return (8 * (Fr(3, 2) ** T - 1) * T + 4 + 6 * n * n + 2 * n + 1) * Fr(4, 3) ** (2 * n + 1)

def Cn(n):
    return 3 * n * (Kn(n) + 1) + 4 * n * n * (9 ** (n + 1) + n + 1)


# ---------------------------------------------------------------- evaluation of one test on one case
def evaluate(case, test, proj):
    p, R, n, j = case['p'], case['R'], case['n'], case['j']
    b = p * R; i = j + n
    hist = case['hist_pairs']; S = case['S']
    u = 1 - Fr(2 * j, b)  # u = lambda_j
    atoms, due, weighted = test['atoms'], test['due'], test['weighted']
    a = len(due)
    lam = lambda l: 1 - Fr(2 * l, b)
    W = sum(w for _, w in atoms)
    def centre(l):
        if weighted:
            out = W
            for d in due: out *= lam(min(l, d))
            return out
        return lam(l) ** a
    act = [q for q in range(a) if due[q] > i]            # live: deadline > i
    act_ge = [q for q in range(a) if due[q] >= i]        # mutant: deadline >= i
    A = len(act)
    res = dict(A=A, a=a)
    Hj = sum(w for xs, w in atoms if all(present(xs[q], due[q], j, hist, (), j) for q in range(a)))
    # mutant: expired letters must be fresh at j
    Hj_fresh = sum(w for xs, w in atoms if all(present(xs[q], due[q], j, hist, (), j) for q in range(a))
                   and all(x in S for x in xs))
    Eloss = Fr(0); Eover = Fr(0); EZ = Fr(0)
    viol = dict(exact=0, low=0, high=0, once_lo=0, once_hi=0, m_ge=0, m_all=0, m_one=0)
    touch = {}  # (atom, q, slot) -> prob of touched
    low_ev = {}; high_ev = {}
    for path, pr in proj.items():
        path = list(path); first = path[:2 * n]; last = path[2 * n:]
        Hi = Hi1 = lost = 0
        for ai, (xs, w) in enumerate(atoms):
            alj = all(present(xs[q], due[q], j, hist, (), j) for q in range(a))
            ali = all(present(xs[q], due[q], i, hist, path, j) for q in range(a))
            ali1 = all(present(xs[q], due[q], i + 1, hist, path, j) for q in range(a))
            hit = any(xs[q] in last for q in act)
            Hi += w * ali; Hi1 += w * ali1
            fl = 1 if (ali and hit) else 0
            lost += w * fl
            two = sum(1 for q in act for s in (0, 1) if ali and last[s] == xs[q])
            over = sum(1 for q in act for q2 in act if last[0] == xs[q] and last[1] == xs[q2])
            if not (fl <= two <= fl + over): viol['once_lo' if fl > two else 'once_hi'] += 1
            # mutants of `once`
            two_ge = sum(1 for q in act_ge for s in (0, 1) if ali and last[s] == xs[q])
            over_ge = sum(1 for q in act_ge for q2 in act_ge if last[0] == xs[q] and last[1] == xs[q2])
            if not (two_ge <= fl + over_ge): viol['m_ge'] += 1
            two_all = sum(1 for q in range(a) for s in (0, 1) if ali and last[s] == xs[q])
            over_all = sum(1 for q in range(a) for q2 in range(a) if last[0] == xs[q] and last[1] == xs[q2])
            if not (two_all <= fl + over_all): viol['m_all'] += 1
            one = sum(1 for q in act if ali and last[0] == xs[q])
            if fl > one: viol['m_one'] += 1
            Eover += w * over * pr
            if alj:
                for q in act:
                    for s in (0, 1):
                        lo = all(x not in first for x in xs) and last[s] == xs[q]
                        ev = ali and last[s] == xs[q]
                        hi = xs[q] not in first and last[s] == xs[q]
                        if lo > ev: viol['low'] += 1
                        if ev > hi: viol['high'] += 1
                        key = (ai, q, s)
                        touch[key] = touch.get(key, 0) + (pr if ev else 0)
                        low_ev[key] = low_ev.get(key, 0) + (pr if lo else 0)
                        high_ev[key] = high_ev.get(key, 0) + (pr if hi else 0)
        if Hi - Hi1 != lost: viol['exact'] += 1
        Eloss += lost * pr
        EZ += ((centre(i) - centre(i + 1)) - lost) * pr
    M = Fr(2 * A, 1) / (b * u)
    dj = Hj - centre(j)
    # realised single-hit relative errors |b u P - 1|
    rel = max([abs(b * u * P - 1) for P in touch.values()] or [Fr(0)])
    rel_lo = max([abs(b * u * P - 1) for P in low_ev.values()] or [Fr(0)])
    rel_hi = max([abs(b * u * P - 1) for P in high_ev.values()] or [Fr(0)])
    res.update(Hj=Hj, Hj_fresh=Hj_fresh, Eloss=Eloss, M=M, dev_loss=Eloss - M * Hj, Eover=Eover, EZ=EZ, dj=dj,
               restore=EZ + M * dj, rel=rel, rel_lo=rel_lo, rel_hi=rel_hi, viol=viol,
               B0=Fr(4 * A * (a - 1) * (n + 1), b * b) * (W if weighted else 1),
               aligned=(weighted or all(d > i for d in due)))
    return res

def tolerance(n, A, b, u, D, p):
    return 2 * A * Kn(n) * (D + Fr(1, p)) / (b * u) + Fr(4 * A * A * 9 ** (n + 1), b * b)


# ---------------------------------------------------------------- cases
def make_case(p, R, n, lower, C1, C2, k, pick):
    r = len(lower)
    m = k + n + 2
    w1, w2 = Word(p, R, m, C1), Word(p, R, m, C2)
    hist = [frozenset(pr) for pr in lower]
    used = set(x for pr in lower for x in pr)
    for t in range(k):
        pr = []
        for side in (0, 1):
            w = w1 if side == 0 else w2
            o = w.offset()
            spare = [x for x in bin_letters(p, R, o) if x != 0 and x not in used]
            x = spare[pick % len(spare)]
            used.add(x); pr.append(x)
            if side == 0: w1 = w1.push(x)
            else: w2 = w2.push(x)
        hist.append(frozenset(pr))
    j = r + k
    S = frozenset(x for x in range(1, p * R) if x not in used)
    return dict(p=p, R=R, n=n, j=j, hist_pairs=hist, S=S, used=frozenset(used), words=(w1, w2), lower=lower)

def hypotheses(case):
    p, R, n, j = case['p'], case['R'], case['n'], case['j']
    b = p * R; u = 1 - Fr(2 * j, b); T = 2 * (n + 1)
    Dbin = max(abs(Fr(sum(1 for x in bin_letters(p, R, o) if x in case['S']), p) - u) for o in range(R))
    Dwt = word_tests_D(p, R, n, case['S'], u)
    D = max(Dbin, Dwt)
    bal = Fr(3, 4) <= u <= 1 and D <= Fr(1, 10) and 20 * T <= 3 * p
    return dict(u=u, D=D, Dbin=Dbin, Dwt=Dwt, bal=bal, win=windows(p, R, n), cop=gcd(p, R) == 1,
                room=2 * (j + n + 1) <= b)

def make_tests(case):
    n, j = case['n'], case['j']; i = j + n
    p, R = case['p'], case['R']
    S = sorted(case['S'])
    fresh = []
    for o in range(R):
        xs = [x for x in S if x % R == o]
        if xs: fresh.append(xs[0])
    fresh = fresh[:4]
    if len(fresh) < 3:
        fresh = S[:3]
    lower_letter = sorted(case['hist_pairs'][0])[0]     # used at pair 0
    frozen_letter = sorted(case['hist_pairs'][-1])[0]    # used at pair j-1
    tracked = fresh + [lower_letter, frozen_letter]
    dset = sorted(set(d for d in (0, 1, j, j + 1, i, i + 1, i + 5) if d >= 0))
    tests = []
    for x in tracked:
        for d in dset:
            for wc in (True, False):
                tests.append(dict(atoms=[((x,), Fr(1))], due=(d,), weighted=wc, tag='single'))
    if n >= 2:
        two = [(x, y) for x in tracked for y in tracked if x != y][:24]
        for (x, y) in two:
            for dd in ((j + 1, i + 1), (i + 1, i + 1), (i, i + 1), (j, i + 1), (i, i)):
                tests.append(dict(atoms=[((x, y), Fr(1))], due=dd, weighted=True, tag='pair'))
        x, y, z = fresh[0], fresh[1], fresh[2]
        for dd in ((i + 1, i + 1), (j + 1, i + 1)):
            tests.append(dict(atoms=[((x, y), Fr(1, 2)), ((y, z), Fr(1, 4)), ((z, lower_letter), Fr(1, 8))],
                              due=dd, weighted=True, tag='multi'))
            tests.append(dict(atoms=[((x, y), Fr(1, 2)), ((y, z), Fr(1, 4))], due=dd, weighted=False, tag='multi'))
    return tracked, tests

def run_case(p, R, n, lower, C1, C2, k, pick, out):
    case = make_case(p, R, n, lower, C1, C2, k, pick)
    hyp = hypotheses(case)
    tracked, tests = make_tests(case)
    proj, cnt, eqm = draw(p, R, case['used'], case['words'], n + 1, None, set(tracked))
    tot = sum(proj.values())
    b = p * R; u = hyp['u']; D = hyp['D']
    agg = dict(tests=0, viol=0, el_ok=0, el_fail=0, rs_ok=0, rs_fail=0, dbl_ok=0,
               mut=dict(f1=0, noA2=0, Aall=0, Age=0, nou=0, fresh=0),
               mech=dict(m_ge=0, m_all=0, m_one=0), worst_rel=Fr(0), A0=0, dead=0, expired=0, inside=0, dhit=0)
    for t in tests:
        r = evaluate(case, t, proj)
        agg['tests'] += 1
        v = r['viol']
        agg['viol'] += v['exact'] + v['low'] + v['high'] + v['once_lo'] + v['once_hi']
        for key in ('m_ge', 'm_all', 'm_one'):
            agg['mech'][key] += 1 if v[key] else 0
        A = r['A']; M = r['M']; Hj = r['Hj']
        E = tolerance(n, A, b, u, D, p)
        if abs(r['dev_loss']) <= E: agg['el_ok'] += 1
        else: agg['el_fail'] += 1
        if r['aligned']:
            if -E - r['B0'] <= r['restore'] <= E: agg['rs_ok'] += 1
            else: agg['rs_fail'] += 1
        if r['Eover'] <= Fr(4 * A * A * 9 ** (n + 1), b * b) * sum(w for _, w in t['atoms']): agg['dbl_ok'] += 1
        agg['worst_rel'] = max(agg['worst_rel'], r['rel'])
        agg['A0'] += A == 0
        agg['dead'] += r['Hj'] == 0
        agg['dhit'] += r['Eover'] > 0
        agg['inside'] += any(case['j'] < d <= case['j'] + n for d in t['due'])
        agg['expired'] += any(d <= case['j'] and any(xs[q] not in case['S'] and xs[q] != 0 for xs, _ in t['atoms'])
                              for q, d in enumerate(t['due'])) and r['Hj'] > 0
        # bound-level mutants
        a = r['a']
        Age = sum(1 for d in t['due'] if d >= case['j'] + n)
        checks = dict(f1=(Fr(A, b) / u, E), noA2=(M, 2 * A * Kn(n) * (D + Fr(1, p)) / (b * u)),
                      Aall=(Fr(2 * a, b) / u, tolerance(n, a, b, u, D, p)),
                      Age=(Fr(2 * Age, b) / u, tolerance(n, Age, b, u, D, p)), nou=(Fr(2 * A, b), E))
        for name, (lead, tol) in checks.items():
            if abs(r['Eloss'] - lead * Hj) > tol: agg['mut'][name] += 1
        if abs(r['Eloss'] - M * r['Hj_fresh']) > E: agg['mut']['fresh'] += 1
    line = (f"p={p} R={R} n={n} j={case['j']} lower={lower} C=({C1},{C2}) pick={pick} paths={cnt} proj={len(proj)} "
            f"mass={tot} eqoff={eqm} u={u} D={float(D):.4g} bal={hyp['bal']} win={hyp['win']} cop={hyp['cop']} "
            f"| tests={agg['tests']} pathwise_viol={agg['viol']} expected_loss ok/fail={agg['el_ok']}/{agg['el_fail']} "
            f"restore ok/fail={agg['rs_ok']}/{agg['rs_fail']} dbl_ok={agg['dbl_ok']} max|buP-1|={float(agg['worst_rel']):.4g} "
            f"A0={agg['A0']} deadHj={agg['dead']} expired_used={agg['expired']} inside={agg['inside']} doublehit={agg['dhit']} "
            f"mech_mutants_failing(tests)={agg['mech']} bound_mutants_failing(tests)={agg['mut']}")
    print(line, file=out, flush=True)
    return agg, hyp

if __name__ == '__main__':
    which = sys.argv[1] if len(sys.argv) > 1 else 'tiny'
    out = sys.stdout
    if which == 'tiny':
        run_case(7, 2, 1, [(1, 2)], 3, 6, 1, 0, out)
    elif which == 'small':
        grid = []
        for (p, R) in ((5, 2), (7, 2), (5, 3), (7, 3), (5, 4), (7, 4), (5, 6), (7, 6), (9, 2), (9, 4), (11, 2), (11, 3),
                       (11, 4), (11, 6), (13, 6)):
            for (C1, C2) in ((0, 0), (1, 5), (3, 2)):
                for pick in (0, 1):
                    grid.append((p, R, 1, [(1, 2)], C1, C2, 1, pick))
        for (p, R) in ((5, 2), (7, 2), (5, 3), (7, 3), (5, 4), (7, 4), (5, 6), (7, 6), (9, 2)):
            for (C1, C2) in ((0, 0), (1, 5)):
                grid.append((p, R, 2, [(1, 2)], C1, C2, 1, 0))
        for g in grid:
            try:
                run_case(*g, out)
            except RuntimeError as e:
                print('skip', g, str(e), file=out, flush=True)


def repro(out):
    """The notes' (p,R,n) = (9,2,2) table: lower letters (1,2), frozen pair (3,4), m = 5, square class from
    b^5 - off*b + 3, cube class from b^5 - 8b + 4, both modulo R^5 (the frozen digit 0 fixes them mod b)."""
    p, R, n = 9, 2, 2
    b = p * R; m = 5
    for off in (4, 5):
        C1 = (b ** m - off * b + 3) % R ** m
        C2 = (b ** m - 8 * b + 4) % R ** m
        w1, w2 = Word(p, R, m, C1), Word(p, R, m, C2)
        assert w1.offset() == 3 % R and w2.offset() == 4 % R
        w1, w2 = w1.push(3), w2.push(4)
        used = {1, 2, 3, 4}
        hist = [frozenset((1, 2)), frozenset((3, 4))]
        j = 2; i = j + n
        proj, cnt, eqm = draw(p, R, used, (w1, w2), n + 1, None, {5, 6})
        def pres(x, d, l, path):
            return present(x, d, l, hist, path, j)
        gl = gh = dbl = Fr(0)
        for path, pr in proj.items():
            first, last = path[:2 * n], path[2 * n:]
            # middle: (5,6) due (j+1, i+1): active = {6}
            due = (j + 1, i + 1); xs = (5, 6)
            ali = all(pres(xs[q], due[q], i, path) for q in range(2))
            for s in (0, 1):
                lo = all(x not in first for x in xs) and last[s] == 6
                ev = ali and last[s] == 6
                hi = 6 not in first and last[s] == 6
                gl += pr * (ev - lo); gh += pr * (hi - ev)
            due2 = (i + 1, i + 1)
            ali2 = all(pres(xs[q], due2[q], i, path) for q in range(2))
            if ali2 and set(last) == {5, 6}:
                dbl += pr
        print(f"repro off={off}: leaves={cnt} mass={sum(proj.values())} eqoff={eqm} actual-lower={gl} "
              f"upper-actual={gh} double={dbl}", file=out, flush=True)

if __name__ == '__main__' and len(sys.argv) > 1 and sys.argv[1] == 'repro':
    repro(sys.stdout)
