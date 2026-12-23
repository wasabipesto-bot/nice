# (a) F2: count level-0 and level-1 words among all b^b words, b=6,8 (b=8: 16.7M words -> use multiset counting instead)
from itertools import product
from math import factorial
from collections import Counter
def lvl(b,w):
    c=Counter(w); m=b//2
    if any(c[2*i]+c[2*i+1]!=2 for i in range(m)): return None
    return (sum(c[2*i]==2 for i in range(m)), sum(c[2*i+1]==2 for i in range(m)))
b=6; m=3; cnt=Counter(lvl(b,w) for w in product(range(b),repeat=b))
print("b=6 level-0 words",cnt[(0,0)],"b!=",factorial(b)," level-1 words",cnt[(1,1)],"m(m-1)b!/4=",m*(m-1)*factorial(b)//4)
# (b) nu(R,A) formula by enumeration: b=7, n_e=4
def ff(x,k):
    r=1
    for i in range(k): r*=x-i
    return r
def nu_formula(b,ne,r,a):
    return factorial(ne)//(2**r*factorial(ne-2*r)) * ff(b-r-a,ne-2*r), b**ne
for (b,ne,R,A) in [(7,4,{0},{1,2}),(7,5,{0,3},{1,2}),(8,5,{5},{1,2})]:
    good=0
    for w in product(range(b),repeat=ne):
        c=Counter(w)
        if all(c[x]==2 for x in R) and all(c[x]<=1 for x in range(b) if x not in R) and all(c[x]==0 for x in A): good+=1
    print("b",b,"ne",ne,"R",R,"A",A,"enum",good,"formula",nu_formula(b,ne,len(R),len(A))[0])
