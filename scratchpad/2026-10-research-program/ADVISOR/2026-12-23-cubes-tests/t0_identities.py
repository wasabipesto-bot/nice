# t0: (1) the exploration identity prod(s_i+r_i) = sum_{|I|<m} f_I + sum_{|J|=m} (prod_{i<maxJ, i notin J} s_i)(prod_J r_i)(prod_{i>maxJ} v_i)
#     checked exactly with random Gaussian integers; (2) the cube four-fold polynomial coefficients.
import itertools, random
random.seed(1)
def rnd(): return complex(random.randint(-5,5), random.randint(-5,5))
for n in range(1,9):
  for m in range(1,n+1):
    s=[rnd() for _ in range(n)]; r=[rnd() for _ in range(n)]; v=[s[i]+r[i] for i in range(n)]
    lhs=1
    for i in range(n): lhs*=v[i]
    rhs=0
    for k in range(m):
      for I in itertools.combinations(range(n),k):
        t=1
        for i in range(n): t*= r[i] if i in I else s[i]
        rhs+=t
    for J in itertools.combinations(range(n),m):
      t=1; M=max(J)
      for i in range(n):
        t*= r[i] if i in J else (s[i] if i<M else v[i])
      rhs+=t
    assert lhs==rhs,(n,m)
print("exploration identity: exact for all n<=8, 1<=m<=n")
# (2) coefficients of sum eps_i h_i (x+t_i)^3, t=(0,r,u,r+u), eps=(+,-,-,+), with h4=h1+d+e, h2=h1+e, h3=h1+d
bad=0
for _ in range(2000):
  h1,d,e,r,u,x=[random.randint(-50,50) for _ in range(6)]
  h2,h3,h4=h1+e,h1+d,h1+d+e
  val=h1*x**3-h2*(x+r)**3-h3*(x+u)**3+h4*(x+r+u)**3
  pred=3*(d*r+e*u)*x**2+3*(d*r*r+e*u*u+2*h4*r*u)*x+(h4*(r+u)**3-h2*r**3-h3*u**3)
  bad+= val!=pred
print("cube diagonal coefficients (n^2: 3(dr+eu), n: 3(dr^2+eu^2+2h4 r u)) failures:",bad)
