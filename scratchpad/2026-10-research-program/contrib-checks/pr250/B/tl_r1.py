"""Referee B, pull request 250: R = 1 exact computation at large p, where every hypothesis can hold.

At R = 1 there is one bin, so after t new draws the number of spare letters is N - t (N = |S|) whatever was drawn,
and a path's probability depends only on which tracked letters it contains. Sequences over the 2(n+1) new letters
are enumerated with each position either a tracked fresh letter (at most once) or 'other'; the weight of a sequence is
prod over 'other' positions of (N - t - #unused tracked fresh letters at t), over the falling factorial (N)_{2(n+1)}.
Exact integers and fractions. Written from the record, not from the contributed check.py.
"""
import sys, itertools
from fractions import Fraction as Fr

MAXSEQ = 2_000_000  # size limit

def Kn(n):
    T = 2 * (n + 1)
    return (8 * (Fr(3, 2) ** T - 1) * T + 4 + 6 * n * n + 2 * n + 1) * Fr(4, 3) ** (2 * n + 1)

def Cn(n):
    return 3 * n * (Kn(n) + 1) + 4 * n * n * (9 ** (n + 1) + n + 1)

def falling(N, k):
    out = 1
    for t in range(k): out *= N - t
    return out

def sequences(n, fresh):
    L = 2 * (n + 1)
    out = []
    def rec(seq, avail):
        if len(out) > MAXSEQ: raise RuntimeError('size limit')
        if len(seq) == L:
            out.append(tuple(seq)); return
        for x in sorted(avail):
            rec(seq + [x], avail - {x})
        rec(seq + [None], avail)
    rec([], frozenset(fresh))
    return out

class Setting:
    """p, n, j; fresh tracked letters (labels 'f0', 'f1', ...); history tracked letters with their pair index of use."""
    def __init__(s, p, n, j, nfresh, hist_use):
        s.p, s.n, s.j = p, n, j
        s.b = p
        s.N = p - 1 - 2 * j
        s.fresh = [f'f{t}' for t in range(nfresh)]
        s.hist = dict(hist_use)  # label -> pair index < j
        s.seqs = sequences(n, s.fresh)
        s.den = falling(s.N, 2 * (n + 1))
        s.wts = []
        for seq in s.seqs:
            num = 1; avail = len(s.fresh)
            for t, x in enumerate(seq):
                if x is None: num *= s.N - t - avail
                else: avail -= 1
            s.wts.append(num)
        assert sum(s.wts) == s.den
        s.u = 1 - Fr(2 * j, p)
    def present(s, x, d, l, seq):
        lim = min(l, d)
        if x in s.hist:
            return not (s.hist[x] < lim)
        for t, y in enumerate(seq):
            if y == x and s.j + t // 2 < lim: return False
        return True
    def hyp(s, extra_dev=Fr(0)):
        p, n = s.p, s.n
        Dbin = abs(Fr(s.N, p) - s.u)
        Dwt = abs(Fr(falling(s.N, n), p ** n) - s.u ** n)
        D = max(Dbin, Dwt, abs(extra_dev))
        T = 2 * (n + 1)
        ok = Fr(3, 4) <= s.u <= 1 and D <= Fr(1, 10) and 20 * T <= 3 * p and 2 <= p ** n \
            and 2 * (s.j + n + 1) <= s.b and 2 * (s.j + n + 1) + 1 <= p // 2
        return D, ok

def evaluate(st, atoms, due, weighted):
    n, j, b, u = st.n, st.j, st.b, st.u
    i = j + n; a = len(due)
    lam = lambda l: 1 - Fr(2 * l, b)
    W = sum(w for _, w in atoms)
    def centre(l):
        if weighted:
            out = W
            for d in due: out *= lam(min(l, d))
            return out
        return lam(l) ** a
    act = [q for q in range(a) if due[q] > i]
    A = len(act)
    alive = lambda xs, l, seq: all(st.present(xs[q], due[q], l, seq) for q in range(a))
    Hj = sum(w for xs, w in atoms if alive(xs, j, ()))
    Hj_fresh = sum(w for xs, w in atoms if alive(xs, j, ()) and all(x not in st.hist for x in xs))
    Eloss = 0; viol = 0; EZnum = 0
    for seq, wt in zip(st.seqs, st.wts):
        first, last = seq[:2 * n], seq[2 * n:]
        Hi = sum(w for xs, w in atoms if alive(xs, i, seq))
        Hi1 = sum(w for xs, w in atoms if alive(xs, i + 1, seq))
        lost = sum(w for xs, w in atoms if alive(xs, i, seq) and any(xs[q] in last for q in act))
        if Hi - Hi1 != lost: viol += 1
        Eloss += lost * wt
    Eloss = Fr(Eloss) / st.den
    EZ = (centre(i) - centre(i + 1)) - Eloss
    M = Fr(2 * A) / (b * u)
    dj = Hj - centre(j)
    B0 = Fr(4 * A * (a - 1) * (n + 1), b * b) * (W if weighted else 1)
    return dict(A=A, a=a, Hj=Hj, Hj_fresh=Hj_fresh, Eloss=Eloss, M=M, dj=dj, EZ=EZ, B0=B0, viol=viol,
                aligned=weighted or all(d > i for d in due))

def tol(n, A, b, u, D, p):
    return 2 * A * Kn(n) * (D + Fr(1, p)) / (b * u) + Fr(4 * A * A * 9 ** (n + 1), b * b)

def report(st, name, atoms, due, weighted, out):
    r = evaluate(st, atoms, due, weighted)
    p, n, b, u = st.p, st.n, st.b, st.u
    D, ok = st.hyp()              # Balanced and WordTests only (expected_loss, restore)
    D2, ok2 = st.hyp(r['dj'])     # also |delta_j| <= D (drift, uniform_drift)
    A, M, Hj = r['A'], r['M'], r['Hj']
    E = tol(n, A, b, u, D, p)
    E2 = tol(n, A, b, u, D2, p)
    el = abs(r['Eloss'] - M * Hj)
    res = dict(expected_loss=el <= E)
    if r['aligned']:
        res['restore'] = -E - r['B0'] <= r['EZ'] + M * r['dj'] <= E
        res['drift'] = abs(r['EZ']) <= E2 + r['B0'] + M * D2
        res['uniform_drift'] = abs(r['EZ']) <= Cn(n) * (D2 + Fr(1, p)) / b
    mut = {}
    a = r['a']; i = st.j + n
    Age = sum(1 for d in due if d >= i)
    mut['factor1'] = abs(r['Eloss'] - Fr(A) / (b * u) * Hj) <= E
    mut['noA2'] = el <= 2 * A * Kn(n) * (D + Fr(1, p)) / (b * u)
    mut['Aall'] = abs(r['Eloss'] - Fr(2 * a) / (b * u) * Hj) <= tol(n, a, b, u, D, p)
    mut['Age'] = abs(r['Eloss'] - Fr(2 * Age) / (b * u) * Hj) <= tol(n, Age, b, u, D, p)
    mut['nou'] = abs(r['Eloss'] - Fr(2 * A, b) * Hj) <= E
    mut['fresh'] = abs(r['Eloss'] - M * r['Hj_fresh']) <= E
    mut['uniform_drift_noalign'] = abs(r['EZ']) <= Cn(n) * (D2 + Fr(1, p)) / b
    print(f"[{name}] p={p} n={n} j={st.j} u={u} hyp={ok} hyp_drift={ok2} D={float(D):.4g} D_drift={float(D2):.4g} A={A} a={a} Hj={Hj} "
          f"Eloss*b={float(r['Eloss'] * b):.10g} M*Hj*b={float(M * Hj * b):.10g} |dev|/E={float(el / E) if E else 0:.4g} "
          f"viol={r['viol']} aligned={r['aligned']} EZ*b={float(r['EZ'] * b):.6g} "
          f"Cn(D+1/p)={float(Cn(n) * (D2 + Fr(1, p))):.4g} holds={res} mutant_holds={mut}", file=out, flush=True)
    return r, res, mut

def suite(p, n, jfrac, out):
    j = int(p * jfrac)
    st = Setting(p, n, j, 3, {'h0': 0, 'hlast': j - 1})
    i = j + n
    lam = lambda l: 1 - Fr(2 * l, p)
    f0, f1, f2 = st.fresh
    cases = []
    cases.append(('single active', [((f0,), Fr(1))], (i + 1,), True))
    cases.append(('single frozen d=i', [((f0,), Fr(1))], (i,), True))
    cases.append(('A=0 all expired', [((f0,), Fr(1))], (j,), True))
    cases.append(('already lost', [(('h0',), Fr(1))], (i + 1,), True))
    if n >= 2:
        cases.append(('pair both active', [((f0, f1), Fr(1))], (i + 1, i + 1), True))
        cases.append(('pair inside+active', [((f0, f1), Fr(1))], (j + 1, i + 1), True))
        cases.append(('pair d=i + active', [((f0, f1), Fr(1))], (i, i + 1), True))
        cases.append(('expired used letter', [(('hlast', f1), Fr(1))], (j - 1, i + 1), True))
        # centred, delta_j = 0 exactly: alive atom plus a dead atom (h0 used at pair 0 < deadline)
        for dd in ((i + 1, i + 1), (j + 1, i + 1)):
            W = Fr(1, 2)
            w1 = W * lam(min(j, dd[0])) * lam(min(j, dd[1]))
            cases.append((f'weighted centred due={dd[0]-j}+j,{dd[1]-j}+j', [((f0, f1), w1), (('h0', f2), W - w1)], dd, True))
        a = 2
        cases.append(('ordinary centred aligned', [((f0, f1), lam(j) ** a)], (i + 1, i + 1), False))
        cases.append(('ordinary centred NOT aligned (d=j+1)', [((f0, f1), lam(j) ** a)], (j + 1, i + 1), False))
    if n >= 3:
        cases.append(('triple mixed', [((f0, f1, f2), Fr(1))], (j + 1, i + 1, i + 1), True))
        W = Fr(1, 2)
        w1 = W * lam(j) ** 3
        cases.append(('weighted centred triple', [((f0, f1, f2), w1), (('h0', f1, f2), W - w1)], (i + 1, i + 1, i + 1), True))
    for c in cases:
        report(st, *c, out)
    return st

if __name__ == '__main__':
    which = sys.argv[1] if len(sys.argv) > 1 else 'tiny'
    out = sys.stdout
    if which == 'tiny':
        suite(10 ** 6 + 3, 2, Fr(1, 10), out)
    elif which == 'count529':
        st = Setting(10 ** 10 + 19, 3, 2, 3, {})
        print('sequences with 3 tracked letters at n=3:', len(st.seqs), file=out)
    else:
        for p in (10 ** 5 + 3, 10 ** 7 + 19, 10 ** 9 + 7, 10 ** 12 + 39):
            for n in (1, 2, 3):
                for jf in (Fr(1, 1000), Fr(1, 10)):
                    suite(p, n, jf, out)
