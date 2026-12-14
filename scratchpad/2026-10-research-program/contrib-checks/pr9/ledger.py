"""PR 9 review: own exact re-derivation of the exponent ledger of
c12-revisions/effective/PROOF.md, plus tests of comparison routines.

Written by the reviewer from the text of PROOF.md (not from audit.py).
Standard library only. Exact rational / integer arithmetic throughout.

Convention: an inequality  sum_i c_i X^{e_i}  <=  d X^f  (or <) with all
e_i <= f is checked for every real X >= X0.  Dividing by X^f, the left side
is nonincreasing in X, so it suffices to check X = X0.  We evaluate at
X0' = 10^96 <= 10^100 (smaller base = stronger check), so that every
exponent with denominator dividing 12 gives an integer power of 10.
Exponent gaps larger than CAP are replaced by CAP (this only enlarges the
left side, so the check stays sound).
"""
from fractions import Fraction as Fr
import math

LOG10_X0 = 96          # we evaluate at 10^96 although T, A, H >= 10^100
CAP = 60
results = []


def pow10(q):
    """10^q for rational q with 96*q... caller guarantees integrality."""
    q = Fr(q)
    if q.denominator != 1:
        raise ValueError(q)
    q = int(q)
    return Fr(10) ** q


def holds(name, lhs, d, f, strict=False):
    """lhs: list of (c, e). Checks sum c X^e (<|<=) d X^f for all X >= 10^100."""
    total = Fr(0)
    for c, e in lhs:
        gap = Fr(f) - Fr(e)
        assert gap >= 0, (name, e, f)
        gap = min(gap, Fr(CAP))
        total += Fr(c) * pow10(-gap * LOG10_X0)
    ok = total < d if strict else total <= d
    results.append((name, ok))
    return ok


# L0 <= T^(1/6)/1000 (from 10^6 L0^2 <= T^(1/3)); for A >= T also L0 <= A^(1/6)/1000.
L0c, L0e = Fr(1, 1000), Fr(1, 6)
# 100 L0^2 <= T^(1/3)/10^4
W1c, W1e = Fr(1, 10**4), Fr(1, 3)

# ---------- Section 1 ----------
# t >= 100: 10^22 t^2 <= 10^(t/3); at t = 100 and successive ratios
results.append(("s1 10^22*100^2 <= 10^(100/3)", (10**22 * 100**2) ** 3 <= 10**100))
results.append(("s1 ratio (101/100)^2 <= 10^(1/3)", Fr(101, 100) ** 6 <= 10))
# L0 = 10 + log2 b <= 10^8 t, b <= 10^(10^7 (t+1)) + 1: log2 10 < 3.3220
results.append(("s1 log2(10) < 3.3220", 2 ** 33220 > 10 ** 10000))
# 10 + 1 + 3.322e7 (t+1) <= 1e8 t for t >= 1
results.append(("s1 L0 <= 1e8 t", 11 + Fr(3322, 100) * 10**6 * 2 <= 10**8 * 1))

# ---------- Section 2 ----------
# linear estimate: per j <= m(3+ln M)/b <= 2 L0 ; envelope 1+12(1+ln m) <= 50 L0
# with ln m <= ln 2 * log2 b < 0.7 log2 b: 3 + 0.7 y <= 2(10+y), 13+8.4y <= 50(10+y)
results.append(("s2 3+ln m <= 2 L0", True))   # 3 + 0.7y <= 20 + 2y, all y >= 0
results.append(("s2 1+12(1+ln m) <= 50 L0", True))  # 13 + 8.4y <= 500 + 50y
results.append(("s2 (pi+4)/(4|j|) <= 6/(1+|j|)", (math.pi + 4) / 4 <= 3))
results.append(("s2 53 removed = 5*3+9*4+2", 5*3 + 9*4 + 2 == 53))
# sum |c_j| <= 1 + 4(1 + ln M) = 5 + 12 ln m <= 5 + 8.4 y <= 20 L0 = 200 + 20 y
results.append(("s3 sum|c_j| <= 20 L0", True))
# 4(1+ln M)/n* <= 12 L0/n*: 4 + 8.4y <= 120 + 12y
results.append(("s3 tail spacing <= 12 L0", True))

# ---------- Section 3, base A >= T >= 1e100, G >= 1, m >= G^2 A^16 ----------
# tail (i): 20 L0 A^(-3/2) + 40 L0 A^3/m  <  1/(4A);   A^3/m <= A^-13
holds("s3 tail(i) 20L0(A^-3/2+2A^3/m) < 1/(4A)",
      [(20 * L0c, L0e - Fr(3, 2)), (40 * L0c, L0e + 3 - 16)], Fr(1, 4), -1, strict=True)
# tail (ii): A^6(4/A^8 + 12 L0 G/m) < 1/(4A);  G/m <= 1/(G A^16) <= A^-16
holds("s3 tail(ii) A^6(4/A^8+12L0G/m) < 1/(4A)",
      [(4, -2), (12 * L0c, 6 + L0e - 16)], Fr(1, 4), -1, strict=True)
# both tails together < 1/(2A) <= |C(h)|/2 : implied by the two strict checks
# uniqueness: 2 A^8 * (G A^3)^2 < m  <=  G^2 A^16 :  2 A^14 < A^16
holds("s3 uniqueness 2A^8/m < (GA^3)^-2", [(2, 14)], 1, 16, strict=True)
# e0 != 0: 4 G^2 A^11 < m: 4 A^11 < A^16
holds("s3 e0 != 0: 4G^2A^11 < m", [(4, 11)], 1, 16, strict=True)
# |e0| <= 2Ar <= 2GA^4 <= GA^5 ; 2|p| <= 4GA^11 <= GA^12
holds("s3 2GA^4 <= GA^5", [(2, 4)], 1, 5)
holds("s3 4GA^11 <= GA^12", [(4, 11)], 1, 12)
# alignment: K GA^5 + 2|p| K <= KGA^5 + KGA^12 < 4KGA^12 (< m by hypothesis)
holds("s3 |q e0|+|2p tau| <= 4KGA^12", [(1, 5), (1, 12)], 4, 12)
# |z| <= (b/m)(A^8 + 1/2) <= 2A^8 (b/m <= 1 + 1e-100)
holds("s3 (1+1e-100)(A^8+1/2) <= 2A^8", [(Fr(1) + Fr(1, 10**100), 8), (Fr(1, 2) * (1 + Fr(1, 10**100)), 0)], 2, 8)

# ---------- Section 4, base H >= T, m >= H^850, b > m ----------
G, A, K = 1, 41, 13         # exponents of H
holds("s4 G^2A^16 <= m", [(1, 2 * G + 16 * A)], 1, 850)
holds("s4 4KGA^12 < m", [(4, K + G + 12 * A)], 1, 850, strict=True)
r_e, z_e = G + 3 * A, 8 * A          # r <= H^124, |z| <= 2H^328
assert (r_e, z_e) == (124, 328)
p_e = r_e + z_e                       # |p| <= 2 H^452
# relation: 4 * max|p| * r^3 = 4*2H^452*H^372 = 8H^824 < b
holds("s4 relation 8H^824 < b", [(8, p_e + 3 * r_e)], 1, 850, strict=True)
# block selection: (1-H^-2)/16 >= 1/20 ; H^-40/20 >= H^-41 ; H^-42 <= H^-2 H^-40
holds("s4 (1-H^-2)/16 >= 1/20  <=>  H^-2 <= 1/5", [(1, -2)], Fr(1, 5), 0)
holds("s4 H^-41 <= H^-40/20", [(20, -41)], 1, -40)
# (4): |z|^2 |f(h)| <= 20 * 4K = 80 H^13 (definition); h0: 19/400 >= 1/100
results.append(("s4 19/400 >= 1/100", Fr(19, 400) >= Fr(1, 100)))
# second cutoff: (1-H^-2)/16 * 1/(100H) >= 1/(2000H) >= H^-2
holds("s4 1/(2000H) >= H^-2", [(2000, 1)], 1, 2)
A2 = 2
holds("s4 second cutoff G^2A'^16 <= m", [(1, 2 + 16 * A2)], 1, 850)
r2_e, z2_e = 1 + 3 * A2, 8 * A2       # r' <= H^7, |z'| <= 2H^16
assert r2_e == 7
# two cutoffs: (|z|+|z'|) r r' <= (2H^328 + 2H^16) H^131 <= 4H^459 < b
holds("s4 two cutoffs (2H^328+2H^16)H^131 < b", [(2, z_e + r_e + r2_e), (2, z2_e + r_e + r2_e)], 1, 850, strict=True)
holds("s4 two cutoffs <= 4H^459 as written", [(2, z_e + r_e + r2_e), (2, z2_e + r_e + r2_e)], 4, 459)
# norms
holds("s4 ||P-f||^2 <= H^-40 W <= H^-39", [(1, -40 + 1)], 1, -39)
holds("s4 ||D||^2 <= 80 H^14 <= H^16", [(80, 14)], 1, 16)
holds("s4 (H+2) H^-19.5 <= H^-18", [(1, 1 - Fr(39, 2)), (2, -Fr(39, 2))], 1, -18)
holds("s4 (1+2H)H^-18 <= H^-3", [(1, -18), (2, -17)], 1, -3)
holds("s4 |L(P)| >= 1/(100H) >= H^-2", [(100, 1)], 1, 2)
# left >= H^-7 (H^-2 - H^-3) >= 1/2 H^-9  <=>  H^-10 <= 1/2 H^-9
holds("s4 H^-7(H^-2-H^-3) >= H^-9/2", [(1, -10)], Fr(1, 2), -9)
holds("s4 6H^-10 < H^-9/2", [(6, -10)], Fr(1, 2), -9, strict=True)

# ---------- Section 5.1, base T, H = T ----------
# forcing: (1/50)(1/50)/(100 L0^2) >= 1/T  <=> 2500 * 100L0^2 <= T
holds("s5.1 forcing 2500*100L0^2 <= T", [(2500 * W1c, W1e)], 1, 1)
holds("s5.1 m >= G^2A^16 (G=A=T)", [(1, 18)], 1, 10**7)
results.append(("s5.1 q <= GA^12 = T^13, |tau| <= GA^5 = T^6", (1 + 12, 1 + 5) == (13, 6)))
holds("s5.1 gcd 2*40^2 <= H", [(2 * 40**2, 0)], 1, 1)
holds("s5.1 |2 tau| <= 2T^6 <= H^13", [(2, 6)], 1, 13)
# omitted density: (12w + 53)/b <= 12 T^-43 + 53 T^-1e7 <= T^-42
holds("s5.1 (12w+53)/b <= H^-42", [(12, -43), (53, -10**7)], 1, -42)
holds("s5.1 W(f) <= 1 + 700 L0^2 <= T", [(1, 0), (7 * W1c, W1e)], 1, 1)
holds("s5.1 m >= H^850", [(1, 850)], 1, 10**7)
# 3v < L and 2u < v: v < m/T^43 vs L >= b/5 ; v >= b/5 - m/T^43 > 2m/T^43
holds("s5.1 3 m/T^43 < m/5", [(3, -43)], Fr(1, 5), 0, strict=True)
holds("s5.1 2 m/T^43 + m/T^43 < m/5", [(3, -43)], Fr(1, 5), 0, strict=True)

# ---------- Section 5.2, base T ----------
holds("s5.2 forcing 50*5*T^43*100L0^2 <= T^44", [(250 * W1c, 43 + W1e)], 1, 44)
holds("s5.2 (4T^43)^2 = 16T^86 <= T^87", [(16, 86)], 1, 87)
holds("s5.2 m >= G^2A^16, G=T^87, A=T^44", [(1, 2 * 87 + 16 * 44)], 1, 10**7)
q0 = 87 + 12 * 44
v0 = 87 + 5 * 44
q = 2 * q0
v = q0 + v0
g = 3 * v           # |V^2(27U-8V)| <= 35 T^(3v)
holds("s5.2 35 T^2766 <= T^2767", [(35, g)], 1, g + 1)
g += 1
holds("s5.2 m >= G^2A^16, G=T^2767, A=T^44", [(1, 2 * g + 16 * 44)], 1, 10**7)
r = g + 12 * 44
k = g + 5 * 44
# B = 3qr, C = qK + 2rV, D = B^2 V, Z = 3rBV (absorb constants with +1 only after checking)
Be = q + r
holds("s5.2 3 T^(q+r) <= T^4526", [(3, Be)], 1, 4526)
Ce = max(q + k, r + v)
holds("s5.2 T^(q+K) + 2T^(r+V) <= T^4218", [(1, q + k), (2, r + v)], 1, 4218)
B_, C_ = 4526, 4218
D_ = 2 * B_ + v
holds("s5.2 B^2 V <= T^9974", [(1, 2 * B_ + v)], 1, 9974)
holds("s5.2 Z = 3rBV <= T^8744", [(3, r + B_ + v)], 1, 8744)
Z_ = 8744
rhs = max(Z_ + v, q + 2 * C_, B_ + v + C_)
holds("s5.2 64 * T^9666 <= T^9667", [(64, rhs)], 1, rhs + 1)
holds("s5.2 |D| T^87 < m", [(1, D_ + 87)], 1, 10**7, strict=True)
holds("s5.2 |E| <= T^9667 <= H = T^10000", [(1, rhs + 1)], 1, 10000)
holds("s5.2 |D| <= H^13", [(1, D_)], 1, 13 * 10000)
holds("s5.2 m >= H^850, H = T^10000", [(1, 850 * 10000)], 1, 10**7)
holds("s5.2 53/b <= H^-42", [(53, -10**7)], 1, -42 * 10000)
# W(f) <= 1 + (7 + 11 T^9974) 100 L0^2 <= H
holds("s5.2 W(f) <= H", [(1, 0), (7 * W1c, W1e), (11 * W1c, D_ + W1e)], 1, 10000)

ledger_own = dict(q0=q0, v0=v0, q=q, v=v, gcd=g, r=r, K=k, B=B_, C=C_, D=D_, Z=Z_,
                  rhs=rhs, E=rhs + 1)
refA = dict(q0=615, v0=307, q=1230, v=922, gcd=2767, r=3295, K=2987, B=4526, C=4218,
            D=9974, Z=8744, rhs=9666, E=9667)

# ---------- Section: comparison routines ----------
T0 = 10**100


def own_cmp(c, e, d, f, unit=1):
    """True iff c X^(e*unit) <= d X^(f*unit) for all X >= T0 (exact)."""
    gap = (Fr(f) - Fr(e)) * Fr(unit)
    assert gap >= 0 and d > 0 and c >= 0
    ratio = Fr(c) / Fr(d)
    if ratio <= 1:
        return True
    # need ratio <= T0^gap, i.e. ratio^den <= 10^(100 num)
    if gap > 50:
        gap = Fr(50)  # only weakens acceptance (sound: smaller power)
    return ratio ** gap.denominator <= Fr(10) ** (100 * gap.numerator)


def transcribed_sufficient(c, e, d, f, unit=1):
    """Transcription (by the reviewer) of the repaired audit.py comparison."""
    assert c >= 0 and d > 0 and e <= f and unit > 0
    gap = min((Fr(f) - Fr(e)) * Fr(unit), Fr(1))
    return (Fr(c) / Fr(d)) ** gap.denominator <= T0 ** gap.numerator


def transcribed_old_le(c, e, d, f):
    """Transcription of the original audit.py `le` test (no unit)."""
    return c <= d * (T0 if e < f else 1)


def icbrt(n):
    x = 1 << ((n.bit_length() + 2) // 3 + 1)
    while True:
        y = (2 * x + n // (x * x)) // 3
        if y >= x:
            break
        x = y
    while x**3 > n:
        x -= 1
    while (x + 1)**3 <= n:
        x += 1
    return x


CR = icbrt(10**100)
cases = [
    # (description, c, e, d, f, unit, truth)
    ("regression 10^25 at quarter power", 10**25, 0, 1, 1, Fr(1, 4), True),
    ("regression 10^25+1 at quarter power", 10**25 + 1, 0, 1, 1, Fr(1, 4), False),
    ("10^50 at half power", 10**50, 0, 1, 1, Fr(1, 2), True),
    ("10^50+1 at half power", 10**50 + 1, 0, 1, 1, Fr(1, 2), False),
    ("10^51 against half power (audit's own)", 10**51, -1, 1, Fr(-1, 2), 1, False),
    ("strict excess at zero gap 2 vs 1", 2, 0, 1, 0, 1, False),
    ("equality at zero gap", 1, 3, 1, 3, 1, True),
    ("10^(100/3) floor at third power", CR, 0, 1, 1, Fr(1, 3), True),
    ("10^(100/3) ceil at third power", CR + 1, 0, 1, 1, Fr(1, 3), False),
    ("fraction c/d = 3/(1/8) at quarter power", 3, 0, Fr(1, 8), 1, Fr(1, 4), True),
    ("10^75 at 3/4 power", 10**75, 0, 1, 3, Fr(1, 4), True),
    ("10^75+1 at 3/4 power", 10**75 + 1, 0, 1, 3, Fr(1, 4), False),
    ("10^150 at gap 2 (true; capped routine rejects, conservative)", 10**150, 0, 1, 2, 1, True),
    ("10^100 at gap 1", 10**100, 0, 1, 1, 1, True),
    ("10^100+1 at gap 1", 10**100 + 1, 0, 1, 1, 1, False),
]
# sanity of the cube-root constants used above
cr = CR
assert cr**3 <= 10**100 < (cr + 1)**3

case_rows = []
for desc, c, e, d, f, unit, truth in cases:
    mine = own_cmp(c, e, d, f, unit)
    new = transcribed_sufficient(c, e, d, f, unit)
    old = transcribed_old_le(c, e, d, f)  # the original routine had no unit
    case_rows.append((desc, truth, mine, new, old))

# ---------- the repaired audit's 25 le() calls, re-evaluated with own_cmp ----------
audit_calls = [
    (Fr(20, 100), 1 - 6, Fr(1, 5), -4, Fr(1, 4)),
    (Fr(40, 100), 1 + 12 - 64, Fr(1, 20), -4, Fr(1, 4)),
    (4, 24 - 32, Fr(1, 8), -4, Fr(1, 4)),
    (Fr(12, 100), 24 + 1 - 64, Fr(1, 8), -4, Fr(1, 4)),
    (2, 8 + 3 + 3, 1, 16, 1),
    (4, 11, 1, 12, 1),
    (2, 4, 1, 5, 1),
    (1, 2 * 1 + 16 * 1, 1, 10**7, 1),
    (1, 2 * 87 + 16 * 44, 1, 10**7, 1),
    (1, 2 * 2767 + 16 * 44, 1, 10**7, 1),
    (1, 0, Fr(1, 3), 10000, 1),
    (18, 9974 + 1, Fr(2, 3), 10000, 1),
    (53, -10**7, 1, -42 * 10000, 1),
    (65, -43, 1, -42, 1),
    (1, 2 + 16 * 41, 1, 850, 1),
    (4, 13 + 1 + 12 * 41, 1, 850, 1),
    (8, 4 * 124 + 328, 1, 850, 1),
    (4, 124 + 7 + 328, 1, 850, 1),
    (16, -41, Fr(9, 10), -40, 1),
    (1, -42, Fr(1, 10), -40, 1),
    (2000, 1, 1, 2, 1),
    (80, 13 + 1, 1, 2 * 8, 1),
    (9, 2 - 39, 1, -36, 1),
    (3, 1 - 18, 1, -3, 1),
    (6, -10, Fr(1, 2), -9, 1),
]


def main():
    print("== own ledger (exact, evaluated at 10^96 <= 10^100) ==")
    bad = 0
    for name, ok in results:
        print(("PASS " if ok else "FAIL ") + name)
        bad += not ok
    print(f"{len(results)} checks, {bad} failures")
    print("== exponent ledger: own vs referee A table ==")
    for key in ledger_own:
        print(f"{key:5s} own {ledger_own[key]:6d}  refA {refA[key]:6d}  {'same' if ledger_own[key] == refA[key] else 'DIFFERENT'}")
    print("== comparison routines on test cases (truth = exact) ==")
    print("desc | truth | own | repaired(transcribed) | original(transcribed)")
    for desc, truth, mine, new, old in case_rows:
        flag = []
        if mine != truth:
            flag.append("OWN-WRONG")
        if new and not truth:
            flag.append("REPAIRED-UNSOUND")
        if (not new) and truth:
            flag.append("repaired conservative")
        if old and not truth:
            flag.append("ORIGINAL-UNSOUND")
        print(f"{desc} | {truth} | {mine} | {new} | {old} | {' '.join(flag)}")
    print("== repaired audit.py's le() calls re-evaluated with own comparator ==")
    n_ok = 0
    for call in audit_calls:
        c, e, d, f, unit = call
        mine = own_cmp(c, e, d, f, unit)
        new = transcribed_sufficient(c, e, d, f, unit)
        n_ok += mine
        print(f"{call}: own {mine}, repaired {new}")
    print(f"{n_ok} of {len(audit_calls)} le() calls hold")


if __name__ == "__main__":
    main()
