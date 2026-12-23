import re,sys,glob,os
def strip_comments(t):
    t=re.sub(r'/-.*?-/','',t,flags=re.S)
    t=re.sub(r'--[^\n]*','',t)
    return t
def stmt(t,name):
    m=re.search(r'(?m)^\s*theorem '+re.escape(name)+r'(?=[\s:])',t)
    if not m: return None
    i=m.start()
    # end at ':= by' or ':=' at depth 0 following
    j=t.find(':=',i)
    return ' '.join(t[i:j].split())
names=sys.argv[2:]
sk=strip_comments(open('sketch/round9/R9Layer.lean').read()+open('sketch/round9/R9Final.lean').read())
srcs={f:strip_comments(open(f).read()) for f in glob.glob('r9-work/src/*.lean')}
for n in names:
    a=stmt(sk,n)
    hits=[(f,stmt(t,n)) for f,t in srcs.items() if stmt(t,n)]
    if not hits: print(n,'NOT IN SRC'); continue
    for f,b in hits:
        print(n, os.path.basename(f), 'IDENTICAL' if a==b else 'DIFFERS')
        if a!=b: print('  sketch:',a); print('  src   :',b)
