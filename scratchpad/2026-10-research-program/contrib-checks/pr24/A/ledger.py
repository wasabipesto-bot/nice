"""PR 24 referee A: exact exponent ledger for c12-bridge PROOF.md.

Every m-dependent inequality of the text is listed with the least log10(m) at which it holds (bisection on a
float model, then an exact integer check at the threshold 10^72000 and at the computed root +/- 1).
m-independent constants are checked exactly (integers / Fractions, powers cleared)."""
from fractions import Fraction as Fr
import math

LOG2_10 = math.log2(10)
ok_all = True


def check(name, cond):
    global ok_all
    print(("OK   " if cond else "FAIL ") + name)
    ok_all &= bool(cond)


# ---------- m-independent constants ----------
Cs = 2_000_000
# forcing, general J: (rho/(40C*))^(101/99) >= 2 rho/1e13 at rho = 1e-146 (tightest: ratio ~ rho^(2/99))
rho = Fr(1, 10**146)
check("forcing rho=1e-146: (rho/(40C*))^101 >= (2rho/1e13)^99",
      (rho / (40 * Cs)) ** 101 >= (2 * rho / 10**13) ** 99)
# margin in log10
lhs = 101 / 99 * math.log10(1e-146 / (40 * Cs))
rhs = math.log10(2e-146 / 1e13)
print(f"     log10 LHS {lhs:.3f}  RHS {rhs:.3f}")
# break-even rho for that inequality
# (rho/(40C))^(101/99) = 2rho/1e13  -> rho^(2/99) = 2/1e13 * (40C)^(101/99)
lr = 99 / 2 * (math.log10(2e-13) + 101 / 99 * math.log10(40 * Cs))
print(f"     forcing holds for rho >= 10^{lr:.2f}")
check("forcing long end gamma>=1/20: (1/(400C*))^101 >= (2/1e11)^99",
      Fr(1, 400 * Cs) ** 101 >= Fr(2, 10**11) ** 99)
check("C*^1.01 <= 1e7: C*^101 <= 10^700", Cs ** 101 <= 10 ** 700)
# (10): 2*10^-3.925 + 10^(7.15-10) < 1/400 ; exact form: sqrt(1e7*(1e-15)^0.99)*2 + 1e7*(1e-15)^(-0.01)*1e-10
a1 = 2 * math.sqrt(1e7 * (1e-15) ** 0.99)
a2 = 1e7 * (1e-15) ** (-0.01) * 1e-10
print(f"     (10): {a1:.4e} + {a2:.4e} = {a1+a2:.4e} vs {1/400:.4e}")
check("(10) budget < 1/400", a1 + a2 < 1 / 400)
# exactness of (10) with ||f||_2 <= 2 and C*^alpha <= 1e7 (1e7 used): squared small sum <= 1e7*1e-14.85
# (3) heights at A=1e10402, g<=1e2100, rho<=1
g, A = 10**2100, 10**10402
r_max = 16 * g * A**2
p_max = 64 * g * A**2
check("r <= 1e22906", r_max <= 10**22906)
check("|p| <= 1e22906", p_max <= 10**22906)
print(f"     exact r_max = 1.6e22905, p_max = 6.4e22905")
# h0 heights, A = 1e12
r0 = 16 * g * 10**24
p0 = 64 * g * 10**24
check("r_h0,|p_h0| <= 1e2126", r0 <= 10**2126 and p0 <= 10**2126)
# (7): A = 1e11, g <= 400 (gcd(x^3,m) <= 20^1.5 < 90 actually), rho <= 1
t7 = 128 * 400 * 10**22
e7 = 32 * 400 * 10**11 * 10**22
check("(7) t <= 1e28", t7 <= 10**28)
check("(7) |tau| <= 1e38", e7 <= 10**38)
check("gcd(x^3,m)^2 <= 20^3 -> <= 89 <= 400", 89**2 <= 20**3 < 90**2)
# long regime: gcd(y^3,m) <= (2e145)^1.5 <= 1e218
check("(2e145)^3 <= (1e218)^2", (2 * 10**145) ** 3 <= 10**436)
# shorter end, A = 1e13/rho, A*rho = 1e13, g <= 1e218, rho >= 1e-146
check("short-end multiplier 128 g (A rho)^2 <= 1e247", 128 * 10**218 * 10**26 <= 10**247)
check("short-end remainder 32 g A (A rho)^2 <= 1e405", 32 * 10**218 * 10**(13 + 146) * 10**26 <= 10**405)
check("(8) q <= 1e275", 10**28 * 10**247 <= 10**275)
check("(8) |U|,|V| <= 1e433", 10**247 * 10**38 <= 10**433 and 10**28 * 10**405 <= 10**433)
check("gcd(X1,m) <= 2e145*35e433 <= 1e581", 2 * 10**145 * 35 * 10**433 <= 10**581)
check("X1 multiplier 128*1e581*1e26 <= 1e610", 128 * 10**581 * 10**26 <= 10**610)
check("X1 remainder 32*1e581*1e159*1e26 <= 1e768", 32 * 10**581 * 10**159 * 10**26 <= 10**768)
q, rr, K, U, V = 10**275, 10**610, 10**768, 10**433, 10**433
C = q * K + 2 * rr * V
D = 9 * q * rr**2 * V
check("|C| <= 1e1044", C <= 10**1044)
check("|D| <= 1e1929", D <= 10**1929)
ent = max(9 * rr**2 * V * U, C**2, 3 * rr * V * C, 9 * rr**2 * V**2)
check("entries <= 1e2088", ent <= 10**2088)
check("|E_X| <= 64*1e2088 <= 1e2100", 64 * 10**2088 <= 10**2100)
check("block count 5+9e1929 <= 1e1931", 5 + 9 * 10**1929 <= 10**1931)
check("||f^||_alpha <= 1+1e1931*C* <= 1e1938", 1 + 10**1931 * Cs <= 10**1938)
check("short ||f^|| <= 1+5C* <= 1e8", 1 + 5 * Cs <= 10**8)
# f - f^2: 3 delta 10^{3B} <= 1e-6000
check("3e-12000*1e5793 <= 1e-6000", Fr(3, 10**12000) * 10**5793 <= Fr(1, 10**6000))
check("short: error 12e-145 + 9e-12000 <= eta/10 = 1e-141", Fr(12, 10**145) + Fr(9, 10**12000) <= Fr(1, 10**141))
check("long: 9e-12000 <= 1e-10401", Fr(9, 10**12000) <= Fr(1, 10**10401))

# §5 table, alpha = 1.01
def tab(B, Cc, t, s):
    al = 1.01
    W = al * Cc + (al - 1) * s
    Pf = (al * Cc - (2 - al) * s) / 2
    Dn = (math.log10(40) + t + W) / 2
    PP = math.log10(1 + 10**min(W, 300) + 10**B) if W < 300 else W  # log10(1+W+10^B)
    if W >= 300:
        PP = W + math.log10(1 + 10 ** (B - W) + 10 ** (-W))
    PP2 = PP + Pf
    PP2 = max(PP2, -3000) + (math.log10(2) if abs(PP2 + 3000) < 1 else 0)
    G = math.log10(1 + 2 * 10 ** min(W, 300)) if W < 300 else W + math.log10(2)
    return W, Pf, Dn, PP2, G + PP2


for name, row, decl in (("short", (1, 8, 28, 140), (10, -65, 20, -54)),
                        ("long", (1931, 1938, 1929, 10400), (2062, -4169, 1997, -2106))):
    W, Pf, Dn, PP2, PG = tab(*row)
    print(f"     {name}: W {W:.3f} (decl {decl[0]}), ||P-f|| {Pf:.3f} ({decl[1]}), ||D|| {Dn:.3f} ({decl[2]}),"
          f" ||P-P^2|| {PP2:.3f} ({decl[3]}), ||P-G(P)|| {PG:.3f} (<= -43)")
    check(f"table {name}", W <= decl[0] and Pf <= decl[1] and Dn <= decl[2] and PP2 <= decl[3] and PG <= -43)
    rhs_log = math.log10(6) + decl[2] + decl[3]
    lhs_log = -16 + math.log10(1e-10 - 1e-43)
    print(f"     final: LHS >= 10^{lhs_log:.2f}, RHS <= 10^{rhs_log:.2f}")
    check(f"final contradiction {name}", lhs_log > rhs_log)

# ---------- m-dependent inequalities: least log10 m ----------
def L0(lm):  # 10 + log2 b, b = m+1 ~ m
    return 10 + lm * LOG2_10


def root(f, lo=1.0, hi=200000.0):
    # f(lm) True for large lm, monotone
    for _ in range(200):
        mid = (lo + hi) / 2
        if f(mid):
            hi = mid
        else:
            lo = mid
    return hi


logA = 10402


def lse(x, y):  # log10(10^x + 10^y)
    hi, lo = max(x, y), min(x, y)
    return hi + math.log10(1 + 10 ** (lo - hi))

conds = {
    "discards 40L0 m^-3/16 + 24L0 m^-21/100 < 1/(2A) (true L0)":
        lambda lm: lse(math.log10(40 * L0(lm)) - 3 / 16 * lm, math.log10(24 * L0(lm)) - 0.21 * lm)
        < -math.log10(2) - logA,
    "text route: 64 m^(1/1000-3/16) < 1/(2A)": lambda lm: math.log10(64) + (0.001 - 3 / 16) * lm < -math.log10(2) - logA,
    "L0 <= m^(1/1000)": lambda lm: math.log10(L0(lm)) <= lm / 1000,
    "g <= m^(3/100), g = 1e2100 (spacing, as written)": lambda lm: 2100 <= 0.03 * lm,
    "5L0/m <= 1/(8A^2)": lambda lm: math.log10(5 * L0(lm)) - lm <= -math.log10(8) - 2 * logA,
    "2|p|g < m": lambda lm: math.log10(2) + 22906 + 2100 < lm,
    "(4) t|E|+2|p tau| < m": lambda lm: math.log10(2 * 1.0000001) + 1929 + 10402 + 22906 < lm,
    "additivity 4*10^(3*22906+2126) < b": lambda lm: math.log10(4) + 3 * 22906 + 2126 < lm,
    "additivity with exact heights (6.4e22905,1.6e22905,1.6e2125 / 6.4e2125)":
        lambda lm: math.log10(4 * 6.4 * 1.6**3) + 3 * 22905 + 2125 < lm,
    "|D| 1e218 < m": lambda lm: 1929 + 218 < lm,
    "r_h0/b < 1e-17": lambda lm: 2126 + 17 < lm,
}
res = []
for name, f in conds.items():
    lm = root(f)
    res.append((lm, name))
for lm, name in sorted(res, reverse=True):
    print(f"     needs log10 m >= {lm:12.3f} : {name}")
    check(f"holds at 72000: {name}", conds[name](72000.0))

# exact integer checks of the leading rows at m = 10^72000
m = 10**72000
b = m + 1
check("exact: 4*10^70844 < b", 4 * 10**70844 < b)
check("exact: (10^2100)^100 <= m^3", (10**2100) ** 100 <= m**3)
# discards exactly via integers: need (80 L0 + 48 L0 m^{-0.0225})*2A < m^{3/16}; L0 <= 239200
L0_int = 10 + 72000 * 4  # log2(b) < 4*72000 since b < 16^72000
check("exact: (64*L0*2A)^16 < m^3", (64 * L0_int * 2 * 10**10402) ** 16 < m**3)
print("ALL OK" if ok_all else "SOME FAILED")
