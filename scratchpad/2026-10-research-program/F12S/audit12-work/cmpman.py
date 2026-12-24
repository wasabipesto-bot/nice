import re,sys
o={}
for l in open(sys.argv[1]):
    m=re.match(r'^(R7\w+)\s+\d+ lines \| ([0-9a-f]{64})',l)
    if m:o[m.group(1)]=m.group(2)
c={}
for l in open(sys.argv[2]):
    p=l.split()
    if p[4]=='X':c[p[0]]=p[3]
print(len(o),'manifest modules; differ from compiled:',[k for k in o if c.get(k)!=o[k]])
