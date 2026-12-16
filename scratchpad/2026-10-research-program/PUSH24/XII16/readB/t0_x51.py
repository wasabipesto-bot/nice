# check my Z against literal digits of (x/m)^3 and -x^3/m^3 (b-adic)  [X5.1]
import random, sys
from rbz import Zfun, digits_frac, low_digits_neg
random.seed(1)
bad=0; n=0
for _ in range(60):
    m=random.randint(10,3000); b=m+1
    for _ in range(5):
        x=random.randint(1,m-1); X=x**3; Z=Zfun(m,x)
        hi=digits_frac(X % m**3, m**3, b, 40)  # (x/m)^3 < 1 since x<m
        lo=low_digits_neg(X, m**3, b, 40)
        for j in range(1,41):
            n+=1; bad+= hi[j-1]!=Z(j-1)
        for j in range(0,40):
            n+=1; bad+= lo[j]!=Z(-j-1)
print("X5.1 check", n, "bad", bad)
