"""Auditor's independent evaluation of F6A.root (conj6a audit, 2026-12-14).

Two implementations, written without reading F6A/f6a_lib.py:
  lean_root(k):   a literal transcription of F6A/Defs.lean (natural subtraction truncated at 0,
                  Int % = emod, Int / = floor division for positive divisors, Nat.findGreatest).
  written_nk(k):  the construction of C6A/PROOF.md section 1, canonical member, from its table
                  (J(k) searched over j in [1,k), window b/216 <= m^3 < 512 b/27, least residues via
                  modular inverse, nint via exact fractions, c* via an integer 5th root).
Both return the structured form (c*, p, L, E, [(H_i, T_i, E - i m)]), and for small k also the integer.
"""
import sys
from fractions import Fraction
from math import comb, floor

def sample(s):
    """all indices 0..s when s <= 30000 (full comparison); otherwise 0, 1, 2, 3, s-2, s-1, s and 200
    indices spread evenly (the middle terms are one closed formula in i on both sides)"""
    if s <= 30000:
        return list(range(s + 1))
    return sorted(set([0, 1, 2, 3, s - 2, s - 1, s] + [1 + (i * (s - 2)) // 199 for i in range(200)]))

def ns(a, b):  # natural subtraction
    return a - b if a > b else 0

# ---------------- literal transcription of Defs.lean ----------------
def lean_params(k):
    pp = 2**k - 1
    LL = (2**k + 3) // 5
    mu = 5 if k % 2 == 1 else 15
    gam = 9 if k % 2 == 1 else 3
    jj = ns(4 * (k // 12), 0 if k % 4 == 3 else (1 if k % 4 == 1 else 2))
    mm = mu * 2**jj
    FF = ns(pp, gam * 2**ns(k, jj)) // 5
    ss = FF // mm if mm else 0
    EE = ss * mm
    VV = FF % mm if mm else FF
    JJ = 1 if (pp + 2 * mm) % 3 == 0 else 2
    DD = ns(JJ * pp, mm) // 3
    w = (ns(pp + ss + 6 * VV + (ns(6 * VV, 36) if 6 <= VV else 0), 30) + 11) // 12
    v0 = w + (3 - w % 3) % 3 if k % 2 == 0 else w
    v2 = ns(v0, VV)
    def third(p, y):
        if p == 0:
            return 0
        if p % 3 == 0:
            return (y % p) // 3
        return ((y % p) + (2 * (y % p)) % 3 * p) // 3
    hh = third(pp, v0)
    zz = third(pp, -(v2 + mm))
    kap0 = (3 * hh - v0) // pp
    kap2 = (v2 + mm + 3 * zz) // pp
    bet = comb(mm, 2)
    a0 = (4 * pp + 45) // 90
    aa = a0 + (kap0 - a0) % 3 if k % 2 == 0 else a0
    c0 = (7 * pp + 45) // 90
    cc = c0 + (1 - ss - kap2 - c0) % 3 if k % 2 == 0 else c0
    def TT(i):
        if i == 0:
            return third(pp, aa - kap0 - 3 * hh**2)
        if i < ss:
            return third(pp, -2 - mm * v0 - bet - JJ - 6 * hh * DD - 3 * (i - 1) * DD**2)
        return third(pp, 1 - ss - kap2 - mm * v2 - bet - cc + 3 * zz**2)
    def HH(i):
        return hh if i == 0 else (DD if i < ss else zz)
    tnum = 1 if k % 4 == 1 else (3 if k % 4 == 2 else 2)
    # Nat.findGreatest P n: the largest c <= n with P c, else 0
    bound = 2**(k * tnum)
    lo, hi = 0, 2**k
    while lo < hi:  # monotone predicate c^5 <= bound
        mid = (lo + hi + 1) // 2
        if mid**5 <= bound: lo = mid
        else: hi = mid - 1
    cstar = lo
    terms = [(HH(i), TT(i), ns(EE, i * mm)) for i in sample(ss)]
    return dict(p=pp, L=LL, j=jj, m=mm, F=FF, s=ss, E=EE, V=VV, J=JJ, D=DD, v0=v0, v2=v2, h=hh, z=zz,
                a=aa, c=cc, cstar=cstar, terms=terms, k=k)

def lean_root_int(P):
    k, pp, LL, EE = P['k'], P['p'], P['L'], P['E']
    n = P['cstar'] * pp**2 * 2**(k * ns(LL, 3)) + (2**(k * EE) - 1) // pp
    for H, T, e in P['terms']:
        n += (H + pp * T) * 2**(k * e)
    return n

# ---------------- the written construction, PROOF.md section 1 ----------------
def iroot5(x):
    lo, hi = 0, 1 << (x.bit_length() // 5 + 2)
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if mid**5 <= x: lo = mid
        else: hi = mid - 1
    return lo

def written(k):
    assert k >= 9 and k % 4 != 0
    b = 2**k; p = b - 1; L = (b + 3) // 5
    mu, gam = (5, 9) if k % 2 else (15, 3)
    Jset = [j for j in range(1, k) if (p - gam * 2**(k - j)) % 5 == 0 and p > gam * 2**(k - j)]
    canon = [j for j in Jset if Fraction(b, 216) <= (mu * 2**j)**3 < Fraction(512 * b, 27)]
    if len(canon) != 1:
        return None, 'canonical member count %d' % len(canon)
    j = canon[0]
    m = mu * 2**j
    F = (p - gam * 2**(k - j)) // 5
    assert 5 * F == p - gam * 2**(k - j)
    s = F // m
    if s < 2:
        return None, 's<2'
    E = s * m; V = F - E
    if k % 2 == 0:
        J = 1
    else:
        J = [x for x in (1, 2) if (x * p - m) % 3 == 0][0]
    assert (J * p - m) % 3 == 0
    Dst = (J * p - m) // 3
    dmin = max(6 * V - 66, -30)
    v0 = -(-(p + s + 6 * V + dmin) // 12)  # least integer with 12 v0 - p - s - 6V >= dmin
    if k % 2 == 0:
        while v0 % 3: v0 += 1
    v2 = v0 - V
    if k % 2:
        i3 = pow(3, -1, p)
        h = v0 * i3 % p
        z = (-(v2 + m)) * i3 % p
    else:
        assert v0 % 3 == 0
        h = v0 // 3
        z = (p - v2 - m) // 3
        assert 3 * z == p - v2 - m
    assert (3 * h - v0) % p == 0 and (v2 + m + 3 * z) % p == 0 and 0 <= h < p and 0 <= z < p
    k0 = (3 * h - v0) // p
    k2 = (v2 + m + 3 * z) // p
    beta = comb(m, 2)
    a = floor(Fraction(16 * p, 360) + Fraction(1, 2))
    c = floor(Fraction(28 * p, 360) + Fraction(1, 2))
    if k % 2 == 0:
        while (a - k0) % 3: a += 1
        while (c - (1 - s - k2)) % 3: c += 1
    def lr(N):  # least residue of N/3 in Z/p
        if k % 2:
            return N * pow(3, -1, p) % p
        r = N % p
        assert r % 3 == 0, 'even k: numerator not divisible by 3'
        return r // 3
    T = {0: lr(a - k0 - 3 * h * h), s: lr(1 - s - k2 - m * v2 - beta - c + 3 * z * z)}
    for i in sample(s):
        if 0 < i < s: T[i] = lr(-2 - m * v0 - beta - J - 6 * h * Dst - 3 * (i - 1) * Dst**2)
    H = {0: h, s: z}
    for i in sample(s):
        if 0 < i < s: H[i] = Dst
    tnum = {1: 1, 2: 3, 3: 2}[k % 4]
    cstar = iroot5(2**(k * tnum))
    terms = [(H[i], T[i], E - i * m) for i in sample(s)]
    return dict(p=p, L=L, j=j, m=m, F=F, s=s, E=E, V=V, J=J, D=Dst, v0=v0, v2=v2, h=h, z=z, a=a, c=c,
                cstar=cstar, terms=terms, k=k), None

def digits_pow2(x, k):
    out = []
    mask = (1 << k) - 1
    while x:
        out.append(x & mask); x >>= k
    return out

def main():
    kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 200
    keys = ['j', 'm', 'F', 's', 'E', 'V', 'J', 'D', 'v0', 'v2', 'h', 'z', 'a', 'c', 'cstar', 'terms']
    print('# part 1: the Lean root at small k (k = 5, 6, 7, 9, 10, 11): parameters, I_b membership, D')
    for k in (5, 6, 7, 9, 10, 11, 13, 14):
        P = lean_params(k)
        n = lean_root_int(P)
        b = 2**k
        l2 = len(digits_pow2(n * n, k)); l3 = len(digits_pow2(n**3, k))
        D = len(set(digits_pow2(n * n, k)) | set(digits_pow2(n**3, k)))
        inI = (l2 + l3 == b) and n < b**((b - 2) // 5 + 1)
        print('k=%d j=%d m=%d s=%d E=%d L=%d cstar=%d root=%d len2+len3=%d inI=%s D=%d 4D>=3b:%s' % (
            k, P['j'], P['m'], P['s'], P['E'], P['L'], P['cstar'], n if n < 10**60 else -1, l2 + l3, inI,
            D, 4 * D >= 3 * b))
        W, why = written(k) if k >= 9 and k % 4 else (None, 'k<9: written construction undefined')
        print('   written:', 'canonical member exists' if W else why)
    print('# part 2: Lean root vs written canonical n_k, structured comparison, 9 <= k <= %d, 4 !| k' % kmax)
    nagree = ndis = nund = 0
    for k in range(9, kmax + 1):
        if k % 4 == 0: continue
        W, why = written(k)
        P = lean_params(k)
        if W is None:
            nund += 1
            print('k=%d written undefined (%s); Lean j=%d s=%d' % (k, why, P['j'], P['s']))
            continue
        diff = [x for x in keys if P[x] != W[x]]
        if diff:
            ndis += 1
            print('k=%d DIFFER in %s (Lean j=%d, written j=%d)' % (k, diff, P['j'], W['j']))
        else:
            nagree += 1
            if k <= 40 or k % 50 == 1:
                print('k=%d agree: j=%d m=%d s=%d V=%d v0=%d a=%d c=%d cstar=%d' % (
                    k, W['j'], W['m'], W['s'], W['V'], W['v0'], W['a'], W['c'], W['cstar']))
    print('structured: agree=%d differ=%d written-undefined=%d' % (nagree, ndis, nund))
    print('# part 3: full integers, Lean root vs written n_k, plus I_b and D, for small k')
    for k in (13, 14, 15, 17, 18, 19):
        W, why = written(k)
        P = lean_params(k)
        if W is None:
            print('k=%d written undefined (%s)' % (k, why)); continue
        n1 = lean_root_int(P); n2 = lean_root_int(W)
        b = 2**k
        d2 = digits_pow2(n1 * n1, k); d3 = digits_pow2(n1**3, k)
        inI = len(d2) + len(d3) == b and n1 < b**((b - 2) // 5 + 1)
        D = len(set(d2) | set(d3))
        print('k=%d equal=%s inI=%s D=%d D/b=%.4f' % (k, n1 == n2, inI, D, D / b))

if __name__ == '__main__':
    main()
