# Referee A, PR 68: independent recomputation of the rows of PROOF.md §5 (own code; bounds.py not used).
# Series S0, S1/2 of each trapezoid evaluated directly (N terms + rigorous tails, XII15 §5), then the
# inequalities checked with exact rationals using rational upper bounds for the float sums (+1e-9 relative slack).
import math
from fractions import Fraction as Fr
from math import isqrt

M = 2 * 10**17          # least m
NTERMS = 200000

def series(a, beta):
    """upper bounds for S0 = sum_{n!=0}|U^(n)| and S12 = sum |n|^.5 |U^(n)| of U_{a,beta}."""
    a = float(a); beta = float(beta)
    s0 = []; s1 = []
    pi2b = math.pi**2 * beta
    for n in range(1, NTERMS + 1):
        c = abs(math.sin(math.pi*a*n) * math.sin(math.pi*beta*n)) / (pi2b * n*n)
        s0.append(c); s1.append(c * math.sqrt(n))
    S0 = 2*math.fsum(s0) + 2/(pi2b*NTERMS)
    S1 = 2*math.fsum(s1) + 4/(pi2b*math.sqrt(NTERMS))
    up = lambda x: Fr(x) * (1 + Fr(1, 10**9)) + Fr(1, 10**12)
    return up(S0), up(S1)

def norms(w, h, p, r):
    S0U, S1U = series(w, h); S0P, S1P = series(p, r)
    B0 = (w + S0U) * (1 - p + S0P) - w*(1 - p)
    B1 = S1U * (1 - p + S0P) + (w + S0U) * S1P
    return B0, B1

# rational bounds at m >= M (all quantities monotone in m: checked in the report)
q4 = Fr(77, 10**6)                    # (7/m)^(1/4) < q4
assert q4**4 * M > 7
sqm = isqrt(M)                        # sqrt(m) >= sqm
assert sqm**2 <= M
Tfrac = Fr(1, 10**5) - Fr(1, M)       # T = floor(1e-5 m) >= Tfrac*m

def sqrt_up(x):  # rational upper bound of sqrt(x) for x>=0 rational
    n = isqrt(int(x * 10**20)) + 1
    return Fr(n, 10**10)

def err(q, B0, B1, Tf):
    # sqrt(q)(7/m)^(1/4) B1 + sqrt(m) B0 / T, with T >= Tf*m: sqrt(m)/T <= 1/(Tf*sqrt(m))
    return sqrt_up(q) * q4 * B1 + B0 / (Tf * sqm)

def row(name, g, alpha, q, d0, w, h, p, r, Tf, lam=Fr(1)):
    w, h, p, r = map(Fr, (w, h, p, r))
    arc = g * (alpha - Fr(5, M))            # (E-5)g/m >= g(alpha - 5/m)
    sup_ok = (w + h <= arc) and (0 < h <= w) and (w + h < 1) and (0 < r <= p) and (p + r < 1)
    plat_ok = (p - r >= d0 + Fr(2, M + 1))   # need ||y|| <= d0/2 + 1/b inside half plateau
    d0_ok = d0 < 1
    B0, B1 = norms(w, h, p, r)
    E = err(q, B0, B1, Tf)
    left = (w - p) * lam
    ok = sup_ok and plat_ok and d0_ok and left > E
    print(f"{name:28s} g={g} q={q} d0={float(d0):.6f} p-r={float(p-r):.4f} w+h={float(w+h):.4f} arc>={float(arc):.6f} "
          f"B0={float(B0):.4f} B1={float(B1):.4f} left={float(left):.6f} err={float(E):.6f} ratio={float(E/left):.3f} "
          f"support={sup_ok} plateau={plat_ok} OK={ok}")
    return ok

def d0_pass2(alpha, rho, Q, U0lo, U0hi, Tf_up=Fr(1, 10**5)):
    # 7*((1-(alpha-2rho-9/m)U0)_+/(2Q) + U0/(2m) + U0*T/m), worst case: positive part at smallest (U0,Q),
    # additive terms at largest U0; T/m <= 1e-5.
    a1 = alpha - 2*rho - Fr(9, M)
    pos = max(Fr(0), 1 - a1*U0lo) / (2*Q)
    return 7 * (pos + Fr(U0hi, 2*M) + Tf_up * U0hi)

allok = True
# extraction
a0 = Fr(26, 1000); L = Fr(424, 10000)
e1 = 1 / (400 * L)
lam = a0 - Fr(10, 6)*a0*e1**2 - (1 + Fr(10, 4)*e1**2) / (3*a0*80**2)   # pi^2 < 10
print("lambda", float(lam))
# T1 >= .0424 m: T1 = floor((E-5)/2) >= (E-6)/2 >= (.085m-6)/2
assert Fr(85, 1000)/2 - Fr(3, M) >= L
allok &= row("extraction", 7, Fr(85, 1000), 1, 7*a0, '.45', '.14', '.25', '.065', L, lam)
# second pass rows
al, be = Fr(115, 1000), Fr(85, 1000)
# positions fit: Q*T + Q/2 <= rho*m
assert 1*Fr(1, 10**5) + Fr(1, 2*M) <= Fr(1, 10**4)
assert 80*Fr(1, 10**5) + Fr(40, M) <= Fr(1, 10**3)
allok &= row("long a=.115 Q=1 U0=7", 7, al, 1, d0_pass2(al, Fr(1, 10**4), 1, 7, 7), '.78', '.024', '.736', '.024', Tfrac)
allok &= row("short Q=3 U0=7", 7, be, 3, d0_pass2(be, Fr(1, 1000), 3, 7, 7), '.56', '.03', '.52', '.026', Tfrac)
allok &= row("short 4<=Q<=80 U0=7", 7, be, 80, d0_pass2(be, Fr(1, 1000), 4, 7, 7), '.50', '.09', '.43', '.05', Tfrac)
allok &= row("short U0 14..400 Q<=80", 7, be, 80, d0_pass2(be, Fr(1, 1000), 1, 14, 400), '.50', '.09', '.43', '.05', Tfrac)
# also Q = 1 and 2 with U0 = 7 are NOT covered by rows (Q=1 is the conclusion, Q=2 parity)
# circuit rows: d0 = (T+1)|delta| <= |delta| m (1e-5 + 1/m)
for g in (1, 4):
    allok &= row(f"cross g={g}", g, be, 8, 392*(Fr(1, 10**5) + Fr(1, M)), '.06', '.024', '.03', '.02', Tfrac)
allok &= row("interior", 7, be, 1, 245*(Fr(1, 10**5) + Fr(1, M)), '.50', '.09', '.43', '.05', Tfrac)
# spans for the circuits
print("cross span", float(49*(Fr(98, 1000) - Fr(23, M))), "> 4:", 49*(Fr(98, 1000) - Fr(23, M)) > 4)
print("interior span", float(245*(Fr(83, 1000) - Fr(9, M))), "> 7:", 245*(Fr(83, 1000) - Fr(9, M)) > 7)
# what each short row's d0 actually is, for every (Q,U0) individually (sanity, not needed)
worst = 0
for U0 in range(7, 401, 7):
    for Q in range(1, 81):
        if U0 == 7 and Q <= 2: continue
        d = d0_pass2(be, Fr(1, 1000), Q, U0, U0)
        plate = Fr(494, 1000) if (U0 == 7 and Q == 3) else Fr(38, 100)
        worst = max(worst, d / plate)
print("max d0/(p-r) over individual short cells", float(worst))
print("ALL ROWS OK" if allok else "SOME ROW FAILS")
