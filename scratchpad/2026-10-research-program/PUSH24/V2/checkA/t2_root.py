# Experiment 2: structured roots on real integers. Lemma 3.3 (all columns), 3.5, 3.6, Cor 3.7, 3.8, 4.3; count formula.
import sys, time, random
sys.path.insert(0, '.')
from ra import *
from root import *
from fractions import Fraction
random.seed(int(sys.argv[2]) if len(sys.argv)>2 else 7)
b = int(sys.argv[1]); m = int(sys.argv[3]) if len(sys.argv)>3 else 8; q = int(sys.argv[4]) if len(sys.argv)>4 else 2
t0=time.time()
p, d, ups = base_consts(b)
P = mult_order(b, d**3)
units = {1:[10], 2:[20,27], 3:[20,23,27], 4:[40,43,47,56]}[q]
from math import gcd
# check all sums of <=3 distinct
from itertools import combinations_with_replacement as cwr
sums = sorted(sum(S) for r in range(4) for S in cwr(units, r))
assert len(set(sums)) == len(sums) and units[-1] < 2*units[0]
strings = [[random.randrange(p) for _ in range(m)] for _ in range(q+1)]
# force some zero residues and zero differences
for l in range(q+1):
    strings[l][random.randrange(2,m)] = 0
    k = random.randrange(3,m); strings[l][k] = strings[l][k-1]
lifts = [random.randrange(4*p) for _ in range(m)]
Hc = random.randrange(p)
C, Dm = coeffs_from_strings(b, m, q, strings, lifts)
assert all(2*p <= c < 3*p + 4*p*p for c in C) and all(-2*p <= Dm[i][j] <= -p-1 for i in range(m) for j in range(1,q+1))
Atop = d*d*random.randint(1, 5)

def build(w, T):
    unit = 3*T + 2*w                      # Theta
    x = [0] + [u*unit for u in units]
    V = unit * (3*units[-1] + 1)
    poly = root_poly(b, m, q, V, x, C, Dm, Hc, {T: Atop})
    return V, x, poly
# find w: least multiple of P with b^w > 2*max|numerator| of n^2 (over d^2) and n^3 (over d^3)
w = P
while True:
    V, x, poly = build(w, w)
    p2 = poly_mul(poly, poly); p3 = poly_mul(p2, poly)
    mx = max(max(abs(c) for c in p2.values()), max(abs(c) for c in p3.values()))
    if b**w > 2*mx: break
    w += P
T = w
n = value(sorted(poly.items()), b, d)
print('b=%d p=%d d=%d P=%d w=%d m=%d q=%d V=%d  n has %d digits'%(b,p,d,P,w,m,q,V,ndigits(n,b)))
res = {}
for j, pj in ((2,p2),(3,p3)):
    Cc = Calc(b, d**j, P, w)
    sites = sorted(pj.items())
    bad = Cc.check(sites)
    assert not bad, bad[:5]
    U = n**j
    assert U == value(sites, b, d**j)
    N, L = Cc.count(sites)
    real = digit_counts(U, b)
    assert N == real and L == sum(real), (j, N, real)
    res[j] = (Cc, sites, U)
print('  count formula == real digits for n^2 and n^3 (%d, %d sites)'%(len(res[2][1]), len(res[3][1])))

# ---- Lemma 3.3: upper masses in every column (computed from the polynomial of n^j, including H+) -------------
rho = {1:1, 0:-1}; rhop = {2:1, 1:-2, 0:1}
def st(a, l): return state(a, l, m, q, C, Dm, Hc)
def lstate(off):   # state interval of a position just above the macro offset 'off'
    l = 0
    for jj in range(1, q+1):
        if x[jj] <= off: l = jj
    return l
chk33 = 0
for j in (2,3):
    Cc, sites, U = res[j]; D = d**j
    acc = 0; up = {}
    for e, a in reversed(sites):
        up[e] = acc; acc += a           # numerator of the upper mass above site e (strictly above)
    macro_offs = sorted(set(sum(S) for r in range(j+1) for S in cwr([x[k] for k in range(1,q+1)], r)))
    for a in range(0, j*(m+1)+1):
        for oi, off in enumerate(macro_offs):
            # position y just above 'off' and above its cluster: upper mass = sum over exponents > aV+off+ (cluster)
            # take y = aV + off + 3T + w  (between the cluster and the next macro site)
            ypos = a*V + off + 3*T + w
            num = sum(c for e, c in sites if e > ypos)
            l = lstate(off)
            if j == 2:
                pred = Fraction(2, d)*(st(a,l) + st(a-m,l)) + Fraction(1, d*d)*(rho.get(a,0) + 2*rho.get(a-m,0) + rho.get(a-2*m,0))
                assert (Fraction(num, D) - pred).denominator == 1, ('3.3a', a, off)
            else:
                dl = lambda aa: st(aa-1,l) - st(aa,l)
                pred = Fraction(3, d*d)*(dl(a) + 2*dl(a-m) + dl(a-2*m)) + Fraction(1, d**3)*(rhop.get(a,0)+3*rhop.get(a-m,0)+3*rhop.get(a-2*m,0)+rhop.get(a-3*m,0))
                diff = Fraction(num, D) - pred
                dd_ = diff * d
                assert dd_.denominator == 1 and dd_.numerator % gcd(3, d) == 0, ('3.3b', a, off, diff)
            chk33 += 1
print('  Lemma 3.3 (a),(b): %d (column, offset) pairs, all columns'%chk33)

# ---- Lemma 4.3 -------------
for i in range(m):
    for l in range(q+1):
        assert ((2*p//d) * st(i,l)) % p == strings[l][i]
# ---- bulk digits on the real integers (Cor 3.7), sign rule (Lemma 3.6) -------
def digits_arr(U):
    import ra
    return ra.digits_arr(U, b)
t1=time.time()
d2 = digits_arr(res[2][2]); d3 = digits_arr(res[3][2])
# square
sq_gaps = 0; zero_res = 0
sites2 = [e for e,_ in res[2][1]]
import bisect
for beta in (0,1):
    for i in range(2, m if beta==0 else m-1):
        a = beta*m + i
        offs = sorted(set(sum(S) for r in range(3) for S in cwr([x[k] for k in range(1,q+1)], r)))
        for oi, off in enumerate(offs):
            lo = a*V + off; hi = a*V + (offs[oi+1] if oi+1 < len(offs) else V)
            # the macro site must exist with the sign of Lemma 3.6
            coef = res[2][0] and dict(res[2][1]).get(lo, 0)
            nterms = 0 if off == 0 else (1 if off in x[1:] else 2)
            assert coef != 0 and (coef > 0) == (nterms != 1), ('3.6', a, off, coef)
            # nearest site below each position in the gap: top of cluster
            k = bisect.bisect_right(sites2, hi-1) - 1
            top = sites2[k]
            assert lo <= top <= lo + 2*T
            l = lstate(off)
            ares = strings[l][i]
            if ares != 0: exp = ares
            else:
                exp = p if (x[1] <= off < 2*x[1]) else 0
                zero_res += 1
            seg = d2[top + w: hi]
            assert len(seg) > 0 and all(v == exp for v in seg), ('3.7a', a, off, exp, set(seg))
            sq_gaps += 1
print('  Cor 3.7(a)+Lemma 3.6: %d bulk square gaps (%d with residue 0), digits as predicted'%(sq_gaps, zero_res))
# cube
kp = {0:1, 1:2, 2:1}
cu_gaps = 0; cu_zero = 0
sites3 = [e for e,_ in res[3][1]]
D3 = d**3
acc = 0; up3 = {}
for e, a_ in reversed(res[3][1]):
    up3[e] = acc % D3; acc += a_
Cc3 = res[3][0]
for beta in (0,1,2):
    kk = kp[beta]
    g = gcd(3*kk, d*d//p)
    for i in range(3, m):
        a = beta*m + i
        offs = sorted(set(sum(S) for r in range(4) for S in cwr([x[k] for k in range(1,q+1)], r)))
        for oi, off in enumerate(offs):
            lo = a*V + off; hi = a*V + (offs[oi+1] if oi+1 < len(offs) else V)
            k = bisect.bisect_right(sites3, hi-1) - 1
            top = sites3[k]
            assert top <= lo + 3*T
            l = lstate(off)
            delta = (ups*(strings[l][i-1] - strings[l][i])) % p
            F = up3[top]                    # numerator over d^3
            assert F % d == 0, ('3.5b denominators', a, off)
            xi = F // d                     # numerator over d^2
            assert (xi - 3*kk*delta) % (g*p) == 0, ('3.5b coset', a, off)
            # also the finer statement mod d*gcd(3,d) with the true delta_i(y)
            dtrue = st(i-1,l) - st(i,l)
            assert (xi - 3*kk*dtrue) % (d*gcd(3,d)) == 0, ('3.5b fine', a, off)
            seg = d3[top + w: hi]
            nb = len(seg)//P
            assert nb >= 1
            piv = Cc3.pi(F, 1 if dict(res[3][1])[top] > 0 else -1) if False else None
            sign = 1 if res[3][1][k][1] > 0 else -1
            piv = Cc3.pi(F, sign)
            # blocks counted from the top of the gap downwards (rho = e_{k+1}-1-i runs from 0)
            for t in range(nb):
                blk = seg[len(seg)-(t+1)*P: len(seg)-t*P]
                cnt = [0]*b
                for v in blk: cnt[v]+=1
                assert cnt == piv, ('3.7b', a, off)
            if delta % p == 0: cu_zero += 1
            elif (p >= 5 and all(p % r for r in range(2, p))):
                aa = (3*kk*delta) % p
                assert piv == [0 if c == p-aa else P//p for c in range(b)], ('orbit identity', piv)
            cu_gaps += 1
print('  Cor 3.7(b)+Lemma 3.5(b): %d bulk cube gaps (%d with p | delta): coset membership, periodic counts%s'%(cu_gaps, cu_zero, ', orbit identity' if all(p % r for r in range(2,p)) and p>=5 else ''))
# ---- Lemma 3.8 (lifts): change lifts, compare xi in bulk cube columns -------
lifts2 = [random.randrange(4*p) for _ in range(m)]
C2, Dm2 = coeffs_from_strings(b, m, q, strings, lifts2)
poly2 = root_poly(b, m, q, V, x, C2, Dm2, Hc, {T: Atop})
q3 = poly_mul(poly_mul(poly2, poly2), poly2)
s3b = sorted(q3.items())
acc = 0; up3b = {}
for e, a_ in reversed(s3b):
    up3b[e] = acc % D3; acc += a_
sb = [e for e,_ in s3b]
n38 = 0
for beta in (0,1,2):
    kk = kp[beta]
    for i in range(3, m):
        a = beta*m+i
        offs = sorted(set(sum(S) for r in range(4) for S in cwr([x[k] for k in range(1,q+1)], r)))
        for oi, off in enumerate(offs):
            hi = a*V + (offs[oi+1] if oi+1 < len(offs) else V)
            k1 = bisect.bisect_right(sites3, hi-1) - 1; k2 = bisect.bisect_right(sb, hi-1) - 1
            xi1 = up3[sites3[k1]] // d; xi2 = up3b[sb[k2]]
            assert xi2 % d == 0
            xi2 //= d
            Ld = (lifts2[i-1]-lifts[i-1]) - (lifts2[i]-lifts[i])
            assert (xi2 - xi1 - 3*kk*p*Ld) % (d*d) == 0, ('3.8', a, off)
            n38 += 1
print('  Lemma 3.8: %d bulk cube gaps, xi shifts by 3k\'p(L_{i-1}-L_i) mod d^2 exactly'%n38)
print('  time %.1fs'%(time.time()-t0))
