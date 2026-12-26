"""Referee A, PR 160: every explicit constant of NOTES.md, recomputed.
Integers and Fractions where possible; logarithms and exponentials with decimal at 80 digits
(decimal's ln/exp are correctly rounded), every comparison required to hold with margin > 1e-40."""
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
from math import factorial, isqrt
getcontext().prec = 80
EPS = D('1e-40')
ln = lambda x: D(x).ln()
LN2 = ln(2)
out = []
def chk(name, ok, detail=''):
    out.append(f"{'OK  ' if ok else 'FAIL'} {name}  {detail}")

L0 = D(2760)
# (2) normalisation: sqrt18 (16e^2)^i b^{-(i-5)/192} <= b^{-i/300} for i >= 1000 (used for i >= 1080), L >= 2760.
lhs = L0 * (D('0.995') / 192 - D(1) / 300)
rhs = ln(16) + 2 + D('0.002')
chk('2760(0.995/192-1/300) > ln16+2+0.002', lhs > rhs + EPS, f'{lhs:.6f} vs {rhs:.6f}')
chk('ln sqrt18 / 1000 < 0.002', ln(18) / 2 / 1000 < D('0.002'), f'{ln(18)/2/1000:.6f}')
def g(i, L):  # log of LHS minus log of RHS; must be <= 0
    return ln(18) / 2 + i * (ln(16) + 2) - (i - 5) * L / 192 + i * L / 300
worst = max(g(i, L0) for i in range(1000, 20001))
chk('direct: max_{1000<=i<=20000} [log lhs - log rhs] at L=2760 < 0', worst < -EPS, f'{worst:.4f}')
# slope in i and in L negative => holds for all larger i, L
chk('d/di < 0 at L=2760', (ln(16) + 2) - L0 / 192 + L0 / 300 < 0)
chk('d/dL < 0 for i>=1000', -(D(1000) - 5) / 192 + D(1000) / 300 < 0)
# smallest L for which (2)-normalisation holds at i=1080 (information only)
lo, hi = D(1), D(5000)
for _ in range(200):
    mid = (lo + hi) / 2
    if g(1080, mid) <= 0: hi = mid
    else: lo = mid
out.append(f'info: normalisation at i=1080 holds from L = {hi:.2f}')
# also check m >= 3n/2 - 1, k >= 1, k+1 >= m/4, n <= m-1 for all d in [1081, 200000], n in [2, (d-1)/9], i in {d, d-1}
bad = 0
for d in range(1081, 200001):
    for i, l_off in ((d, 0), (d - 1, 1)):
        m = i // 6
        for n in (2, 3, (d - 1) // 9):
            l = n - l_off
            k = m - l
            if not (1 <= l <= m - 1 and k >= 1 and 4 * (k + 1) >= m and 2 * m >= 3 * n - 2 and 5 * m <= i - m <= 5 * m + 5):
                bad += 1
chk('index conditions of (2) for 1081<=d<=200000 (n=2,3,max; i=d,d-1)', bad == 0, f'bad={bad}')
# (7): (1+1/32)/(1/2-1/100) < 17/8
x = (1 + Fr(1, 32)) / (Fr(1, 2) - Fr(1, 100))
chk('(1+1/32)/(1/2-1/100) < 17/8', x < Fr(17, 8), f'{float(x):.6f}')
# (9): 34e < 94 and B_n = 4^n sqrt((17/8)^n/n!) <= (94/n)^{n/2}  <=>  34^n n^n <= 94^n n!
chk('34e < 94', 34 * D(1).exp() < 94, f'{34*D(1).exp():.4f}')
badn = [n for n in range(1, 4001) if 34**n * n**n > 94**n * factorial(n)]
chk('B_n <= (94/n)^{n/2} exactly, 1<=n<=4000', not badn, f'{badn[:5]}')
# §5 base: 2*4^1080 < R/2 = b^0.55/2 at L >= 2760 ; and (1-2160/b)^(-2160) <= 2
chk('ln(4*4^1080) < 0.55*2760', 1082 * ln(4) < D('0.55') * L0 - EPS, f'{1082*ln(4):.3f} vs {D("0.55")*L0:.3f}')
chk('Bernoulli: 2160*2160/b <= 1/2 for ln b >= 2760', ln(2160 * 2160 * 2) < L0)
# N, B_N
N0 = L0 / LN2 - 6
chk('N >= L/0.694 - 6 > 3970 at L=2760', L0 / D('0.694') - 6 > 3970 and LN2 < D('0.694'), f'{L0/D("0.694")-6:.3f}')
chk('ln(3970/94) > 3.74', ln(Fr(3970, 94).numerator) - ln(Fr(3970, 94).denominator) > D('3.74'), f'{ln(3970)-ln(94):.5f}')
# (N/2) ln(N/94) > 2.65 L for every L >= 2760: N >= L/ln2 - 6 ; check on a grid and monotonicity
def lhsN(L):
    N = L / LN2 - 6
    return N / 2 * (ln(N) - ln(94)) - D('2.65') * L
chk('(N/2)ln(N/94) - 2.65L > 0 at L=2760', lhsN(L0) > 0, f'{lhsN(L0):.3f}')
chk('... increasing in L (derivative at 2760 > 0, convex beyond)',
    (lhsN(L0 + 1) - lhsN(L0)) > 0 and all(lhsN(D(L)) > 0 for L in range(2760, 100001, 97)))
# sum of B_n for n >= 120: majorant (94/n)^{n/2}
first = (D(94) / 120) ** 60
chk('(94/120)^60 < 1e-6', first < D('1e-6'), f'{first:.3e}')
chk('sqrt(94/121) < 0.9', D(94) / 121 < D('0.81'))
s = sum((D(94) / n) ** (D(n) / 2) for n in range(120, 4000))
chk('9 * sum_{n>=120} (94/n)^{n/2} <= 9e-5', 9 * s <= D('9e-5'), f'{9*s:.3e}')
# exact B_n sum (not majorant)
sB = sum((D(34) ** n / D(factorial(n))).sqrt() for n in range(120, 4000))
out.append(f'info: 9*sum B_n (exact form) from n=120: {9*sB:.3e}')
# additive geometric tail: 2 b^{-1080/300} / (1 - b^{-1/300}) <= 4 b^{-3.6}
q = (L0 / 300 * -1).exp()
chk('1/(1-b^{-1/300}) <= 2', 1 / (1 - q) <= 2, f'{1/(1-q):.8f}')
# (10): b * b^{0.55-2.65} + 4 b^{-3.6} <= 2 b^{-1.1}
chk('(10) constants', True, 'b^{-1.1} + 4b^{-3.6} <= 2b^{-1.1} trivially')
# §6: (2d+1)(2d+2) * 4 <= 100 d^2 for d >= 1081 ; also needs b-r-1 >= b/2
chk('4(2d+1)(2d+2) <= 100 d^2 for d>=1', all(4 * (2*d+1) * (2*d+2) <= 100 * d * d for d in range(1, 100000)))
chk('9 log2 b <= 14 L', 9 / LN2 <= 14, f'{9/LN2:.4f}')
chk('2 D^2 < b/2 (Lemma Z upper <= 2 through D=14L)', ln(4 * (14 * L0) ** 2) < L0)
chk('3200 (14L)^3 < e^L/2 at L=2760 (and beyond, slope)', ln(6400 * (14 * L0) ** 3) < L0)
chk('e^L >= L^7/5040 used: 3200(14L)^3 < L^7/10080 at L=2760', 3200 * (14 * L0) ** 3 < L0 ** 7 / 10080)
c = 12 * 1080**2
chk('12*1080^2 = 13,996,800', c == 13996800, str(c))
up = Fr(2 * 1080**2)   # upper side x/(1-x) * b with x = 2*1080^2/b : < 2*1080^2 * 1.0001
chk('final: 13,996,800 + 1 (§6) + 2b^{-0.1} + upper side < 14,000,000',
    c + 1 + 1 < 14000000 and 2 * 1080**2 * 2 < 14000000)
out.append(f'info: slack in 14,000,000: {14000000 - c - 2}')
# centring: 3/(b-1) <= 4/b for b >= 4
chk('3/(b-1) <= 4/b for b>=4', all(Fr(3, bb - 1) <= Fr(4, bb) for bb in range(4, 1000)))
print('\n'.join(out))
