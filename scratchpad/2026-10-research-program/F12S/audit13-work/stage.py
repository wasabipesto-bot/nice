import re,os,shutil
order=[l.split() for l in open('audit13-work/closure.txt')]
paths={m:p for m,p,h in order}
imps={}
for m,p,h in order:
    imps[m]=[x for x in re.findall(r'(?m)^import\s+(\S+)',open(p).read())]
ml={}
for m,p,h in order:
    ml[m]=any(i.startswith('Mathlib') or i.startswith('NicenessConjectures') or ml.get(i,False) for i in imps[m])
st='audit13-work/stage'
if os.path.exists(st): shutil.rmtree(st)
os.makedirs(st+'/src')
with open(st+'/order.txt','w') as f:
    for m,p,h in order:
        rel=m.replace('.','/')+'.lean'
        os.makedirs(os.path.dirname(st+'/src/'+rel) or st+'/src',exist_ok=True)
        shutil.copyfile(p,st+'/src/'+rel)
        f.write('%s %s %s %s\n'%(m,rel,'M' if ml[m] else 'F',h))
print(sum(1 for m in ml if ml[m]),'Mathlib-dependent,',sum(1 for m in ml if not ml[m]),'Mathlib-free')
print([m for m in ml if not ml[m]])
