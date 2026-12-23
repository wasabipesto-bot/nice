import re,hashlib,os,sys
lines=open('r8-work/pkg/MANIFEST-R8.txt').read().split('==== end FINAL')[0].split('\n')
mods=[]
for l in lines:
    m=re.match(r'^(R\w+)\s+([0-9a-f]{64})\s+(\d+) lines',l)
    if m: mods.append((m.group(1),m.group(2)))
bad=0
with open('audit13-work/order74.txt','w') as f:
    for n,h in mods:
        d='r6-work/src' if n.startswith('R6') else 'r8-work/src'
        p=f'{d}/{n}.lean'
        hh=hashlib.sha256(open(p,'rb').read()).hexdigest() if os.path.exists(p) else 'MISSING'
        if hh!=h: print('DIFF',n,hh[:16],h[:16]); bad+=1
        f.write(f'{n} {d} {h}\n')
print(len(mods),'modules,',bad,'differences')
