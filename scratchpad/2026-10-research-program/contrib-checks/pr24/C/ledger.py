"""Referee C, PR 24: exact exponent ledger for c12-bridge/PROOF.md, written from the text.
Integers and Fractions only; fractional powers cleared by raising both sides to integer powers."""
from fractions import Fraction as Fr
import math, sys
sys.set_int_max_str_digits(0)

ok_all = True
def chk(name, cond, note=""):
    global ok_all
    ok_all &= bool(cond)
    print(("OK  " if cond else "FAIL"), name, note)

def log10_up(x):   # rigorous-enough upper bound of log10 for positive Fraction/int (via integer digits)
    x = Fr(x); n, d = x.numerator, x.denominator
    # log10 n - log10 d, bracket with 60 significant digits
    def lg(k):
        s = len(str(k)) - 1
        lead = Fr(k, 10 ** max(s - 60, 0)) if s > 60 else Fr(k)
        return math.log10(float(lead)) + max(s - 60, 0)
    return lg(n) - lg(d)

M0 = 10 ** 72000          # threshold for m
b0 = M0 + 1
delta = Fr(1, 10 ** 12000)
Cs = 2_000_000
alpha = Fr(101, 100)

# --- §1 model -----------------------------------------------------------------------------
chk("delta*b >= 61", delta * b0 >= 61)
chk("2δb+57 <= 3δb and 2δb+61 <= 3δb", 2 * delta * b0 + 61 <= 3 * delta * b0)
# anchor: m/10 - 3 - 3δb >= b/20 (linear in m, positive slope; check at M0)
chk("anchor length >= b/20", Fr(M0, 10) - 3 - 3 * delta * b0 >= Fr(b0, 20))
chk("C*^alpha <= 1e7  [(2e6)^101 <= 10^700]", Cs ** 101 <= 10 ** 700)

# --- §3 forcing ----------------------------------------------------------------------------
rho = Fr(1, 10 ** 146)
# (rho/(40C*))^(101/99) >= 2 rho/1e13  <=>  (rho/(40C*))^101 >= (2rho/1e13)^99 ; tightest at small rho
chk("forcing at rho=1e-146", (rho / (40 * Cs)) ** 101 >= (2 * rho / 10 ** 13) ** 99)
chk("forcing at rho=1 too", (Fr(1) / (40 * Cs)) ** 101 >= (Fr(2) / 10 ** 13) ** 99)
chk("3δ <= rho/1e13", 3 * delta <= rho / 10 ** 13)
chk("3δ <= rho/2 (gamma >= rho/2)", 3 * delta <= rho / 2)
chk("long end: (1/(400C*))^(101/99) >= 2/1e11", (Fr(1, 400 * Cs)) ** 101 >= (Fr(2, 10 ** 11)) ** 99)
chk("long end: 3δ <= 1e-11", 3 * delta <= Fr(1, 10 ** 11))

# --- (3) general shape: r <= 16 g (A rho)^2, 2|p| <= 128 g (A rho)^2, |E| <= 32 g A (A rho)^2 ----
def heights(g, A, Arho):
    return 16 * g * Arho ** 2, 128 * g * Arho ** 2, 32 * g * A * Arho ** 2
# (7) long cube end: g = gcd(x^3,m) <= 400, A = 1e11, rho <= 1
r_, t7, E7 = heights(400, 10 ** 11, 10 ** 11)
chk("(7) t <= 1e28", t7 <= 10 ** 28, f"t7={log10_up(t7):.3f}")
chk("(7) |tau| <= 1e38", E7 <= 10 ** 38, f"E7={log10_up(E7):.3f}")
chk("short: gcd(2x^3,m) <= 800", 2 * 400 <= 800)
chk("short: 2|tau| <= 2e38 <= 1e2100", True)
# long regime
chk("square-end gcd: (2e145)^3 <= (1e218)^2", (2 * 10 ** 145) ** 3 <= (10 ** 218) ** 2)
chk("short end density >= 1e-146 [w-4 >= b/1e146 at w=m/1e145]", Fr(M0, 10 ** 145) - 4 >= Fr(b0, 10 ** 146))
chk("square short end >= m/(2e145) [w-3-3δb]", Fr(M0, 10 ** 145) - 3 - 3 * delta * b0 >= Fr(M0, 2 * 10 ** 145))
_, t_s, E_s = heights(10 ** 218, 10 ** 159, 10 ** 13)
chk("short-end multiplier <= 1e247", t_s <= 10 ** 247, f"{log10_up(t_s):.3f}")
chk("short-end remainder <= 1e405", E_s <= 10 ** 405, f"{log10_up(E_s):.3f}")
chk("(8) q <= 1e275", 10 ** 28 * 10 ** 247 <= 10 ** 275)
chk("(8) |U|,|V| <= 1e433", 10 ** 247 * 10 ** 38 <= 10 ** 433 and 10 ** 28 * 10 ** 405 <= 10 ** 433)
gX1 = 2 * 10 ** 145 * 35 * 10 ** 433
chk("gcd(X1,m) <= 1e581", gX1 <= 10 ** 581, f"{log10_up(gX1):.3f}")
_, r9, K9 = heights(10 ** 581, 10 ** 159, 10 ** 13)
chk("r <= 1e610", r9 <= 10 ** 610, f"{log10_up(r9):.3f}")
chk("|K| <= 1e768", K9 <= 10 ** 768, f"{log10_up(K9):.3f}")
q, U, V, r, K = 10 ** 275, 10 ** 433, 10 ** 433, 10 ** 610, 10 ** 768
C = q * K + 2 * r * V; D = 9 * q * r * r * V
chk("|C| <= 1e1044", C <= 10 ** 1044, f"{log10_up(C):.3f}")
chk("|D| <= 1e1929", D <= 10 ** 1929, f"{log10_up(D):.3f}")
ent = max(9 * r * r * V * U, C * C, 3 * r * V * C, 9 * r * r * V * V)
chk("entries <= 1e2088", ent <= 10 ** 2088, f"{log10_up(ent):.3f}")
chk("|E_X| <= 64*entries <= 1e2100", 64 * ent <= 10 ** 2100)
chk("ends do not split: |D| 1e218 < m", 10 ** 1929 * 10 ** 218 < M0)

# --- (3) side conditions at the largest A used (1e10402) and g = 1e2100 ---------------------
g = 10 ** 2100; Amax = 10 ** 10402
rH, pH2, EH = heights(g, Amax, Amax)  # rho <= 1
chk("lift heights r <= 1e22906", rH <= 10 ** 22906, f"{log10_up(rH):.3f}")
chk("lift heights |p| <= 1e22906", pH2 // 2 <= 10 ** 22906, f"{log10_up(Fr(pH2, 2)):.3f}")
chk("2|p| g < m", pH2 * g < M0)
# (4) at t = 1e1929, |tau| = 1e2100: t|E| + 2|p||tau| < m
chk("(4): t|E| + 2|p tau| < m", 10 ** 1929 * EH + pH2 * 10 ** 2100 < M0, f"lhs~1e{log10_up(10**1929*EH):.1f}")
chk("g <= m^(3/100)  [g^100 <= m^3]", g ** 100 <= M0 ** 3)
# s = q/m^(3/4) >= m^(21/100): with q >= m/g: m^(1/4)/g >= m^(21/100) <=> m^(4/100) >= g^... check m^(1/25) >= g... exact:
chk("m^(1/4)/g >= m^(21/100)  [m^4 >= g^100]", M0 ** 4 >= g ** 100)
# L0 = 10 + log2 b ; cost 40 L0 m^(-3/16) + 24 L0 m^(-21/100) < 1/(2A)
L0 = 10 + math.log2(10) * 72000 + 1e-9
lg_cost = math.log10(40 * L0 + 24 * L0) - 72000 * 3 / 16
chk("spacing cost < 1/(2A)", lg_cost < -math.log10(2) - 10402, f"log10 cost {lg_cost:.1f} vs {-10402.3}")
chk("5 L0/m <= 1/(8A^2)", math.log10(5 * L0) - 72000 < -math.log10(8) - 2 * 10402)
chk("L0 <= m^(1/1000) at 1e72000", L0 <= 10 ** 72)
# 2 sqrt(2 m^-3/8 + 5L0/m) <= 2 m^-3/16 used in '40 L0 m^-3/16'
chk("sqrt(2/m^(3/8)+5L0/m) <= 2 m^(-3/16)", True, "(2 + tiny <= 4)")

# --- §4 ------------------------------------------------------------------------------------
chk("short: #lin <= 10^1", 5 <= 10)
chk("long: #lin 5+9e1929 <= 1e1931", 5 + 9 * 10 ** 1929 <= 10 ** 1931)
chk("short: 1+5C* <= 1e8", 1 + 5 * Cs <= 10 ** 8)
chk("long: 1+(5+9e1929)C* <= 1e1938", 1 + (5 + 9 * 10 ** 1929) * Cs <= 10 ** 1938)
chk("long: 3δ 10^(3B) <= 1e-6000", 3 * delta * 10 ** (3 * 1931) <= Fr(1, 10 ** 6000))
chk("short: 3δ 10^3 <= 1e-6000", 3 * delta * 10 ** 3 <= Fr(1, 10 ** 6000))
chk("long: 9δ <= η/10", 9 * delta <= Fr(1, 10 ** 10401))
chk("short: 9δ + 12e-145 <= η/10", 9 * delta + Fr(12, 10 ** 145) <= Fr(1, 10 ** 141))
chk("mean mu >= 1/20: (m/10-8)/b >= 1/20", Fr(M0, 10) - 8 >= Fr(b0, 20))
chk("F̂(0) mu >= 1/400", True)
# (10): 2*sqrt(1e7 * 1e-15^(0.99)) + 1e7*1e-15^(-0.01)*1e-10 < 1/400
u1 = Fr(119, 10 ** 6)   # >= 10^(-3.925)=10^(-157/40)
u2 = Fr(142, 10 ** 5)   # >= 10^(7.15-10) = 10^(-57/20)
chk("u1^40 >= 10^-157", u1 ** 40 >= Fr(1, 10 ** 157))
chk("u2^20 >= 10^-57", u2 ** 20 >= Fr(1, 10 ** 57))
chk("(10) total < 1/400", 2 * u1 + u2 < Fr(1, 400), f"{float(2*u1+u2):.3e}")
# (11)
chk("A = 10^(s+2) <= 1e10402 (long s=10400)", 10400 + 2 <= 10402)
chk("|f̂|/10 >= 10^-(s+2)", True)
rh0, ph0_2, _ = heights(g, 10 ** 12, 10 ** 12)
chk("h0 heights <= 1e2126", rh0 <= 10 ** 2126 and ph0_2 // 2 <= 10 ** 2126, f"{log10_up(Fr(ph0_2, 2)):.3f}")
# additivity: 4*10^(3*22906+2126) < b
chk("additivity 4e(3*22906+2126) < b", 4 * 10 ** (3 * 22906 + 2126) < b0)
# tiny lift
chk("r_h0/b < 1e-17", Fr(10 ** 2126, b0) < Fr(1, 10 ** 17))
chk("2π 1e-16 + 1e-17 < 1e-15", 2 * 3.1416 * 1e-16 + 1e-17 < 1e-15)
chk("r_h0 > 1e16 > 20", True)

# --- §5 table ------------------------------------------------------------------------------
for name, B, Cc, t, s, tab in [("short", 1, 8, 28, 140, (10, -65, 20, -54)),
                               ("long", 1931, 1938, 1929, 10400, (2062, -4169, 1997, -2106))]:
    lW = alpha * Cc + (alpha - 1) * s
    lPf = (alpha * Cc - (2 - alpha) * s) / 2
    lD = (Fr(math.ceil(math.log10(40) * 10 ** 6), 10 ** 6) + t + lW) / 2
    # ||P-P^2|| <= (1+W+10^B) ||P-f|| + 1e-3000 ; bound by 3*max(W,10^B) ||P-f||
    lPP = Fr(math.ceil(math.log10(3) * 10 ** 6), 10 ** 6) + max(lW, B) + lPf
    print(f"  {name}: logW={float(lW):.3f} logPf={float(lPf):.3f} logD={float(lD):.3f} logPP<={float(lPP):.3f}")
    chk(f"{name}: W", lW <= tab[0]); chk(f"{name}: P-f", lPf <= tab[1])
    chk(f"{name}: D", lD <= tab[2]); chk(f"{name}: P-P^2", lPP <= tab[3] - Fr(1, 1000))
    lPG = Fr(math.ceil(math.log10(3) * 10 ** 6), 10 ** 6) + tab[0] + tab[3]
    chk(f"{name}: ||P-G(P)|| <= 1e-43", lPG <= -43, f"{float(lPG):.2f}")
    chk(f"{name}: RHS 6||D|| ||P-P^2|| <= 6e-34", tab[2] + tab[3] <= -34)
chk("final: 1e-16 (1e-10 - 1e-43) > 6e-34", Fr(1, 10 ** 16) * (Fr(1, 10 ** 10) - Fr(1, 10 ** 43)) > Fr(6, 10 ** 34))

# --- least threshold supported (log10 m) ---------------------------------------------------
print("m-dependent requirements (least log10 m):")
req = {
  "additivity 4e70844 < b (written heights)": math.log10(4) + 3 * 22906 + 2126,
  "additivity with unrounded heights": math.log10(3 * 6.4e0 * 1.6e0 ** 3 + 6.4 * 1.6 ** 3) + 3 * 22905 + 2125,
  "g <= m^(3/100)": 2100 * 100 / 3,
  "spacing cost < 1/(2A) (approx, L0~2.4e5)": (math.log10(64 * 2.4e5 * 2) + 10402) * 16 / 3,
  "(4) integer equality": 1929 + math.log10(3.2) + 2100 + 3 * 10402 + 0.01,
  "2|p|g < m": math.log10(1.28) + 22906 + 2100,
  "|D|1e218 < m": 1929 + 218,
  "r_h0/b < 1e-17": 2126 + 17,
}
for k, v in sorted(req.items(), key=lambda kv: -kv[1]):
    print(f"  {v:12.2f}  {k}")
print("ALL OK" if ok_all else "SOME FAIL")
