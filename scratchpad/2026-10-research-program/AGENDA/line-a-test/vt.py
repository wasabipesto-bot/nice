# vt.py: reference values from br.test (pure Python big integers, the step-1 harness) at small k, to validate lt.py.
# Usage: vt.py S k j gam q j0 ell0 t an ad cn cd | vt.py C6A k j
import sys, os, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import br, c6a_lib
if sys.argv[1] == 'S':
    k, j, gam, q, j0, ell0, t, an, ad, cn, cd = map(int, sys.argv[2:13])
    P = br.setup(k, j, gam=gam, q=q, j0=j0, ell0=ell0, t=t, a_frac=(an, ad), c_frac=(cn, cd))
else:
    k, j = int(sys.argv[2]), int(sys.argv[3])
    P = c6a_lib.setup(k, j, a_num=16, c_num=28, den=360); P['lam'] = (-2, 1, 1)
r = br.test(P)
print(json.dumps(r))
