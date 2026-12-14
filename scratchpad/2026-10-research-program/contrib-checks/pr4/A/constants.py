"""Referee A (PR4): own audit of the constant hierarchy of PROOF.md, exact arithmetic.
A bound c*T^e is a pair (c, e) with Fraction exponent; T >= 10^100 and L0 <= T^(1/6)/1000.
leq(c1,e1,c2,e2) proves c1 T^e1 <= c2 T^e2 for all T >= 10^100 (needs e1 <= e2)."""
from fractions import Fraction as F
from math import log10, log2

T0 = 10**100
n = 0


def leq(name, c1, e1, c2, e2):
    global n
    e1, e2 = F(e1), F(e2)
    assert e1 <= e2, name
    # c1 T^e1 <= c2 T^e2  <=>  c1/c2 <= T^(e2-e1); enough at T = T0 since right side grows
    lhs = F(c1) / F(c2)
    gap = e2 - e1
    # T0^gap = 10^(100*gap) ; compare lhs <= 10^(100*gap) exactly via integers
    k = 100 * gap
    num, den = lhs.numerator, lhs.denominator
    # num/den <= 10^(k)  <=> num^q <= den^q * 10^p  with k = p/q
    p, q = k.numerator, k.denominator
    digits_up = len(str(num)) - len(str(den)) + 1      # >= log10(num/den)
    if k >= digits_up:
        ok = True
    else:
        ok = num**q <= den**q * 10**p if p >= 0 else num**q * 10**(-p) <= den**q
    assert ok, (name, c1, e1, c2, e2)
    n += 1
    return True


# L0 = 10 + log2(b) <= T^(1/6)/1000, i.e. L0 = (1/1000, 1/6) as an upper bound
L0 = (F(1, 1000), F(1, 6))
# (C0) t >= 100: 10^6 L0^2 <= T^(1/3).  L0 <= 10 + log2(2*10^(10^7 (t+1))) <= 10^8 t ; 10^22 t^2 <= 10^(t/3)
assert 10 + 1 + 3.3219281 * 10**7 * 101 <= 10**8 * 100
assert 10**22 * 100**2 <= 10**(100 // 3)  # 10^26 <= 10^33
assert all(10**22 * t * t <= 10**(t // 3) for t in range(100, 2000))
# monotone beyond: ratio ((t+3)/t)^2 < 10 per +3 in t

# --- section 3 with generic A >= T (exponent unit: powers of A, A >= T so T-bounds in A are valid)
# (C2) 20 L0 (A^-3/2 + 2A^3/m) < 1/(4A); m >= G^2 A^16 >= A^16
leq('C2a', 20 * L0[0], L0[1] - F(3, 2), F(1, 8), -1)
leq('C2b', 40 * L0[0], L0[1] + 3 - 16, F(1, 8), -1)
# (C3) A^6 (4/A^8 + 12 L0 G/m) < 1/(4A); G/m <= 1/(G A^16) <= A^-16
leq('C3a', 4, 6 - 8, F(1, 8), -1)
leq('C3b', 12 * L0[0], 6 + L0[1] - 16, F(1, 8), -1)
# (C1) sum |c_j| <= 1 + sum_{j>=1} 2/(2j-1) over j<=M/2: <= 3 + ln(M) <= 3 + 3 ln m <= 20 L0  (ln m <= 0.7 log2 m)
assert 3 * 0.6932 < 20
# (C4) uniqueness 2 A^8/m < 1/(G A^3)^2  <=>  2 G^2 A^14 < m, with m >= G^2 A^16
leq('C4', 2, 14, 1, 16)
# (C5) e0 != 0: 4 G^2 A^11 < m
leq('C5', 4, 11, 1, 16)
# (C6) |e0| <= 2 A r <= 2 G A^4 <= G A^5 ; (C7) 2|p| <= 4 G A^11 <= G A^12 ; |z| <= (b/m)(A^8+1/2) <= 2A^8
leq('C6', 2, 4, 1, 5); leq('C7', 4, 11, 1, 12)
# --- section 4 in powers of H (H >= T): A=H^41, G=H, K=H^13; m >= H^850
A, G, K = 41, 1, 13
leq('4:size', 1, 2 * G + 16 * A, 1, 850)          # G^2 A^16 <= m
leq('4:align', 4, K + G + 12 * A, 1, 850)          # 4 K G A^12 < m
leq('4:cut', 20, -41, 1, -40)                 # |f^|/20 >= H^-40/20 >= H^-41 = 1/A  (20 H^-41 <= H^-40)
leq('4:16blocks', 5, -42, 1, -40)                  # (|f^|-H^-42)/16 >= |f^|/20 iff |f^| >= H^-42/5
r, z = G + 3 * A, 8 * A                            # r <= G A^3, |z| <= 2 A^8
assert (r, z) == (124, 328)
leq('4:relation', 8, 4 * r + z, 1, 850)            # 4 * 2H^328 * (H^124)^4 < b
leq('4:unique-h0', 4, z + r + 7, 1, 850)
leq('4:h0-cut', 2000, -1, 1, 0)                    # 1/(2000H) >= H^-2  (2000 <= H)
leq('4:h0-size', 1, 2 + 16 * 2, 1, 850)            # A=H^2, G=H: G^2 A^16 = H^34
leq('4:PP2', 2, -F(39, 2), 1, -18)                 # (H+2) H^-19.5 <= H^-18 (H+2 <= 2H)
leq('4:D', 80, 14, 1, 16)                          # ||D||^2 <= 80 H^14 <= H^16
leq('4:LG', 3, -18 + 1, 1, -3)                     # (1+2H) H^-18 <= 3H^-17 <= H^-3
leq('4:final', 12, -10, 1, -9)                     # 6 H^-10 < (1/2) H^-9
# --- section 5.1, H = T
leq('5.1:forcing', 2500 * 100 * L0[0]**2, 2 * L0[1], 1, 1)   # 50*50*100 L0^2 <= T
leq('5.1:gcd', 2 * 40**2, 0, 1, 1)
leq('5.1:tau', 2, 6, 1, 13)
leq('5.1:omit', 12 + 1, -43, 1, -42)               # (12w+53)/b <= 12 T^-43 + 53/b
leq('5.1:W', 1 + 700 * L0[0]**2, 2 * L0[1], 1, 1)
leq('5.1:m', 1, 850, 1, 10**7)
# --- section 5.2 exponent ledger (my own recomputation)
leq('5.2:forcing', 50 * 5 * 100 * L0[0]**2, 43 + 2 * L0[1], 1, 44)
Gc = 87; A = 44
q0, v0 = Gc + 12 * A, Gc + 5 * A
q, V = 2 * q0, q0 + v0
g = 3 * V                              # 35 T^(3V) <= T^(3V+1)
G7 = g + 1
r7, K7 = G7 + 12 * A, G7 + 5 * A
B = q + r7 + 1                          # 3 q r <= T^(q+r+1)
C = max(q + K7, r7 + V) + 1             # q K + 2 r V <= 3 T^max <= T^(max+1)
D = 2 * B + V
Z = r7 + B + V + 1
E = max(Z + V, q + 2 * C, B + V + C) + 1   # times 64
print('ledger', dict(q0=q0, v0=v0, q=q, V=V, gcd=g, G=G7, r=r7, K=K7, B=B, C=C, D=D, Z=Z, E=E))
leq('5.2:size1', 1, 2 * Gc + 16 * A, 1, 10**7)
leq('5.2:size2', 1, 2 * G7 + 16 * A, 1, 10**7)
leq('5.2:end', 1, D + Gc, 1, 10**7)
H = 10000
leq('5.2:D<=H^13', 1, D, 1, 13 * H)
leq('5.2:E<=H^13', 64, E - 1, 1, 13 * H)
leq('5.2:gcd<=H', 64, E - 1, 1, H)
leq('5.2:W', 100 * L0[0]**2 * 11, D + 2 * L0[1], F(1, 2), H)
leq('5.2:m>=H^850', 1, 850 * H, 1, 10**7)
print('all', n, 'comparisons hold for T >= 10^100')
# binding: m >= H^850 = T^(8.5e6) against m >= T^(10^7): slack factor 10^7/8.5e6
# threshold of the argument with the text's own requirement 10^6 L0^2 <= T^(1/3) and optimal real T:
def ok(x, need=lambda L: 3 * (6 + 2 * log10(L))):
    L = 10 + 3.32193 * x + 1
    return x >= 850 * H * need(L)
lo, hi = 1e6, 1e10
for _ in range(200):
    mid = (lo + hi) / 2
    lo, hi = (lo, mid) if ok(mid) else (mid, hi)
print('threshold log10 m (text requirement 10^6 L0^2 <= T^(1/3), T free):', round(hi / 1e8, 4), 'e8')
need2 = lambda L: log10(2.5e5) + 2 * log10(L)
lo, hi = 1e6, 1e10
for _ in range(200):
    mid = (lo + hi) / 2
    lo, hi = (lo, mid) if ok(mid, need2) else (mid, hi)
print('threshold log10 m (only the L0 uses: T >= 2.5e5 L0^2, also needs T >= 10^100?):', round(hi / 1e8, 4), 'e8')
