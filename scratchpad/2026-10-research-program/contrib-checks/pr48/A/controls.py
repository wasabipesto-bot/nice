# Positive controls: J(x) for x = 2m/3 +- 3, m = 3^e, by direct b-adic arithmetic (big integers).
import sys
def lowdigits(num, den_pow, m, K):
    b=m+1; mod=b**K; R=(mod-1)//m          # 1/m == -R (mod b^K)
    inv=(-R)**den_pow % mod
    v=num*inv % mod
    s=[]  # digits via divide-and-conquer to string in base b
    def rec(v,k):
        if k<=64:
            out=[]
            for _ in range(k): out.append(v%b); v//=b
            return out
        h=k//2; q,r=divmod(v,b**h)
        return rec(r,h)+rec(q,k-h)
    return rec(v,K)
for e in range(7,13):
    m=3**e; L=-(-(m+1)//5); K=m//9+12
    for x in (2*m//3-3, 2*m//3+3):
        sq=lowdigits(x*x,2,m,K); cu=lowdigits(-x**3,3,m,K)
        seen=set(); J=0
        for v in range(K):
            if sq[v] in seen or cu[v] in seen or sq[v]==cu[v]: break
            seen.add(sq[v]); seen.add(cu[v]); J=v+1
        else: J=None
        print(f"e={e} m={m} x={x} J={J} m/9+1={m//9+1} equal={J==m//9+1} J<=m/9+4:{J is not None and J<=m//9+4} E={-(-888*m//10000)}")
