import os, sys, hashlib, collections
man, ev, root = sys.argv[1:4]
rows=[]; inper=False
for line in open(man):
    if line.startswith('PER-FILE TABLE'): inper=True; continue
    if inper:
        if not line.startswith('  '): break
        rows.append(line.strip().split('\t'))
evm={}
for l in open(ev):
    h,p=l.split()
    evm[os.path.basename(p)[:-5]]=h
mans={r[0]:r[2] for r in rows}
bad=[m for m in mans if evm.get(m)!=mans[m]]
print('manifest modules', len(mans), 'eventeo match', len(mans)-len(bad))
for m in bad: print(' ev-mismatch', m, evm.get(m,'ABSENT')[:16], mans[m][:16])
# ivory src files not in manifest
srcmods = sorted(f[:-5] for f in os.listdir(os.path.join(root,'src')) if f.endswith('.lean'))
extra=[m for m in srcmods if m not in mans]
print('ivory src not in manifest:', extra)
# ivory src vs eventeo for all
for m in srcmods:
    h=hashlib.sha256(open(os.path.join(root,'src',m+'.lean'),'rb').read()).hexdigest()
    if m in evm and evm[m]!=h: print(' ivory-src != eventeo', m)
    if m not in evm: print(' ivory-src absent on eventeo', m)
evextra=[m for m in evm if m not in mans and m not in srcmods]
print('eventeo-only, not in manifest, not in ivory src:', len(evextra))
print(' ', ' '.join(sorted(evextra)))
