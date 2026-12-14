"""a5: which failure mechanism (A/B/C, from the diag2 scan) the turn-1 tests close; only bases whose unit class failed."""
import sys, re, collections
scan, c2 = sys.argv[1], sys.argv[2]
mech = {}; cur = None
for l in open(scan):
    if l.startswith('B '):
        t = l.split(); cur = dict(b=int(t[1]), cls=t[3][4:], nwin=int(re.search(r'nwin=(\d+)', l).group(1)), par=[]); mech[cur['b']] = cur
    else:
        seg = l.split('|'); cur['par'].append(('PASS' in seg[0], 'PASS' in seg[1], 'ufloor8: PASS' in seg[3]))
res = {}
for l in open(c2):
    if l.startswith('C '):
        t = l.split(); unit = [x for x in t if x.startswith('1/1:')][0][4:]
        res[int(t[1])] = (unit, 'any=1' in l)
C = collections.Counter()
for b, r in mech.items():
    if r['cls'] not in ('R>2/3', 'R13-23', 'R<1/3') or any(p[0] for p in r['par']): continue
    nocop = any(p[1] for p in r['par']); uf = any(p[2] for p in r['par'])
    k = 'A' if (r['nwin'] == 0 and not nocop) else ('C' if nocop else 'B')
    unit, anyc = res[b]
    C[(k, 'total')] += 1
    C[(k, 'unit class now certified')] += unit != '----'
    C[(k, 'base closed')] += anyc
    C[(k, 'unit: by N (rect+nb)')] += unit[1] == 'N'
    C[(k, 'unit: by D (diamond)')] += unit[2] == 'D'
    C[(k, 'unit: by B (diamond+nb)')] += unit[3] == 'B'
for k in sorted(C): print(f"  {k[0]} {k[1]:28s} {C[k]}")
