#!/usr/bin/env python3
"""REP.2: join the frozen predictions (REP/model/predictions.csv) with the counts (REP/count/counts.csv) and apply the
rules of REP/model/TEST.md. Written 2026-11-30 05:58 UTC, before REP/count/ held any result."""
import csv, math, collections, hashlib, sys
R = '/home/claude/projects/nice/scratchpad/2026-10-research-program/REP/'
FROZEN = '94e72ef2a6e1a2fc3f9721960ce5509a3ed483736d7eb0793a4bdf9d1a9ace47'
h = hashlib.sha256(open(R + 'model/predictions.csv', 'rb').read()).hexdigest()
assert h == FROZEN, 'predictions.csv is not the frozen file'
pred = collections.defaultdict(lambda: [0.0, 0.0]); Nmodel = {}
for r in csv.DictReader(open(R + 'model/predictions.csv')):
    b, T, K = int(r['base']), int(r['T']), int(r['K'])
    pred[(b, T, K)] = [float(r['E_lead']), float(r['E_nolead'])]; Nmodel[(b, T)] = int(r['N'])
obs = collections.defaultdict(int); Ncount = collections.defaultdict(int)
for r in csv.DictReader(open(R + 'count/counts.csv')):
    b, T, K, c = int(r['base']), int(r['T']), int(r['K']), int(r['count'])
    if 12 <= b <= 36 and T in (b - 1, b + 1): obs[(b, T, K)] += c; Ncount[(b, T)] += c
bad = [(k, Nmodel[k], Ncount.get(k)) for k in Nmodel if Ncount.get(k) != Nmodel[k]]
print('classes in the model', len(Nmodel), '| in the counts', len(Ncount), '| N mismatches', bad[:6])
def garwood(o, cl=0.95):
    # exact Poisson interval by bisection on the cdf
    def cdf(k, mu):
        if k < 0: return 0.0
        t = math.exp(-mu); s = t
        for i in range(1, k + 1): t *= mu / i; s += t
        return s
    if o > 300:    # normal approximation (added 06:20 UTC, widened 06:25: the exact sum underflows above about 700;
                   # the intervals are for display only, the rules of TEST.md use sigma from E)
        return o - 1.96 * math.sqrt(o), o + 1.96 * math.sqrt(o)
    a = (1 - cl) / 2
    def solve(f, lo, hi):
        for _ in range(200):
            m = (lo + hi) / 2
            if f(m): lo = m
            else: hi = m
        return (lo + hi) / 2
    lo = 0.0 if o == 0 else solve(lambda mu: 1 - cdf(o - 1, mu) < a, 0, o + 1)
    hi = solve(lambda mu: cdf(o, mu) > a, o, 3 * o + 30)
    return lo, hi
def cell(dT, u, bases=range(12, 37), col=0):
    O = E = 0.0
    for b in bases:
        T = b + dT; K = b - u
        if (b, T) not in Nmodel: continue
        sc = Ncount.get((b, T), Nmodel[(b, T)]) / Nmodel[(b, T)]
        O += obs.get((b, T, K), 0); E += pred[(b, T, K)][col] * sc
    return O, E
def show(name, dT, u, **kw):
    O, E = cell(dT, u, **kw)
    if E <= 0: print(f'{name}: no expectation'); return None
    r = O / E; lo, hi = garwood(int(O)); sig = math.sqrt(1 / E + 0.01 ** 2)
    print(f'{name}: observed {O:.0f}, expected {E:.1f}, ratio {r:.3f} [{lo/E:.3f}-{hi/E:.3f}]; sigma {sig:.4f}; z vs 1 {(r-1)/sig:+.2f}, z vs 0.88 {(r-0.88)/sig:+.2f}')
    return r
print('\nGate (each must be within 2 % of 1):')
g = [show('(4,3) at b-1', -1, 4), show('(5,4) at b-1', -1, 5), show('(3,4) at b+1', +1, 3), show('(4,5) at b+1', +1, 4)]
print('gate passes:', all(x is not None and abs(x - 1) <= 0.02 for x in g))
print('\nPrimary cells:')
rA = show('A = (3,2) at b-1 [two excess copies]', -1, 3)
rB = show('B = (2,3) at b+1 [two missing symbols]', +1, 2)
def cls(r, d_lo, d_hi, n_lo, n_hi):
    if d_lo <= r <= d_hi: return 'deficit'
    if n_lo <= r <= n_hi: return 'no deficit'
    if r < d_lo or r > n_hi: return 'other'
    return 'between (inconclusive or partial)'
print('A:', cls(rA, 0.814, 0.934 - 1e-9, 0.946 + 1e-9, 1.066), '| B:', cls(rB, 0.832, 0.928, 0.952, 1.048))
print('\nSecondary:')
show('(2,1) at b-1 [two missing, one excess]', -1, 2); show('(1,2) at b+1 [one missing, two excess]', +1, 1)
show('(1,0) at b-1 [all distinct]', -1, 1); show('(0,1) at b+1 [one repeat]', +1, 0)
show('(6,5) at b-1', -1, 6); show('(5,6) at b+1', +1, 5)
for nm, bs in (('bases 12-24', range(12, 25)), ('bases 25-36', range(25, 37))):
    show(f'A, {nm}', -1, 3, bases=bs); show(f'B, {nm}', +1, 2, bases=bs)
show('A without the lead-digit factor', -1, 3, col=1); show('B without the lead-digit factor', +1, 2, col=1)
