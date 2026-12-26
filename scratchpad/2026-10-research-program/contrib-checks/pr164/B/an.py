import re,sys
K=['i','b','T','Tn','loss','r4','r41','dens','pmin','pmax','ov','xy','g1','id','aff','gw','gv']
rows=[]
for line in open(sys.argv[1]):
    v=re.findall(r'=(\S+)',line); rows.append(dict(zip(K,v)))
f=lambda d,k: float(d[k])
bmin=int(sys.argv[2])
sel=[d for d in rows if int(d['b'])>=bmin]
print('rows',len(rows),'identity/affine failures',[d['b'] for d in rows if d['id']!='0' or d['aff']!='0'])
if 'gv' in rows[0]: print('grid violations',[d['b'] for d in rows if d['gv']!='0'], 'max excess', max(f(d,'gw') for d in rows))
print('b>=%d: count loss/(4i b^i)<1:'%bmin, sum(1 for d in sel if f(d,'r4')<1))
print('lowest loss/(4i b^i):')
for d in sorted(sel,key=lambda d:f(d,'r4'))[:10]:
    print(' ',d['b'],d['r4'],'T/b^i',d['dens'],'pair/live min,max',round(f(d,'pmin')/f(d,'dens'),3),round(f(d,'pmax')/f(d,'dens'),3),'ov',d['ov'],'xy',d['xy'])
print('lowest per-live-parent pair minimum:')
for d in sorted(sel,key=lambda d:f(d,'pmin')/f(d,'dens'))[:6]:
    print(' ',d['b'],round(f(d,'pmin')/f(d,'dens'),3),'r4',d['r4'])
print('extras:')
for d in rows:
    if int(d['b']) in [int(x) for x in sys.argv[3:]]:
        print(' ',d['b'],'r4',d['r4'],'r41',d['r41'],'T/b^i',d['dens'],'pair/live',round(f(d,'pmin')/f(d,'dens'),3),round(f(d,'pmax')/f(d,'dens'),3),'ov',d['ov'],'xy',d['xy'])
