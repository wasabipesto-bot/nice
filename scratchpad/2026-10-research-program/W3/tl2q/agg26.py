# Aggregate W3/pt2/tree_26.txt (lines "T i r0 m N sumch") into unit/even totals and ratios to the model.
import sys
from math import prod
from fractions import Fraction
b=int(sys.argv[2]); q=b//2
def M(k): return Fraction(prod(range(b-2*k+1,b+1)), b**k)
U={};E={};Uch={};Ech={};per={}
for line in open(sys.argv[1]):
    p=line.split()
    if p[0]!='T': continue
    i,r0,m,N,sc=map(int,p[1:])
    d=U if m==-1 else E; dc=Uch if m==-1 else Ech
    d[i]=d.get(i,0)+N; dc[i]=dc.get(i,0)+sc
    per[(i,r0)]=per.get((i,r0),0)+N
K=max(U)
U[K+1]=Uch[K];E[K+1]=Ech[K]
print("k  T_k  U_k  E_k  M_k  T/M  U/(M/2)  E/(M/2)  E/U")
for k in range(1,K+2):
    T=U[k]+E[k];m=M(k)
    print(k,T,U[k],E[k],"%.6g"%float(m),"%.5f"%float(T/m),"%.5f"%float(U[k]/(m/2)),"%.5f"%float(E[k]/(m/2)),"%.5f"%(E[k]/U[k]))
# per-residue spread at the deepest levels: N_k(r0)/(M_k/b)
for k in (2,4,6,8,10,12):
    vals=sorted((float(per[(k,r)]/(M(k)/b)),r) for (kk,r) in per if kk==k)
    print("k=%d per-r0 N/(M/b): min %.3f (r0=%d) max %.3f (r0=%d)"%(k,vals[0][0],vals[0][1],vals[-1][0],vals[-1][1]))
