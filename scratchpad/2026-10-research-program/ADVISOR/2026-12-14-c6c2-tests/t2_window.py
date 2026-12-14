# Which positions of each cube/square block agree with the orbit digit formula floor(b*x/p^3), x <- b*x mod p^3, x0 = W_t?
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reset_lib import build, solve_T, make_n, make_n2
from c6lib_local import digits
k, m = int(sys.argv[1]), int(sys.argv[2])
C = solve_T(build(k, m)); p, s, E, b = C['p'], C['s'], C['E'], C['b']; M = p**3
n, G = make_n2(C); dcu = digits(n**3, k)
agree = [0]*m
for t in range(3*s):
    x = C['W'][t]; hi = 3*E - t*m
    for r in range(m):
        if (b*x)//M == dcu[hi-1-r]: agree[r] += 1
        x = (b*x) % M
print("k", k, "m", m, "per-r agreement fraction (cube):", [round(a/(3*s),3) for a in agree])
for a in range(3):
    ag=[0]*m
    for i in range(s):
        t=a*s+i; x=C['W'][t]; hi=3*E-t*m
        for r in range(m):
            if (b*x)//M == dcu[hi-1-r]: ag[r]+=1
            x=(b*x)%M
    print("third",a,[round(v/s,3) for v in ag])
