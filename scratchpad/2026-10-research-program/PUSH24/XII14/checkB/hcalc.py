from decimal import Decimal as mpf, getcontext
import math
getcontext().prec = 50
pi = mpf("3.14159265358979323846264338327950288419716939937510")
def sqrt(z): return mpf(z).sqrt()

a = mpf(1)/10
def t(m): return (a*m-6)/2
def cond(m):
    b = m+1; tt = t(m)
    return sqrt(m)*(4*b-tt) < tt**2*(1-mpf(16)/b**3)
lo, hi = 10**5, 10**8
while hi-lo > 1:
    mid = (lo+hi)//2
    if cond(mid): hi = mid
    else: lo = mid
B1 = hi; b = B1+1; tt = t(B1)
delta = (mpf(1)/2 - mpf(8)/b**3)/(2*b/tt - mpf(1)/2)
def BT(r): return (1 + mpf(r)**2/(4*tt**2))/sqrt(r)
R = 1
while not BT(R) < delta: R += 1
u = (mpf(R).ln()*3/4).exp()/(tt*sqrt(delta))
H = (B1/tt)/(pi*sqrt(delta)*sqrt(1-u**2))
print("B1", B1, "cond(B1-1)", cond(B1-1), "R", R, "H", H, "delta", delta)
G = int(B1/(a*B1-7)); print("G", G)
