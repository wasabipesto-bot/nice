"""a3: shapes of m among the d = 1 failures with no divisor in the window (mechanism A)."""
import sys, re, collections
for fn in sys.argv[1:]:
    recs = []; cur = None
    for l in open(fn):
        if l.startswith('B '):
            t = l.split(); cur = dict(b=int(t[1]), m=t[2][2:], cls=t[3][4:], nwin=int(re.search(r'nwin=(\d+)', l).group(1)), par=[]); recs.append(cur)
        else: cur['par'].append(('PASS' in l.split('|')[0], 'PASS' in l.split('|')[1]))
    C = collections.Counter(); tot = 0
    for r in recs:
        if r['cls'] not in ('R>2/3', 'R13-23', 'R<1/3'): continue
        if any(p[0] for p in r['par']) or any(p[1] for p in r['par']) or r['nwin']: continue
        tot += 1
        fs = []
        for f in r['m'].split('*'):
            p, e = (f.split('^') + ['1'])[:2]; fs += [int(p)] * int(e)
        m = r['b'] - 1; P = max(fs); G = m // P
        if G < 30: C['G*P with 10 <= G < 30'] += 1
        else:
            Q = sorted(fs)[-2]
            C['two primes > 474 (p*q*small, small < 30)' if Q > 474 else 'other'] += 1
    print(fn, 'mechanism A bases', tot, dict(C))
