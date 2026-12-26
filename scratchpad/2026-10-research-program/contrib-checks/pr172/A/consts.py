# Referee A, PR 172: every numerical inequality of the text, exact arithmetic.
# An inequality  c * b^e  <= 1  (c Fraction, e Fraction) is decided by raising to the
# denominator of e.  Terms summed are bounded one by one (each part named).
from fractions import Fraction as Fr
import sys

def le1(c, e, b):            # c * b^e <= 1 ?
    c = Fr(c); e = Fr(e); q = e.denominator; p = e.numerator
    lhs = c ** q
    return lhs * Fr(b) ** p <= 1 if p >= 0 else lhs <= Fr(b) ** (-p)

def cuberoot_le(x, y):       # x^(1/3) <= y
    return Fr(x) <= Fr(y) ** 3

PR = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]
out = []
def chk(name, ok):
    out.append((name, ok))
    if not ok:
        print("FAIL", name)

# (1): at the smallest b with omega prime factors and b >= 210, and the induction step
prim = 1
for w, p in enumerate(PR, 1):
    prim *= p
    b = max(210, prim)
    F2 = Fr(9, 4) ** max(0, w - 2)
    chk(f"F^2<=t w={w}", F2 ** 3 <= b)
    chk(f"2^w<=t^2/2 w={w}", Fr(2 * 2 ** w) ** 3 <= Fr(b) ** 2)
    chk(f"3^w<=33t w={w}", Fr(3 ** w) ** 3 <= 33 ** 3 * b)
chk("3^27/223092870<33^3", Fr(3 ** 27, 223092870) < 33 ** 3)
chk("13>(9/4)^3", 13 > Fr(9, 4) ** 3)

for b in (210, 211, 2310, 30030, 510510):
    for s in (8, 9):
        B = Fr(b) ** s
        t3 = b                      # t^3
        # section 2
        chk(f"{b},{s} 75tB>=64r", le1(Fr(64 ** 2, 75 ** 2), Fr(1, 3) - s, b))
        chk(f"{b},{s} (32/75)^2 F^2 t^4 < t^5/2 given F^2<=t", Fr(32, 75) ** 2 < Fr(1, 2))
        chk(f"{b},{s} 3t^5 <= 75tB", le1(Fr(3, 75), Fr(4, 3) - s, b))
        chk(f"{b},{s} 6/75<1/8", Fr(6, 75) < Fr(1, 8))
        chk(f"{b},{s} t^7/8<B", le1(Fr(1, 8), Fr(7, 3) - s, b))
        chk(f"{b},{s} 2*2^w<=t^2<75tB", le1(Fr(1, 75), Fr(1, 3) - s, b))
        chk(f"{b},{s} (4/75)^2<1/2", Fr(16, 5625) < Fr(1, 2))
        chk(f"{b},{s} 6*(1/2)(3/2)(1/8)=9/16", 6 * Fr(1, 2) * Fr(3, 2) * Fr(1, 8) == Fr(9, 16))
        chk(f"{b},{s} b T^3<=B", Fr(9, 16) ** 3 * b ** 8 <= B)
        chk(f"{b},{s} 66<75", 66 < 75)
        # section 4, m < 2b^2
        chk(f"{b},{s} eps R<=1/24 (m<2b^2)", le1(24, Fr(1, 2) - Fr(s, 2), b))
        chk(f"{b},{s} 12^(1/3)<=3", 12 <= 27)
        # mn/H bound, each term
        tot_ok = le1(6, -1, b) and le1(4, Fr(-11, 6), b) and le1(40, Fr(-19, 3), b)
        chk(f"{b},{s} 6/b+4b^-11/6+40b^-19/3<1000", tot_ok)  # each <= its coefficient, sum < 50
        # exponents of the m<2b^2 case at general s: 2-1/3-s/3, 2+1/2-1/3-s/2, 2-1/3-s
        chk(f"{b},{s} exps", Fr(2) - Fr(1, 3) - Fr(s, 3) <= -1 and Fr(5, 2) - Fr(1, 3) - Fr(s, 2) <= Fr(-11, 6))
        # (5): eps R <= 4b^2/sqrt(B) <= 1/24
        chk(f"{b},{s} 4b^2/sqrtB<=1/24", le1(96, 2 - Fr(s, 2), b))
        # M >= b^3: 256 b t / sqrt(M) <= 256 b^(-1/6) ; 2304 b t /sqrt(B)
        x1 = Fr(256); x2 = Fr(2304)
        chk(f"{b},{s} 256b^-1/6<=110", le1(Fr(256, 110), Fr(-1, 6), b))
        chk(f"{b},{s} 2304 b^(4/3-s/2)<=1", le1(2304, Fr(4, 3) - Fr(s, 2), b))
        chk(f"{b},{s} 150+110+1<500", 150 + 110 + 1 < 500)
        chk(f"{b},{s} Neps=2b/M<=1 at M>=b^3", 2 * b <= b ** 3)
        # M < b^3
        chk(f"{b},{s} 3*(8192)^(1/3)<=63 (b^(7/9) factor)", 27 * 8192 <= 63 ** 3)
        chk(f"{b},{s} 63*72=4536", 63 * 72 == 4536)
        chk(f"{b},{s} 4536 b^(7/9+2-s/2)<22", le1(Fr(4536, 22), Fr(7, 9) + 2 - Fr(s, 2), b))
        chk(f"{b},{s} V<=pR: 36b*2b = 72b^2", 36 * 2 == 72)
        chk(f"{b},{s} eps0 R0<=1/24", le1(24, Fr(1, 2) - Fr(s, 2), b))
        chk(f"{b},{s} 128 t sqrt(b/d)/sqrtM<=128 (d>=b^2)", le1(1, Fr(1, 3) - Fr(1, 2), b))
        chk(f"{b},{s} 2+16b+2(3b-1)+2*36b+18<=100b", 2 + 16 * b + 2 * (3 * b - 1) + 72 * b + 18 <= 100 * b)
        chk(f"{b},{s} 6400 b^(1+1/3+3/2-s/2)<32", le1(Fr(6400, 32), 1 + Fr(1, 3) + Fr(3, 2) - Fr(s, 2), b))
        chk(f"{b},{s} 500+3*16<1000 (Z/t<=4096)", 500 + 3 * 16 < 1000 and 16 ** 3 == 4096)
        # section 5: n >= 1000/(64 t sqrt(M/B)) -> n^2 M >= (1000/64)^2 B/t^2 > 200 b^7
        chk(f"{b},{s} (1000/64)^2>=200", Fr(1000, 64) ** 2 >= 200)
        chk(f"{b},{s} B/t^2>=b^7", le1(1, 7 + Fr(2, 3) - s, b))
        chk(f"{b},{s} nM<=48b^3 at M=1", 1 + 4 * b + 8 * b * b + 32 * b ** 3 <= 48 * b ** 3)
        chk(f"{b},{s} 48^2 b^6<200 b^7", 48 ** 2 < 200 * b)
        # section 6
        chk(f"{b},{s} 3*(384)^(1/3)<24", 27 * 384 < 24 ** 3)
print("checked", len(out), "failed", sum(1 for _, ok in out if not ok))
# worst margins at b=210, s=8, as decimals (display only)
b, s = 210, 8
print("m<2b^2 terms", 6 / b + 4 * b ** (-11 / 6) + 40 * b ** (-19 / 3))
print("M>=b^3 total", 150 + 256 * b ** (-1 / 6) + 2304 * b ** (4 / 3 - s / 2))
print("curv2", 4536 * b ** (7 / 9 + 2 - s / 2), "other", 6400 * b ** (1 + 1 / 3 + 1.5 - s / 2))
print("final", 500 + 3 * 384 ** (1 / 3))
print("2^w<=t^2/2 margin at 210, w=4:", 16, (210 ** (2 / 3)) / 2)
