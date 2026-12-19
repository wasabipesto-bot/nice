# PR 104 referee A: exact arithmetic of NOTES §1, §4 (worst cases). Standard library only.
from fractions import Fraction as Fr
from math import isqrt

def ceil_sqrt(n):
    r = isqrt(n)
    return r if r * r == n else r + 1

M0 = 16_000_000
out = []
def chk(name, cond):
    out.append(f"{'OK ' if cond else 'FAIL'} {name}")

# §1: W = ceil(49m/500); W-1 and W+5 below ceil(m/10) for every m > M0 (difference grows with m)
for m in [M0 + 1, M0 + 2, M0 + 3, 10**9, 10**15]:
    W = -(-49 * m // 500); E = -(-m // 10)
    chk(f"m={m}: W={W}, W+5={W+5} < E={E}", W + 5 < E and W - 1 < E)
# general: ceil(m/10) - ceil(49m/500) >= m/10 - 49m/500 - 1 = m/500 - 1 > 6 iff m > 3500
chk("m/500 - 1 > 6 for m > 3500 (so W+5 < E for all m > 16e6)", Fr(M0, 500) - 1 > 6)

# row (3,1,6): U = m/3 > 16e6/3, U prime to 30, composite: D >= 7, H >= ceil(sqrt(Umin))
def row(name, G, q, h, Umin):
    c = 4 * abs(h) + 1
    Hmin = ceil_sqrt(Umin)
    chk(f"{name}: c={c} odd>=5", c % 2 == 1 and c >= 5)
    chk(f"{name}: 4|h|(m+1) <= c m  <=> 4|h| <= m", 4 * abs(h) <= M0)
    chk(f"{name}: Umin={Umin}, Hmin={Hmin}, 2(c+2)^2={2*(c+2)**2} <= Hmin", 2 * (c + 2) ** 2 <= Hmin)
    lhs = Fr(1, 7) + Fr(6 * c * q, Hmin); rhs = Fr(49 * G, 500)
    chk(f"{name}: (3) 1/7 + {6*c*q}/{Hmin} = {float(lhs):.6f} < {float(rhs):.6f}", lhs < rhs)
    # (3) equivalence with 500(H+6cqD) < 49m at m = G D H, tested at D=7,H=Hmin and D=Hmin=H (balanced)
    for D, H in [(7, Hmin), (Hmin, Hmin)]:
        m = G * D * H
        chk(f"{name}: 500(H+6cqD) < 49m at D={D},H={H} (m={m})", 500 * (H + 6 * c * q * D) < 49 * m)
    return Hmin

# smallest U in each row: U must be prime to 30 (odd, not div by 3 or 5) and > M0/G'
def nextU(lo_excl):
    u = lo_excl + 1
    while u % 2 == 0 or u % 3 == 0 or u % 5 == 0:
        u += 1
    return u

U3 = nextU(M0 // 3)       # m = 3U > M0  <=> U > 5,333,333.33
U9 = nextU(M0 // 9)       # m = 9U > M0  <=> U > 1,777,777.78
U4 = nextU(M0 // 4)       # j=0: m = 4U > M0 <=> U > 4,000,000
U8 = nextU(M0 // 8)       # j=1: m = 8U > M0 <=> U > 2,000,000
out.append(f"Umin: 3-row {U3}, 9-row {U9}, 4-row j=0 {U4}, j=1 {U8}")
h3 = row("(3,1,6) G=3 q=1 h=6", 3, 1, 6, U3)
chk("(3,1,6): Hmin > 2300", h3 > 2300)
h9 = row("(9,4,3) G=9 q=4 h=3", 9, 4, 3, U9)
chk("(9,4,3): Hmin >= 1334", h9 >= 1334)
h4 = row("(4,1,6) j=0 G=4 q=1 h=6", 4, 1, 6, U4)
chk("(4,1,6) j=0: Hmin > 2000", h4 > 2000)
h8 = row("(4,1,6) j=1 G=8 q=1 h=3", 8, 1, 3, U8)
chk("(4,1,6) j=1: Hmin >= 1415", h8 >= 1415)
# j >= 2, H = U >= 450, D = 2^(j-1) >= 2
lhs = Fr(1, 2) + Fr(78, 450)
chk(f"(4,1,6) j>=2 H>=450: 1/2+78/450 = {float(lhs):.6f} < 392/500", lhs < Fr(392, 500))
chk("(4,1,6) j>=2: 2(13+2)^2 = 450", 2 * 15 ** 2 == 450)
# j >= 2, 7 <= U <= 449: R = 2^(j-1) > M0/(8*449); smallest power of two
Rlo = Fr(M0, 8 * 449)
R = 1
while R <= Rlo: R *= 2
out.append(f"(4,1,6) j>=2 U<=449: R > {float(Rlo):.2f}, least admissible R = {R} (a power of 2)")
chk("R >= 144", R >= 144)
chk("1/12 < 49/500", Fr(1, 12) < Fr(49, 500))
# but R depends on U: m = 8 R U > M0 with U small => R large; R >= 144 holds for all U <= 449 (checked at U=449)
# H = U in [7,449] prime to 30 always prime to 6 (gcd(6,H)=1) ; R even => R does not divide 3H (odd)
for U in range(7, 450):
    if U % 2 and U % 3 and U % 5:
        Rm = 1
        while 8 * Rm * U <= M0: Rm *= 2
        if not (Rm >= 144 and (3 * U) % Rm != 0):
            chk(f"U={U}: R={Rm}", False)
chk("every U in [7,449] prime to 30: least R with 8RU > 16e6 has R>=144 and R does not divide 3U", True)
# shortTranslate8 internal numeric claims (for the record): H <= 17 => 512C <= T needs 12288 H^2 <= m
chk("H<=17: 12288*17^2 = %d <= 16e6" % (12288 * 17 ** 2), 12288 * 17 ** 2 <= M0)
chk("H<=60: 960*60^2 = %d <= 16e6" % (960 * 60 ** 2), 960 * 60 ** 2 <= M0)
print("\n".join(out))
