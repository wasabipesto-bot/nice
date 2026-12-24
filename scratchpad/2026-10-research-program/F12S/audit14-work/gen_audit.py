import re
def strip(t):
    t=re.sub(r'/-.*?-/','',t,flags=re.S); return re.sub(r'--[^\n]*','',t)
txt=strip(open('sketch/round9/R9Layer.lean').read())+'\n'+strip(open('sketch/round9/R9Final.lean').read())
out=[]
for m in re.finditer(r'(?m)^theorem (\S+)',txt):
    name=m.group(1); i=m.end(); d=0; j=i
    while True:
        c=txt[j]
        if c in '([{⟨': d+=1
        elif c in ')]}⟩': d-=1
        elif c==':' and d==0 and txt[j+1]!='=': break
        j+=1
    binders=txt[i:j].strip(); k=txt.index(':= by',j); concl=txt[j+1:k].strip()
    ty=('∀ '+binders+', '+concl) if binders else concl
    out.append('/-- frozen %s -/\nexample : %s :=\n  @%s\n'%(name,ty,name))
hdr=open('audit14-work/AuditR9.head').read()
open('audit14-work/src/AuditR9.lean','w').write(hdr+'\n'.join(out)+open('audit14-work/AuditR9.tail').read())
print(len(out),'frozen statements')
