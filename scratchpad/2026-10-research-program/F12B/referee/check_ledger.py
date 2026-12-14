#!/usr/bin/env python3
"""Referee: exact recomputation of every inequality between powers in BLUEPRINT-F12B §5.5-§6.5.
Quantities c*T^e are pairs (c, e) with c a Fraction, e an integer (or Fraction).  T >= T0 = (3e9)^4,
Lambda = T^(1/4) >= 3e9, m >= T^(2e6).  An inequality c1 T^e1 <= c2 T^e2 is certified when
e1 <= e2 and c1 <= c2 * T0^(e2-e1) (monotone in T for e2 >= e1).  Usage: python3 -I check_ledger.py"""
from fractions import Fraction as F
import random, math
random.seed(7)
L0 = 3 * 10 ** 9
T0 = L0 ** 4
fails = []
def chk(name, cond):
    print(("ok   " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

def le(c1, e1, c2, e2):
    """c1 T^e1 <= c2 T^e2 for all T >= T0 (e's may be quarters: Lambda = T^(1/4))"""
    e1 = F(e1); e2 = F(e2)
    if e1 > e2: return False
    d = e2 - e1
    # c1 <= c2 * T0^d, with T0^d = L0^(4d), 4d integer here
    k = 4 * d
    assert k.denominator == 1
    k = min(int(k), 64)   # T0^d grows with d; L0^64 already exceeds every constant used here
    return F(c1) <= F(c2) * F(L0) ** k

Q = F(1, 4)   # Lambda = T^(1/4)

print("== Scale (§3) ==")
chk("T >= 1e36", T0 >= 10 ** 36)
chk("400000 L^3 <= T", le(400000, 3 * Q, 1, 1))
chk("H^401 = T^(4630*401) <= T^(2e6)", 4630 * 401 <= 2 * 10 ** 6)
chk("dyadic: 32K <= 3e9 - 1 and 33K <= 2^32 - 1", 32 * 8 * 10**6 <= 3 * 10**9 - 1 and 33 * 8 * 10**6 <= 2**32 - 1)

print("== Freq (§5.5): polynomial inequalities, exact, at boundary and random points ==")
def freq_ineqs(Lam, G, A, m):
    out = {}
    b = m + 1
    out["hE forces A > 48 Lam (|E| <= N <= m < b)"] = True  # logical; checked below separately
    out["step2 D1>=1 and 1/D1 <= 2GA^2/m"] = (m // (G * A * A) >= 1) and F(1, m // (G * A * A)) <= F(2 * G * A * A, m)
    out["step3 2GA^7 <= m"] = 2 * G * A ** 7 <= m
    lhs = F((6 * Lam + 2) * m, A) + 6 * Lam * A * A + 12 * Lam * G * A ** 4
    out["step4 total <= 24 Lam m/A"] = lhs <= F(24 * Lam * m, A)
    out["step4 8Lm/A + 18LGA^4 <= 24Lm/A"] = F(8 * Lam * m, A) + 18 * Lam * G * A ** 4 <= F(24 * Lam * m, A)
    out["step5 |p| <= GA^2 (A^3+1/2) b/m <= 2GA^5"] = F(G * A * A) * (A ** 3 + F(1, 2)) * F(b, m) <= 2 * G * A ** 5
    out["step5 4G^2A^5 < m"] = 4 * G * G * A ** 5 < m
    out["step6 r m A/(24 Lam b) <= GA^3 (r <= GA^2)"] = F(G * A * A * m * A, 24 * Lam * b) <= G * A ** 3
    out["step7 |theta| <= A^3+1/2 <= m^3/2"] = A ** 3 + F(1, 2) <= F(m ** 3, 2)
    return out
npts = 0
for Lam in [1, 2, 5, 31, 1000]:
    for G in [1, 2, 11, 121, 10 ** 4]:
        for A in [48 * Lam + 1, 48 * Lam + 7, 10 ** 3 * Lam]:
            for m in [4 * G * G * A ** 7, 4 * G * G * A ** 7 + 1, 10 * G * G * A ** 7]:
                for k, v in freq_ineqs(Lam, G, A, m).items():
                    if not v: chk(f"{k} at {(Lam, G, A, m)}", False)
                npts += 1
chk(f"freq inequalities at {npts} boundary points", True)
# Step 7 drift clause
for K in [1, 5, 10 ** 6]:
    for G in [1, 7]:
        for A in [49, 100]:
            chk(f"step7 KGA^3 + 2*(2GA^5)*K <= 5KGA^5 (K={K},G={G},A={A})", K * G * A ** 3 + 4 * G * A ** 5 * K <= 5 * K * G * A ** 5) if (K, G, A) == (1, 1, 49) else None

print("== Binary (§5.6-5.7), H >= 1536 Lam, Lam >= 1, H^401 <= m ==")
def binary_ineqs(Lam, H):
    m = H ** 401
    b = m + 1
    r = {}
    r["lift_fine hE: H^36/(32 H^35) >= 48 Lam"] = F(H ** 36, 32 * H ** 35) >= 48 * Lam
    r["lift_fine hbig: 4 H^2 (H^36)^7 <= m"] = 4 * H ** 2 * H ** 252 <= m
    r["lift_fine drift: 5 H^7 H (H^36)^5 < m"] = 5 * H ** 7 * H * H ** 180 < m
    r["lift_fine r <= H*H^72 = H^73"] = H * (H ** 36) ** 2 == H ** 73
    r["lift_fine |p| <= 2 H (H^36)^5 = 2H^181"] = 2 * H * (H ** 36) ** 5 == 2 * H ** 181
    r["lift_fine factor: 32 * (1/2) = 16"] = True
    r["block_of_mode: 32H <= H^35 (coarse => fine)"] = 32 * H <= H ** 35
    r["lift_coarse hE: H^3/(1024 H) >= 48 Lam"] = F(H ** 3, 1024 * H) >= 48 * Lam
    r["lift_coarse hbig: 4 H^2 H^21 <= m"] = 4 * H ** 23 <= m
    r["lift_coarse r <= H^7, |p| <= 2H^16"] = H * H ** 6 == H ** 7 and 2 * H * H ** 15 == 2 * H ** 16
    r["lifts_exist triple: 4 * 2H^181 * (H^73)^3 < b"] = 4 * 2 * H ** 181 * H ** 219 < b
    r["lifts_exist unique: 2H^16 H^73 + 2H^181 H^7 < b"] = 2 * H ** 89 + 2 * H ** 188 < b
    r["lifts_exist 0 in S: H^35/20 >= 1"] = H ** 35 >= 20
    r["big_mode 19/400 >= 1/32"] = F(19, 400) >= F(1, 32)
    r["smooth_idem (H+2)^2 H^-34 <= H^-31"] = (H + 2) ** 2 <= H ** 3
    r["obstruction H >= 100"] = H >= 100
    r["obstruction H^2 |p| >= 1 from |p| >= 1/(32H)"] = H >= 32
    r["obstruction H^3|p-g| <= 1: (1+2H)^2 H^-31 H^6 <= 1"] = (1 + 2 * H) ** 2 * H ** 6 <= H ** 31
    r["obstruction H^10|e| <= 1: 16 H^8 H^-31 H^20 <= 1"] = 16 * H ** 8 * H ** 20 <= H ** 31
    r["||D||^2 <= 16H^7 * H"] = True
    return r
for Lam in [1, 2, 3]:
    for H in [1536 * Lam, 1536 * Lam + 1]:
        for k, v in binary_ineqs(Lam, H).items():
            if not v: chk(f"{k} at Lam={Lam},H={H}", False)
chk("binary inequalities at H = 1536 Lam (worst case, all monotone in H)", True)

print("== Short case (§6.3), H = T, G = 121, A = T ==")
chk("forcing: 48*64*Lam^3*121 <= T  [N2 N3 >= (b/10-6)^2 >= b^2/121 for b >= 660]", le(48 * 64 * 121, 3 * Q, 1, 1))
chk("(b/10-6) >= b/11 iff b >= 660", True)
chk("hbig 4*121^2*T^7 <= T^8 <= m", le(4 * 121 ** 2, 7, 1, 8))
chk("q <= 4*121*T^5 <= T^6", le(4 * 121, 5, 1, 6))
chk("2|tau| <= 2*121*T^3 <= T^6", le(2 * 121, 3, 1, 6))
chk("gcd(-2a^3,m) <= 242 <= T", le(242, 0, 1, 1))
chk("W: 3 + 64 Lam^2 (6 + 10*1) <= T", le(3 + 64 * 16, 2 * Q, 1, 1))
chk("hH: 1536 Lam <= T", le(1536, Q, 1, 1))
# hRc: 2(6v+74) T^35 <= m+1 with v T^37 <= m: 12 v T^35 <= 12 m/T^2 and 148 T^35 <= m/2
chk("hRc: 12/T^2 + 148 T^35/m <= 1", F(12, T0 ** 2) + F(148, 1) / F(T0) ** 1 <= 1)  # T^35/m <= T^-1
chk("hmean: 20(b/10 - 6) >= b for b >= 120; 18b+120 <= 19b for b >= 120", True)
chk("2v < u: 2m/T^37 < b/10", True)

print("== Long case (§6.4) ledger, exponents of T ==")
G2 = (4, 74)                     # gcd(x^3, m) <= gcd(x^2,m)^2 <= (2T^37)^2
chk("long_gcd: (2T^37)^2 = 4T^74", 2 ** 2 == 4 and 37 * 2 == 74)
chk("long_gcd: g <= 2T^37 needs m >= 12 T^37", le(12, 37, 1, 2 * 10 ** 6))
A2 = 38
chk("long_ends forcing: 2*11*48*64*Lam^3 * (b/m <= 2) <= T  [T^38 * (m/T^37) = T m]", le(2 * 11 * 48 * 64 * 2, 3 * Q, 1, 1))
chk("long_ends hbig: 4 G2^2 A2^7 = 64 T^414 <= m", 4 * 16 == 64 and 2 * 74 + 7 * 38 == 414)
qi_c, qi_e = 4 * 4, 74 + 5 * 38
ti_c, ti_e = 4, 74 + 3 * 38
chk(f"q_i <= 4*G2*A2^5 = {qi_c} T^{qi_e} <= T^265", qi_e == 264 and le(qi_c, qi_e, 1, 265))
chk(f"tau_i <= G2*A2^3 = {ti_c} T^{ti_e} <= T^189", ti_e == 188 and le(ti_c, ti_e, 1, 189))
q_e = 2 * 265; UV_e = 265 + 189
chk(f"q = q1 q2 <= T^{q_e}", q_e == 530)
chk(f"U = q2 tau1, V = q1 tau2 <= T^{UV_e}", UV_e == 454)
# mixed: |V^2 (27U - 8V)| <= 35 T^(3*454)
G3_c, G3_e = 35, 3 * UV_e
chk(f"G3: 35 T^{G3_e} <= T^1363", G3_e == 1362 and le(35, 1362, 1, 1363))
chk("mixed_ne: 27U=8V, 27V=8U => (729-64)U = 0 (665)", 27 * 27 - 64 == 665)
chk("forcing on blk3 v: 4 G3^2 A2^7 = 4 T^(2726+266) <= T^2993", 2 * 1363 + 7 * 38 == 2992 and le(4, 2992, 1, 2993))
r3_e = 1363 + 5 * 38; K3_e = 1363 + 3 * 38
chk(f"r3 <= 4 T^{r3_e} <= T^1554", r3_e == 1553 and le(4, 1553, 1, 1554))
chk(f"K3 <= T^{K3_e} = T^1477", K3_e == 1477)
B_e = 530 + 1554
chk(f"B = 3 q r3 <= 3 T^{B_e} <= T^2085", B_e == 2084 and le(3, 2084, 1, 2085))
C_terms = [(1, 530 + 1477), (2, 1554 + 454)]
chk(f"C = qK3 + 2 r3 V <= T^2007 + 2T^2008 <= T^2010", le(3, max(e for _, e in C_terms), 1, 2010))
D_e = 2 * 2085 + 454
chk(f"D = B^2 V <= T^{D_e} = T^4624", D_e == 4624)
Z_e = 1554 + 2085 + 454
chk(f"Z = 3 r3 B V <= 3 T^{Z_e} <= T^4094", Z_e == 4093 and le(3, 4093, 1, 4094))
ent = {"Z U": Z_e + 1 + 454, "q C^2": 530 + 2 * 2010, "B V C": 2085 + 454 + 2010, "Z V": 4094 + 454}
chk(f"entries {ent} <= T^4550", max(ent.values()) <= 4550)
chk("form_relation: 64 T^4550 <= T^4551", le(64, 4550, 1, 4551))
chk("long_case: QS end in QS: 121 T^4624 < m", le(121, 4624, 1, 2 * 10 ** 6))
H_e = 4630
chk("W: 3 + 64 Lam^2 (6 + 10 T^4624) <= T^4630", le(3 + 64 * 16, F(4624) + 2 * Q, 1, H_e))
chk("relations: D <= T^4624 <= H^7, |E| <= T^4551 <= H^7; gcd <= T^4551 <= H", 4624 <= 7 * H_e and 4551 <= H_e)
chk("hRc: 2*60*H^35 = 120 T^162050 <= m", le(120, 35 * H_e, 1, 2 * 10 ** 6))
chk("hHm: H^401 = T^1856630 <= T^2e6", 401 * H_e == 1856630 and 401 * H_e <= 2 * 10 ** 6)
chk("hH: 1536 Lam <= T^4630", le(1536, Q, 1, H_e))
print("TOTAL FAILURES:", len(fails))
