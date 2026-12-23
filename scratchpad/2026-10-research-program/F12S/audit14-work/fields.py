import re,sys,hashlib
def fields(path,struct):
    t=open(path).read()
    i=t.index('structure '+struct+' ')
    j=t.index('\n\n',i)
    body=t[i:j]
    # split on field lines "  name :"
    out={};order=[]
    cur=None
    for line in body.split('\n')[1:]:
        m=re.match(r'^  ([A-Za-z0-9_]+) : (.*)$',line)
        if m and not line.startswith('  /--'):
            cur=m.group(1);order.append(cur);out[cur]=m.group(2)
        elif cur and line.startswith('    '):
            out[cur]+=' '+line.strip()
        elif line.strip().startswith('/--') or line.strip().startswith('-'):
            cur=None if not line.startswith('    ') else cur
    return order,out
a=sys.argv[1:]
for p,s in zip(a[0::2],a[1::2]):
    o,f=fields(p,s)
    print(p,s,len(o))
    for k in o: print('  ',k,hashlib.sha256(' '.join(f[k].split()).encode()).hexdigest()[:12])
