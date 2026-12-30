#!/usr/bin/env python3
# Second FAM audit (own script). Closures, census and assembly read from our lean4export file (format 3.1.0) of the
# fresh build of 984c6ba, in place of ClosureFam2.lean (whose #eval twice ran out of time). Project constants are
# those listed by ProjNames2.lean (module headers of the 514 project modules in the import closure).
# usage: closure_export.py EXPORT.ndjson PROJNAMES.tsv
# 1. TYPE closure of each plain target: constants of the statement, transitively through the types of the
#    constants met and the values of DEFINITIONS met (proofs of theorems not entered).
# 2. FULL closure (types and values, theorems included); the census: project constants whose TYPE mentions
#    primePowFamily, primePowBase, ppFamily or powTwoFamily, or contains Nat.Prime with an Eq one side of which
#    is a power (HPow.hPow) - a candidate for "b = p ^ a", read by hand.
# 3. Where the prime-power theorems enter (stop constants and their direct callers).
# 4. The assembly: every application of Lumen.LinearGuard.cutoff / progression to 2 arguments in the value of a
#    project constant of the closures, with the head of the term passed as `assembly`; and predicate binders
#    (a binder of type Nat -> Prop) in the TYPES of the targets and helpers.
# Prints names and counts only.
import json, sys
from array import array

exp, projf = sys.argv[1], sys.argv[2]
names = {0: ''}
K = {'bvar': 0, 'sort': 1, 'const': 2, 'app': 3, 'lam': 4, 'forallE': 5, 'letE': 6, 'proj': 7, 'mdata': 8,
     'natVal': 9, 'strVal': 10}
kind = array('b'); a1 = array('q'); a2 = array('q'); a3 = array('q')
decls = {}   # name string -> (kindstr, type ie, value ie or -1, extra refs (names))

def nm(i):
    return names[i]

def put(ie, k, x=-1, y=-1, z=-1):
    while len(kind) <= ie:
        kind.append(-1); a1.append(-1); a2.append(-1); a3.append(-1)
    kind[ie] = k; a1[ie] = x; a2[ie] = y; a3[ie] = z

with open(exp, encoding='utf-8') as f:
    for line in f:
        d = json.loads(line)
        if 'in' in d:
            if 'str' in d:
                s = d['str']; p = names[s['pre']]
                names[d['in']] = (p + '.' if p else '') + s['str']
            else:
                s = d['num']; p = names[s['pre']]
                names[d['in']] = (p + '.' if p else '') + str(s['i'])
        elif 'ie' in d:
            ie = d['ie']
            if 'const' in d: put(ie, 2, d['const']['name'])
            elif 'app' in d: put(ie, 3, d['app']['fn'], d['app']['arg'])
            elif 'lam' in d: put(ie, 4, d['lam']['type'], d['lam']['body'])
            elif 'forallE' in d: put(ie, 5, d['forallE']['type'], d['forallE']['body'])
            elif 'letE' in d: put(ie, 6, d['letE']['type'], d['letE']['value'], d['letE']['body'])
            elif 'proj' in d: put(ie, 7, d['proj']['struct'], -1, d['proj']['typeName'])
            elif 'mdata' in d: put(ie, 8, d['mdata']['expr'])
            elif 'bvar' in d: put(ie, 0)
            elif 'sort' in d: put(ie, 1, d['sort'])  # level index; 0 is the zero level
            elif 'natVal' in d: put(ie, 9)
            elif 'strVal' in d: put(ie, 10)
            else: raise SystemExit('unknown expr ' + line[:200])
        elif 'il' in d or 'meta' in d:
            continue
        elif 'def' in d or 'thm' in d or 'opaque' in d:
            k = 'def' if 'def' in d else ('thm' if 'thm' in d else 'opaque')
            x = d[k]; decls[nm(x['name'])] = (k, x['type'], x['value'], [])
        elif 'axiom' in d or 'quot' in d:
            k = 'axiom' if 'axiom' in d else 'quot'
            x = d[k]; decls[nm(x['name'])] = (k, x['type'], -1, [])
        elif 'inductive' in d:
            x = d['inductive']
            for t in x['types']:
                decls[nm(t['name'])] = ('inductive', t['type'], -1, [nm(c) for c in t['ctors']])
            for c in x['ctors']:
                decls[nm(c['name'])] = ('ctor', c['type'], -1, [nm(c['induct'])])
            for r in x['recs']:
                decls[nm(r['name'])] = ('rec', r['type'], -1, [nm(t) for t in r['all']] +
                                        [nm(q['ctor']) for q in r['rules']])
                # rule right-hand sides are expressions too
                decls[nm(r['name'])][3].extend(['@rhs%d' % q['rhs'] for q in r['rules']])
        else:
            raise SystemExit('unknown line ' + line[:200])
print(f'PARSED names {len(names)} exprs {len(kind)} decls {len(decls)}', flush=True)

def consts(root):
    """set of constant names used in the expression DAG at root"""
    out, seen, st = set(), set(), [root]
    while st:
        e = st.pop()
        if e < 0 or e in seen: continue
        seen.add(e)
        k = kind[e]
        if k == 2: out.add(nm(a1[e]))
        elif k in (3, 4, 5): st.append(a1[e]); st.append(a2[e])
        elif k == 6: st.append(a1[e]); st.append(a2[e]); st.append(a3[e])
        elif k == 7: st.append(a1[e]); out.add(nm(a3[e]))
        elif k == 8: st.append(a1[e])
    return out

proj = {}
for l in open(projf, encoding='utf-8'):
    if l.strip():
        m, n = l.rstrip('\n').split('\t'); proj[n] = m

refs_full, refs_ty, tycache = {}, {}, {}
def tyc(n):
    if n not in tycache: tycache[n] = consts(decls[n][1])
    return tycache[n]
def extra(n):
    out = set()
    for x in decls[n][3]:
        if x.startswith('@rhs'): out |= consts(int(x[4:]))
        else: out.add(x)
    return out
def rfull(n):
    if n not in refs_full:
        if n not in decls: refs_full[n] = set(); return refs_full[n]
        k, t, v, _ = decls[n]
        refs_full[n] = tyc(n) | (consts(v) if v >= 0 else set()) | extra(n)
    return refs_full[n]
def rty(n):
    if n not in refs_ty:
        if n not in decls: refs_ty[n] = set(); return refs_ty[n]
        k, t, v, _ = decls[n]
        refs_ty[n] = tyc(n) | (consts(v) if (v >= 0 and k != 'thm') else set()) | extra(n)
    return refs_ty[n]

def closure(roots, rf, stops=(), proj_only=False):
    seen, st = set(), list(roots)
    while st:
        n = st.pop()
        if n in seen: continue
        seen.add(n)
        if n in stops: continue
        if proj_only and n not in proj: continue
        st.extend(c for c in rf(n) if c not in seen)
    return seen

F, C = 'Niceness.Fam.', 'Niceness.Audit.Corollaries.'
plain = [F + x for x in ('every_large_base_comp', 'many_nice_comp', 'every_large_base_two_primes',
         'many_nice_two_primes', 'every_large_base_const', 'many_nice_const', 'nice_multiples',
         'every_large_base_comp40', 'many_nice_comp40')]
fams = [F + x for x in ('sites_FWide', 'every_large_base_FWide', 'many_nice_FWide', 'sites_F3', 'every_large_base_F3',
        'many_nice_F3', 'sites_F16', 'every_large_base_F16', 'many_nice_F16', 'sites_of_comp', 'sites_grow')]
general = [C + 'every_large_base_of_sites', C + 'many_nice_of_sites']
stops = (C + 'every_large_base_primePow', C + 'many_nice_primePow', F + 'mem_primePow_of_two')
helpers = ['Niceness.SparseWork.bridge_field_grow', 'Niceness.Audit.Low.exteriorSite_const', F + 'eventually_nice_grow',
           F + 'eventually_many_grow', 'Niceness.Audit.Low.high_first_const', 'Niceness.Audit.Low.transferRateAt_const',
           'Niceness.SparseWork.cleared_of_lumen', 'Lumen.LinearGuard.cutoff', 'Lumen.LinearGuard.progression']
missing = [n for n in plain + fams + general + list(stops) + helpers + [C + 'primePow_sites'] if n not in decls]
print('MISSING from export', missing, flush=True)

PP = {'Niceness.primePowFamily', 'Niceness.primePowBase', 'Niceness.ppFamily', 'Niceness.powTwoFamily'}
def spine(e):
    args = []
    while e >= 0 and kind[e] in (3, 8):
        if kind[e] == 8: e = a1[e]; continue
        args.append(a2[e]); e = a1[e]
    return e, args[::-1]
def head(e):
    h, args = spine(e)
    return (nm(a1[h]) if h >= 0 and kind[h] == 2 else None), args
def has_eq_pow(root):
    seen, st = set(), [root]
    while st:
        e = st.pop()
        if e < 0 or e in seen: continue
        seen.add(e)
        k = kind[e]
        if k == 3:
            h, args = head(e)
            if h == 'Eq' and len(args) == 3 and (head(args[1])[0] == 'HPow.hPow' or head(args[2])[0] == 'HPow.hPow'):
                return True
        if k in (3, 4, 5): st.append(a1[e]); st.append(a2[e])
        elif k == 6: st.extend((a1[e], a2[e], a3[e]))
        elif k in (7, 8): st.append(a1[e])
    return False
def flag(n):
    if n not in decls: return None
    t = tyc(n)
    if t & PP: return 'mentions a prime-power family'
    if 'Nat.Prime' in t and has_eq_pow(decls[n][1]): return 'Nat.Prime with an equation to a power (read by hand)'
    return None

for t in plain:
    s = closure([t], rty, proj_only=True)
    pj = sorted(x for x in s if x in proj)
    print(f'TYPECLOSURE {t}: {len(pj)} project constants: {pj}', flush=True)

runs = [('general ' + g, [g], ()) for g in general] + [('sites_grow', [F + 'sites_grow'], ()),
        ('primePow_sites', [C + 'primePow_sites'], ())]
runs += [('family ' + t, [t], stops) for t in fams]
runs += [('plain ' + t + ' (stops)', [t], stops) for t in plain]
runs += [('plain ' + t + ' (no stops)', [t], ()) for t in plain]
for label, roots, st in runs:
    s = closure(roots, rfull, st)
    pj = sorted(x for x in s if x in proj)
    fl = [f'{x} [{proj[x]}] {flag(x)}' for x in pj if flag(x)]
    print(f'CENSUS {label}: closure {len(s)} constants, {len(pj)} project, {len(fl)} flagged: {fl}', flush=True)
    if st:
        callers = sorted(x for x in pj if x not in st and rfull(x) & set(st))
        print(f'ENTRY {label}: stops reached {[x for x in st if x in s]}; direct callers {callers}', flush=True)

def apps_of(root, fname, arity):
    res, seen, st = [], set(), [root]
    while st:
        e = st.pop()
        if e < 0 or e in seen: continue
        seen.add(e)
        k = kind[e]
        if k == 3:
            h, args = head(e)
            if h == fname and len(args) == arity: res.append(args)
        if k in (3, 4, 5): st.append(a1[e]); st.append(a2[e])
        elif k == 6: st.extend((a1[e], a2[e], a3[e]))
        elif k in (7, 8): st.append(a1[e])
    return res
def desc(e):
    h, args = head(e)
    if h: return f'constant {h} applied to {len(args)} args'
    return f'a non-constant term using {sorted(x for x in consts(e) if x in proj)[:20]}'
for t in [F + 'every_large_base_const', F + 'many_nice_const', F + 'nice_multiples', F + 'every_large_base_comp40',
          F + 'many_nice_comp40', F + 'sites_grow']:
    s = closure([t], rfull)
    for n in sorted(x for x in s if x in proj and decls.get(x, ('', 0, -1))[2] >= 0):
        for fn in ('Lumen.LinearGuard.cutoff', 'Lumen.LinearGuard.progression'):
            for args in apps_of(decls[n][2], fn, 2):
                print(f'ASSEMBLY root {t}: in {n}: {fn}, P = {desc(args[0])}; assembly = {desc(args[1])}', flush=True)
    print(f'ASSEMBLY root {t}: cutoff in closure {"Lumen.LinearGuard.cutoff" in s}, progression in closure '
          f'{"Lumen.LinearGuard.progression" in s}', flush=True)

def pred_binders(root):
    cnt, seen, st = 0, set(), [root]
    while st:
        e = st.pop()
        if e < 0 or e in seen: continue
        seen.add(e)
        k = kind[e]
        if k in (4, 5):
            d = a1[e]
            if kind[d] == 5 and kind[a1[d]] == 2 and nm(a1[a1[d]]) == 'Nat' and kind[a2[d]] == 1 and a1[a2[d]] == 0:
                cnt += 1
        if k in (3, 4, 5): st.append(a1[e]); st.append(a2[e])
        elif k == 6: st.extend((a1[e], a2[e], a3[e]))
        elif k in (7, 8): st.append(a1[e])
    return cnt
for t in plain + fams + general + [C + 'primePow_sites'] + helpers:
    if t in decls:
        print(f'PREDBINDERS {t}: {pred_binders(decls[t][1])}', flush=True)
print('DONE', flush=True)
