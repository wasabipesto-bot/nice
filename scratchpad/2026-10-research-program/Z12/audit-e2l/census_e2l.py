#!/usr/bin/env python3
# E2L audit (own script): census from OUR lean4export file (format 3.1.0) of the two targets and the helpers.
# usage: census_e2l.py EXPORT.ndjson PROJNAMES.tsv
#  1. FULL dependency closure (types and values; theorems' proofs included; inductive <-> constructors/recursors)
#     of each target and of some controls; counts (all / project).
#  2. Flag A: project constants in a closure whose NAME is one of the old bridge / transfer / prime-power names.
#  3. Flag B: project constants in a closure whose TYPE mentions one of those names.
#  4. Flag C: project constants in a closure whose TYPE contains Nat.Prime and an Eq with a power (HPow.hPow or
#     Monoid.npow) as one side: candidates for "b = p ^ a", listed for reading by hand.
#  5. Whether the two hypotheses and the family occur in each closure.
# Prints names and counts only.
import json, sys
from array import array

exp, projf = sys.argv[1], sys.argv[2]
proj = {}
for ln in open(projf, encoding='utf-8'):
    ln = ln.rstrip('\n')
    if ln:
        n, m = ln.split('\t')
        proj[n] = m

names = {0: ''}
kind = array('b'); x1 = array('q'); x2 = array('q'); x3 = array('q')
def setx(i, k, a=-1, b=-1, c=-1):
    while len(kind) <= i:
        kind.append(-1); x1.append(-1); x2.append(-1); x3.append(-1)
    kind[i] = k; x1[i] = a; x2[i] = b; x3[i] = c
# kinds: 0 other leaf, 2 const(name), 3 app(f,a), 4 binder(type,body), 6 let(type,val,body), 7 proj(struct), 8 mdata(e)
decl = {}  # name -> (type, [value exprs], [extra names])
with open(exp, encoding='utf-8') as fh:
    for line in fh:
        d = json.loads(line)
        if 'in' in d:
            if 'str' in d:
                s = d['str']; p = names[s['pre']]; names[d['in']] = (p + '.' if p else '') + s['str']
            else:
                s = d['num']; p = names[s['pre']]; names[d['in']] = (p + '.' if p else '') + str(s['i'])
        elif 'ie' in d:
            i = d['ie']
            if 'const' in d: setx(i, 2, d['const']['name'])
            elif 'app' in d: setx(i, 3, d['app']['fn'], d['app']['arg'])
            elif 'lam' in d: setx(i, 4, d['lam']['type'], d['lam']['body'])
            elif 'forallE' in d: setx(i, 4, d['forallE']['type'], d['forallE']['body'])
            elif 'letE' in d: setx(i, 6, d['letE']['type'], d['letE']['value'], d['letE']['body'])
            elif 'proj' in d: setx(i, 7, d['proj']['struct'], -1, d['proj']['typeName'])
            elif 'mdata' in d: setx(i, 8, d['mdata']['expr'])
            else: setx(i, 0)
        elif 'il' in d or 'meta' in d:
            continue
        elif 'def' in d or 'thm' in d or 'opaque' in d:
            k = 'def' if 'def' in d else ('thm' if 'thm' in d else 'opaque')
            x = d[k]; decl[names[x['name']]] = (x['type'], [x['value']], [])
        elif 'axiom' in d or 'quot' in d:
            x = d['axiom' if 'axiom' in d else 'quot']; decl[names[x['name']]] = (x['type'], [], [])
        elif 'inductive' in d:
            x = d['inductive']
            tys = [names[t['name']] for t in x['types']]
            for t in x['types']:
                decl[names[t['name']]] = (t['type'], [], [names[c] for c in t['ctors']])
            for c in x['ctors']:
                decl[names[c['name']]] = (c['type'], [], [names[c['induct']]])
            for r in x['recs']:
                decl[names[r['name']]] = (r['type'], [q['rhs'] for q in r['rules']], tys)
        else:
            raise SystemExit('unknown line kind')
print(f'parsed: names {len(names)} expressions {len(kind)} declarations {len(decl)}', flush=True)

def consts(roots):
    out = set(); seen = set(); st = list(roots)
    while st:
        e = st.pop()
        if e < 0 or e in seen: continue
        seen.add(e); k = kind[e]
        if k == 2: out.add(names[x1[e]])
        elif k == 3 or k == 4: st.append(x1[e]); st.append(x2[e])
        elif k == 6: st.append(x1[e]); st.append(x2[e]); st.append(x3[e])
        elif k == 7:
            st.append(x1[e]); out.add(names[x3[e]])
        elif k == 8: st.append(x1[e])
    return out

refs = {}
def refs_of(n):
    r = refs.get(n)
    if r is None:
        t, vs, extra = decl[n]
        r = consts([t] + vs) | set(extra)
        refs[n] = r
    return r

def closure(root):
    seen = set(); st = [root]
    while st:
        n = st.pop()
        if n in seen or n not in decl: continue
        seen.add(n); st.extend(refs_of(n))
    return seen

OLD = ['primePowFamily', 'primePowBase', 'ppFamily', 'powTwoFamily', 'family_primePow', 'primePow_sites',
       'BridgeInput', 'SparseEstimate', 'SparseComparison', 'TransferRate', 'TransferRateAt', 'transferRate_pp',
       'transferRate_comp', 'transferRateAt_const', 'discrepancy_of_original', 'sparse_of_bridge', 'sitesC_of_sites',
       'commonAt_of_sparse', 'lowTransferBound_of_rate', 'exteriorSite_of', 'exteriorSite_comp',
       'exteriorSite_of_start', 'exteriorSite_const', 'independent_bound_of', 'high_first_of']
SITES = {'Niceness.Audit.Corollaries.Sites', 'Niceness.Audit.Corollaries.Sites.bridge',
         'Niceness.Audit.Corollaries.Sites.mk', 'Niceness.Audit.Corollaries.Sites.rec'}
def is_old(n):
    return n in SITES or n.split('.')[-1] in OLD

def app_spine(e):
    args = []
    while kind[e] == 3 or kind[e] == 8:
        if kind[e] == 8: e = x1[e]; continue
        args.append(x2[e]); e = x1[e]
    args.reverse()
    return e, args

def head_name(e):
    h, _ = app_spine(e)
    return names[x1[h]] if kind[h] == 2 else None

def eq_power(t):
    # does the expression contain Eq _ lhs rhs with a power as lhs or rhs?
    seen = set(); st = [t]
    while st:
        e = st.pop()
        if e < 0 or e in seen: continue
        seen.add(e); k = kind[e]
        if k == 3:
            h, args = app_spine(e)
            if kind[h] == 2 and names[x1[h]] == 'Eq' and len(args) == 3:
                if head_name(args[1]) in ('HPow.hPow', 'Monoid.npow') or head_name(args[2]) in ('HPow.hPow', 'Monoid.npow'):
                    return True
            st.append(x1[e]); st.append(x2[e])
        elif k == 4: st.append(x1[e]); st.append(x2[e])
        elif k == 6: st.append(x1[e]); st.append(x2[e]); st.append(x3[e])
        elif k in (7, 8): st.append(x1[e])
    return False

C = 'Niceness.Audit.Corollaries.'; L = 'Niceness.Audit.Low.'; I = 'Niceness.Audit.Circle.'
HYP = [C + 'CommonField', L + 'LowTransferBound', C + 'F2', C + 'SitesC']
roots = [C + 'every_large_base_F2', C + 'many_nice_F2', C + 'every_large_base_of_sitesC', C + 'many_nice_of_sitesC',
         C + 'sitesC_F2', C + 'eventual_bounds_of_sitesC', L + 'exteriorSite_h1',
         I + 'common_of_character_budget', I + 'discrepancy_of_original_budget',
         # controls (expected to contain old names)
         C + 'sitesC_of_sites', L + 'lowTransferBound_of_rate', I + 'commonAt_of_sparse']
for r in roots:
    cl = closure(r)
    pj = sorted(n for n in cl if n in proj)
    fa = sorted(n for n in pj if is_old(n))
    fb = sorted(n for n in pj if not is_old(n) and any(is_old(c) for c in consts([decl[n][0]])))
    fc = sorted(n for n in pj if 'Nat.Prime' in consts([decl[n][0]]) and eq_power(decl[n][0]))
    hy = [h.split('.')[-1] for h in HYP if h in cl]
    print(f'\n{r}: closure {len(cl)} constants, {len(pj)} project')
    print(f'  A (old name) {len(fa)}: {fa[:40]}')
    print(f'  B (type mentions an old name) {len(fb)}: {fb[:40]}')
    print(f'  C (Nat.Prime and "= power" in type) {len(fc)}: {fc}')
    print(f'  hypotheses/family/structure present: {hy}')
    mods = sorted({proj[n] for n in pj if proj[n].startswith('Fam.')})
    print(f'  Fam.* modules reached: {mods}')
    sys.stdout.flush()
