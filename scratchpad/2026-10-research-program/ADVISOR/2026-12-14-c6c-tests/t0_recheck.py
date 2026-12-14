# Recheck the k=13 and k=17 aligned-parabola winners: n = H*b^E + (b^E-1)/(b-1) + t, E = L-2.
import sys
def L_of(b): return (b+3)//5
def nlen(x,k): return (x.bit_length()+k-1)//k
def D(n,k):
    m=(1<<k)-1; s=set()
    for x in (n*n, n*n*n):
        while x: s.add(x&m); x>>=k
    return len(s)
for k,H,t in ((13,124230,5545483),(17,1532487,4263062540)):
    b=1<<k; L=L_of(b); E=L-2
    n=H*b**E+(b**E-1)//(b-1)+t
    print(k, nlen(n,k)==L, nlen(n*n,k)+nlen(n**3,k)==b, D(n,k), D(n,k)/b)
