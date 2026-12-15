# Referee's own transcription of F6A/conj6a/F6A/Defs.lean (the parameters and `root`), and of the
# definitions of F6R/Spec.lean (kap0P, kap0N, kap2N, flagV, N1, hsum, facts).  Written from the Lean text;
# cross-checked against F6A/f6a_lib.py in check_defs.py.  Lean ℕ subtraction = tsub; Int `/`,`%` = ediv/emod
# (= Python //, % for a positive divisor).
from functools import lru_cache

def tsub(a, b): return a - b if a > b else 0

def pp(k): return 2 ** k - 1
def LL(k): return (2 ** k + 3) // 5
def mu(k): return 5 if k % 2 == 1 else 15
def gam(k): return 9 if k % 2 == 1 else 3
def jj(k): return tsub(4 * (k // 12), 0 if k % 4 == 3 else (1 if k % 4 == 1 else 2))
def mm(k): return mu(k) * 2 ** jj(k)
def FF(k): return tsub(pp(k), gam(k) * 2 ** tsub(k, jj(k))) // 5
def ss(k): return FF(k) // mm(k) if mm(k) else 0
def EE(k): return ss(k) * mm(k)
def VV(k): return FF(k) % mm(k) if mm(k) else FF(k)
def JJ(k): return 1 if (pp(k) + 2 * mm(k)) % 3 == 0 else 2
def DD(k): return tsub(JJ(k) * pp(k), mm(k)) // 3
def v0(k):
    V = VV(k)
    w = (tsub(pp(k) + ss(k) + 6 * V + (tsub(6 * V, 36) if 6 <= V else 0), 30) + 11) // 12
    return w + (3 - w % 3) % 3 if k % 2 == 0 else w
def v2(k): return tsub(v0(k), VV(k))

def emod(y, p):  # Int.emod
    if p == 0: return y
    return y % abs(p)
def ediv(y, p):  # Int.ediv for p > 0 (p = 0 gives 0)
    if p == 0: return 0
    return y // p
def toNat(z): return z if z > 0 else 0

def third(p, y):
    r = toNat(emod(y, p))
    if p % 3 == 0:
        return r // 3
    return (r + (2 * r) % 3 * p) // 3

def hh(k): return third(pp(k), v0(k))
def zz(k): return third(pp(k), -(v2(k) + mm(k)))
def kap0(k): return ediv(3 * hh(k) - v0(k), pp(k))
def kap2(k): return ediv(v2(k) + mm(k) + 3 * zz(k), pp(k))
def bet(k): m = mm(k); return m * (m - 1) // 2
def aa(k):
    a0 = (4 * pp(k) + 45) // 90
    return a0 + toNat(emod(kap0(k) - a0, 3)) if k % 2 == 0 else a0
def cc(k):
    c0 = (7 * pp(k) + 45) // 90
    return c0 + toNat(emod(1 - ss(k) - kap2(k) - c0, 3)) if k % 2 == 0 else c0
def TT(k, i):
    p = pp(k)
    if i == 0:
        return third(p, aa(k) - kap0(k) - 3 * hh(k) ** 2)
    if i < ss(k):
        return third(p, -2 - mm(k) * v0(k) - bet(k) - JJ(k) - 6 * hh(k) * DD(k) - 3 * (i - 1) * DD(k) ** 2)
    return third(p, 1 - ss(k) - kap2(k) - mm(k) * v2(k) - bet(k) - cc(k) + 3 * zz(k) ** 2)
def HH(k, i):
    if i == 0: return hh(k)
    if i < ss(k): return DD(k)
    return zz(k)
def tnum(k): return 1 if k % 4 == 1 else (3 if k % 4 == 2 else 2)

def iroot5(x):
    # largest c with c^5 <= x (binary search on integers)
    lo, hi = 0, 1 << (x.bit_length() // 5 + 1)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** 5 <= x: lo = mid
        else: hi = mid
    return lo
def cstar(k):  # Nat.findGreatest (c^5 <= 2^(k tnum)) (2^k)
    return min(iroot5(2 ** (k * tnum(k))), 2 ** k)

def coefs(k):
    s = ss(k)
    return [HH(k, i) + pp(k) * TT(k, i) for i in range(s + 1)]

def root(k):
    """F6A.root k, built as cstar p^2 2^(k(L-3)) + (2^(kE)-1)/p + (the sum, laid out as a bit string when the
    coefficients do not overlap, else summed term by term)."""
    p, E, m, s = pp(k), EE(k), mm(k), ss(k)
    head = (cstar(k) * p * p) << (k * tsub(LL(k), 3))
    mid = ((1 << (k * E)) - 1) // p if p else 0
    cs = coefs(k)
    W = k * m
    if s >= 1 and all(c < (1 << W) for c in cs):
        # term i sits at bit k*(E - i m) = W*(s - i): a concatenation, most significant first
        st = format(cs[0], 'b') + ''.join(format(c, '0%db' % W) for c in cs[1:])
        tail = int(st, 2)
    else:
        tail = 0
        for i, c in enumerate(cs):
            tail += c << (k * tsub(E, i * m))
    return head + mid + tail

# ---- F6R/Spec.lean ----
def kap0P(k): return tsub(3 * hh(k), v0(k)) // pp(k) if pp(k) else 0
def kap0N(k): return (tsub(v0(k), 3 * hh(k)) + pp(k) - 1) // pp(k) if pp(k) else 0
def kap2N(k): return (v2(k) + mm(k) + 3 * zz(k)) // pp(k) if pp(k) else 0
def flagV(k, c): return tsub(2 ** (k * tnum(k)) + 1, (c + 1) ** 5) * tsub(2 ** k + 1, c + 1)
def N1(k): return 2 + mm(k) * v0(k) + bet(k) + JJ(k) + 6 * hh(k) * DD(k)
def hsum(k, j):
    tot = 0
    for i in range(j + 1):
        tot += (HH(k, i) + pp(k) * TT(k, i)) * (2 ** (k * mm(k))) ** (j - i)
    return tot

class Rg:  # register numbers (Prog.lean)
    b = 0; zero = 1; k = 2; e2 = 3; r4 = 4; pp = 5; LL = 6; mu = 7; gam = 8; jj = 9; p2 = 10; mm = 11
    FF = 12; ss = 13; EE = 14; VV = 15; JJ = 16; DD = 17; v0 = 18; v2 = 19; hh = 20; zz = 21; k0P = 22
    k0N = 23; kap2 = 24; bet = 25; aa = 26; cc = 27; tn = 28; X = 29; cst = 30; Bm = 31; H = 32; Rr = 33
    S = 34; n1 = 35; d3 = 36; i = 37; ne = 38; x = 49; flag = 50
    c1 = 51; c2 = 52; c3 = 53; c4 = 54; c5 = 55; c6 = 56; c7 = 57; c10 = 58; c11 = 59; c12 = 60; c15 = 61
    c30 = 62; c36 = 63; c45 = 64; c90 = 65

def fConsts():
    R = Rg
    return [(R.zero, 0), (R.c1, 1), (R.c2, 2), (R.c3, 3), (R.c4, 4), (R.c5, 5), (R.c6, 6), (R.c7, 7), (R.c10, 10),
            (R.c11, 11), (R.c12, 12), (R.c15, 15), (R.c30, 30), (R.c36, 36), (R.c45, 45), (R.c90, 90)]
def fBasic(k):
    R = Rg
    return fConsts() + [(R.b, 2 ** k), (R.k, k), (R.e2, k % 2), (R.r4, k % 4), (R.ne, 1 - k % 2 if k % 2 < 1 else 0),
                        (R.pp, pp(k)), (R.LL, LL(k)), (R.mu, mu(k)), (R.gam, gam(k)), (R.jj, jj(k)), (R.tn, tnum(k))]
def fParams(k):
    R = Rg
    return fBasic(k) + [(R.p2, 2 ** jj(k)), (R.mm, mm(k)), (R.FF, FF(k)), (R.ss, ss(k)), (R.EE, EE(k)),
                        (R.VV, VV(k)), (R.JJ, JJ(k)), (R.DD, DD(k)), (R.v0, v0(k)), (R.v2, v2(k)),
                        (R.hh, hh(k)), (R.zz, zz(k)), (R.k0P, kap0P(k)), (R.k0N, kap0N(k)), (R.kap2, kap2N(k)),
                        (R.bet, bet(k)), (R.aa, aa(k)), (R.cc, cc(k))]
def fC(k):
    return fParams(k) + [(Rg.X, 2 ** (k * tnum(k))), (Rg.cst, cstar(k))]
def fPow(k, big=True):
    return fC(k) + [(Rg.Bm, 2 ** (k * mm(k))), (Rg.H, 2 ** (k * tsub(LL(k), 3))), (Rg.Rr, 2 ** (k * EE(k)))]

def facts(k, i, root_value=None, hsum_last=None):
    R = Rg
    if i == 0: return [(R.b, 2 ** k), (R.zero, 0), (R.k, 0), (R.cst, 0)]
    if i == 1: return fConsts() + [(R.b, 2 ** k), (R.k, 0), (R.cst, 0), (R.x, 2 ** k), (R.flag, tsub(2 ** k, 1))]
    if i == 2: return fConsts() + [(R.b, 2 ** k), (R.k, k), (R.cst, 0)]
    if i == 3: return fBasic(k) + [(R.cst, 0), (R.p2, 1), (R.i, jj(k))]
    if i == 4: return fBasic(k) + [(R.cst, 0), (R.p2, 2 ** jj(k))]
    if i == 5: return fParams(k) + [(R.cst, 0), (R.X, 1), (R.i, tnum(k))]
    if i == 6: return fParams(k) + [(R.cst, 0), (R.X, 2 ** (k * tnum(k)))]
    if i == 7: return fParams(k) + [(R.cst, 0), (R.X, 2 ** (k * tnum(k))), (R.flag, flagV(k, 0))]
    if i == 8: return fC(k)
    if i == 9: return fC(k) + [(R.Bm, 1), (R.i, mm(k))]
    if i == 10: return fC(k) + [(R.Bm, 2 ** (k * mm(k)))]
    if i == 11: return fC(k) + [(R.Bm, 2 ** (k * mm(k))), (R.H, 1), (R.i, tsub(LL(k), 3))]
    if i == 12: return fC(k) + [(R.Bm, 2 ** (k * mm(k))), (R.H, 2 ** (k * tsub(LL(k), 3)))]
    if i == 13: return fC(k) + [(R.Bm, 2 ** (k * mm(k))), (R.H, 2 ** (k * tsub(LL(k), 3))), (R.Rr, 1), (R.i, ss(k))]
    if i == 14: return fPow(k)
    if i == 15: return fPow(k) + [(R.S, hsum(k, 0)), (R.n1, N1(k)), (R.d3, 3 * DD(k) ** 2), (R.i, tsub(ss(k), 1))]
    if i == 16:
        hv = hsum_last if hsum_last is not None else hsum(k, tsub(ss(k), 1))
        return fPow(k) + [(R.S, hv)]
    return [(R.b, root_value if root_value is not None else root(k))]

def hsum_fast(k, j):
    """hsum k j by concatenation when the coefficients are below 2^(k m) (checked), else by Horner."""
    W = k * mm(k)
    cs = [HH(k, i) + pp(k) * TT(k, i) for i in range(j + 1)]
    if all(c < (1 << W) for c in cs):
        st = format(cs[0], 'b') + ''.join(format(c, '0%db' % W) for c in cs[1:])
        return int(st, 2)
    t = 0
    for c in cs:
        t = (t << W) + c
    return t
