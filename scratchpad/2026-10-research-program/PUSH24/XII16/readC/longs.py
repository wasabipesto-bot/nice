import json,sys
for o,mf in (('ends1.out','meta.json'),('ends2.out','meta2.json'),('ends3.out','meta3.json')):
    meta=json.load(open(mf)); idx={(d['m'],d['x']):d for d in meta}
    seen=set()
    for l in open(o):
        f=l.split(); m,x,J,K=map(int,f[:4]); d=idx[(m,x)]; seen.add(m)
        if max(J,K)>= -(-m//10): print(o,d['label'],m,x,[r[:3] for r in d['rels']],J,K,"%.5f"%(max(J,K)/m), d['B'])
    print(o,"moduli",len(seen))
