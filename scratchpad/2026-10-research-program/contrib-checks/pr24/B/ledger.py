# Referee B, PR 24: exact exponent ledger for c12-bridge PROOF.md (own code, not the contributor's).
# All comparisons are exact integer / Fraction comparisons; logs only for reporting (log10 of big ints by digit count).
from fractions import Fraction as Fr
import math, sys
sys.set_int_max_str_digits(0)

def lg(x):  # log10 of positive Fraction/int, for reporting only
    x = Fr(x)
    n, d = x.numerator, x.denominator
    return (len(str(n)) - len(str(d))) + math.log10(int(str(n)[:15]) / 10**(min(15,len(str(n)))-1)) - math.log10(int(str(d)[:15]) / 10**(min(15,len(str(d)))-1))

P = lambda e: Fr(10)**e
ok = True
def chk(name, cond, note=""):
    global ok
    print(("OK  " if cond else "FAIL"), name, note)
    ok &= bool(cond)

Cs = 2_000_000; alpha = Fr(101,100)
# C*^alpha <= 10^7 : C*^101 <= 10^700
chk("C*^alpha<=1e7", Cs**101 <= 10**700)

# --- §3 forcing: (rho/(40C*))^(101/99) >= 2 rho/1e13 at rho=1e-146 and rho=1 ; raise to 99
for rho in (P(-146), Fr(1,5), Fr(1)):
    chk(f"forcing rho=10^{lg(rho):.1f}", (rho/(40*Cs))**101 >= (2*rho/P(13))**99)
chk("forcing long end A=1e11", (Fr(1,400*Cs))**101 >= (Fr(2)/P(11))**99)
# monotone: LHS/RHS ratio ~ rho^(2/99)*const increasing in rho -> tightest at lower endpoint (checked by the three rows)

# --- (3) constants: r <= 16 g (A rho)^2, 2|p| <= 128 g (A rho)^2, |E| <= 32 g A (A rho)^2
def heights(g, A, rho):
    return 16*g*(A*rho)**2, 64*g*(A*rho)**2, 32*g*A*(A*rho)**2   # r, |p|, |E|
# (7): long end, g<=400, A=1e11, rho<=1 (cube end length <= L ~ b/5; use rho<=1 conservatively)
r,p,E = heights(400, P(11), Fr(1))
chk("(7) t=2|p|<=1e28", 2*p <= P(28), f"2|p|=10^{lg(2*p):.2f}")
chk("(7) |tau|<=1e38", E <= P(38), f"|E|=10^{lg(E):.2f}")
# long regime shorter end: g<=1e218 (check (2e145)^(3/2) <= 1e218), A=1e13/rho -> A rho = 1e13, A = 1e13/rho, rho>=1e-146
chk("(2e145)^3 <= (1e218)^2", (2*P(145))**3 <= P(218)**2)
g=P(218); r,p,E = heights(g, P(13)*P(146), P(-146))
chk("short end mult 2|p|<=1e247", 2*p <= P(247), f"10^{lg(2*p):.2f}")
chk("short end rem <=1e405", E <= P(405), f"10^{lg(E):.2f}")
q = P(28)*P(247); U = P(247)*P(38); V = P(28)*P(405)
chk("(8) q<=1e275, U,V<=1e433", q<=P(275) and U<=P(433) and V<=P(433))
gX1 = 2*P(145)*35*P(433)
chk("gcd(X1,m)<=1e581", gX1 <= P(581))
r1,p1,E1 = heights(P(581), P(13)*P(146), P(-146))
chk("X1 mult<=1e610", 2*p1 <= P(610), f"10^{lg(2*p1):.2f}")
chk("X1 rem<=1e768", E1 <= P(768), f"10^{lg(E1):.2f}")
rr, K = P(610), P(768)
C = q*K + 2*rr*V; D = 9*q*rr**2*V
chk("|C|<=1e1044", C <= P(1044), f"10^{lg(C):.2f}")
chk("|D|<=1e1929", D <= P(1929), f"10^{lg(D):.2f}")
ent = max(9*rr**2*V*U, C**2, 3*rr*V*C, 9*rr**2*V**2)
chk("entries<=1e2088", ent <= P(2088), f"10^{lg(ent):.2f}")
chk("|E_X|<=1e2100", 64*ent <= P(2100), f"10^{lg(64*ent):.2f}")
nb = 5 + 9*P(1929)
chk("#blocks<=1e1931", nb <= P(1931))
chk("norm<=1e1938", 1 + nb*Cs <= P(1938))
# S-mode heights: g<=1e2100, A=1e10402, rho<=1
rS,pS,ES = heights(P(2100), P(10402), Fr(1))
chk("S heights r,|p|<=1e22906", rS<=P(22906) and pS<=P(22906), f"r=10^{lg(rS):.2f} |p|=10^{lg(pS):.2f}")
r0,p0,E0 = heights(P(2100), P(12), Fr(1))
chk("h0 heights<=1e2126", r0<=P(2126) and p0<=P(2126), f"10^{lg(p0):.2f}")

# --- §4 (10)
lhs_small = 2*math.sqrt(10**(lg(Fr(Cs)**1)*1.01) * 10**(-15*0.99))  # report only
# exact: (10^7*(1e-15)^(0.99))^(1/2)*2 + 10^7*(1e-15)^(-0.01)*1e-10 < 1/400
# write X=10^(-7.85): show 2*10^-3.925 + 10^-2.85 < 1/400 exactly by bounding 10^-3.925 <= 1.19e-4, 10^-2.85 <= 1.42e-3
chk("10^-3.925<=1.19e-4", Fr(119,10**6)**1000 >= P(-3925))  # (1.19e-4)^1000 >= 10^-3925
chk("10^-2.85<=1.42e-3", Fr(142,10**5)**100 >= P(-285))
chk("(10) budget", 2*Fr(119,10**6) + Fr(142,10**5) < Fr(1,400), f"{float(2*Fr(119,10**6)+Fr(142,10**5)):.3e} < 2.5e-3")

# --- §5 table (exponents, real arithmetic; rounded upward)
for name,B,Cx,t,s in (("short",1,8,28,140),("long",1931,1938,1929,10400)):
    a=1.01
    W = a*Cx + (a-1)*s
    Pf = (a*Cx - (2-a)*s)/2
    Dn = (math.log10(40) + t + W)/2
    ff = (math.log10(3) - 12000 + 3*B)/2
    PP = max(W, B) + math.log10(3) + Pf          # (1+W+10^B) <= 3*max
    PP = max(PP, ff) + math.log10(2)             # + |f-f^2|
    PG = math.log10(3) + W + PP
    rhs = math.log10(6) + Dn + PP
    lhs = -16 + math.log10(1e-10 - 10**PG) if PG < -11 else float('nan')
    print(f"{name}: W<=10^{W:.2f} |P-f|<=10^{Pf:.2f} |D|<=10^{Dn:.2f} |f-f^2|<=10^{ff:.1f} |P-P^2|<=10^{PP:.2f} |P-G(P)|<=10^{PG:.2f} RHS<=10^{rhs:.2f} LHS>=10^{lhs:.2f} slack {lhs-rhs:.1f} decades")

# --- m-conditions: minimal log10 m for each (A=1e10402 at S-modes)
A = 10402
L0 = lambda lm: 10 + lm*math.log2(10) + 1
print("\nm-conditions (minimal log10 m):")
conds = []
conds.append(("additivity 4*10^(3*22906+2126) < b", math.log10(4) + 3*22906 + 2126))
conds.append(("g<=m^(3/100), g=1e2100", 2100/0.03))
# spacing: A*(40 L0 m^-3/16 + 24 L0 m^-21/100) < 1/2 ; solve numerically
def spacing_ok(lm):
    l0 = L0(lm)
    return A + math.log10(l0) + max(math.log10(40)-(3/16)*lm, math.log10(24)-0.21*lm) + math.log10(2) < math.log10(0.5)
lo,hi=1000,72000
while hi-lo>0.01:
    mid=(lo+hi)/2
    if spacing_ok(mid): hi=mid
    else: lo=mid
conds.append(("isolation discards < 1/(2A), A=1e10402", hi))
conds.append(("t|E|+2|p tau| < m", 1929 + math.log10(32)+2100+3*10402 + 0.01))
conds.append(("2|p|g < m", math.log10(128)+2*2100+2*10402))
conds.append(("|D|*1e218 < m", 1929+218))
conds.append(("5L0/m <= 1/(8A^2)", 2*A + math.log10(40*L0(72000))))
for n,v in sorted(conds, key=lambda x:-x[1]):
    print(f"  {v:12.3f}  {n}")
# exact check of additivity at the threshold and the true minimal m
b = 10**72000 + 1
chk("additivity at m=1e72000", 4*10**(3*22906+2126) < b)
chk("g<=m^(3/100) at m=1e72000 (1e2100^100 <= m^3)", (10**2100)**100 <= (10**72000)**3)
print("margin at threshold:", 72000 - (math.log10(4)+3*22906+2126), "decades")
print("ALL OK" if ok else "SOME FAIL")
