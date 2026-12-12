"""Exact check of the advisor's base-22 predictions A-D (turn 1, section 5)."""
b = 22; M = b**3; y = 7099; X = range(22, 61)
def digit(z, j): return (z // b**j) % b
def digs(z):
    o = []
    while z: o.append(z % b); z //= b
    return o[::-1]
def cp(a, c):
    A, C = digs(a), digs(c)
    if len(A) != len(C): return []
    o = []
    for p, q in zip(A, C):
        if p != q: break
        o.append(p)
    return o
def hc(x):
    lo, hi = M*x, M*(x+1)-1
    return cp(lo**2, hi**2) + cp(lo**3, hi**3)
assert 3*y == 2*M + 1
C0 = [digit(y**r, j) for r in (2, 3) for j in range(3)]
print("C0", sorted(C0), "distinct", len(set(C0)) == 6)
import sys; sys.path.insert(0, '.')
lo_hi = None
A=[];B=[];C=[];D=[];tab={r:{} for r in range(3)}; inrange=[]
for x in X:
    n = M*x+y
    l2 = len(digs(n*n)); l3 = len(digs(n**3))
    inrange.append(l2+l3 == b)
    q = digit(n*n, 5); z = digit(n**3, 8)
    tab[x%3][q] = tab[x%3].get(q,0)+1
    if q in C0: A.append(x)
    if z in C0: B.append(x)
    if len(set(C0+[q,z])) < 8: C.append(x)
    h = hc(x)
    if z in C0 and len(set(C0+h)) == len(C0)+len(h): D.append(x)
print("all in range", all(inrange), "count", len(inrange))
# true candidate range of x
from common import rng
lo, hi = rng(b); xs=[x for x in range(0, hi//M+2) if lo <= M*x+y <= hi]; print("true x range", xs[0], xs[-1], len(xs))
print("A table", tab); print("A rejected", A, len(A))
print("B", B); print("C (union)", C, len(C)); print("D", D)
