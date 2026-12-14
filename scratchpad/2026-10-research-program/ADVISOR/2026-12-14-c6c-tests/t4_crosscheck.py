# Independent digit count (byte-accumulator, as in the advisor's code) and length check for a few members, k given.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from t1_positive_lib import make_root
from c6lib import D as D2
def digit_list(x,k):
    mask=(1<<k)-1; out=[]; acc=bits=0
    for byte in x.to_bytes((x.bit_length()+7)//8,"little"):
        acc|=byte<<bits; bits+=8
        while bits>=k: out.append(acc&mask); acc>>=k; bits-=k
    if acc: out.append(acc)
    while out and out[-1]==0: out.pop()
    return out
k=int(sys.argv[1]); b=1<<k
for dh,dd in ((2,2),(4,4),(9,9)):
    n=make_root(k,dh,dd); s=digit_list(n*n,k); c=digit_list(n**3,k)
    assert s[-1]!=0 and c[-1]!=0
    print(k,dh,dd,"lens",len(s),len(c),len(s)+len(c)==b,"rootlen",len(digit_list(n,k)),"D",len(set(s)|set(c)),"D/b %.5f"%(len(set(s)|set(c))/b),"c6lib D",D2(n,k))
