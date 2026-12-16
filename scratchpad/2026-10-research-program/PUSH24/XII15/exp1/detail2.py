import sys, collections, math
sys.argv = [sys.argv[0], 'an_1001_1e6.out']
exec(open('summarize.py').read().split("rows = list(parse")[0])
rows = list(parse('an_1001_1e6.out'))
bins = [(1001, 3162), (3163, 10000), (10001, 31622), (31623, 100000), (100001, 316227), (316228, 1000000)]
cl = collections.defaultdict(collections.Counter)
for r in rows:
    m = r['b'] - 1
    for i, (lo, hi) in enumerate(bins):
        if lo <= m <= hi: break
    k = (r['ca'][0], r['ca'][1], abs(r['ca'][3]), r['ca'][2], r['cc'][0], r['cc'][1], abs(r['cc'][3]), r['cc'][2])
    cl[k][i] += 1
print('class (g_a,d_a,|tau_a|,Q_a ; g_c,d_c,|tau_c|,Q_c) | m in ' + ' '.join('%d-%d' % b for b in bins))
for k in sorted(cl, key=lambda k: -sum(cl[k].values())):
    print('%-34s' % (k,), ' '.join('%6d' % cl[k][i] for i in range(len(bins))))
# first new class appearing above 10^4
first = {}
for k in cl:
    first[k] = min(i for i in cl[k])
print('classes first seen per bin:', collections.Counter(first.values()))
