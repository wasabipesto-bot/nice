import sys
def dg(b,y,c):
    q=y//b**c; o=[]
    while q:
        q,d=divmod(q,b); o.append(d>>1)
    return tuple(o)
def ln(b,y):
    k=0
    while y: y//=b; k+=1
    return k
for b,sh in ((64,(2,2)),(67,(2,2)),(67,(0,2)),(67,(2,0)),(128,(2,2))):
    L=(b+3)//5
    lo=1; hi=b**(L+1)
    while lo<hi:
        m=(lo+hi)//2
        if ln(b,m*m)+ln(b,m**3)>=b: hi=m
        else: lo=m+1
    a=lo
    seen={}; found=None
    for n in range(a,a+200000):
        k=(dg(b,n*n,L-2+sh[0]),dg(b,n**3,2*L-3+sh[1]))
        if k in seen: found=(seen[k],n); break
        seen[k]=n
    if found:
        n1,n2=found
        assert ln(b,n1*n1)+ln(b,n1**3)==b and ln(b,n2*n2)+ln(b,n2**3)==b
        print(f"b={b} shift={sh} cutoffs=({L-2+sh[0]},{2*L-3+sh[1]}) n={n1} n2={n2} D={n2-n1}")
    else:
        print(f"b={b} shift={sh}: none in first 200000 roots")
