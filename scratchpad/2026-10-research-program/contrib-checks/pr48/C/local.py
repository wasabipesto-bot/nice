# Referee C, PR 48: own exact re-derivation of the section-4 table, S, the section-5 local test,
# and the binding inequalities. Standard library only.
from fractions import Fraction as Fr
from math import gcd, sin, pi, sqrt, isqrt

print("== binding inequalities ==")
for e in (18, 19, 20):
    m = 3**e
    b = m + 1
    E = -(-888 * m // 10000)          # ceil(.0888 m)
    T = (E - 5) // 2
    print(f"e={e} m={m} E={E} T={T} T/m={T/m:.7f} T>=.04439m:{T*100000>=4439*m}")
    # second test: |t'| <= 54*B0*|t| with |t| < 6900 -> recovered |t'| bound
    tmax = (54 * b * 6899) // m        # |Z|_m <= m*eps = 54*B0*|t|; |t| <= 6899
    lhs = Fr(71, 10) * 27 * 16 * tmax  # 7.1 * |tau| * qD^2 with tau = 27*4t', q = 4, D = 1
    print(f"  second->first test: 7.1*27*16*{tmax} = {float(lhs):.6e}  m = {m}  ok={lhs <= m}  ratio={float(lhs/m):.4f}")
    # claimed shortcut 7.1*27*16*54.01*6900
    print(f"  7.1*27*16*54.01*6900 = {7.1*27*16*54.01*6900:.6e} < m: {7.1*27*16*54.01*6900 < m}")
    # unit-case first test with q = p < 162, D = 27, |t| < 800
    print(f"  unit r<=81: 7.1*800*161*729 = {7.1*800*161*729:.6e} <= m: {7.1*800*161*729 <= m}")
    # section 4, G = 27: 7.1*27*16*53*235
    print(f"  G=27: 7.1*27*16*53*235 = {7.1*27*16*53*235:.6e} < m: {7.1*27*16*53*235 < m}")
    # window: 2m/27 + 2q <= E - 6, q < 54*729
    print(f"  two centres fit: {2*m//27 + 1 + 2*54*729 <= E - 6}")
    # nice-word lengths: E - 1 + m/9 + 4 < L
    L = -(-b // 5)
    print(f"  both lengths >= E: (E-1)+(m//9+4) < L : {(E-1) + m//9 + 4 < L};  m/27+4 < E: {m//27+4 < E}")
    # inactive j bound
    th = (Fr(1, 27) - Fr(53 * 235, m)) / 53
    print(f"  inactive theta >= {float(th):.6f} (>.00069: {th > Fr(69,100000)})")

print("== section 3 numerics (sin bounds), at m = 3^19 ==")
m = 3**19; b = m + 1
c = 0.04439 * 3.14
for r, g, lab in ((81, .0642, "unit 800"), (729, .0214, "nonunit 6900")):
    print(f"  {lab}: r^(3/4)/(.04439*3.14*sqrt(g)) = {r**0.75/(c*sqrt(g)):.2f}")
print(f"  B_T(243)~1/sqrt(243) = {1/sqrt(243):.6f}; 1/sqrt(2187) = {1/sqrt(2187):.6f}; 1/sqrt(3^11) = {1/sqrt(3**11):.6f}; 1/sqrt(3^10)={1/sqrt(3**10):.6f}")
T = 0.04439 * m
for K, g, cg, lab in ((3**10, 1, 3, "d=1"), (27 * 3**10, 9, 1, "d=27")):
    print(f"  Lemma 9 mass {lab}: {2*cg*(g + K/T)*b/m - 0.5:.4f}")
print(f"  unit cost: {5.51*.0642 + 45.1*.00238:.5f}  -> D_T >= {0.5 - (5.51*.0642 + 45.1*.00238):.4f}")
print(f"  |Z|_m from D_T>=.038: {1/(3.14*0.04439*sqrt(.038)):.2f}")
print(f"  nonunit cost: {17.57*(.0214-.00238) + 45.1*.00238:.5f}")
print(f"  .45+53*.00094 = {.45+53*.00094:.5f};  |jZ|_m bound {1/(3.14*0.04439*sqrt(.00094)):.2f}")
print(f"  1/(3.14*.04439) = {1/(3.14*.04439):.4f};  .45+1.65*(7.18/45)^2 = {.45+1.65*(7.18/45)**2:.5f}; sum i^-2 to 53 = {sum(1/i/i for i in range(1,54)):.4f}")
print(f"  r<=3^9 bound: {3**13.5/((0.04439*m*2/(54*17))**2):.3e};  .0042*45.1 = {.0042*45.1:.4f}")

print("== section 4 table (own) ==")
def f(z):
    z = abs(z)
    return 0.0 if z >= 2 else (2 - z + sin(pi * z) / pi) / 4
mm = 3**19
table = []
closest = []
for G in (1, 3, 9):
    for q in range(1, 2 * G):
        if q % 3 == 0:
            continue
        for t in range(1, 15):
            if t % 3 == 0 or gcd(q, t) != 1:
                continue
            s = 0.0
            i = 1
            while i * q < 2 * G:
                w = min(1.0, (7.18 * G / (27 * i * t)) ** 2)
                s += w * (2 * f(i * q / G) + 2 / mm)
                i += 1
            closest.append((abs(s - 0.3), G, q, t, s))
            if s >= 0.3:
                table.append((G, q, t))
closest.sort()
print("  retained:", table)
print("  closest to .3:", [(G, q, t, round(s, 6)) for _, G, q, t, s in closest[:5]])
claimed = {(3, 1, 1), (3, 2, 1), (9, 1, 1), (9, 1, 2), (9, 1, 4), (9, 1, 5), (9, 2, 1), (9, 2, 5), (9, 4, 1),
           (9, 5, 1), (9, 5, 2), (9, 5, 4), (9, 7, 1), (9, 7, 2), (9, 8, 1), (9, 10, 1)}
print("  equals PROOF table:", set(table) == claimed, " missing:", claimed - set(table), " extra:", set(table) - claimed)

S = set()
for G, q, t in table:
    for sg in (1, -1):
        S.add((pow(q, -1, 243) * sg * t) % 243)
Sp = sorted(min(x, 243 - x) for x in S)
print("  S (as +-) =", sorted(set(Sp)), " size", len(S))
claimedS = {1, 2, 4, 5, 35, 49, 61, 73, 91, 97, 98, 104, 119, 121}
print("  equals PROOF S:", set(Sp) == claimedS)

print("== section 5 local test, directly mod 243 ==")
roots81 = sorted({A % 81 for A in range(243) if A % 3 and pow(A, 3, 243) in S})
print("  roots mod 81:", roots81)
cnt_pairs = 0; pass7 = []; pass_all = []
for A in range(243):
    if A % 3 == 0 or pow(A, 3, 243) not in S:
        continue
    for C in range(243):
        if C % 3 == 0 or pow(C, 3, 243) not in S:
            continue
        if (A - C) % 3 or (A - C) % 9 == 0:
            continue
        cnt_pairs += 1
        z7 = ((3 * C - 2 * A) * A * A) % 243
        z1 = ((3 * A - 2 * C) * C * C) % 243
        if z7 in S:
            pass7.append((A, C))
            if z1 in S:
                pass_all.append((A, C))
print(f"  pairs mod 243 (A,C) agreeing mod 3, differing mod 9: {cnt_pairs} (= {cnt_pairs/9} pairs mod 81)")
print(f"  pass Z7: {len(pass7)} (mod 81 classes: {len({(A%81,C%81) for A,C in pass7})})")
print(f"  pass Z7 and Z1: {len(pass_all)}  {pass_all[:10]}")
# also Z1 alone
p1 = 0
for A in range(81):
    for C in range(81):
        if A % 3 and C % 3 and pow(A,3,243) in S and pow(C,3,243) in S and (A-C)%3==0 and (A-C)%9:
            if ((3*A-2*C)*C*C) % 243 in S: p1 += 1
print("  pass Z1 alone (mod 81 pairs):", p1)
# dependence on residues mod 81 only
ok = all(((3*C-2*A)*A*A - (3*(C+81*k)-2*(A+81*l))*(A+81*l)**2) % 243 == 0
         for A in range(81) for C in range(81) for k in range(3) for l in range(3))
print("  Z7 mod 243 depends on (A,C) mod 81 only:", ok)

print("== positive control trace: c = 2m/3+3, C = 2*3^(e-2)+1 ==")
for e in (19, 20):
    m = 3**e
    C = 2 * 3**(e - 2) + 1
    Z = C**3
    # r=1 frequency j = 9
    j = 9
    print(f"  e={e}: C mod 81 = {C%81}, C^3 mod m = {Z%m} (2m/3+1 = {2*m//3+1}), |9Z|_m = {min((9*Z)%m, m-(9*Z)%m)}, C^3 mod 243 in S: {Z%243 in S}")
    cand = [A for A in range(81) if A % 3 == C % 3 and (A - C) % 9 and pow(A, 3, 243) in S]
    res = []
    for A in cand:
        z7 = ((3*C-2*A)*A*A) % 243; z1 = ((3*A-2*C)*C*C) % 243
        res.append((A, z7 in S, z1 in S))
    print("   partner A mod 81, (Z7 in S, Z1 in S):", res)
