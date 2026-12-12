import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib2 import *
random.seed(1)
for _ in range(200):
    b = random.randrange(50, 3000); m=b-1; x = random.randrange(2, m)
random.seed(1)
for _ in range(150):
    b = random.randrange(60, 700); m = b - 1; L = -(-b // 5)
    a = random.randrange(1, b); c = random.randrange(0, b)
    if a == c: continue
    u = random.randrange(8, L); v = L - u
    if v < 1: continue
    Ru = (b ** u - 1) // m; Rv = (b ** v - 1) // m
    n_ = a * Ru * b ** v + c * Rv
    s2 = digits_of(n_ * n_, b); s3 = digits_of(n_ ** 3, b)
    s2p = (s2 + [0] * (2 * L))[:2 * L][::-1]; s3p = (s3 + [0] * (3 * L))[:3 * L][::-1]
    A=s2p[:u - 3]; B=high_digits(a * a, m * m, b, u - 3); C=s3p[:u - 4]; E=high_digits(a ** 3, m ** 3, b, u - 4)
    if A!=B or C!=E: print(b,a,c,u,v,"sq ok" if A==B else ("sq",A[-4:],B[-4:]),"cu ok" if C==E else ("cu",C[-4:],E[-4:]), len(s2), len(s3), 2*L, 3*L)
