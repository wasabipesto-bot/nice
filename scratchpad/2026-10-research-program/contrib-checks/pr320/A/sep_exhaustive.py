#!/usr/bin/env python3
# Referee A, PR 320: exact exhaustive check of the separation identity behind `separate`.
# Two routes, both rebuilt from the definitions (not from the contributed check.py):
#  (T) the Lean tree: (Bins.allowed).mul Bins.signs, where signs = product over letters d of
#      single.pull(count_x d, count_y d), single = half(atom(pass,miss), atom(miss,pass)),
#      pass k = 1 if k = 0 else 2/2^k, miss k = 1 if k = 0 else 0.  Leaves: one bit per letter.
#  (S) the record's sign average (TRANSFER.md s.4): fair signs on the letters, x needs all +, y all -.
# Both must equal clean_F(x,y)/2^(n+l) for EVERY pair of words (repeats, empty words, empty alphabet).
# Negative controls: independent leaves / independent colourings for the two words.
# Also: Bins.signs alone (apart/2^(n+l)) for all words; mutant scale 2^(n+l-1).
import resource, sys
from fractions import Fraction as Q
from itertools import product
resource.setrlimit(resource.RLIMIT_CPU, (600, 600))   # size limit: CPU seconds

KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 4
LMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 3
assert KMAX <= 5 and LMAX <= 3

def passv(k): return Q(1) if k == 0 else Q(2, 2**k)
def missv(k): return Q(1) if k == 0 else Q(0)

def ok(F, w): return len(set(w)) == len(w) and not (set(w) & F)
def apart(x, y): return not (set(x) & set(y))
def clean(F, x, y): return 1 if (ok(F, x) and ok(F, y) and apart(x, y)) else 0

stats = dict(cases=0, tree_bad=0, sign_bad=0, signs_alone_bad=0, leaf_bound_bad=0,
             indep_tree_bad=0, indep_sign_bad=0, mutant_half_notsep=0)
for k in range(0, KMAX + 1):
    D = list(range(k))
    words = [w for n in range(LMAX + 1) for w in product(D, repeat=n)]
    leaves = list(product((0, 1), repeat=k))
    for Fbits in range(2 ** k):
        F = frozenset(d for d in D if Fbits >> d & 1)
        # per-word leaf factors
        gx = {}; fy = {}
        for w in words:
            cnt = [w.count(d) for d in D]
            okw = 1 if ok(F, w) else 0
            gl = []; fl = []; gsig = []; fsig = []
            for c in leaves:
                pg = Q(1); pf = Q(1)
                for d in D:
                    if c[d] == 0: pg *= passv(cnt[d]); pf *= missv(cnt[d])
                    else:         pg *= missv(cnt[d]); pf *= passv(cnt[d])
                gl.append((pg, okw * pg)); fl.append((pf, okw * pf))
                # record's signs: c[d]==0 means sign +
                gsig.append(okw * all(c[d] == 0 for d in w))
                fsig.append(okw * all(c[d] == 1 for d in w))
            gx[w] = (gl, gsig); fy[w] = (fl, fsig)
        L = len(leaves)
        for x in words:
            for y in words:
                n, l = len(x), len(y)
                stats['cases'] += 1
                target = Q(clean(F, x, y), 2 ** (n + l))
                g, gs = gx[x]; f, fs = fy[y]
                tree = sum(g[j][1] * f[j][1] for j in range(L)) / L
                signs_alone = sum(g[j][0] * f[j][0] for j in range(L)) / L
                sign = Q(sum(gs[j] * fs[j] for j in range(L)), L)
                if tree != target: stats['tree_bad'] += 1
                if sign != target: stats['sign_bad'] += 1
                if signs_alone != Q(1 if apart(x, y) else 0, 2 ** (n + l)): stats['signs_alone_bad'] += 1
                if any(abs(g[j][1]) > 1 or abs(f[j][1]) > 1 for j in range(L)): stats['leaf_bound_bad'] += 1
                it = (sum(g[j][1] for j in range(L)) / L) * (sum(f[j][1] for j in range(L)) / L)
                isg = Q(sum(gs), L) * Q(sum(fs), L)
                if it * 2 ** (n + l) != clean(F, x, y): stats['indep_tree_bad'] += 1
                if isg * 2 ** (n + l) != clean(F, x, y): stats['indep_sign_bad'] += 1
                # mutant: clean/2^(n+l-1) cannot be Sep when it exceeds 1 somewhere (Sep implies |P|<=1)
                if Q(clean(F, x, y) * 2, 2 ** (n + l)) > 1: stats['mutant_half_notsep'] += 1
    print("k<=%d done" % k, dict(stats), flush=True)
print("FINAL", stats)
