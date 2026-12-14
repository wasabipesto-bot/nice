"""Referee B, PR 16: exact re-derivation of the constant ledger of run-growth/PROOF.md.

Written from the mathematics; nothing copied from the contribution's scripts.
Every inequality is of the form  sum_i c_i H^{a_i}  <=  d H^{b}  (or <), with Fractions,
checked for every H >= Hmin by the monotone bound H^{a-b} <= Hmin^{a-b} (a <= b), and we
report the result for Hmin = 10^10 (what (3) states) and Hmin = 10^964 (true minimum: z >= 240).
L0 <= H^{1/2}/10 (from 100 L0^2 <= H). m, b, q, g (B-blocks) >= H^10000.
"""
from fractions import Fraction as Fr
import math, sys

def pw10(e):  # exact 10^e for e a Fraction with denominator dividing 2
    e = Fr(e)
    if e.denominator == 1:
        return Fr(10) ** int(e)
    assert e.denominator == 2
    # rigorous lower/upper bounds unnecessary: return a lower bound for 10^e when e<0 is not safe.
    raise ValueError

def holds(terms, d, beta, logHmin, strict=False):
    """terms: list of (c, a). Checks sum c H^a <= d H^beta for all H >= 10^logHmin.
    Uses H^(a-beta) <= 10^(logHmin*(a-beta)) for a<=beta. Exponents logHmin*(a-beta) must be integral
    (we choose logHmin even)."""
    tot = Fr(0)
    for c, a in terms:
        a = Fr(a)
        if a > beta:
            return False
        e = logHmin * (a - Fr(beta))
        assert e.denominator == 1, e
        tot += Fr(c) * Fr(10) ** max(int(e), -400)  # 10^e <= 10^max(e,-400): an upper bound
    return tot < d if strict else tot <= d

R = []
def chk(name, terms, d, beta, strict=False):
    r10 = holds(terms, Fr(d), Fr(beta), 10, strict)
    r964 = holds(terms, Fr(d), Fr(beta), 964, strict)
    R.append((name, r10, r964))

h = Fr(1, 2)
L0 = (Fr(1, 10), h)   # L0 <= H^{1/2}/10
M = 10000             # m >= H^M, also q >= H^M where stated
# bin lemma, V = H^a
for a in (4, 5, 142):
    # 20 L0 (V^-2 + 2 V^4/m) < 1/(4V)
    chk(f"bin big-order a={a}", [(20 * L0[0], L0[1] - 2 * a), (40 * L0[0], L0[1] + 4 * a - M)], Fr(1, 4), -a, True)
    # V^8 (4/V^11 + 12 L0/q) < 1/(4V), q >= H^M
    chk(f"bin tail a={a}", [(4, -3 * a), (12 * L0[0], L0[1] + 8 * a - M)], Fr(1, 4), -a, True)
    # isolation: 2 V^11/q < V^-8
    chk(f"isolation a={a}", [(2, 11 * a - M)], 1, -8 * a, True)
    # distinct residues: 2 V^11 < q  (|j|,|j'| <= V^11)
    chk(f"V^11 < q/2 a={a}", [(2, 11 * a)], 1, M, True)
    # g <= H: 2|p| g <= 16 g^2 V^5 <= 16 H^2 V^5 < m
    chk(f"e0 nonzero g<=H a={a}", [(16, 2 + 5 * a)], 1, M, True)
    # (9): |te - 2p tau| <= 18 H^23 V^5 < m
    chk(f"(9) exactness a={a}", [(18, 23 + 5 * a)], 1, M, True)
# sum |c_j| <= 1 + 4(1 + ln m^3) <= 20 L0: ln m^3 = 3 ln m <= 3 ln2 log2 b < 2.08 log2 b; L0 = 10+log2 b
# 1+4+12 ln m <= 5 + 8.32 log2 b <= 20(10 + log2 b): true for all b.  (checked symbolically)
# decay for A, V = H^4: r <= g V^4 <= H^17, |p| <= 8 V r, 2|p| <= 16 H^21 <= H^22 ; e0 <= 2 V r <= 2 H^21 <= H^22
chk("A: 2|p| <= H^22", [(16, 21)], 1, 22)
chk("A: e0 <= H^22", [(2, 21)], 1, 22)
# (6): F^(0) A^(0)/W(F) >= (1/(2H))^2/H = 1/(4H^3) >= H^-4
chk("(6) 1/(4H^3) >= H^-4", [(1, -4)], Fr(1, 4), -3)
# (10) with V = H^142: d_j |-P+l+Rj| <= V^4 (H^2000 + 2H^2000 + H^2000 V^11) <= 4 H^2000 V^15 < H^M <= q
chk("(10) forcing size", [(1, 2000 + 568), (2, 2000 + 568), (1, 2000 + 568 + 1562)], 4, 2000 + 15 * 142)
chk("(10) 4H^2000 V^15 < q", [(4, 2000 + 15 * 142)], 1, M, True)
chk("(10) q > 2|p|", [(2, 2000)], 1, M, True)
chk("(10) 2H^2000/g < H^-142", [(2, 2000 - M)], 1, -142, True)
# (11): r <= H * V^4 = H^569 ; |z| <= 8V <= H^143 ; |z|^2 |A^| <= H * 4 H^22
chk("(11) 8 H^142 <= H^143", [(8, 142)], 1, 143)
# lift relations: 4 * H^{4*569} * H^143 < b
chk("triple relation < b", [(4, 4 * 569 + 143)], 1, M, True)
# uniqueness at h0: r r' (|z| + |z'|) <= H^569 H^21 (H^143 + 8 H^5) < b
chk("uniqueness h0", [(1, 569 + 21 + 143), (8, 569 + 21 + 5)], 1, M, True)
# 3S lifts: R <= H^1707 <= H^2000, |P| <= 3 H^{1707+143} <= H^2000
chk("3S numerator", [(3, 1707 + 143)], 1, 2000)
# (13): H^-141 + H^-9998 < eta/2 = H^-140/2 ; eta + H^-141 + H^-9998 <= 2 eta
chk("(13) S error", [(1, -141), (1, -9998)], Fr(1, 2), -140, True)
chk("(13) 3S error", [(1, -140), (1, -141), (1, -9998)], 2, -140)
# E mass: (K^3+K^2+4)/H^M + (7K^3+5K^2+2)/b with K^3 <= H/20 -> each count <= H
chk("E mass", [(1, 1 - M), (1, 1 - M)], 1, -9998)
# W(C) <= 1 + (H + H^2) H <= H^4 ; W(P) <= 2 H^4 <= H^5
chk("W(C)", [(1, 0), (1, 2), (1, 3)], 1, 4)
chk("W(P)", [(2, 4)], 1, 5)
# ||Q^||inf <= 2 eta W(P) + eta W(C) + eta <= H^-134 ; W(Q) <= H^10 + H^5 <= H^11
chk("Q sup", [(2, -140 + 5), (1, -140 + 4), (1, -140)], 1, -134)
chk("W(Q)", [(1, 10), (1, 5)], 1, 11)
# ||Q||_2^2 <= H^-134 H^11 = H^-123 (equality of exponents)
# c >= A^(0) >= 1/(2H) >= H^-2
chk("c >= H^-2", [(1, -2)], Fr(1, 2), -1)
# ||U||inf <= W(P)/c <= H^5 H^2
# ||U - U^2||_2 <= ||Q||_2 / c^2 <= H^{-61.5} H^4 <= H^-57
chk("U-U^2", [(1, Fr(-123, 2) + 4)], 1, -57)
# ||D||^2 <= 4 H^23 W(P)/c^2 <= 4 H^32 <= H^34
chk("D", [(4, 32)], 1, 34)
# RHS: 6 ||D||_2 ||U-U^2||_2 <= 6 H^17 H^-57 = 6 H^-40
# |L(U - G(U))| <= (1 + 2H^7) H^-57 <= H^-49
chk("L(U-G(U))", [(1, -57), (2, 7 - 57)], 1, -49)
# |L(G(U))| >= H^-4 - H^-49 >= H^-4/2 ; then H^-21 * H^-4/2 > 6 H^-40
chk("L(G(U)) >= H^-4/2", [(1, -49)], Fr(1, 2), -4)
chk("final", [(6, -40)], Fr(1, 2), -25, True)
# Lean obstruction with parameter H^3 (as stated in PROOF.md end): a = z_h0, p = L(U), g = L(G(U)), e = L(D(U-U^2))
chk("Chain: 1 <= H^21 |z| (|z| >= H^-21)", [(1, 0)], 1, 0)
chk("Chain: H^9 |p-g| <= 1 with |p-g| <= H^-49", [(1, 9 - 49)], 1, 0)
chk("Chain: H^30 |e| <= 1 with |e| <= 6H^-40", [(6, 30 - 40)], 1, 0)
chk("Chain: 1 <= H^6 |p| with |p| >= H^-4", [(1, 0)], 1, 2)
# h0 block: |A^(h0)| >= H^-4 over <= H blocks gives >= H^-5 = 1/V (a=5): equality ok
# S nonzero: eta / H = H^-141 >= H^-142 = 1/V (a=142)
chk("100 L0^2 <= H  (restated via L0 bound)", [(100 * Fr(1, 100), 1)], 1, 1)

bad = 0
for name, r10, r964 in R:
    print(f"{name:45s} H>=1e10: {'ok' if r10 else 'FAIL'}   H>=1e964: {'ok' if r964 else 'FAIL'}")
    bad += (not r964)
print("checks:", len(R), "failures at Hmin=10^964:", bad)

# ---------------------------------------------------------------- scale ledger in K
print("\n# scale ledger")
def le_pow(c, E, z):  # c * 10^E <= 10^z, c small positive int
    return E <= z and c <= 10 ** (z - E) if z - E < 50 else E <= z

for K in range(2, 41):
    k = K - 1
    entries = k + (K * K + 2) + 3 * (K ** 3 + 2)
    assert entries <= 5 * K ** 3, K
    z = 30 * K ** 3
    # log10 H_{5K^3+1} = 4(z+1) 10^{4(5K^3+1)} <= 10^z  (exact integers)
    assert le_pow(4 * (z + 1), 4 * (5 * K ** 3 + 1), z) and 4 * (z + 1) < 10 ** 50, K
    # monotone in z: f(z) = z - log10(4(z+1)) increasing, so z >= 30K^3 suffices.
    assert 20 * K ** 3 + 4 <= Fr(3 * z, 4)
    # H >= H_0 = 10^{4(z+1)} >= 20 K^3 and >= K^3 + K^2 + 4 (block counts)
    assert len(str(20 * K ** 3)) <= 4 * (z + 1)
    if K <= 4:
        print(f"k={k} K={K}: entries={entries} <= 5K^3={5*K**3}; z_min=30K^3={z}; "
              f"log10 H_(5K^3+1) = 4(z+1)*10^{4*(5*K**3+1)} <= 10^{z}: slack 10^"
              f"{z - 4*(5*K**3+1) - len(str(4*(z+1))) + 1}")
# 4(z+1) <= 10^{z/4} for z >= 240: check z = 240..2000 exactly via 4(z+1))^4 <= 10^z
assert all((4 * (z + 1)) ** 4 <= 10 ** z for z in range(240, 3000))
# smallest z for which the proof's H-sequence fits, per K (to see how tight 30 is)
for K in (2, 3, 4):
    z = 1
    while not le_pow(4 * (z + 1), 4 * (5 * K ** 3 + 1), z):
        z += 1
    print(f"K={K}: smallest z with H_(5K^3+1) <= 10^(10^z): {z}  (proof uses {30*K**3})")
# L0 <= 5*10^{z+1} when log10 m < 10^{z+1}: log2 b <= 1 + log2(10) log10 m < 1 + 3.33 * 10^{z+1}
assert all(11 + Fr(333, 100) * 10 ** (z + 1) <= 5 * 10 ** (z + 1) for z in (240,))
# 100 L0^2 <= H_0: 100 * 25 * 10^{2z+2} <= 10^{4z+4}
assert all(2500 * 10 ** (2 * z + 2) <= 10 ** (4 * z + 4) for z in range(1, 300))
print("scale ledger: all asserts passed for K = 2..40")
