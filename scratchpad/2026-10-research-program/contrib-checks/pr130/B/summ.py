import re, sys, collections
pairs=[]; cur=None; cat=None
for line in open(sys.argv[1]):
    if line.startswith('# '): cat=line[2:].strip(); continue
    if line.startswith('PAIR'):
        kv=dict(re.findall(r'(\w+)=(\S+)', line)); kv['cat']=cat; kv['scans']=[]; pairs.append(kv); cur=kv; continue
    if line.strip().startswith('T='):
        cur['lowproof']=float(re.search(r'lower_proof=(\S+)',line).group(1)); continue
    if line.strip().startswith('z='):
        nums=dict(re.findall(r'(min|max|mean|S0\(Ymin\)|rest\(Ymin\)|S0\(Ymax\)|rest\(Ymax\)|S0\(0\)|rest\(0\)|S0\(b/2\)|rest\(b/2\))=([-+0-9.e]+)', line))
        cur['scans'].append({k:float(v) for k,v in nums.items()})
print('pairs', len(pairs), 'long', sum(p['LONG']=='1' for p in pairs))
print('label mismatches', sum(int(p['labelchk'].split('/')[0]) for p in pairs), 'of', sum(int(p['labelchk'].split('/')[1]) for p in pairs), 'reduction mismatches', sum(int(p['redbad']) for p in pairs))
ms=[int(p['m']) for p in pairs]; print('m range', min(ms), max(ms))
print('d values', sorted(collections.Counter(int(p['d']) for p in pairs).items()))
t0s=sorted(int(p['t0']) for p in pairs); print('smallest t0', t0s[:3], 'pairs with t0=27:', t0s.count(27))
best=max(pairs, key=lambda p: max(int(p['J']),int(p['K']))/int(p['m']))
print('longest end/m', best['maxfrac'], 'at m', best['m'], 'x', best['x'], 'd', best['d'], 'J', best['J'], 'K', best['K'], best['cat'])
bestabs=max(pairs, key=lambda p: max(int(p['J']),int(p['K'])))
print('longest end abs', max(int(bestabs['J']),int(bestabs['K'])), 'at m', bestabs['m'], 'x', bestabs['x'], 'd', bestabs['d'])
for lo,hi in [(16e6,2e7),(2e7,6.1e7),(6.1e7,3e8),(3e8,1.01e9)]:
    sel=[p for p in pairs if lo<=int(p['m'])<hi]
    if sel: print(' m in [%.0e,%.0e): %d pairs, max end/m %.3e, max end %d'%(lo,hi,len(sel),max(max(int(p['J']),int(p['K']))/int(p['m']) for p in sel), max(max(int(p['J']),int(p['K'])) for p in sel)))
sc=[p for p in pairs if p['scans']]
print('scanned pairs', len(sc), 'centres', sum(len(p['scans']) for p in sc))
minA=min((s['min'],p['m'],p['x'],p['d']) for p in sc for s in p['scans']); print('min over Y,z of A (=avg G_N)', minA)
maxA=max((s['max'],p['m'],p['x'],p['d']) for p in sc for s in p['scans']); print('max A', maxA)
rests=[(abs(s[k]),s[k],k,p['m'],p['x'],p['d']) for p in sc for s in p['scans'] for k in ('rest(Ymin)','rest(Ymax)','rest(0)','rest(b/2)')]
print('max |rest| (other frequencies, actual)', max(rests))
S0s=[(s[k],k,p['m'],p['x'],p['d']) for p in sc for s in p['scans'] for k in ('S0(Ymin)','S0(Ymax)','S0(0)','S0(b/2)')]
print('min S0 (multiples of m, actual)', min(S0s)); print('max S0', max(S0s))
print('min lower_proof (proof own bound with its h)', min((p['lowproof'],p['m'],p['x'],p['d']) for p in sc))
byd=collections.defaultdict(list)
for p in sc:
    for s in p['scans']: byd[int(p['d'])].append((s['min'], max(abs(s[k]) for k in ('rest(Ymin)','rest(Ymax)','rest(0)','rest(b/2)'))))
for d in sorted(byd): print('  d=%3d centres %3d  min A %.6f  max|rest| %.6f'%(d,len(byd[d]),min(a for a,_ in byd[d]),max(r for _,r in byd[d])))
for lo,hi in [(16e6,2e7),(2e7,4e7),(4e7,2e9)]:
    sel=[(s, p) for p in sc for s in p['scans'] if lo<=int(p['m'])<hi]
    if sel: print(' m in [%.0e,%.0e): centres %d min A %.6f max|rest| %.6f min S0 %.6f'%(lo,hi,len(sel),min(s['min'] for s,_ in sel),max(abs(s[k]) for s,_ in sel for k in ('rest(Ymin)','rest(Ymax)','rest(0)','rest(b/2)')),min(s[k] for s,_ in sel for k in ('S0(Ymin)','S0(Ymax)','S0(0)','S0(b/2)'))))
