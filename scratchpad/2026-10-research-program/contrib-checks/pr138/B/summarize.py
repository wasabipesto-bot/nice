import re,sys
for f in sys.argv[1:]:
    mx=0; arg=None; npair=0; nex=0; n=0; ratio=0; rarg=None
    for L in open(f):
        if not L.startswith('m='): continue
        n+=1
        d=dict(re.findall(r'(\w+)=(\S+)',L.split(' hiPair')[0]))
        m=int(d['m']); bar=int(L.rsplit('bar=',1)[1].split()[0])
        for k in ('J','K'):
            if d[k]!='None':
                v=int(d[k]); 
                if v/m>ratio: ratio=v/m; rarg=L.strip()[:90]
        hp=re.search(r'hiPair=\((-?\d+), (-?\d+), (\d+)\)',L); lp=re.search(r'loPair=\((-?\d+), (-?\d+), (\d+)\)',L)
        if hp or lp: npair+=1
        for p in (hp,lp):
            if p:
                a,b_,g=map(int,p.groups())
                assert 0<=a<b_<=bar-5 or -bar<=a<b_<=-1, L
    print(f, "digits",n,"with a pair",npair,"largest exact end / m = %.4f"%ratio, rarg)
