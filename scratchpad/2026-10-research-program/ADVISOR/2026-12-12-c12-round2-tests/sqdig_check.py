import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sqdig import terms, sq_digit
from lib import digits
random.seed(1); bad = tot = 0
for _ in range(60):
    b = random.randint(50, 3000); m = b-1; L = -(-b//5); u = random.randint(1, L-1); v = L-u
    a = random.randint(1, m); c = random.randint(0, m)
    if a == c: continue
    n = a*((b**u-1)//m)*b**v + c*((b**v-1)//m); d = digits(n*n, b, 2*L+1); T = terms(b, a, c, u, v)
    for k in range(2*L):
        s = sq_digit(b, T, k)
        if s is None: continue
        tot += 1; bad += (s != d[k])
print("square digits compared", tot, "mismatches", bad)
