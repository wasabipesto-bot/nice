import re,sys
def fields(path, struct):
    t=open(path).read()
    i=t.index('structure '+struct)
    j=t.index('\n\n',i)
    body=t[i:j]
    # split on field lines "  name :"
    out={};order=[]
    cur=None
    for line in body.split('\n')[1:]:
        m=re.match(r'  (c12_\w+) :(.*)',line)
        if m:
            cur=m.group(1);order.append(cur);out[cur]=m.group(2)
        elif cur and line.startswith('    '):
            out[cur]+=' '+line.strip()
        elif line.strip().startswith('/--') or line.strip().startswith('-/') or (cur is None):
            if line.strip().startswith('/--'): cur=None
        else:
            if cur and not line.strip().startswith('/--'): pass
    return order,{k:' '.join(v.split()) for k,v in out.items()}
o13,f13=fields(sys.argv[1],'Remaining13')
for p in sys.argv[2:]:
    o14,f14=fields(p,'Remaining14')
    print(p, len(o14), 'missing from 13:', [k for k in o13 if k not in o14], 'extra:', [k for k in o14 if k not in o13])
    print(' order same (minus 55s):', [k for k in o13 if k!='c12_55s']==o14)
    for k in o14:
        if f14[k]!=f13.get(k): print(' DIFF',k,'\n  13:',f13.get(k),'\n  14:',f14[k])
print(len(o13), o13)
