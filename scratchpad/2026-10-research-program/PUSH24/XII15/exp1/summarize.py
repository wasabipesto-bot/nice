"""Summarise c12pairs 'analyse' output.  python3 -I summarize.py an.out [label]
Families: per ordered pair, the classes of a and c: (g, d, Q, tau) with g = gcd(x^2, m), d = gcd(x^3, m), primitive
Q x^3 = g m A + tau (Q <= 30, minimal Q|tau|).  Shape of m: m = G * P with P the largest prime factor (G = m / P).
(S): g in {3,4,7,8,9}, Q <= 4, 0 < |tau| <= 8d (consultation lead 2)."""
import sys, re, collections, math
def lpf(n):
    p, best = 2, 1
    while p * p <= n:
        while n % p == 0: best = p; n //= p
        p += 1
    return max(best, n) if n > 1 else best
def parse(path):
    for ln in open(path):
        if not ln.startswith('R ') or 'NOTPASSING' in ln or 'SPECIAL' in ln: continue
        t = ln.split(); r = {'b': int(t[1]), 'a': int(t[2]), 'c': int(t[3])}
        for kv in t[4:]:
            if kv.startswith('deep='):
                mm = re.match(r'deep=(\d+)@u(\d+)\((\w\w)(\d+)=(\w\w)(\d+)\)', kv)
                r['deep'] = int(mm.group(1)); r['first'] = (mm.group(3), int(mm.group(4)), mm.group(5), int(mm.group(6))); continue
            if kv.startswith('u=') and '..' in kv:
                lo, hi = kv[2:].split('..'); r['ulo'], r['uhi'] = int(lo), int(hi); continue
            if kv.startswith('a:') or kv.startswith('c:'):
                side = 'c' + kv[0]; d = dict(x.split('=') for x in kv[2:].split(','))
                r[side] = (int(d['g']), int(d['d']), int(d['Q']), int(d['tau']), int(d['cube'])); continue
            k, v = kv.split('=', 1)
            try: r[k] = float(v) if '.' in v else int(v)
            except ValueError: r[k] = v
        yield r
def S_ok(cl):
    g, d, Q, tau, cube = cl
    return g in (3, 4, 7, 8, 9) and Q <= 4 and 0 < abs(tau) <= 8 * d
rows = list(parse(sys.argv[1])); label = sys.argv[2] if len(sys.argv) > 2 else sys.argv[1]
print('# %s: %d end-passing ordered pairs in %d bases' % (label, len(rows), len(set(r['b'] for r in rows))))
fam = collections.Counter(); famdec = collections.Counter(); shape = collections.Counter(); notS = []
lpfc = {}
for r in rows:
    m = r['b'] - 1
    if m not in lpfc: lpfc[m] = lpf(m)
    P = lpfc[m]; G = m // P
    r['G'] = G; r['P'] = P
    ka = r['ca'][:4]; kc = r['cc'][:4]
    key = ('a', ka[0], ka[1], ka[2], ka[3], 'c', kc[0], kc[1], kc[2], kc[3])
    r['fam'] = key
    fam[key] += 1
    dec = int(math.floor(math.log10(m)))
    famdec[(dec, (ka[0], kc[0]))] += 1
    shape[('G=%d' % G if P * P > m else 'P^2>=... smooth', P * P > m)] += 1
    if not (S_ok(r['ca']) and S_ok(r['cc'])): notS.append(r)
print('\n## families by (g,d,Q,tau) of a and of c (count)')
for k, v in fam.most_common(): print('%6d  a:(g,d,Q,tau)=(%d,%d,%d,%d)  c:(g,d,Q,tau)=(%d,%d,%d,%d)' % (v, *k[1:5], *k[6:10]))
print('\n## (g_a, g_c) by decade of m')
decs = sorted(set(d for d, _ in famdec)); gg = sorted(set(k for _, k in famdec))
print('(g_a,g_c) ' + ' '.join('10^%d' % d for d in decs))
for k in gg: print('%-9s ' % (k,) + ' '.join('%5d' % famdec[(d, k)] for d in decs))
print('\n## shape of m (G = m / largest prime factor, when that prime exceeds sqrt m)')
for k, v in sorted(shape.items(), key=lambda kv: -kv[1]): print('%6d  %s' % (v, k[0]))
print('\n## pairs with a digit outside (S): %d' % len(notS))
for r in notS[:60]: print('  b=%d a=%d c=%d a:%s c:%s Ka=%d Jc=%d' % (r['b'], r['a'], r['c'], r['ca'], r['cc'], r['Ka'], r['Jc']))
# special digits
sp = collections.Counter()
for r in rows:
    m = r['b'] - 1
    def nm(x):
        if x == m - 2: return 'm-2'
        if x == 2: return '2'
        if x == m - 3: return 'm-3'
        if 3 * x in (2 * m - 9, 2 * m + 9): return '2m/3+-3'
        return 'other'
    sp[(nm(r['a']), nm(r['c']))] += 1
print('\n## named digits (a, c):', dict(sp))
# exclusion
print('\n## exclusion')
full = sum(1 for r in rows if r['cov'] == r['ns']); unc = [r for r in rows if r['unc'] > 0]
print('pairs with every split covered by a cross-end collision of forced digits: %d of %d' % (full, len(rows)))
print('splits: total %d, covered %d, uncovered %d' % (sum(r['ns'] for r in rows), sum(r['cov'] for r in rows), sum(r['unc'] for r in rows)))
print('uncovered splits by class: A(within one end region)=%d B(cross-end incl. unforced)=%d C(middle)=%d nice=%d' % (sum(r['uA'] for r in rows), sum(r['uB'] for r in rows), sum(r['uC'] for r in rows), sum(r['nice'] for r in rows)))
for r in unc[:30]: print('  uncovered: b=%d a=%d c=%d ns=%d unc=%d uA=%d uB=%d uC=%d' % (r['b'], r['a'], r['c'], r['ns'], r['unc'], r['uA'], r['uB'], r['uC']))
# depth of first collision
dq = collections.Counter(); ft = collections.Counter(); rel = []
for r in rows:
    if r['cov'] == 0: continue
    m = r['b'] - 1; rel.append((r['deep'] / math.sqrt(m), r['b'], r['a'], r['c'], r['deep']))
    ft[(r['first'][0], r['first'][2])] += 1
rel.sort()
print('max first-collision depth over splits, / sqrt(m): min %.3f median %.3f max %.3f' % (rel[0][0], rel[len(rel) // 2][0], rel[-1][0]))
print('  largest:', [(round(x[0], 2), x[1], x[2], x[3], x[4]) for x in rel[-5:]])
print('  type of the deepest first collision (a high, c low):', dict(ft))
# gap test
print('\n## gap test (65): margin = G - alpha|tau_src|/Q_src - 2 h beta, per split; negative predicts a collision of the lemma type')
for o in (1, 2):
    tag = 'orientation %d (%s)' % (o, 'source a high cube, target c low square' if o == 1 else 'source c low cube, target a high square')
    pred = sum(r['p%d' % o] for r in rows); predx = sum(r['p%dx' % o] for r in rows); cov = sum(r['cov%d' % o] for r in rows)
    ns = sum(r['ns'] for r in rows)
    print(tag)
    print('  splits %d; margin < 0 at %d; of these without a lemma-type collision: %d; lemma-type collision present at %d splits, of which margin >= 0 (not predicted): %d' % (ns, pred, predx, cov, cov - (pred - predx)))
    mins = sorted(r['min%d' % o] for r in rows)
    print('  per-pair minimum margin: min %.4f, 1%% %.4f, median %.4f, max %.4f; pairs with min < 0: %d' % (mins[0], mins[len(mins) // 100], mins[len(mins) // 2], mins[-1], sum(1 for x in mins if x < 0)))
    Gd = collections.Counter((r['ca'][0] if o == 2 else r['cc'][0], round(r['G%d' % o], 4)) for r in rows)
    print('  (h, G) counts:', dict(sorted(Gd.items())))
    bad = [r for r in rows if r['p%dx' % o] > 0]
    print('  pairs with a predicted split lacking a lemma-type collision: %d' % len(bad))
    for r in bad[:15]: print('    b=%d a=%d c=%d min=%.4f minx=%.4f predx=%d cov_any=%d/%d a:%s c:%s' % (r['b'], r['a'], r['c'], r['min%d' % o], r['min%dx' % o], r['p%dx' % o], r['cov'], r['ns'], r['ca'], r['cc']))
    kill = [r for r in bad if r['cov'] < r['ns']]
    print('  KILL candidates (predicted split with no cross-end collision of any type): %d' % len(kill))
print('\n## variant (66) (+2; only for targets whose tau/Q is not a rational cube)')
for o in (1, 2):
    p = sum(r['p66_%d' % o] for r in rows); px = sum(r['p66_%dx' % o] for r in rows)
    mins = sorted(r['m66_%d' % o] for r in rows if (r['cc'] if o == 1 else r['ca'])[4] == 0)
    print('  orientation %d: splits with margin66 < 0: %d, without lemma-type collision: %d; noncube-target pairs %d, min margin66 %s' % (o, p, px, len(mins), ('%.4f' % mins[0]) if mins else '-'))
# unit digits
units = [r for r in rows if r['ca'][0] == 1 or r['cc'][0] == 1]
print('\n## pairs with a unit digit (g = 1): %d' % len(units))
for r in units[:20]: print('  b=%d a=%d c=%d a:%s c:%s Ka=%d Jc=%d L=%d' % (r['b'], r['a'], r['c'], r['ca'], r['cc'], r['Ka'], r['Jc'], r['L']))
print('\n## congruence-passing splits: %d; nice: %d' % (sum(r['cong'] for r in rows), sum(r['nice'] for r in rows)))
