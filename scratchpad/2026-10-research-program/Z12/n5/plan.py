#!/usr/bin/env python3
"""N5 (ours): the port table and its legs.

Inputs (all ours, in the program tree): n5/graph.tsv (import graph of the fork, from stale.py),
audit-lean/eventeo-logs/build.log (per-module compile seconds), n3/analyse.out (the 74 consumers).
Outputs: n5/port-table.tsv (one row per consumer), n5/legs.tsv, printed summary.
"""
import os, re, sys
Z = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

order, imp = [], {}
for line in open(os.path.join(Z, 'n5/graph.tsv')):
    m, _, rest = line.rstrip('\n').partition('\t')
    order.append(m); imp[m] = rest.split()
pos = {m: i for i, m in enumerate(order)}
dep = {m: set() for m in order}  # direct dependants
for m in order:
    for i in imp[m]:
        dep[i].add(m)

def downstream(ms):
    seen, todo = set(ms), list(ms)
    while todo:
        x = todo.pop()
        for y in dep[x]:
            if y not in seen:
                seen.add(y); todo.append(y)
    return seen

secs = {}
for line in open(os.path.join(Z, 'audit-lean/eventeo-logs/build.log')):
    mm = re.match(r'\S+ (\S+) exit 0 seconds (\d+)', line)
    if mm:
        secs[mm.group(1)] = int(mm.group(2))
missing = [m for m in order if m not in secs]
total = sum(secs.get(m, 0) for m in order)

# consumers from N3 (closure of every_large_base)
rows, on = [], False
for line in open(os.path.join(Z, 'n3/analyse.out')):
    if line.startswith('== closure elb'):
        on = True; continue
    if line.startswith('== closure c1'):
        break
    mm = re.match(r'\s+(\S+)\t(\S+)\t(\S+)\tlines (\d+)-(\d+) \((\d+)\)', line)
    if on and mm:
        rows.append(dict(mod=mm.group(1), decl=mm.group(2), kind=mm.group(3), n=int(mm.group(6))))

# replacement per module (N2 §2 lemmas; "size" = restatement of a size through s = Nat.log 2 b) [J]
REPL = {
 'SeparationPair': ('2.5(a)', 'no', 0.5), 'ClearDyadic': ('2.5(b,d)', 'no', 1.0), 'Diagonal': ('2.5(c)', 'no', 0.5),
 'PermAlphabet': ('2.6', 'yes', 2.0), 'Bands': ('2.2 (three bands, 5 not dividing b)', 'no', 1.0),
 'LowSieve': ('2.3, 2.4', 'yes', 1.5), 'Sieve': ('2.3, 2.4', 'yes', 1.5), 'SievePos': ('2.3, 2.4', 'yes', 1.5),
 'IntegralCover': ('2.10', 'yes', 2.0), 'Joint': ('A12: split by target', 'yes', 1.0),
 'TokenKernel': ('A12: split by target', 'yes', 1.0), 'Compatibility': ('A12: split by target', 'yes', 1.0),
 'Corollaries': ('A14 + final family', 'yes', 1.5), 'IntegralConclusion': ('A14 (2 <= b)', 'no', 0.5),
 'MixingTheorem': ('A14 (2 <= b)', 'no', 0.5),
 'LowStart': ('2.7', 'yes', 3.0), 'LowArithmetic': ('2.7, 2.8(b,c)', 'yes', 2.5),
 'LowFourier': ('2.8, 2.9 (tau(p^e) = e+1)', 'yes', 2.0),
 'UpperSlopePowers': ('2.8(a) (PScale P)', 'no', 1.0), 'UpperSlopeDelta': ('2.8(c,h)', 'no', 1.0),
 'AuxVertical': ('2.8 (drop_shift)', 'no', 1.0), 'AuxSlopes': ('2.8 + size', 'no', 1.0),
 'AuxDense': ('2.8 + size', 'no', 1.0), 'AuxDistribution': ('2.8 + size', 'no', 1.0),
 'AuxSelection': ('2.8 + size', 'no', 1.0),
}
SIZE = ('size (s = Nat.log 2 b; b = P^a for exponents)', 'no', 1.0)
for r in rows:
    rep, new, f = REPL.get(r['mod'], SIZE)
    r['repl'], r['new'], r['est'] = rep, new, int(round(r['n'] * f + 4))  # +4: signature lines
rows.sort(key=lambda r: (pos[r['mod']], r['decl']))
with open(os.path.join(Z, 'n5/port-table.tsv'), 'w') as f:
    f.write('pos\tmodule\tdeclaration\tconsumes\treplacement\tnew_statement\tsource_lines\test_lines\n')
    for r in rows:
        f.write(f"{pos[r['mod']]}\t{r['mod']}\t{r['decl']}\t{r['kind']}\t{r['repl']}\t{r['new']}\t{r['n']}\t{r['est']}\n")

# legs: consecutive modules in import order, closed at >= 150 estimated lines (never split a module)
mods = []
for r in rows:
    if r['mod'] not in mods:
        mods.append(r['mod'])
est = {m: sum(r['est'] for r in rows if r['mod'] == m) for m in mods}
PILOT = ['SeparationPair', 'Diagonal', 'ClearDyadic']  # leaf A1-A4 (with the definition in Joint): leg 1, done
est['Joint.fractions'] = 6
legs, cur = [['Joint.fractions'] + PILOT], []
for m in [x for x in mods if x not in PILOT]:
    if cur and sum(est[x] for x in cur) + est[m] > 350:  # never above 350 unless one module is
        legs.append(cur); cur = []
    cur.append(m)
    if sum(est[x] for x in cur) >= 150:
        legs.append(cur); cur = []
if cur:
    if legs and sum(est[x] for x in cur) < 150:
        legs[-1] += cur
    else:
        legs.append(cur)
cum = []
out = []
all_changed = set()
for k, L in enumerate(legs, 1):
    all_changed |= set(L)
    R = downstream([x.split('.')[0] for x in L])
    t = sum(secs.get(m, 0) for m in R)
    out.append((k, L, sum(est[x] for x in L), len(R), t))
with open(os.path.join(Z, 'n5/legs.tsv'), 'w') as f:
    f.write('leg\tmodules\test_lines\trecompile_modules\trecompile_seconds\n')
    for k, L, n, r, t in out:
        f.write(f"{k}\t{' '.join(L)}\t{n}\t{r}\t{t}\n")
first = downstream(['Joint'])
print('modules', len(order), 'with times', len(order) - len(missing), 'missing', missing[:8])
print('total compile seconds', total)
print('downstream of Joint (incl.):', len(first), 'modules', sum(secs.get(m, 0) for m in first), 's')
for L0 in (['SeparationPair'], ['ClearDyadic'], ['Diagonal']):
    D = downstream(L0); print('downstream of', L0[0], len(D), sum(secs.get(m, 0) for m in D), 's')
print('consumers', len(rows), 'source lines', sum(r['n'] for r in rows), 'estimated lines', sum(r['est'] for r in rows))
for k, L, n, r, t in out:
    print(f'leg {k}: {n} lines, recompile {r} modules {t} s: {" ".join(L)}')
print('sum of leg recompiles', sum(t for *_, t in out), 's')

# legs that can be prepared side by side: neither leg's modules lie downstream of the other's
mods_of = {k: set(x.split('.')[0] for x in L) for k, L, *_ in out}
pairs = []
for a in mods_of:
    for b in mods_of:
        if a < b and not (mods_of[a] & downstream(mods_of[b])) and not (mods_of[b] & downstream(mods_of[a])):
            pairs.append((a, b))
print('independent leg pairs:', ' '.join(f'{a}|{b}' for a, b in pairs))
