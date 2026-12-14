#!/usr/bin/env python3
"""Referee B, PR 12: independent re-derivation of the exponent/constant ledger.
Exact arithmetic only: every quantity is c * 10^e with c a positive Fraction, e a Fraction.
Written from PROOF.md's mathematics; no contributed code read or copied."""
from fractions import Fraction as F
import math, sys
sys.set_int_max_str_digits(0)

def lg_bounds(r, prec=1000):
    """rigorous lo<=log10(r)<=hi with denominator prec, r positive Fraction."""
    rp = r ** prec
    # find k with 10^k <= rp < 10^(k+1)
    num, den = rp.numerator, rp.denominator
    k = len(str(num)) - len(str(den))
    while F(10) ** k > rp: k -= 1
    while F(10) ** (k + 1) <= rp: k += 1
    return F(k, prec), F(k + 1, prec)

def le(c1, e1, c2, e2):
    """c1*10^e1 <= c2*10^e2 ?"""
    c1, e1, c2, e2 = F(c1), F(e1), F(c2), F(e2)
    d = e2 - e1
    r = c1 / c2
    lo, hi = lg_bounds(r)
    if hi <= d: return True
    if lo > d: return False
    p, q = d.numerator, d.denominator
    assert q * abs(p) < 10**6, "exact fallback too big"
    if p >= 0: return r ** q <= F(10) ** p
    return r ** q * F(10) ** (-p) <= 1

results = []
def chk(name, ok):
    results.append((name, ok)); print(("PASS " if ok else "FAIL ") + name)

T = F(10)            # exponent of T is 10
dexp = F(-700000)    # delta = 10^-700000
mexp = F(8000000)    # m >= 10^8e6 (b > m)
Cs = 2000000

# ---- section 1
chk("s1 delta*b >= 61", le(61, 0, 1, mexp + dexp))
chk("s1 3delta <= 1/40", le(3, dexp, F(1, 40), 0))
# ---- section 2
p_, r_ = F(101, 100), F(202, 201)
chk("s2 Young 2/r = 1+1/p", 2 / r_ == 1 + 1 / p_)
chk("s2 Holder conj of p* is 101", 1 / p_ + F(1, 101) == 1)
chk("s2 sum (1+|j|)^-r <= 1+2/(r-1) = 403", 1 + 2 / (r_ - 1) == 403)
chk("s2 envelope (pi+4)/2 <= 6 with pi<=22/7", (F(22, 7) + 4) / 2 <= 6)
chk("s2 2*6*403^2 < C*", 2 * 6 * 403**2 < Cs)
# forcing: (gamma/(50C*))^(101/99) >= 2/A  <=>  (gamma/(50C*))^101 >= (2/A)^99
for gam, Aexp, lab in [(F(1, 50), 13, "1/50,A=1e13"), (F(1, 5 * 10**250), 270, "1/(5T^25),A=T^27")]:
    lhs = (gam / (50 * Cs)) ** 101
    rhs = (F(2) / F(10) ** Aexp) ** 99
    chk("s2 forcing " + lab, lhs >= rhs)
    chk("s2 3delta<=1/A " + lab, le(3, dexp, 1, -Aexp))
# ---- section 3, as functions of m >= 10^8e6 with G,A <= m^(1/12)
# 200*L0 < m^(1/60), L0 = 10+log2 b; b <= 2m; log2(b) <= 1 + log2(m) <= 1 + mexp*log2(10) ; log2(10) < 10/3
L0max = 10 + 1 + mexp * F(10, 3) + 1
chk("s3 200 L0 < m^(1/60) at threshold", le(200 * L0max, 0, 1, mexp / 60))
chk("s3 2 < m^(1/60)", le(2, 0, 1, mexp / 60))
chk("s3 8 m^(1/12) <= m^(4/5)", le(8, mexp / 12, 1, mexp * F(4, 5)))
chk("s3 256 m^(5/12) < m", le(256, mexp * F(5, 12), 1, mexp))
# 1+4(1+ln M) <= 20 L0 with ln M = 3 ln m <= 3 ln2 log2 b, ln2 < 7/10
chk("s3 1+4(1+3*0.7*x) <= 20(10+x) all x>=0", 5 <= 200 and 4 * 3 * F(7, 10) <= 20)
chk("s3 4(1+3*0.7*x) <= 12(10+x)", 4 <= 120 and 4 * 3 * F(7, 10) <= 12)
# J = floor(m^(1/5)) term: J^-1/2 + 2J/m <= 2 m^(-1/10) (J>=m^(1/5)/2 suffices)
# (sqrt2 m^-1/10 + 2 m^-4/5 <= 2 m^-1/10 since 2m^-4/5 <= (2-1.4143) m^-1/10)
chk("s3 2m^-4/5 <= 0.585 m^-1/10", le(2, -mexp * F(4, 5), F(585, 1000), -mexp / 10))

# ---- section 4 at both H used
def sec4(He, tag):
    H = lambda k, c=1: (F(c), He * F(k))
    chk(f"s4[{tag}] H>=T", He >= 10)
    chk(f"s4[{tag}] m>=H^300", 300 * He <= mexp)
    chk(f"s4[{tag}] H^0.2>=16", le(16, 0, 1, He / 5))
    chk(f"s4[{tag}] A^12=H^290.4<=m", F(2904, 10) * He <= mexp)
    chk(f"s4[{tag}] 300 H^78.6 < m", le(300, He * F(786, 10), 1, mexp))
    chk(f"s4[{tag}] 16H^49.4<=H^50", le(16, He * F(494, 10), 1, He * 50))
    chk(f"s4[{tag}] 8H^24.2<=H^25", le(8, He * F(242, 10), 1, He * 25))
    chk(f"s4[{tag}] 4H^225 < b", le(4, He * 225, 1, mexp))
    chk(f"s4[{tag}] 19/400 >= H^-0.178", le(1, -He * F(178, 1000), F(19, 400), 0))
    chk(f"s4[{tag}] 1.01-1.2*.99 == -0.178", F(101, 100) - F(12, 10) * F(99, 100) == F(-178, 1000))
    chk(f"s4[{tag}] 1.01+24*.01 == 1.25 ; 1.01-24*.99 == -22.75", F(101,100)+24*F(1,100)==F(125,100) and F(101,100)-24*F(99,100)==F(-2275,100))
    chk(f"s4[{tag}] 40H^6.25<=H^8", le(40, He * F(625, 100), 1, He * 8))
    # 3H^(1.25-11.375)+H^-11 <= H^-10
    chk(f"s4[{tag}] 3H^-10.125 + H^-11 <= H^-10", le(3, He * F(-10125, 1000), F(1, 2), -He * 10) and le(1, -He * 11, F(1, 2), -He * 10))
    chk(f"s4[{tag}] (1+2H^1.25)H^-10 <= H^-8", le(3, He * F(125, 100) - He * 10, 1, -He * 8))
    chk(f"s4[{tag}] H^-8 <= H^-1.2/2", le(2, -He * 8, 1, -He * F(12, 10)))
    chk(f"s4[{tag}] H^-5.2/2 > 6H^-6", le(12, -He * 6, 1, -He * F(52, 10)) and not le(1, -He*F(52,10), 12, -He*6))
    chk(f"s4[{tag}] ||D||_2 <= H^4 then 6 H^4 H^-10 = 6H^-6 (identity)", True)

sec4(T, "H=T")
sec4(T * 2564, "H=T^2564")

# ---- 5.1  (H = T)
chk("5.1 gcd(x^3,m) <= 20^2 <= 10^3", 400 <= 1000)
chk("5.1 q=2|p| <= 256*1e3*1e39 <= H^5", 256 * 10**3 * 10**39 <= 10**50)
chk("5.1 2|tau| <= 64*1e42 <= H^5", 2 * 32 * 10**3 * 10**39 <= 10**50)
chk("5.1 800 <= H", 800 <= 10**10)
chk("5.1 1+5C* <= H", 1 + 5 * Cs <= 10**10)
chk("5.1 9delta + 12/T^25 <= T^-24/10", le(9, dexp, F(1, 20), -241) and le(12, -250, F(1, 20), -241))
chk("5.1 3H^3 delta <= H^-22 (H=T)", le(3, 30 + dexp, 1, -220))
chk("5.1 forcing A=1e13 <= m^(1/12), G=1e3", le(1, 13, 1, mexp / 12))
chk("5.1 gamma: (m/10-4-3delta b)/b >= 1/50 (m/b>=1-1e-6)", F(1, 10) * (1 - F(1, 10**6)) - F(1, 10**6) >= F(1, 50))
# ---- 5.2
chk("5.2 anchor: m/T^25 - 3 - 3delta b >= m/(2T^25)", le(1, -250, F(1, 2), 0) and le(3, dexp, F(1,4), -250))
chk("5.2 (2T^25)^2=4T^50 <= T^51", le(4, 500, 1, 510))
chk("5.2 256 T^132 <= T^133", le(256, 1320, 1, 1330))
chk("5.2 35 T^798 <= T^799 (V^2 (27U-8V): T^532 * 35 T^266)", le(35, 7980, 1, 7990))
chk("5.2 27^2 != 8^2 (both gcd bounds cannot vanish)", 27**2 - 8**2 == 665)
chk("5.2 256 T^880 <= T^881", le(256, 8800, 1, 8810))
chk("5.2 G=T^799: G^12 <= m", 12 * 7990 <= mexp)
chk("5.2 B'=3qr<=3T^1147<=T^1148", le(3, 11470, 1, 11480))
chk("5.2 C=qK+2rV<=3T^1147<=T^1148", le(3, 11470, 1, 11480))
chk("5.2 D=B'^2 V<=9T^2294*T^266=9T^2560<=T^2562", le(9, 25600, 1, 25620))
chk("5.2 Z=3rB'V<=9T^(881+1147+266)=9T^2294<=T^2296", 881 + 1147 + 266 == 2294 and le(9, 22940, 1, 22960))
chk("5.2 entries ZU,qC^2,B'VC,ZV <= 9T^2560 <= T^2562", le(9, 25600, 1, 25620))
chk("5.2 E_X <= 64 T^2562 <= T^2563", le(64, 25620, 1, 25630))
chk("5.2 |D| T^51 < m", le(1, 25620 + 510, 1, mexp))
chk("5.2 H=T^2564: H^300 = 10^7,692,000 <= m", 300 * 25640 == 7692000 and 7692000 <= mexp)
chk("5.2 #lin blocks 5+9T^2562 <= H", le(10, 25620, 1, 25640))
chk("5.2 1+(5+9T^2562)C* <= H", le(F(10) * 2 * 10**6 + 1, 25620, 1, 25640))
chk("5.2 9delta <= H^-24/10", le(9, dexp, F(1, 10), -24 * 25640))
chk("5.2 3H^3 delta <= H^-22", le(3, 3 * 25640 + dexp, 1, -22 * 25640))
chk("5.2 q=|D|<=T^2562<=H^5, |tau|=|E|<=T^2563<=H^5, gcd<=|E|<=H", 25620 <= 5 * 25640 and 25630 <= 25640)
chk("5.2 forcing gamma: m/T^25 positions -> 1/(5T^25)", le(F(1,2), -250, 1, -250) and le(4, -mexp, F(1, 10), -250) and le(3, dexp, F(1, 10), -250))
# margin of the threshold: largest needed is H^300
print("smallest threshold exponent implied by the ledger:", max(300 * 25640, 12 * 7990))
print("ALL PASS" if all(ok for _, ok in results) else "SOME FAIL", len(results))
