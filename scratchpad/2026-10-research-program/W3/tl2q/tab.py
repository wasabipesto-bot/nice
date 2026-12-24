# T_k/M_k, U_k/(M_k/2), E_k/(M_k/2) from the referee's rref outputs (W3/pt2-ref/*.txt): lines "T k n", "U k n".
import sys,re
from math import prod
from fractions import Fraction
for f in sys.argv[1:]:
    T={};U={}
    b=None
    for line in open(f):
        if line.startswith('#'):
            b=int(re.search(r'b=(\d+)',line).group(1))
        p=line.split()
        if p and p[0]=='T': T[int(p[1])]=int(p[2])
        if p and p[0]=='U': U[int(p[1])]=int(p[2])
    out=[]
    for k in sorted(T):
        M=Fraction(prod(range(b-2*k+1,b+1)),b**k)
        out.append("%d:%.4f/%.4f/%.4f"%(k,float(T[k]/M),float(U[k]/(M/2)),float((T[k]-U[k])/(M/2))))
    print("b=%d  1-c(at k=max)=%.4f  b(1-c)=%.3f |"%(b,1-float(T[k]/M),b*(1-float(T[k]/M)))," ".join(out))
