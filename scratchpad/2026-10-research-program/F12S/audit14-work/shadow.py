import re,json,collections
D=json.load(open('audit14-work/decls.json'))
by=collections.defaultdict(list)
for fq,k,p,ln,pv in D: by[fq].append((k,p,ln,pv))
def toks(path):
    t=open(path).read(); t=re.sub(r'/-.*?-/','',t,flags=re.S); t=re.sub(r'--[^\n]*','',t)
    return set(re.findall(r'(?<![\w.])([A-Za-z_][\w\']*)(?![\w.])',t))
T=toks('sketch/round9/R9Layer.lean')|toks('sketch/round9/R9Final.lean')|toks('sketch/round9/R9Defs.lean')
for x in sorted(T):
    cands=[ns+x for ns in ['F12S.','F12S.R9.','F12S.R8.','F12S.R6.','F12S.R6.C69.','F12S.R8.S.','Real.','Finset.','WeylTop.','F12S.R6.Enc.','F12S.R8.S.C55.']]
    hits=[(c,by[c]) for c in cands if c in by]
    if len(hits)>=1 and any(c.startswith('F12S.') for c,_ in hits):
        print(x, [(c,[(k,p.split('/')[-1],ln) for k,p,ln,pv in h]) for c,h in hits])
