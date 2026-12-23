import re,json,sys
D=json.load(open('audit14-work/decls.json'))
names=set(fq.split('.')[-1] for fq,*_ in D)
for path in sys.argv[1:]:
    t=open(path).read(); t=re.sub(r'/-.*?-/','',t,flags=re.S); t=re.sub(r'--[^\n]*','',t)
    # only statement parts: from 'theorem|def|structure' to ':=' or 'where'
    toks=set()
    for m in re.finditer(r'(?m)^\s*(?:noncomputable )?(theorem|def|structure|example)\b(.*?)(:=|\bwhere\b)',t,flags=re.S|re.M):
        toks|=set(re.findall(r'(?<![\w.\'])([A-Za-z_Ͱ-Ͽ][\w\'₀-₉]*)',m.group(2)))
    print(path, sorted(x for x in toks if x not in names))
