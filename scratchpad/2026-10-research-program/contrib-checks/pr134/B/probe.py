from table import *
e=24; m=2**e; b=m+1
for x in (2, 6, 10, m//2+2, m-2, 24690, 7, 99991):
  for i in range(4):
    ys=badic(b,x*x,m*m,i); zs=badic(b,-x**3,m**3,i)
    A=[a for a in range(-3,8) if sq(m,x,-1,a)==ys]; K=[k for k in range(-8,3) if cu(m,x,k)==zs]
    print(x,i,ys,zs,A,K)
