"""Referee A, PR 364: curved checks of the phase lemma (SCFit.phase via SCGraph.control) on real parents,
and an independent recount of the notes' curved controls. Standard library only.
Floors and phase comparisons against rational edges are exact (integer roots, cross-multiplied powers);
comparisons against irrational edges and witness lengths use Decimal at 60 digits and report the smallest margin."""
import sys
from fractions import Fraction as Q
from decimal import Decimal as D, getcontext
from math import isqrt
getcontext().prec = 60

def icbrt(n):
    if n < 2: return n
    x = 1 << ((n.bit_length() + 2)//3)          # x**3 >= n
    while True:                                 # integer Newton, decreasing to floor
        y = (2*x + n // (x*x)) // 3
        if y >= x: break
        x = y
    while x**3 > n: x -= 1
    while (x+1)**3 <= n: x += 1
    return x

def depthQ(h): return Q(31, 100) + Q(3, 10)*h            # depth(1/h)
def LQ(h, e): return 1 - depthQ(h) + Q(3, 10)*e
def RQ(h, e): return 1 + depthQ(h) - h - Q(13, 10)*e
def depthD(h): return D(31)/100 + D(3)/10*h
def LD(h, e): return 1 - depthD(h) + D(3)/10*e
def RD(h, e): return 1 + depthD(h) - h - D(13)/10*e
def cbrtD(x):
    """cube root of a positive Decimal; exact (floor at 50 decimals) when x is an integer"""
    if x == x.to_integral_value():
        n = int(x)
        return D(icbrt(n * 10**150)) / D(10**50)
    y = x ** (D(1)/3)
    for _ in range(3):
        y = y - (y*y*y - x)/(3*y*y)
    return y

# ---------- Part 1: every unit of sample parents at b = B ----------
def Y(q, m, k):          # Decimal value of m((k)/m)^q, k integer or Decimal
    k = D(k)
    return cbrtD(D(m)*k*k) if q == '2/3' else (k**3/D(m)).sqrt()
def floorY0(q, m, k):    # exact floor of Y at integer k
    return icbrt(m*k*k) if q == '2/3' else isqrt(k**3 // m)
def H_at_Y(q, m, y):     # fast derivative in slow units at the point where the fast value is y
    return D(2)/3*(D(m)/y).sqrt() if q == '2/3' else D(3)/2*cbrtD(y/D(m))
def slope(q, z):         # q z^(q-1), z Decimal
    return D(2)/3/cbrtD(z) if q == '2/3' else D(3)/2*z.sqrt()

def parent_test(q, b, A):
    B = b; m = b*B; eps = D(16)/B
    refs = []
    for z in (D(A)/B, D(A+1)/B):
        h = slope(q, z)
        if 1 <= h <= D(3)/2: refs.append(h)
    hlow = min(refs)
    sup = later = viol = mut = 0; minmargin = D(10); example = None
    for r in range(b):
        k = b*A + r
        N0 = floorY0(q, m, k); y0 = Y(q, m, k); y1 = Y(q, m, k+1)
        assert N0 <= y0 < N0+1
        cells = []
        # cell starting at the unit start
        cells.append((0, min(y1, D(N0+1)) - y0 - depthD(H_at_Y(q, m, y0))))
        N = N0 + 1
        while y1 > N:
            cells.append((N-N0, min(y1, D(N+1)) - N - depthD(H_at_Y(q, m, D(N)))))
            N += 1
        for _, mg in cells: minmargin = min(minmargin, abs(mg))
        good = [c for c, mg in cells if mg >= 0]
        if not good: continue
        sup += 1
        if good[0] > 0: later += 1
        f = y0 - N0
        for h in refs:
            l, rr = LD(h, eps), RD(h, eps)
            minmargin = min(minmargin, abs(f-l), abs(f-rr))
            if not (f <= l or f >= rr): viol += 1
        l0, r0 = LD(hlow, 0), RD(hlow, 0)
        if l0 < f < r0:
            mut += 1
            if example is None: example = (r, N0, f, good, l0, r0)
    return dict(q=q, b=b, A=A, refs=[str(h)[:12] for h in refs], supported=sup, later=later,
                violations=viol, mutant_eps0=mut, minmargin=minmargin, example=example)

def part1():
    print("Part 1: phase lemma on every unit of sample parents, b = B, eps = 16/B, references at both parent ends")
    for b, q, As in ((1600, '2/3', (200, 300, 470)), (1600, '3/2', (720, 1100, 1598)),
                     (2400, '2/3', (300, 700)), (2400, '3/2', (1080, 2398))):
        for A in As:
            res = parent_test(q, b, A)
            ex = res.pop('example')
            print(" ", {k: (f"{v:.2e}" if k == 'minmargin' else v) for k, v in res.items()})
            if ex:
                r, N0, f, good, l0, r0 = ex
                print(f"    mutant eps:=0 instance: r={r}, floor Y0={N0}, phase={str(f)[:14]}, witness cells {good},"
                      f" unexpanded gap ({str(l0)[:10]}, {str(r0)[:10]})")

# ---------- Part 2: drift constant ----------
def part2():
    print("Part 2: slope change across one parent, times B (356's signed_gap gives <= 16)")
    for B in (1600, 10**6, 10**12):
        for q, z in (('2/3', D(1)/8), ('3/2', D(1)/8), ('3/2', D(4)/9), ('2/3', D(8)/27 - D(1)/B)):
            d = abs(slope(q, z) - slope(q, z + D(1)/B))*B
            print(f"  B={B} q={q} z={str(z)[:8]}: {str(d)[:10]}")
    print("  sup over [1/8,1] of |d slope/dz|: q=2/3: 32/9 = 3.555..; q=3/2: (3/4)sqrt(8) = 2.121..")

# ---------- Part 3: the notes' curved controls, recounted ----------
def part3(p, s, b):
    m = b*b; eps = Q(16, b)
    n = later = shifted = 0
    for i in range(b//2, b):
        t = Q(i, b)
        if p == 2 and not t < Q(2, 3): continue
        if p == 3 and not (Q(2, 3) <= t < Q(199, 200)): continue
        x = m*t**p; y = m*t**s                      # fast, slow coordinates
        k = y.numerator // y.denominator
        A, r = divmod(k, b)
        if 8*A < b or A + 1 > b: continue
        beta = Q(p, s)*t**(p-s)
        end = x + depthQ(beta)
        fx = x.numerator // x.denominator
        # fits in the fast cell of x, and the fast endpoint stays below Y(k+1): end^s <= m^(s-p) (k+1)^p
        if end > fx + 1 or end**s > Q(m)**(s-p)*(k+1)**p: continue
        u = t + Q(1, 4*m)
        hu = Q(p, s)*u**(p-s)
        if not (A <= b*u**s <= A+1 and 1 <= hu <= Q(3, 2)): u = t
        h = Q(p, s)*u**(p-s)
        assert 1 <= h <= Q(3, 2) and abs(beta - h) <= eps
        l, rr = LQ(h, eps), RQ(h, eps)
        P = Q(m)**(s-p)*k**p                         # Y0^s, exact
        N0 = 0
        lo, hi = 0, 2*m
        while hi - lo > 1:
            mid = (lo+hi)//2
            if mid**s <= P: lo = mid
            else: hi = mid
        N0 = lo
        if N0 == fx:
            assert P <= (N0 + l)**s
        else:
            assert N0 < fx and P >= (N0 + rr)**s
            later += 1
        n += 1; shifted += (h != beta)
    print(f"Part 3: notes' curved control q={'2/3' if p == 2 else '3/2'}, b={b}: {n} witnesses, {later} in a later fast cell, {shifted} shifted slopes; Lean edges hold on all")

if __name__ == "__main__":
    what = sys.argv[1] if len(sys.argv) > 1 else "all"
    if what in ("1", "all"): part1()
    if what in ("2", "all"): part2()
    if what in ("3", "all"):
        part3(2, 3, 6000); part3(3, 2, 6000)
