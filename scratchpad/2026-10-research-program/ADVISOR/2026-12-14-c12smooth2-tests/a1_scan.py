"""a1: classify the d = 1 cover failures in the diag scans (ev/scan_*.out) and check them against the XII-11 list."""
import sys, re, gzip, collections, math
rem = {}
b = 0
with gzip.open('../../PUSH24/XII11/out/remaining_rest_1e6_1e7.txt.gz', 'rt') as f:
    next(f)
    for l in f:
        d, st, cl = l.split(); b += int(d); rem[b] = cl
for fn in sys.argv[1:]:
    recs = []; cur = None
    for l in open(fn):
        if l.startswith('B '):
            t = l.split(); cur = dict(b=int(t[1]), m=t[2][2:], cls=t[3][4:], nwin=int(re.search(r'nwin=(\d+)', l).group(1)), win=re.search(r'\{(.*)\}', l).group(1), par=[]); recs.append(cur)
        else:
            p = dict(pas='PASS' in l.split('|')[0], nocop='PASS' in l.split('|')[1], ns=float(l.split('Nstar/N=')[1]),
                     jf=int(re.search(r' jf=(\d+)', l).group(1)), runmax=int(re.search(r'runmax=(\d+)', l).group(1)),
                     cand=int(re.search(r'cand=(\d+)', l).group(1)), prim=re.search(r'primes_of_jf_in_m=(\S*)', l).group(1),
                     blk=int(re.search(r'blocked_by_gcd=(\d+)', l).group(1)), oor=int(re.search(r'out_of_range=(\d+)', l).group(1)))
            cur['par'].append(p)
    rest = [r for r in recs if r['cls'] in ('R>2/3', 'R13-23', 'R<1/3')]
    fail = [r for r in rest if not any(p['pas'] for p in r['par'])]
    # consistency with the XII-11 list (only bases in its range)
    inr = [r for r in rest if 10**6 < r['b'] <= 10**7]
    mism = sum(1 for r in inr if (r in fail) != (r['b'] in rem and '1/1' in rem[r['b']].split(',')))
    print(f"== {fn}: bases {len(recs)}, rest {len(rest)}, d=1 class fails {len(fail)} ({100*len(fail)/len(rest):.1f} %); mismatches with XII-11 list {mism} of {len(inr)}")
    C = collections.Counter()
    ex = collections.defaultdict(list)
    nsl = []
    for r in fail:
        pe, po = r['par']
        modd = int(r['m'].split('*')[0].split('^')[0]) != 2   # m odd?
        nocop = pe['nocop'] or po['nocop']
        if r['nwin'] == 0 and not nocop: k = 'A no divisor of m in [3m/N, sqrt(N/4)]'
        elif not nocop: k = 'B divisors in window but fails even without gcd(j,M)=1'
        else: k = 'C coprimality: passes without gcd(j,M)=1'
        C[(r['cls'], k)] += 1; C[('all', k)] += 1
        if len(ex[k]) < 6: ex[k].append(f"{r['b']} m={r['m']} win={{{r['win']}}} jf={pe['jf']}/{po['jf']} pr={pe['prim']}/{po['prim']}")
        ns = [p['ns'] for p in r['par'] if p['ns'] > 0]; nsl.append(min(ns) if ns else 99)
        if k.startswith('C'):
            # which primes block at the failing j of the parity that passes without the gcd condition
            pp = [p for p in r['par'] if p['nocop']][0]
            C[('Cprimes', 'jf divisible by ' + ('2' if '2' == pp['prim'].split('.')[0] else 'odd p' ) + (' only' if '.' not in pp['prim'] else ' and more'))] += 1
    for k in sorted(C): print(f"  {k[0]:8s} {k[1]:55s} {C[k]:6d}")
    for k in ex: print('  e.g.', k[:1], *ex[k], sep='\n     ')
    nsl.sort(); n = len(nsl)
    print('  minimal passing window N*/N over failing bases (99 = not even at 8N): quartiles', [nsl[int(q*n)] if n else None for q in (0.1, 0.25, 0.5, 0.75, 0.9)])
    print('  share with N* <= 1.25N: %.1f %%, <= 2N: %.1f %%, <= 4N: %.1f %%' % tuple(100*sum(1 for v in nsl if v <= t)/n for t in (1.25, 2, 4)))
