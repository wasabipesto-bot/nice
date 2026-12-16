"""Details for RESULT.md: per-decade family table by (G, g_a, g_c), (66) failures, negative margins, data-file consistency."""
import sys, collections, math, re
sys.argv = [sys.argv[0], sys.argv[1]]
exec(open('summarize.py').read().split("rows = list(parse")[0])
rows = list(parse('an_1001_1e6.out'))
def lpf(n):
    p, best = 2, 1
    while p * p <= n:
        while n % p == 0: best = p; n //= p
        p += 1
    return max(best, n) if n > 1 else best
E = {}
for ln in open('../../XII11/data/elines_1001_1e6.txt'):
    _, b, x, s, e = ln.split(); E[(int(b), int(x), s)] = int(e)
bad = 0; partner = []
tab = collections.Counter(); taus = collections.defaultdict(set)
for r in rows:
    b, m, L = r['b'], r['b'] - 1, r['L']; h = (L + 1) // 2
    # consistency with the data file: every end >= h is an E line with the same value
    for x, s, e in ((r['a'], 'K', r['Ka']), (r['c'], 'J', r['Jc'])):
        if e >= h and E.get((b, x, s)) != e: bad += 1
    short = min(r['Ka'], r['Jc']); partner.append((short / m, m, b, r['a'], r['c']))
    P = lpf(m); G = m // P if P * P > m else 0
    dec = min(5, int(math.log10(m)))
    key = (G, r['ca'][0], r['cc'][0], 'a=m-2' if r['a'] == m - 2 else ('c=m-2' if r['c'] == m - 2 else 'neither'))
    tab[(key, dec)] += 1
    taus[key].add((abs(r['ca'][3]), r['ca'][2], abs(r['cc'][3]), r['cc'][2]))
print('E-line consistency failures:', bad)
partner.sort(); print('shortest partner end / m: smallest', [(round(p[0], 4), p[1]) for p in partner[:3]], ' among m >= 10^5:', [(round(p[0], 4), p[1]) for p in partner if p[1] >= 100000][:3])
keys = sorted(set(k for k, _ in tab), key=lambda k: -sum(tab[(k, d)] for d in (3, 4, 5)))
print('\n(G, g_a, g_c, m-2 digit) | 10^3 | 10^4 | 10^5..10^6 | (|tau_a|,Q_a,|tau_c|,Q_c) seen')
for k in keys: print(k, tab[(k, 3)], tab[(k, 4)], tab[(k, 5)], sorted(taus[k])[:8], '...' if len(taus[k]) > 8 else '')
# largest m of a non-(S) pair and of a unit pair
notS = [r['b'] - 1 for r in rows if not (S_ok(r['ca']) and S_ok(r['cc']))]
print('\nnon-(S) pairs: %d, largest m %d' % (len(notS), max(notS)))
print('\n(66) orientation-2 splits with margin66 < 0 and no lemma-type collision, by pair:')
for r in rows:
    if r['p66_2x'] > 0: print('  b=%d a=%d c=%d m66_2=%.4f p66_2=%d p66_2x=%d cov2=%d ns=%d a:%s c:%s G2=%.4f' % (r['b'], r['a'], r['c'], r['m66_2'], r['p66_2'], r['p66_2x'], r['cov2'], r['ns'], r['ca'], r['cc'], r['G2']))
for r in rows:
    if r['p66_1x'] > 0: print('  o1 b=%d a=%d c=%d' % (r['b'], r['a'], r['c']))
print('\npairs with a negative (65) margin:')
for o in (1, 2):
    for r in rows:
        if r['p%d' % o] > 0: print('  o%d b=%d a=%d c=%d min=%.4f p=%d cov%d=%d ns=%d G=%.4f a:%s c:%s' % (o, r['b'], r['a'], r['c'], r['min%d' % o], r['p%d' % o], o, r['cov%d' % o], r['ns'], r['G%d' % o], r['ca'], r['cc']))
# m-range of noncube (66) negative margins
for o in (1, 2):
    ms = [r['b'] - 1 for r in rows if r['p66_%d' % o] > 0]
    print('(66) o%d: pairs with a negative margin66: %d, m range %s' % (o, len(ms), (min(ms), max(ms)) if ms else '-'))
