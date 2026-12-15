import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from probe_c import *
M=int(sys.argv[1]); x=int(sys.argv[2]); end=sys.argv[3]; jt=int(sys.argv[4]); t=int(sys.argv[5])
m=9*M; b=m+1; E=E_of(m)
xp=x//3; c,y=divmod(xp**3,3*M); q2=x*x//m
k = jt-1 if end=='hi' else -jt-1
print('eta mod 9', ((3*y*k+c)//M)%9, 'rhoS', (q2%9 if end=='hi' else (-q2-1)%9), 'cube digit mod 9', cube_digit(b,m,x,end,jt)%9, 'class t check', (4*y - t)%(3*M))
o=list(order_3x(M,x,4,t,end,E)); print('len order',len(o),'rank', o.index(jt) if jt in o else None)
