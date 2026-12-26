# PR 180 referee A: the exponent ledger in exact arithmetic (written from the text, not from check.py).
# Exponents are of u, with b = u^H0, H0 = 48000, u >= 2^40. A line "u^k <= b^e" is checked as k <= H0*e - slack,
# slack in u-exponents absorbing the explicit constant c via c <= 2^(40*slack) (i.e. c <= u^slack).
from fractions import Fraction as F
import math
H0 = 48000
LOGU = 40  # log2 u >= 40
rows = []
def ok(tag, lhs, rhs, note=""):
    lhs, rhs = F(lhs), F(rhs)
    rows.append((tag, lhs, rhs, rhs - lhs, note))
    assert lhs <= rhs, (tag, lhs, rhs)
def cu(c):  # slack s with c <= 2^bitlen(c) <= u^s for u >= 2^40 (exact, integer c)
    return F(int(c).bit_length(), LOGU) if c > 1 else F(0)
# Removing (A)
ok("A: 17*96000 <= 2^32", 17 * 96000, 2**32)
ok("A: 96000*17 <= 2^21 (actual need: b >= 2^(1632000*2^96000))", 17 * 96000, 2**21)
ok("A: u>=2^40 needs log2 b >= 1920000 <= 2^96032 (trivially)", 40 * H0, 2**64)
ok("A: 96000(j+1) <= 2^17 * 2^j at j=0", 96000, 2**17)
ok("A: (b-1)B/b^(1/3) <= b^(2/3+7) <= b^8 (exponent)", F(2, 3) + 7, 8)
ok("A: b0^8 = 2^(2^96035): 8*2^96032 exponent of 2", 3 + 96032, 96035)
# §1 (2)
ok("(2): 2*3^w*tau^2 <= 2u^4 <= u^5", 2 * 1, 2**40)  # 3^w <= u^(log2 3) <= u^2, tau <= u
ok("(2) s=1: 6u^4 b <= u^5 b", 6, 2**40)
ok("(2) s=1 rotation: 4 + 72u <= u^5 (as numbers at u=2^40)", 4 + 72 * 2**40, 2**200)
# §2 (3)
ok("C <= w 4^w <= u^3 (w <= log2 u <= u)", 2, 3)
ok("J0: B >= 6C (exp: 3+cu(6) <= 2*H0)", 3 + cu(6), 2 * H0)
pi2_hi = F(98697, 10000)  # pi^2 < 9.8697
ok("Fejer term1: 1.5*pi^2 <= 18", F(3, 2) * pi2_hi, 18)
ok("Fejer term2: pi^2 <= 12 (bB/sqrt q <= sqrt(3bBM) then 12u*sqrt(3bBM))", pi2_hi, 12)
ok("Fejer term3: (pi^4 sqrt2/8)^2 <= 24^2", (pi2_hi**2 / 8)**2 * 2, 24**2)
ok("Z <= u^10 (sum <= u^5 sqrt(bBM)): 18u^3 b + 21u sqrt(..) + 24 sqrt(..) <= u^5 sqrt(bBM), b <= sqrt(bB)", 3 + cu(18 + 21 + 24), 5)
for s in range(2, 8):
    ok(f"s={s}: m>=6Q: 10+cu(6)+H0*3/2 < H0*(s+1/4)", 10 + cu(6) + F(3, 2) * H0, H0 * (s + F(1, 4)))
    ok(f"s={s}: QD <= 6u^10 b^(9/4) <= bB", 10 + cu(6) + F(9, 4) * H0, H0 * (s + 1))
    ok(f"s={s}: 8u^6 b^(7/4) < b^(1/4)B", 6 + cu(8) + F(7, 4) * H0, H0 * (s + F(1, 4)))
    tex = 2 + 10 * (F(3, 2) - F(1, s + 1)) + cu(18)
    ok(f"s={s}: T u-exponent {float(tex):.3f} <= 18", tex, 18)
    bex = 1 + 2 * (2 - F(3, 2 * (s + 1))) - s  # bT^2/B in b-exponent beyond u^36
    ok(f"s={s}: bT^2/B <= u^36 B (b-exp {bex} <= {s})", bex, s)
    ok(f"s={s}: m <= u^5(2+u^36)B <= u^42 B < b^(1/4)B", 42, H0 / 4)
    kex = 5 + H0 * (F(5, 6) - F(s, 2) + F(1, 36))
    ok(f"s={s}: k/m term u^5 b^(5/6-s/2+1/36) exponent {float(kex):.1f} < -1", kex, -1)
ok("(5) first: 6u^27 b^(49/108-1/2) <= u^-501", 27 + cu(6) + H0 * (F(49, 108) - F(1, 2)), -501)
ok("(5) second: 6u^7 b^((49/36-3/2)/3)", 7 + cu(6) + H0 * (F(49, 36) - F(3, 2)) / 3, -501)
ok("(5) 2b^(-1/72)", cu(2) - F(H0, 72), -501)
ok("(5) 20 mu <= 20 b^(-1/12)", cu(20) - F(H0, 12), -501)
ok("(4) middle constant 2*6^(1/3) <= 4", 2**3 * 6, 4**3)
ok("(6) 2*3^(1/3) <= 3", 8 * 3, 27)
ok("(6) eps R <= u^24 b^(-1/2) <= 1/24", 24 + cu(24), H0 / 2)
ok("(6) covered: 12u^16 * u^-500 + 10u^16 mu < 1", 16 + cu(22) - 500, 0)
ok("W=8*2^w <= u^2", cu(8) + 1, 2)
ok("D1 = W*J1 <= u^2(u^10+1) <= u^13", 12 + cu(2), 13)
ok("weight i+j <= 2 D1 <= u^16", 13 + cu(2), 16)
ok("K1 = 4 D1 <= u^14", 13 + cu(4), 14)
ok("cells 1+8K1/M <= 1+32u^13 <= u^15", 13 + cu(33), 15)
ok("determinant 4(K1/B)(B/(8K1)) = 1/2 < 1", F(1, 2), 1)
ok("span 2K1 b^(3/2)/B <= u^20 b^(-1/2)", 14 + cu(2), 20)
ok("sum: u^15 (mu + u^-500) < 1", 15 - 500, 0)
ok("2^w(1+m/W) < m/2: 2^w <= u < (3/8)*1000 b^(1/3)", 1, H0 / 3)
ok("Z <= 16*3 = 48", 16 * 3, 48)
ok("final (6): 3*(2*48)^(1/3)+1 <= 1000, i.e. 27*96 <= 999^3", 27 * 96, 999**3)
# §3
n0lo = F(H0, 3) - 6
ok("(8) a <= H0+5 gives n0 >= u^(H0/3-6)", 4 * F(H0, 3) - (H0 + 5) - 1, n0lo + 0)
ok("(10) 3840 <= u", 3840, 2**40)
for amax, j0 in [(H0 - 7, 0), (H0 + 5, 24)]:
    for j in (j0, j0 + 1, H0 - 1):
        beta = 4 * H0 - 3 * amax + 3 * j - 9
        ok(f"beta-(2j+2) > 0 at a={amax}, j={j}", 2 * j + 2, beta - F(1, 1000))
        ok(f"group: 2a-2H0-j+11 <= -3 at a={amax}, j={j}", 2 * amax - 2 * H0 - j + 11, -3)
ok("group: 4 <= u (u^a <= 4u^(a-3) impossible)", cu(4), 3)
ok("gap step: 24*3^(1/3) <= 36", 24**3 * 3, 36**3)
ok("gap step: 36/u^2*n + 122 < n/u (n >= u^(H0/3-6))", 1 + cu(244), n0lo)
for a in (F(2 * H0, 3) - 7, H0 + 5):
    ok(f"single group a={a}: 7a/3-13H0/9+7 + cu(47) < a", 7 * a / 3 - F(13 * H0, 9) + 7 + cu(47), a - 100)
    ok(f"single group a={a}: H0/2 < a-100", F(H0, 2), a - 100)
    ok(f"single group a={a}: 2a-7H0/6+6 < a-100", 2 * a - F(7 * H0, 6) + 6, a - 100)
ok("(11) eps R <= 2sqrt2/u^25 <= 1/24", cu(24 * 3), 25)
ok("(11) 3 b^(1/3) u^-8 + 20 < n/2 >= b^(1/3)u^-6/2", -8 + cu(8), -6)
ok("m' >= m/(3u^50) >= b/u^58 (a > H0-7)", 50 + 7 + cu(3), 58)
ok("4b^2/m' <= b u^59", 58 + cu(4), 59)
ok("bins (b u^59)/(b/u^24) = u^83 <= u^84", 83, 84)
ok("values per bin <= u^50+1 <= u^51", 50 + cu(2), 51)
ok("repeated d: m'/2 / u^(84+51) >= b/u^194", 58 + 84 + 51 + cu(2), 194)
ok("spread: 3(d/v)^(1/3)+10 < n/80: (59-82)/3 + cu(3*80*2) < -6", F(59 - 82, 3) + cu(480), -6)
ok("spread: b/sqrt d < sqrt b u^12 <= b/u^24", F(H0, 2) + 12, H0 - 24)
ok("16 cells det 4(2/b)(b/16) = 1/2", F(1, 2), 1)
ok("slope accuracy 4u^24/b^2 <= u^25/b^2", 24 + cu(4), 25)
ok("residues 2u^25+1 <= u^26", 25 + cu(3), 26)
ok("starts: 194+164+26 <= 385", 194 + 164 + 26, 385)
ok("w >= b/(6u^59) >= b/u^60", 59 + cu(6), 60)
# §4 interpolation lemma constants
for l in (1, 3):
    p = l * (l + 1) // 2
    ok(f"l={l}: (l+1)^2 2^(l+1) 8^p <= u^(p+1)", cu((l + 1)**2 * 2**(l + 1) * 8**p), p + 1)
    ok(f"l={l}: (l+1) 2^(l+1) 8^l <= u", cu((l + 1) * 2**(l + 1) * 8**l), 1)
    ok(f"l={l}: 8^p <= u^p", cu(8**p), p)
# two exact denominators
r, l, p = 447, 3, 6
ok("blocks: H/(3u^445) >= H/u^447 (385+60 = 445)", 385 + 60 + cu(3), 447)
ok("H/u^447 >= 16 (H >= b^(1/4)/2)", 447 + cu(32), H0 / 4)
ok("(13) l=3 r=447: 6*448+1 + cu(4) <= H0/4", p * (r + 1) + 1 + cu(4), F(H0, 4))
ok("D <= u^2688 <= u^2700", p * (r + 1), 2700)
e3 = p * (r + 1) + l * r + 1
ok(f"(14) i=3 exponent {e3}, times 8 (H^3 >= b^(3/4)/8) <= u^4100", e3 + cu(8), 4100)
ok("cubic: u^4100 b^(-7/4) < 1/b", 4100, F(3, 4) * H0)
ok("t <= b^(2/3) u^900 (2700/3)", F(2700, 3), 900)
ok("quadratic: 2*4*u^4030 b^(-3/2) <= u^4100 b^(-3/2)", e3 + cu(8), 4100)
ok("quadratic: u^4100 b^(-3/2) < b^(-4/3) u^(-1800) (5900 < 8000)", 4100 + 1800, F(H0, 6) - F(1, 1000))
ok("t^2 <= 3 D g_Y <= 3 u^(2688+82): t <= u^1392", F(2688 + 82, 2) + cu(3) / 2, 1392)
ok("t^2 <= 3 u^(2700+82) (with the stated D <= u^2700)", F(2700 + 82, 2) + cu(3) / 2, 1392)
ok("one residue: 385 + 1392 = 1777", 385 + 1392, 1777)
ok("blocks 2b/H': H'/(2u^1777) >= H'/u^1780", 1777 + cu(2), 1780)
ok("H'/u^1780 >= 16 (H' >= b^(9/10)/2)", 1780 + cu(32), F(9 * H0, 10))
ok("(13) l=1 r=1780: 1782 + cu(4) <= H0/10", 1 * 1781 + 1 + cu(4), F(H0, 10))
e1 = 1 * 1781 + 1 * 1780 + 1
ok(f"(14) i=1 exponent {e1}, times 2 <= u^3600", e1 + cu(2), 3600)
ok("residues 2u^3600 b^(1/10)+1 <= u^3601 b^(1/10)", 3600 + cu(3), 3601)
ok("columns per target 2sqrt(3u^1781) + u <= u^900", F(1781, 2) + cu(2 * 2 + 1), 900)
ok("n <= u^4501 b^(1/10) < b^(1/3)/u^6", 4501 + 6, F(7 * H0, 30) - F(1, 1000))
print(f"{len(rows)} ledger lines, all hold")
w = max(len(t) for t, *_ in rows)
for t, a, b_, m, note in rows:
    print(f"{t:<{w}} | {float(a):>12.4f} | {float(b_):>12.4f} | margin {float(m):.4f}")
