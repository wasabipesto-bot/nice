# max over the counted depths k >= 1 of b*|T_k/M_k - (b-4)/(b-1)|, per base (same sources as summ.py)
import re,glob
from fractions import Fraction as F
from math import prod
exec(open('summ.py').read().split('print("| b |')[0])
for b in sorted(data):
    vals=[(abs(float(data[b][k]/M(b,k))-(b-4)/(b-1))*b,k) for k in data[b]]
    v,k=max(vals); print(b, "max b|T/M-(b-4)/(b-1)| = %.3f at k=%d (depths 1..%d)"%(v,k,max(data[b])))
