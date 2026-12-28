"""PR 216 referee A: own checks (exact arithmetic; small exhaustive identities). Standard library only."""
import resource
resource.setrlimit(resource.RLIMIT_AS, (500 * 2**20, 500 * 2**20))
from fractions import Fraction as Fr
from decimal import Decimal as Dc, getcontext
from math import comb
getcontext().prec = 60

def ln(x): return Dc(x).ln()
E1 = Dc(1).exp()

print("== constants ==")
# (5): per-letter log bound
lhs = (Dc('.01') * ln('.01') + (Dc('.21') * ln('.21') - Dc('.21')) - (Dc('.01') * ln('.01') - Dc('.01'))) / Dc('.21')
print("avg log at .21p:", lhs, " formula:", ln('.21') - 1 + Dc('.01') / Dc('.21'), " target log.21-.94:", ln('.21') - Dc('.94'),
      " ok:", lhs < ln('.21') - Dc('.94'))
# weight factor in (4): 1/(1-w-.21) <= 1/.77 for w<1e-3
print("(4) factor 1/(1-.001-.21) =", 1 / Dc('.789'), "<= 1/.77 =", 1 / Dc('.77'))
# ratio (6)/(7) per s
r67 = (Dc('.77') / Dc('.21'))**2 * Dc('1.88').exp() / Dc('1.25')
cont = (Dc('.28') * ln('.28') - Dc('.08') * ln('.08') + Dc('.8') * ln('.8'))  # per b
print("sets per s:", r67, " containment per s:", (10 * cont).exp(), " product per s:", r67 * (10 * cont).exp(), "> 2")
r67b = (Dc('.77') / Dc('.21'))**2 * 6 / Dc('1.25')
print("  with e^1.88 replaced by 6:", r67b * (10 * cont).exp())
# exact binomial check of the containment ratio at a few b (b = 10 s)
for b in (1000, 10000, 100000):
    s = b // 10
    q = Fr(comb(int(.28 * b), 2 * s), comb(b, 2 * s))
    import math
    print("  b=%d log(ratio)/b = %.6f (entropy %.6f)" % (b, (math.log(q.numerator) - math.log(q.denominator)) / b, float(cont)))
# error scale of (7) vs main scale
print("(7) main base/w:", (Dc('.21') * (-Dc('.94')).exp())**2 * Dc('1.25'), " error base <= 4e-6 w^2/H")
# Sauer-Shelah sizes
print("(100e)^(1/100) =", (ln(100) + 1) / 100, "< ln2/10 =", ln(2) / 10)
print("sum_{i<=3e-8 b} C(b,i) exponent per b:", Dc('3e-8') * (1 + ln(1 / Dc('3e-8'))), "< 1e-6")
print("small(M,d) exponent per b:", Dc('1e-7') * (ln(Dc(10**7)) + 1), "< 1/40000 =", Dc(1) / 40000)
print("traces exponent .00003 > 1/40000:", Dc('.00003') > Dc(1) / 40000)
print("max delta with delta(1+ln 1/delta) < 2.5e-5: delta=1e-6 gives", Dc('1e-6') * (1 + ln(Dc(10**6))))
# prescribed intersection
print("case1: (1-.005)^(.2) per b exponent:", Dc('.2') * ln('.995'), " vs -.000039")
print("case2: .01*ln(1-.004) per b:", Dc('.01') * ln('.996'), " vs -.000039")
# z lower bound
print("z >= b(1-.28-.001+.01) =", 1 - Dc('.28') - Dc('.001') + Dc('.01'))
# TRANSFER parameters
c, g = Fr(245, 1000), Fr(1, 10000)
print("100g < min(c,1-4c):", 100 * g < min(c, 1 - 4 * c), " 1-c+6g =", float(1 - c + 6 * g), "< .76; N exponent (8-1)/9 =", 7 / 9)
# exceptional set vs clean fraction: need l/2 ln b > .2 ln(1/.518) b ... threshold
need = 2 * Dc('.2') * ln(1 / Dc('.518')) * 10 / Dc('1e-7') / 10  # l = 1e-8 b: (1e-8 b/2) ln b > .2 b ln(1/.518)
print("b^(-l/2) = o(P(z)) needs ln b >", 2 * Dc('.2') * ln(1 / Dc('.518')) / Dc('1e-8'))
# Q = p^8+8p^4+1
for p in (7, 11, 13, 101, 997):
    Q = p**8 + 8 * p**4 + 1
    print("  p=%d Q%%10=%d p|Q=%s p^8<=Q<=p^9=%s" % (p, Q % 10, Q % p == 0, p**8 <= Q <= p**9))

print("== window identity (2) and bin step, exhaustive at small splits ==")
def digits_low(n, b, k): return [(n // b**i) % b for i in range(k)]
def rootlen(b): return (b + 3) // 5
bad = tot = 0
for (b, p, Q) in [(20, 5, 4), (30, 3, 10), (30, 5, 6), (40, 5, 8)]:
    L = rootlen(b); s = L // 2; B = b**s
    assert L == 2 * s
    for eta in range(p**s):
        y = Q**s * eta
        A = y**3 // B**2
        for h in range(p**s):
            for t in range(0, 4 if b < 40 else 1):
                x = p**s * h + p**(2 * s) * t
                n = x * B + y
                win = [(n**3 // b**(L + i)) % b for i in range(s)]
                pred = digits_low(A + 3 * Q**s * eta**2 * h, b, s)
                tot += 1
                if win != pred: bad += 1
print("window identity: cases", tot, "failures", bad)
# bin step: digit i of (2) over the p extensions of h at digit i: one class mod Q, bijective, when p∤3*eta
bad = tot = 0
for (b, p, Q) in [(30, 3, 10), (40, 5, 8), (50, 5, 10)]:
    s = rootlen(b) // 2; B = b**s
    for eta in range(min(p**s, 200)):
        if (3 * eta) % p == 0: continue
        y = Q**s * eta; A = y**3 // B**2
        for i in range(s):
            for u in range(p**i):
                ds = [((A + 3 * Q**s * eta**2 * (u + p**i * z)) // b**i) % b for z in range(p)]
                lower_ok = all(digits_low(A + 3 * Q**s * eta**2 * (u + p**i * z), b, i) == digits_low(A + 3 * Q**s * eta**2 * u, b, i) for z in range(p))
                tot += 1
                if not (lower_ok and len(set(ds)) == p and len({d % Q for d in ds}) == 1): bad += 1
    print("bin step (b,p,Q)=(%d,%d,%d)%s: cases %d failures %d" % (b, p, Q, " [p|Q: negative control, must fail]" if Q % p == 0 else "", tot, bad))
    bad = tot = 0
# top m digits of a low word = floor(b^m (Q^{(k-1)s} eta^k mod p^s)/p^s)
bad = tot = 0
for (b, p, Q) in [(30, 3, 10), (40, 5, 8), (50, 5, 10)]:
    s = rootlen(b) // 2; B = b**s
    for eta in range(min(p**s, 2000)):
        y = Q**s * eta
        for k in (2, 3):
            w = digits_low(y**k, b, s)
            r = (Q**((k - 1) * s) * eta**k) % p**s
            for m in range(1, s + 1):
                top = sum(w[s - m + i] * b**i for i in range(m))
                tot += 1
                if top != (b**m * r) // p**s: bad += 1
print("top-m word formula: cases", tot, "failures", bad)
