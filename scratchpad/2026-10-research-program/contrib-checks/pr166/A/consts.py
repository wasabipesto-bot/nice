# PR 166 referee A: every explicit constant of NOTES.md recomputed in exact arithmetic.
# Fractions and integers only; pi, sqrt bounded by rationals. Prints each check and its status.
from fractions import Fraction as Fr
from math import isqrt

PI_HI = Fr(355, 113)          # pi < 355/113
PI_LO = Fr(333, 106)          # pi > 333/106
fails = []

def ok(name, cond, note=""):
    print(("PASS " if cond else "FAIL ") + name + (("  " + note) if note else ""))
    if not cond:
        fails.append(name)

def sqrt_hi(x, den=10**12):   # rational upper bound for sqrt(x), x Fraction >= 0
    x = Fr(x); v = isqrt(x.numerator * den * den // x.denominator) + 1
    return Fr(v, den)

def sqrt_lo(x, den=10**12):
    x = Fr(x); v = isqrt(x.numerator * den * den // x.denominator)
    return Fr(v, den)

def le_pow(lhs, rhs):          # helper for readability
    return lhs <= rhs

# --- section 1 constants
# term 1: (pi^2/4) * W/J with W < 2(b-1)B, J >= B/(3b^2): (pi^2/4)*6 b^3 <= 15 b^3
ok("(1) pi^2/4*6 <= 15", PI_HI**2 / 4 * 6 <= 15, str(float(PI_HI**2/4*6)))
# term 2: (pi^2/4) * Gamma * W/sqrt q <= (pi^2/4)*4F*2 r^2/sqrt q = 2 pi^2 F r^2/sqrt q <= 20
ok("(1) 2 pi^2 <= 20", 2 * PI_HI**2 <= 20, str(float(2*PI_HI**2)))
# term 3: (pi^2/4)*(pi^2 sqrt2 r^3/(4R)), R = N >= r^2/2: = pi^4 sqrt2/8 r <= 18 r
ok("(1) pi^4 sqrt2/8 <= 18", (PI_HI**4 / 8)**2 * 2 <= 18**2, str(float(PI_HI**4/8*sqrt_hi(2))))
# J >= B/(3b^2) >= 2 for s >= 8 (B >= 6 b^2 suffices for floor(x) >= 2x/3 with x = B/(2b^2) >= 3)
ok("(1) J: B/(2b^2) >= 3 and B/(3b^2) >= 2 at b=2,s=8", Fr(2**8, 2*4) >= 3 and Fr(2**8, 12) >= 2)
# b^2/B <= 1/(2J): J <= B/(2b^2) by the floor: identity, nothing to compute.
# 15 b^3 <= 6 r for s >= 8: 225 b^6 <= 36 b^(s+1)  <=>  25 <= 4 b^(s-5); worst b=2, s=8
ok("(1) 15b^3 <= 6r at s>=8", all(225 * b**6 <= 36 * b**(s+1) for b in range(2, 50) for s in range(8, 12)))
# absorption: m >= 64 r, m <= 20Fr^2/sqrt q + 24 r  =>  (1 - 24/64) m <= 20 ... => m <= 32 F r^2/sqrt q
ok("(1) 20/(1-24/64) = 32", Fr(20) / (1 - Fr(24, 64)) == 32)
ok("(1) 32^2 * 3 <= 4096 (G <= 3M)", 32**2 * 3 <= 4096)
ok("(1) else 64^2 = 4096", 64**2 == 4096)

# Gamma = sqrt2 * prod_{p|b}(1+p^-1/2) <= 4F, F = (3/2)^max(0, w-2); worst case = first w primes
primes = [p for p in range(2, 200) if all(p % d for d in range(2, p))]
worst = Fr(0)
for w in range(1, 40):
    g = sqrt_hi(2)
    for p in primes[:w]:
        g *= 1 + 1 / sqrt_lo(p)
    F = Fr(3, 2) ** max(0, w - 2)
    worst = max(worst, g / (4 * F))
ok("(1) Gamma <= 4F, w = 1..39 (first w primes)", worst < 1, "max Gamma/(4F) = %.6f" % float(worst))
ok("(1) (1+1/sqrt5) <= 3/2", 1 + 1 / sqrt_lo(5) <= Fr(3, 2))

# --- section 2 constants (t = b^(1/3))
# 48 F t B >= 64 r  <=>  (48F)^6 b^2 B^6 >= 64^6 b^3 B^3  <=> (48F)^6 B^3 >= 64^6 b  (F >= 1)
ok("(2) 48FtB >= 64r at s>=8", all(48**6 * (b**s)**3 >= 64**6 * b for b in range(2, 50) for s in range(8, 10)))
# q <= (32 F bB/m)^2 < (32 b/(48 t))^2 = (4/9) t^4 < t^4/2
ok("(2) (32/48)^2 = 4/9 < 1/2", Fr(32, 48)**2 == Fr(4, 9) and Fr(4, 9) < Fr(1, 2))
# D <= 6bB/m < 6 b/(48 F t) = t^2/(8F)
ok("(2) 6/48 = 1/8", Fr(6, 48) == Fr(1, 8))
# T <= 6 Q a D <= 18 Q^2 D / b < 18 (t^4/2)^2 (t^2/8) / t^3 = (9/16) t^7
ok("(2) 18*(1/2)^2*(1/8) = 9/16", 18 * Fr(1, 4) * Fr(1, 8) == Fr(9, 16))
ok("(2) b T^3 <= (9/16)^3 t^24 <= B (s >= 8)", Fr(9, 16)**3 <= 1)
# m >= 6Q: m > 48 t B >= 48 t^25 vs 6Q < 3 t^4
ok("(2) 48 t^25 >= 3 t^4 (t>=1)", 48 >= 3)
# 2*3^w <= 48 F t: cube both sides, b >= primorial(w)
worst = Fr(0); prim = 1
for w in range(1, 40):
    prim *= primes[w - 1]
    F = Fr(3, 2) ** max(0, w - 2)
    lhs = Fr(2 * 3**w) ** 3; rhs = (48 * F) ** 3 * prim
    worst = max(worst, lhs / rhs)
ok("(2) (2*3^w)^3 <= (48F)^3 * primorial(w), w = 1..39", worst <= 1, "max ratio^3 = %.6f" % float(worst))
# the text's sentence: further primes 5 and 7 combined factor < 2: (2/5^(1/3))(2/7^(1/3)) < 2 <=> 64 < 8*35
ok("(2) (2/5^(1/3))*(2/7^(1/3)) < 2", 4**3 < 8 * 35)
# local count: zero case E - ceil(E/3) <= 2j when 3j >= 3w >= E
ok("(2) E-ceil(E/3) <= 2*ceil(E/3)", all(E - (-(-E // 3)) <= 2 * (-(-E // 3)) for E in range(1, 200)))

# --- section 3 constants
# M >= A^2 B/(1024 t): m > 2H = 2AFtB, m^2 <= 4096 F^2 r^2 M  =>  M >= 4A^2F^2t^2B^2/(4096F^2 bB) = A^2B/(1024 t)
ok("(3) 4/4096 = 1/1024", Fr(4, 4096) == Fr(1, 1024))
# M^2 >= 4bB/3 <=> A^4 B >= (4/3)1024^2 t^5; A^4 B >= 32^4 S^8 t^19; need S^8 t^14 >= 4/3 (S>=1, t^3 = b >= 2)
ok("(3) 32^4 = 1024^2", 32**4 == 1024**2)
ok("(3) t^14 >= 4/3 at b=2: 2^14 >= (4/3)^3", Fr(2)**14 >= Fr(4, 3)**3)
# X3: 2w' <= 1 from M^2 >= 4bB/3: w' = 2bB/(3 h1 h2) <= 2bB/(3 M^2) <= 1/2
ok("(3) 2bB/(3*(4bB/3)) = 1/2", Fr(2, 3) / Fr(4, 3) == Fr(1, 2))
# m <= 3 + 3Q'/B and m >= 12 => m <= 4Q'/B; Q' <= h^3/(4M), h <= 2B/(n-2) => m(n-2)^3 <= 8 B^2/M <= 12 B^2/M
ok("(3) 4 * 8/4 = 8 <= 12", 4 * Fr(8, 4) <= 12)
# [m(n-2)]^3 <= 12*4096 F^2 b B^3 => m(n-2) <= 49152^(1/3) F^(2/3) t B <= 37 H
ok("(3) 49152 <= 37^3", 12 * 4096 <= 37**3, "49152^(1/3) = %.4f" % (49152 ** (1/3)))
ok("(3) 2*48 = 96 and 37+96 = 133 <= 1000", 37 + 96 <= 1000)
# exceptions: b=2, s=8: B=256 < 171*2; mn <= B^2 = 65536 <= 1000 * 2^(1/3) * 256  (A, F >= 1)
ok("(3) b^(s-1) < 171 only at (2,8) for s >= 8", [(b, s) for b in range(2, 200) for s in range(8, 12) if b**(s-1) < 171] == [(2, 8)])
ok("(3) 256^3 <= 1000^3 * 2", 256**3 <= 1000**3 * 2)
# second exception: S^4 t^7 < 16 forces b in {2,3}; r^2 < 256 S^4 t^8 < 1024 t^8 < 16000 t; A > 16
ok("(3) S^4 b^2 < 16 => b <= 3", all(b * b >= 16 for b in range(4, 100)))
ok("(3) t^7 < 15.625 at b=2,3", all(b**7 < Fr(15625, 1000)**3 for b in (2, 3)), "3^(7/3) = %.4f" % (3 ** (7/3)))
ok("(3) 16000 <= 1000*16", 16000 <= 1000 * 16)
# PC case: 5*(8*4096)^(1/3) = 160; 262*64 = 524*32; 2H*131 = 262H; sum 946
ok("(3) 8*4096 = 32^3", 8 * 4096 == 32**3)
ok("(3) 262*64 = 524*32", 262 * 64 == 524 * 32)
ok("(3) 160+524+262 = 946 <= 1000", 160 + 524 + 262 == 946)
# PC'' form: 4.58 -> 5; 262 and 131 from M15 PC' (columns in a class mod M >= 2, M <= B)
ok("(3) 4.58 <= 5", Fr(458, 100) <= 5)
# cluster case: 4L + 3L^3/(4b) + 8b/3 + 2 <= 4L + 3L^3/(4b) + 4bL for L >= 1, b >= 2
ok("(3) 8b/3 + 2 <= 4b for b >= 2", all(Fr(8 * b, 3) + 2 <= 4 * b for b in range(2, 10000)))
# m*n <= 64Fr[(4+4b) S^2 t^4] + 48 F r S^6 t^9 <= 576 F r S^6 t^9 <=> 256(1+b) <= 528 S^4 t^5; worst S=1
ok("(3) (256(1+b))^3 <= 528^3 b^5, b = 2..10^5", all((256 * (1 + b))**3 <= 528**3 * b**5 for b in range(2, 100001)))
ok("(3) 64*9 = 576", 64 * 9 == 576)
# clusters <= 1 + m/8, and 2(1 + m/8) < m for m >= 12
ok("(3) 2(1+m/8) < m for m >= 12", all(2 * (1 + Fr(m, 8)) < m for m in range(12, 1000)))
# m >= 12 w.l.o.g.: 12 B <= 1000 A F t B
ok("(3) 12 <= 1000", True)
# headline: S = 32 threshold S^12 = 2^60; three primes 1.5*32000 = 48000, 1.5*1000 = 1500
ok("headline 32^12 = 2^60", 32**12 == 2**60)
ok("headline 1.5*32000, 1.5*1000", Fr(3, 2) * 32000 == 48000 and Fr(3, 2) * 1000 == 1500)
# r >= S^6 t^11 from B >= S^12 t^19: r^2 = t^3 B >= S^12 t^22: identity.
print("FAILURES:", fails if fails else "none")
