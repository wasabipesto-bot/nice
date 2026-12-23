import re,hashlib,os,sys
src=sys.argv[1]; man=sys.argv[2]
mods={}
for line in open(man):
    m=re.match(r'^(R8S\w+)\s+(\d+) lines \| ([0-9a-f]{64})',line)
    if m: mods[m.group(1)]=m.group(3)
files={f[:-5] for f in os.listdir(src) if f.endswith('.lean')}
for k,v in mods.items():
    p=os.path.join(src,k+'.lean')
    if not os.path.exists(p): print('MISSING',k); continue
    h=hashlib.sha256(open(p,'rb').read()).hexdigest()
    print(('OK  ' if h==v else 'STALE'),k,h[:16],'manifest',v[:16])
print('in src, not in manifest:',sorted(files-set(mods)))
print('n manifest',len(mods))
