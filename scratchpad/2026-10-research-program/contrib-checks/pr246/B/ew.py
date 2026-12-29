# does Windows p R n l t (some l, t) imply R*p <= p^n ?  and R^(n+1) <= b^(n-1) ?  brute search
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
def W(p,R,n,l,t):
    b=p*R; M=R**(n+1); s=lambda x,y:max(x-y,0)
    return 2*M<=b**n and M*p**s(n,l)<=b**n and M<=b**s(n,t) and M*p**s(n,t)<=b**s(n,l)
bad=[];top=[];cnt=0
for p in range(1,60):
  for R in range(1,60):
    for n in range(0,7):
      for l in range(0,n+3):
        for t in range(0,n+3):
          if W(p,R,n,l,t):
            cnt+=1
            if n>=1 and R*p>p**n: bad.append((p,R,n,l,t))
            if n>=1 and R**(n+1)>(p*R)**(n-1): top.append((p,R,n,l,t))
print("windows instances",cnt,"R*p>p^n with n>=1:",len(bad),bad[:5])
print("R^(n+1) > b^(n-1) with n>=1:",len(top),top[:8])
print("n=0 instances:",[(p,R,l,t) for p in range(1,8) for R in range(1,8) for l in range(3) for t in range(3) if W(p,R,0,l,t)][:6])
