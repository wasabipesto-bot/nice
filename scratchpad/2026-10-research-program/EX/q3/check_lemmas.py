# Checks of the two structural facts used in Theorems A and B (exhaustive at small sizes).
import sys
def digits(m,b,lo,hi): return [(m//b**j)%b for j in range(lo,hi)]
ok=True
for b in (3,5,7,8,9,11):
  for L in (2,3,4):
    for q0 in (1,2,b-1):
      p=L+1
      while b**p < 2*q0*b**L: p+=1
      # A: along n = n0 + q0 t, floor(n^2/b^p) has steps in {0,1}
      for n in range(b**(L-1), b**L - q0):
        d=(n+q0)**2//b**p - n*n//b**p
        if d not in (0,1): ok=False; print("A fails",b,L,q0,n)
    # B: n = r + b^k s, 2k >= P: digits [k,P) of n^2 = digits of (floor(r^2/b^k)+2rs) mod b^(P-k); digits <k = digits of r^2
    for P in range(L+1, 2*L+1):
      k=(P+1)//2
      if k>L: continue
      Q=b**(P-k)
      for n in range(0,b**L):
        r,s=n%b**k, n//b**k
        if digits(n*n,b,k,P)!=digits(((r*r)//b**k+2*r*s)%Q,b,0,P-k) or digits(n*n,b,0,k)!=digits(r*r,b,0,k):
          ok=False; print("B fails",b,L,P,n)
print("all checks passed" if ok else "FAILURES")
