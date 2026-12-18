# Referee B, PR 76: own rigorous evaluation of the unit ledger (first pass g = 1, the eight unit rows of §3,
# the diagonal table) and, for the synthesis, the non-unit rows of §2/§4 and §5.2.  Standard library only.
#
# Rigour (directed rounding in Decimal):
#  * |sin(pi*theta)|: argument reduced EXACTLY in rationals to phi in [0, 1/2], Taylor series at 70 digits
#    (error < 1e-65), then widened by 1e-55 (upper) / narrowed (lower).
#  * upper quantities: every operation in a context with ROUND_CEILING on non-negative operands, denominators
#    taken as lower bounds (pi via PI_LO); lower quantities: ROUND_FLOOR, numerators lower, denominators upper.
#  * sqrt and fractional powers (correctly rounded to half-even by the library, or nearly) are widened by a
#    relative 1e-45 in the safe direction.
#  * tails beyond N terms: |coef(n)| <= 1/(pi^2 beta n^2), sum_{n>N} n^-2 < 1/N, sum_{n>N} n^-3/2 < 2/sqrt(N).
import sys, time
from fractions import Fraction as Fr
from decimal import Decimal as Dm, Context, ROUND_CEILING, ROUND_FLOOR, ROUND_HALF_EVEN, localcontext

PI_DIG = "3.14159265358979323846264338327950288419716939937510582097494459230781640628620899"
PREC = 60
UP = Context(prec=PREC, rounding=ROUND_CEILING)
DN = Context(prec=PREC, rounding=ROUND_FLOOR)
EX = Context(prec=75, rounding=ROUND_HALF_EVEN)
PI_X = Dm(PI_DIG[:77])
PI_LO = DN.plus(Dm(PI_DIG[:70]))
PI_HI = UP.next_plus(PI_LO)
SIN_W = Dm("1e-55")
REL = Dm("1e-45")

def D(q):  # exact Fraction -> Decimal is not always exact; return (lo, hi)
    if isinstance(q, Fr):
        return DN.divide(Dm(q.numerator), Dm(q.denominator)), UP.divide(Dm(q.numerator), Dm(q.denominator))
    d = Dm(q); return d, d

def sinpi_abs(theta):
    f = theta - (theta.numerator // theta.denominator)
    if f > Fr(1, 2): f = 1 - f
    if f == 0: return Dm(0), Dm(0)
    with localcontext(EX):
        x = PI_X * Dm(f.numerator) / Dm(f.denominator)
        x2 = x * x; term = x; s = x; k = 1
        while True:
            term = -term * x2 / ((2 * k) * (2 * k + 1)); k += 1
            s += term
            if abs(term) < Dm("1e-72"): break
    return max(Dm(0), DN.subtract(s, SIN_W)), UP.add(s, SIN_W)

def sqrt_b(x, hi):
    with localcontext(EX):
        r = x.sqrt()
    return UP.multiply(r, 1 + REL) if hi else DN.multiply(r, 1 - REL)

def root_b(x, k, hi):  # x Decimal or Fraction, k-th root
    if isinstance(x, Fr):
        x = D(x)[1 if hi else 0]
    with localcontext(EX):
        r = x ** (Dm(1) / Dm(k))
    r = UP.multiply(r, 1 + REL) if hi else DN.multiply(r, 1 - REL)
    # certify
    if hi: assert UP.power(r, k) >= x
    else: assert DN.power(r, k) <= x
    return r

def coeff(a, beta, n, hi):
    s1 = sinpi_abs(a * n); s2 = sinpi_abs(beta * n)
    i = 1 if hi else 0
    C = UP if hi else DN
    pi = PI_LO if hi else PI_HI
    bl, bh = D(beta)
    den = (DN if hi else UP).multiply((DN if hi else UP).multiply(pi, pi), (DN if hi else UP).multiply(bl if hi else bh, n * n))
    return C.divide(C.multiply(s1[i], s2[i]), den)

N = 20000
_cache = {}
def series(a, beta, hi):
    key = (a, beta, hi)
    if key in _cache: return _cache[key]
    C = UP if hi else DN
    arr = [None] + [coeff(a, beta, n, hi) for n in range(1, N + 1)]
    sq = [None] + [sqrt_b(Dm(n), hi) for n in range(1, N + 1)]
    S0 = Dm(0); S12 = Dm(0)
    for n in range(1, N + 1):
        S0 = C.add(S0, arr[n]); S12 = C.add(S12, C.multiply(sq[n], arr[n]))
    S0 = C.multiply(S0, 2); S12 = C.multiply(S12, 2)
    if hi:
        bl = D(beta)[0]
        base = DN.multiply(DN.multiply(PI_LO, PI_LO), bl)
        S0 = UP.add(S0, UP.divide(2, DN.multiply(base, N)))
        S12 = UP.add(S12, UP.divide(4, DN.multiply(base, sqrt_b(Dm(N), False))))
    res = dict(S0=S0, S12=S12, arr=arr, sq=sq)
    _cache[key] = res
    return res

def err1(M, dplus, dminus, Qplus, f, w, h, p, c, hi=True):
    """the error bound (1) of the text. hi=True: rigorous upper bound of (1); hi=False: rigorous lower bound
    of the finite-N part of (1) (an enclosure of the formula's value)."""
    C = UP if hi else DN
    i = 1 if hi else 0
    X = series(w, h, hi); Y = series(p, c, hi)
    u, u1 = X['S0'], X['S12']; v, v1 = Y['S0'], Y['S12']
    x, y, sq = X['arr'], Y['arr'], X['sq']
    a = Fr(dplus * Qplus * Qplus) / M
    L = 80
    A = root_b(a, 4, hi)
    V = root_b(a * a * L ** 3 / 4, 6, hi)
    U = min(V, root_b(a ** 3 * L ** 6 / 27, 8, hi))
    ck = (w, h, p, c, hi)
    if ck in _ccache:
        Csum, b0, b1, b2 = _ccache[ck]
    else:
        Csum, b0, b1, b2 = comps(x, y, sq, h, c, hi)
        _ccache[ck] = (Csum, b0, b1, b2)
    return assemble(M, dplus, dminus, Qplus, f, w, p, u, u1, v, v1, Csum, b0, b1, b2, hi)

_ccache = {}
def comps(x, y, sq, h, c, hi):
    C = UP if hi else DN
    b2 = max(y[1:41])
    # C = sum_{n != 0} x_n max_{1<=|l|<=40} y_l (l^2+n^2)^(1/4)
    Csum = Dm(0)
    for n in range(1, N + 1):
        mx = Dm(0)
        for l in range(1, 41):
            q4 = sqrt_b(sqrt_b(Dm(l * l + n * n), hi), hi)
            t = C.multiply(y[l], q4)
            if t > mx: mx = t
        Csum = C.add(Csum, C.multiply(x[n], mx))
    Csum = C.multiply(Csum, 2)
    hl = D(h)[0]; cl = D(c)[0]
    if hi:
        base = DN.multiply(DN.multiply(PI_LO, PI_LO), hl)
        Csum = UP.add(Csum, UP.divide(UP.multiply(UP.multiply(4, b2), UP.add(1, UP.divide(400, N * N))),
                                      DN.multiply(base, sqrt_b(Dm(N), False))))
    K = (N - 40) // 80
    b0 = Dm(0); b1 = Dm(0)
    for k in range(K):
        lo_, hi_ = 41 + 80 * k, 120 + 80 * k
        b0 = C.add(b0, max(y[lo_:hi_ + 1]))
        b1 = C.add(b1, max(C.multiply(sq[l], y[l]) for l in range(lo_, hi_ + 1)))
    if hi:
        t0 = Dm(40 + 80 * K)
        basec = DN.multiply(DN.multiply(PI_LO, PI_LO), cl)
        b0 = UP.add(b0, UP.divide(UP.add(1, UP.divide(t0, 80)), DN.multiply(basec, t0 * t0)))
        b1 = UP.add(b1, UP.divide(UP.add(1, UP.divide(t0, 40)), DN.multiply(basec, DN.multiply(t0, sqrt_b(t0, False)))))
    return Csum, b0, b1, b2

def assemble(M, dplus, dminus, Qplus, f, w, p, u, u1, v, v1, Csum, b0, b1, b2, hi):
    C = UP if hi else DN
    i = 1 if hi else 0
    a = Fr(dplus * Qplus * Qplus) / M
    L = 80
    A = root_b(a, 4, hi)
    V = root_b(a * a * L ** 3 / 4, 6, hi)
    U = min(V, root_b(a ** 3 * L ** 6 / 27, 8, hi))
    wd = D(w)[i]; pd_ = D(1 - p)[i]
    B = C.multiply(C.add(wd, u), C.add(pd_, v))
    T = f * M - 1
    assert T > 0
    Tl = D(T)[0] if hi else D(T)[1]
    sMd = sqrt_b(D(Fr(M) / dminus)[i], hi)
    terms = [C.multiply(C.multiply(A, A), C.add(C.multiply(u1, pd_), C.multiply(v1, wd))),
             C.divide(C.multiply(sMd, B), Tl),
             C.multiply(C.multiply(2, A), C.add(Csum, C.multiply(2, C.add(C.multiply(b0, u1), C.multiply(b1, u))))),
             C.multiply(C.multiply(U, u), v),
             C.multiply(C.multiply(C.subtract(V, U) if hi else Dm(0), u), C.add(b2, C.multiply(2, b0)))]
    tot = Dm(0)
    for t in terms: tot = C.add(tot, t)
    return tot, dict(u=u, u1=u1, v=v, v1=v1, C=Csum, b0=b0, b1=b1, b2=b2, A=A, V=V, U=U, terms=terms, B=B)

def Dval(g, rho, nu, Qm, tm, tp, M):
    return g * ((max(Fr(0), 1 - (Fr(1, 10) - 2 * rho - Fr(9) / M) * tm)) / (2 * Qm) + Fr(tp) / (2 * M) + nu)

def ff(x, k=8):
    return f"{float(x):.{k}g}"
