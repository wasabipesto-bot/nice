# Auditor's own transcription of F6A.root (P/F6A/conj6a/F6A/Defs.lean lines 16-73), written from the Lean text,
# not from the builder's gen/rootcheck.py or F6A/f6a_lib.py. Prints the parameters and the terms of
#   root k = cstar*p^2 * 2^(k(L-3)) + (2^(kE)-1)/p + sum_{i=0..s} (H_i + p*T_i) * 2^(k(E - i m))
# as lines for root_digits.c:  "head <cstar*p^2> <shift bits>", "rep <k*E>", "term <coef> <shift bits>".
# Lean conventions: Nat subtraction truncates at 0 (nsub); Int / and % are ediv/emod (floor for divisor > 0,
# which equals Python // and % for a positive divisor); Int.toNat of a negative is 0.
import sys

def nsub(a, b): return a - b if a >= b else 0
def toNat(z): return z if z > 0 else 0

def params(k):
    P = {}
    pp = 2**k - 1
    LL = (2**k + 3) // 5
    mu = 5 if k % 2 == 1 else 15
    gam = 9 if k % 2 == 1 else 3
    jj = nsub(4 * (k // 12), 0 if k % 4 == 3 else (1 if k % 4 == 1 else 2))
    mm = mu * 2**jj
    FF = nsub(pp, gam * 2**nsub(k, jj)) // 5
    ss = FF // mm
    EE = ss * mm
    VV = FF % mm
    JJ = 1 if (pp + 2 * mm) % 3 == 0 else 2
    DD = nsub(JJ * pp, mm) // 3
    w = nsub(pp + ss + 6 * VV + (nsub(6 * VV, 36) if 6 <= VV else 0), 30) + 11
    w = w // 12
    v0 = w + (3 - w % 3) % 3 if k % 2 == 0 else w
    v2 = nsub(v0, VV)
    def third(p, y):
        if p % 3 == 0:
            return toNat(y % p) // 3
        r = toNat(y % p)
        return (r + (2 * r) % 3 * p) // 3
    hh = third(pp, v0)
    zz = third(pp, -(v2 + mm))
    kap0 = (3 * hh - v0) // pp
    kap2 = (v2 + mm + 3 * zz) // pp
    bet = mm * (mm - 1) // 2
    a0 = (4 * pp + 45) // 90
    aa = a0 + toNat((kap0 - a0) % 3) if k % 2 == 0 else a0
    c0 = (7 * pp + 45) // 90
    cc = c0 + toNat((1 - ss - kap2 - c0) % 3) if k % 2 == 0 else c0
    def TT(i):
        if i == 0:
            return third(pp, aa - kap0 - 3 * hh**2)
        if i < ss:
            return third(pp, -2 - mm * v0 - bet - JJ - 6 * hh * DD - 3 * (i - 1) * DD**2)
        return third(pp, 1 - ss - kap2 - mm * v2 - bet - cc + 3 * zz**2)
    def HH(i):
        return hh if i == 0 else (DD if i < ss else zz)
    tnum = 1 if k % 4 == 1 else (3 if k % 4 == 2 else 2)
    # Nat.findGreatest (fun c => c^5 <= 2^(k*tnum)) (2^k): the largest c <= 2^k with c^5 <= 2^(k*tnum)
    X = 2**(k * tnum)
    lo, hi = 0, 2**k
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if mid**5 <= X: lo = mid
        else: hi = mid - 1
    cstar = lo
    P.update(pp=pp, LL=LL, mu=mu, gam=gam, jj=jj, mm=mm, FF=FF, ss=ss, EE=EE, VV=VV, JJ=JJ, DD=DD, v0=v0, v2=v2,
             hh=hh, zz=zz, kap0=kap0, kap2=kap2, bet=bet, aa=aa, cc=cc, tnum=tnum, cstar=cstar)
    terms = [(HH(i) + pp * TT(i), k * (EE - i * mm)) for i in range(ss + 1)]
    return P, terms

def small_root(k):
    """the whole root as a Python integer (only for small k, as a control)"""
    P, terms = params(k)
    pp = P['pp']
    n = P['cstar'] * pp * pp * 2**(k * nsub(P['LL'], 3)) + (2**(k * P['EE']) - 1) // pp
    for c, s in terms: n += c * 2**s
    return n

if __name__ == "__main__":
    k = int(sys.argv[1])
    P, terms = params(k)
    for key in P: print("#", key, P[key])
    print("head", P['cstar'] * P['pp'] ** 2, k * nsub(P['LL'], 3))
    print("rep", k * P['EE'])
    for c, s in terms: print("term", c, s)
