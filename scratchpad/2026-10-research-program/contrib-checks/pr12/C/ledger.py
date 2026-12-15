"""Referee C, PR 12: exact exponent ledger, written from the mathematics.

All large quantities are c * 10^x with integer c and rational x. A constraint "lhs <= m" (or an inequality
in m) is reduced to "log10 m >= t" with t a rational upper bound computed exactly; log10 of small integers is
bounded by exact integer powers (c^Q <= 10^P  =>  log10 c <= P/Q).
"""
from fractions import Fraction as Fr
import math

T = 10  # log10 of T = 10^10 -> exponents below are in units of log10
LT = Fr(10)


def log10_up(c, Q=10**4):
    """rational upper bound for log10(c), c positive integer, exact integer check."""
    if c <= 1:
        return Fr(0)
    P = math.ceil(Q * math.log10(c)) + 1
    assert pow(c, Q) <= 10 ** P
    return Fr(P, Q)


rows = []


def need(name, t):
    """record: the step holds whenever log10 m >= t."""
    rows.append((name, Fr(t)))


def section3(tag, G, A, K=None):
    """G, A, K given as log10 values (Fractions). Constraints of the frequency lemma as actually used."""
    # (C1) hypotheses G, A <= m^(1/12)
    need(f"{tag}: G<=m^(1/12)", 12 * G)
    need(f"{tag}: A<=m^(1/12) [stated hypothesis; used as (1/2)m^(-1/12) <= 1/(2A)]", 12 * A)
    # (C4) 2 m^(-4/5) <= 1/(4A):  m^(4/5) >= 8A
    need(f"{tag}: 2m^(-4/5)<=1/(4A)", Fr(5, 4) * (log10_up(8) + A))
    # (C5) 256 G^2 A^3 < m (e_0 nonzero)
    need(f"{tag}: 256G^2A^3<m", log10_up(256) + 2 * G + 3 * A + Fr(1, 10**6))
    if K is not None:
        need(f"{tag}: 300KGA^3<m", log10_up(300) + K + G + 3 * A + Fr(1, 10**6))
    # sharper real need, if the m^(-1/12) intermediate is bypassed: 100 L0 m^(-1/10) <= 1/(2A)
    # L0 = 10 + log2 b <= 10 + 3.33 log10 m + 1; handled at the end numerically (sharp column)


H2 = 2564 * LT  # log10 H in case 5.2
H1 = LT          # log10 H in case 5.1

# §3 uses
section3("5.1 forcing->(2)", G=Fr(3), A=Fr(13))
section3("5.2 ends", G=51 * LT, A=27 * LT)
section3("5.2 X_1", G=799 * LT, A=27 * LT)
for tag, H in (("§4 H=T", H1), ("§4 H=T^2564", H2)):
    section3(tag + " S-modes", G=H, A=H * Fr(242, 10), K=5 * H)
    section3(tag + " h0", G=H, A=H * Fr(14, 10))
    need(tag + ": 4H^225<b", log10_up(4) + 225 * H + Fr(1, 10**6))
    need(tag + ": stated m>=H^300", 300 * H)

# spacing / tail: 200 L0 < m^(1/60), with L0 = 10 + log2(b) <= 11 + log2(m) (m>=2).
# find least integer t with 200*(11 + t*log2(10)) < 10^(t/60): solve monotone.
def tail_ok(t):
    lhs = 200 * (11 + t * 3.3219280948873626 + 1e-9)
    return math.log10(lhs) < t / 60 - 1e-9
t = 1
while not tail_ok(t):
    t += 1
need("§3 tail 200L0<m^(1/60)", t)

# §5.2 misc
need("5.2: |D| T^51 < m", (2562 + 51) * LT + Fr(1, 10**6))
need("5.2: G^12 (G=T^799)", 12 * 799 * LT)

rows.sort(key=lambda r: -r[1])
print("Constraints on log10 m (largest first):")
for name, t in rows[:12]:
    print(f"  {float(t):>16,.3f}  {name}")
print()
THR = Fr(8_000_000)
top = rows[0]
print("binding (text as written):", top[0], "->", top[1])
print("margin at 10^8,000,000: log10(m / bound) =", THR - top[1])
used = [r for r in rows if "stated" not in r[0]]
print("binding among inequalities actually used:", used[0][0], "->", used[0][1])
print("margin at threshold for that one:", THR - used[0][1])

# Sharp version: the only real need behind A<=m^(1/12) is 100 L0 m^(-1/10) <= 1/(2A), i.e. m^(1/10) >= 200 L0 A
A = H2 * Fr(242, 10)
x = 10 * A  # m >= (200 L0)^10 A^10; L0 ~ 10 + 3.33*log10 m ~ 2.5e7 -> log10(200 L0) ~ 9.7
lm = float(x) + 10 * math.log10(200 * (11 + 3.33 * 7e6))
print("sharp (bypass m^(-1/12)): log10 m >~", f"{lm:,.1f}")

# delta ledger (delta = 10^-700000)
LD = Fr(-700_000)
print()
print("delta constraints (log10 of lhs, must be <= 0):")
H = H2
print("  3 H^3 delta <= H^-22 :", float(log10_up(3) + 3 * H + LD + 22 * H))
print("  9 delta <= H^-24/10  :", float(log10_up(90) + LD + 24 * H))
print("  3 delta <= 1/A (A=T^27):", float(log10_up(3) + LD + 27 * LT))
print("  largest admissible log10 delta from first:", float(-25 * H - log10_up(3)))
# H^(-0.178) < 19/400 for H >= T
print("  H^-0.178 < 19/400 at H=T:", 10 ** (-1.78) < 19 / 400)

# integer/constant checks from the text
C = 2_000_000
print()
print("2*6*403^2 =", 2 * 6 * 403 ** 2, "< C_*:", 2 * 6 * 403 ** 2 < C)
print("1+2/(r*-1) with r*=202/201:", 1 + 2 / (Fr(202, 201) - 1))
print("2/r* == 1+1/p*:", 2 / Fr(202, 201) == 1 + 1 / Fr(101, 100))
# forcing table: (gamma/(50 C*))^(101/99) >= 2/A
for gam_l10, A_l10 in ((-log10_up(50), Fr(13)), (-(25 * LT) - log10_up(5), 27 * LT)):
    lhs = (gam_l10 - log10_up(50) - log10_up(C)) * Fr(101, 99)
    print("forcing:", float(lhs), ">=", float(log10_up(2) - A_l10), lhs >= log10_up(2) - A_l10)
# 5.1 q, tau
q51 = 256 * 10 ** 3 * (10 ** 13) ** 3
print("5.1: q<=", q51, " 2*tau bound", 2 * 32 * 10 ** 3 * 10 ** 39, "<= H^5=1e50:", 2 * q51 <= 10 ** 50)
# 5.2 chain, in exponents of T (constants absorbed: each needs const <= T)
print("5.2 ends: 256*T^(51+81) <= T^133:", 256 <= 10 ** 10)
print("gcd(X1) bound 35*T^(2*266+266)=35T^798 <= T^799")
r = 799 + 81  # 256 G A^3 exponent
print("r,K <= 256 T^880 <= T^881; B'=3qr <= 3T^(266+881)=3T^1147<=T^1148")
Bp, Cc = 1148, 1148
D = 2 * Bp + 266
Z = 881 + Bp + 266
print("D exp", D, "(text 2562)  Z exp", Z, "+log 3 -> 2296 (text 2296)")
print("entries: ZU", Z + 1 + 266, "qC^2", 266 + 2 * Cc, "B'VC", Bp + 266 + Cc, "ZV", Z + 1 + 266)
print("E_X <= 64 T^2562 <= T^2563; H=T^2564; blocks 5+9T^2562; (5+9T^2562)C_* +1 <= T^2564:",
      (5 * 10 + 9) < 10 ** 20)
print("q,|tau| <= H^5 in 5.2: 2563 <= 5*2564")
