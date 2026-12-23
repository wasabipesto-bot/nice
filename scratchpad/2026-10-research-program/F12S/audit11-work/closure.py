import os, sys, re, collections
root='r6-work'
files={}
for dp,dn,fn in os.walk(root):
    for f in fn:
        if f.endswith('.lean'): files.setdefault(f[:-5], os.path.join(dp,f))
# prefer src
for f in os.listdir(root+'/src'):
    if f.endswith('.lean'): files[f[:-5]]=os.path.join(root,'src',f)
def imports(m):
    out=[]
    for l in open(files[m]):
        s=l.strip()
        if s.startswith('import '): out+=s.split()[1:]
        elif s and not s.startswith('--') and not s.startswith('/-') and not s.startswith('import'):
            if out or s.startswith('namespace') or s.startswith('/-!') : pass
    return out
seen=[]; ext=set(); missing=set()
def go(m):
    if m in seen: return
    if m not in files:
        if m.startswith('R6') or m.startswith('R7') or m.startswith('R8'): missing.add(m)
        else: ext.add(m)
        return
    for i in imports(m): go(i)
    seen.append(m)
go(sys.argv[1])
print(len(seen),'local modules'); print('missing locally:',missing); print('external:',sorted(ext))
open('audit11-work/closure_'+sys.argv[1]+'.txt','w').write('\n'.join(seen)+'\n')
