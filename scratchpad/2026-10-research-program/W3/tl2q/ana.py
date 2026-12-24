# Decompose the children of each level (output of tl.c) against the model:
#   model  = N (b-2j)(b-2j-1)/b
#   avg    = offset-averaged count: unit (b-2j-1)/q * sum f_Pi2 ; even (2/q) * sum f_Pi2 (f_Pi3 - [Pi2=Pi3])
#   actual = sum ch
# Prints, per depth j and kind: actual/model, (avg-model)/model ("parity term"), (actual-avg)/model ("offset term"),
# and T_k/M_k, U_k/(M_k/2), E_k/(M_k/2).
import sys
from fractions import Fraction as F
from math import prod
for fn in sys.argv[1:]:
    T={};L=[]
    for line in open(fn):
        p=line.split()
        if p[0]=='#': b=int(p[2].split('=')[1]); q=b//2
        elif p[0]=='T': T[int(p[1])]=(int(p[2]),int(p[3]))
        elif p[0]=='L': L.append((int(p[1]),p[2],int(p[3]),int(p[4]),int(p[5])))
    print("== b=%d"%b)
    for k in sorted(T):
        M=F(prod(range(b-2*k+1,b+1)),b**k); u,e=T[k]
        print("T k=%2d  T/M %.5f  U/(M/2) %.5f  E/(M/2) %.5f"%(k,float((u+e)/M),float(u/(M/2)),float(e/(M/2))))
    for (j,kind,N,ch,Sf) in L:
        if N==0: continue
        model=F(N*(b-2*j)*(b-2*j-1),b)
        avg=F((b-2*j-1)*Sf,q) if kind=='unit' else F(2*Sf,q)
        print("L j=%2d %s  act/model %.5f  parity %+.5f  offset %+.5f"%(j,kind,float(ch/model),float((avg-model)/model),float((ch-avg)/model)))
