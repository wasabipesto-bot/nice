# driver: params (rb.py) -> gcount (C); H check (test1.check_H).  usage: gdrive.py k [all|canon] [alpha,gamma ...]
import sys, os, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rb import *
from test1 import check_H
k = int(sys.argv[1]); mode = sys.argv[2]
phases = [tuple(map(int, x.split(','))) for x in sys.argv[3:]] or [(16, 28)]
js = members_j(k) if mode == 'all' else [canon_j(k)]
here = os.path.dirname(os.path.abspath(__file__))
for j in js:
    for al, ga in phases:
        P = params(k, j, al, ga)
        H = check_H(P)
        Hall = all(H[a][0] and H[a][1] for a in range(3)) and H['H2']
        inp = ' '.join(str(P[x]) for x in ('p','s','m','a','c','d','v0','v2','v1c','h','z','J','o'))
        out = subprocess.run([os.path.join(here, 'gcount')], input=inp, capture_output=True, text=True, timeout=250).stdout
        print(f"k={k} j={j} m={P['m']} s={P['s']} V={P['V']} delta={P['delta']} J={P['J']} rho={P['o'] % P['m']} (a,g)=({al},{ga}) H={'T' if Hall else 'F'} {H}")
        print('   ' + out.strip().replace('\n', '\n   '), flush=True)
