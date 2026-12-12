"""Auditor's independent numbers for the TH addition (digitsum-low/Headline.lean).
Exact rational/integer arithmetic for the threshold claims (claim 4); Decimal (80 digits) for (R) (claim 3)."""
from fractions import Fraction as F
from decimal import Decimal as Dm, getcontext
import math

def hK_fl(n, k, g):
    x = n * math.log(2)
    return k*g*math.log(x+4) <= (k-1)*x
getcontext().prec = 80

# rigorous bounds on ln 2 = sum_{j>=1} 1/(j 2^j); tail after N terms <= 1/((N+1) 2^N)
N = 260
lo = sum(F(1, j * 2**j) for j in range(1, N + 1))
hi = lo + F(1, (N + 1) * 2**N)
assert hi - lo < F(1, 10**75)
lo = F(math.floor(lo * 10**78), 10**78); hi = F(math.ceil(hi * 10**78), 10**78)  # still rigorous bounds

# exponents (a,e,c,f): written (WeylTop expo) and low (WeylLow lowExpo), from the audited tables
WRIT = {2: (6, 2, 16, 6), 3: (31, 10, 74, 26), 4: (129, 42, 403, 134)}
LOW = {2: (3, 2, 13, 4), 3: (25, 10, 39, 14), 4: (117, 42, 141, 50)}
def stage(s, d):
    if s == 1:
        a, e, c, f = WRIT[d]; return dict(g=2*e+f, e=e, f=f, sep=2**(2*a+c+4), dy=False)
    a, e, c, f = LOW[d]
    if s == 2: return dict(g=2*e+f, e=e, f=f, sep=2**(2*a+c+4), dy=False)
    return dict(g=e+f, e=e, f=f, sep=5*2**(2*a+c+4), dy=True)

def hK_pow2(n, k, g, strict_check):
    """(ln 2^n + 4)^(kg) <= (2^n)^(k-1), decided exactly with rational bounds on ln 2.
    returns True (holds, proved with upper bound), False (fails, proved with lower bound), or None."""
    kg = k * g
    up = n * hi + 4; dn = n * lo + 4
    # holds if up^(kg) <= 2^(n(k-1))
    if up.numerator**kg <= 2**(n*(k-1)) * up.denominator**kg: return True
    if dn.numerator**kg > 2**(n*(k-1)) * dn.denominator**kg: return False
    return None

out = []
P = out.append
P("== Claim 4: stage 3, k = 4, b = 2^n (exact integer arithmetic, ln2 in [lo,hi], width < 1e-75)")
for d, n0 in ((2, 40), (3, 237), (4, 1190)):
    st = stage(3, d)
    for n in (n0 - 1, n0):
        hk = hK_pow2(n, 4, st['g'], True)
        sep = st['sep'] <= 2**n
        P(f"d={d} g={st['g']} n={n}: hK={hk} sep(5*2^{int(math.log2(st['sep']//5))} <= 2^{n})={sep}")
    # margin in bits at n0: 3n - kg*log2(n ln2 + 4)
    x = float(n0 * lo + 4)
    P(f"   margin at 2^{n0}: 3n - 4g*log2(n ln2+4) = {3*n0 - 4*st['g']*math.log2(x):.3f} bits")
    # least n with hK by scan
    n = 10
    while not hK_fl(n, 4, st['g']): n += 1
    assert hK_pow2(n, 4, st['g'], True) is True and hK_pow2(n-1, 4, st['g'], True) is False
    P(f"   least n >= 10 with hK (float scan, boundary confirmed exactly): {n}; least n with sep: {math.ceil(math.log2(st['sep']))}")
    # monotonicity condition of hK_mono: k g <= (k-1)(ln b0 + 4)
    P(f"   hK_mono side condition 4g <= 3(n0 ln2 + 4): {F(4*st['g']) <= 3*(n0*lo + 4)}")
    # check also: every b in [2^n0, 2^n0 * 2^20] at a few non-powers of two -- via monotone function
# monotone in x = ln b: phi(x) = 3x - 4g ln(x+4) increasing for x+4 >= 4g/3
P("   (hK at non-powers-of-two: phi(x)=3x-4g ln(x+4) is increasing for x >= 4g/3 - 4 = 4, 28, 118.7; ln 2^40 = 27.7)")

# ---------- (R) ----------
LN2 = Dm(str(lo.numerator)) / Dm(str(lo.denominator))
def lam1_params(e, f, k, L, a1, kap, A, dy):
    k2 = (k + 1) // L + 1
    m = 2*(a1+kap+2*A+2*k2+7) if dy else a1+kap+2*A+3+k2
    K1 = e*k*m + a1 + 1; K2 = f*k*m + kap + 1
    Y = (2*(k-1)*m if dy else (k-1)*m) + a1 + kap + 2*A + 4
    D = K1 + 2*K1 + K2 + A + Y + 2      # lambda_b = 1 (prime-power b): ceil(1*K1) = K1
    W = 2*D + 17*(K1+2)*Y*(L+1)
    return D, W
def R_holds(n, st, k, a1=0):
    D1, W1 = lam1_params(st['e'], st['f'], k, n, a1, 1, 1, st['dy'])
    lnb = n * LN2
    r1 = 4 * 10**6 * D1**2 * (2 + Dm("0.44") * lnb) <= Dm(2)**n
    r2 = 4 * W1 <= 2**n
    return r1, r2, D1, W1
def hK_float(lnb, k, g):
    return k*g*math.log(lnb+4) <= (k-1)*lnb

P("")
P("== Claim 3: (R) at the least admissible power of two (lambda_b = 1, a' = 0), and least n with (R)")
for s in (1, 2, 3):
    for d in (2, 3, 4):
        st = stage(s, d)
        for k in (4,):
            n = 10
            while not (hK_fl(n, k, st['g']) and st['sep'] <= 2**n): n += 1
            assert hK_pow2(n, k, st['g'], True) is True
            r1, r2, D1, W1 = R_holds(n, st, k)
            m = n
            while not all(R_holds(m, st, k)[:2]): m += 1
            # value of LHS/b for R1 in bits
            lhs = 4e6 * D1**2 * (2 + 0.44 * n * math.log(2))
            P(f"S{s} d={d} k={k}: least admissible 2^{n}; D1={D1} W1={W1}; "
              f"R1: log2(LHS)={math.log2(lhs):.2f} vs n={n} -> {r1}; R2: log2(4W1)={math.log2(4*W1):.2f} -> {r2}; "
              f"least n with (R): {m}")
P("")
P("== (R) for least admissible prime-power-free comparison: other k at S3 d=2 (lambda_b = 1)")
for k in (2, 3, 4, 8, 16):
    st = stage(3, 2)
    n = 10
    while not (hK_fl(n, k, st['g']) and st['sep'] <= 2**n): n += 1
    assert hK_pow2(n, k, st['g'], True) is True
    m = n
    while not all(R_holds(m, st, k)[:2]): m += 1
    P(f"S3 d=2 k={k}: hK+sep from 2^{n}, (R) from 2^{m}")
P("")
P("== The case w = b at S3 d=2 k=4 b=2^40, A=1: (C+1)D/sqrt(w) >= D/2^20 = " + str(1119/2**20))
print("\n".join(out))
