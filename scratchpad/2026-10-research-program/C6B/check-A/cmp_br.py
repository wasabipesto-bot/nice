# Checker A: compare my n (member.py, from the text) with the provers' br.py make_n, k = 21, 23, both members.
import sys, hashlib, gmpy2
sys.dont_write_bytecode = True
import br
from member import params, phases
from exact import build_n
for k in (21, 23):
    for which in ('A2', 'A1'):
        ell0, a, c = phases(k, which)
        P = params(k, ell0, a, c)
        mine = build_n(P)
        fr = (56, 180) if which == 'A2' else (53, 180)
        fc = (68, 180) if which == 'A2' else (67, 180)
        Q = br.setup(k, P['j'], gam=6, q=3, j0=1, ell0=ell0, t=0, a_frac=fr, c_frac=fc)
        theirs = br.make_n(Q)
        print(k, which, 'j', P['j'], 'equal' if int(mine) == theirs else 'DIFFERENT',
              hashlib.sha256(gmpy2.to_binary(mine)).hexdigest()[:16], flush=True)
