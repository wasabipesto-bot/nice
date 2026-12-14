"""a2: what share of the failing d = 1 classes would pass if (i) gcd(j, M) = 1 were not required, (ii) the curvature bound
were u >= 8 instead of the cube-residue u, (iii) both (diagnostic variants of diag2; NOT certificates). Also N*/N by mechanism."""
import sys, re, collections
for fn in sys.argv[1:]:
    recs = []; cur = None
    for l in open(fn):
        if l.startswith('B '):
            t = l.split(); cur = dict(b=int(t[1]), m=t[2][2:], cls=t[3][4:], nwin=int(re.search(r'nwin=(\d+)', l).group(1)), par=[]); recs.append(cur)
        else:
            seg = l.split('|')
            cur['par'].append(dict(pas='PASS' in seg[0], nocop='PASS' in seg[1], ns=float(seg[2].split('=')[1]),
                                   uf='ufloor8: PASS' in seg[3], both='nocop+ufloor8: PASS' in seg[3]))
    rest = [r for r in recs if r['cls'] in ('R>2/3', 'R13-23', 'R<1/3')]
    fail = [r for r in rest if not any(p['pas'] for p in r['par'])]
    anyp = lambda r, k: any(p[k] for p in r['par'])
    print(f"== {fn}: rest {len(rest)}, pass {len(rest)-len(fail)} ({100*(len(rest)-len(fail))/len(rest):.1f} %), d=1 fails {len(fail)}")
    for k, name in (('nocop', 'drop gcd(j,M)=1'), ('uf', 'curvature u>=8'), ('both', 'both')):
        n = sum(1 for r in fail if anyp(r, k))
        print(f"   variant {name:18s}: {n} of {len(fail)} failing pass ({100*n/len(fail):.1f} %); rest closed would be {100*(len(rest)-len(fail)+n)/len(rest):.1f} %")
    byc = collections.defaultdict(list)
    for r in fail:
        mech = 'A' if (r['nwin'] == 0 and not anyp(r, 'nocop')) else ('C' if anyp(r, 'nocop') else 'B')
        ns = [p['ns'] for p in r['par'] if p['ns'] > 0]; byc[mech].append(min(ns) if ns else 99)
        byc[mech + '_uf'].append(anyp(r, 'uf') or anyp(r, 'both'))
    for mech in 'ABC':
        v = sorted(byc[mech]); n = len(v)
        if not n: continue
        print(f"   mech {mech}: {n} bases; N*/N median {v[n//2]}, share N*<=1.5N {100*sum(x<=1.5 for x in v)/n:.0f} %, <=2N {100*sum(x<=2 for x in v)/n:.0f} %, never within 8N {100*sum(x==99 for x in v)/n:.0f} %; pass with u>=8 (+nocop) {100*sum(byc[mech+'_uf'])/n:.0f} %")
