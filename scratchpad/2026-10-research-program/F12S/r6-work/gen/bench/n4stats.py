import json, sys
sys.path.insert(0, '..')
import gen69 as G
from fractions import Fraction as Fr
rs=[json.loads(l) for l in open(sys.argv[1])]
for k in (0, 31, 188):
    r=rs[k]
    C=[e['C'] for e in r['dirs']]; th=r['th']
    nz=sum(1 for c in C if c>0)
    bill=sum(Fr(max(Hq-th,0),G.DS)*Fr(G.LP[G.minfac(q)],256) for q,Hq in zip(G.PP,r['H']))
    nexc=sum(1 for Hq in r['H'] if Hq>th)
    print(k, 'nonzero C', nz, 'of', len(C), 'theta', th/2**64, 'maxC', max(C)/2**64, 'bill excess', float(bill), 'mu', r['mu']/2**64, 'q with Hq>th', nexc)
    # sizes of C relative to theta
    import collections
    hist=collections.Counter(min(10,int((c*10)//max(th,1))) for c in C)
    print('  hist C/th deciles', sorted(hist.items()))
