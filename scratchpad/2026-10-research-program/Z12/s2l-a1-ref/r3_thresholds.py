"""r3_thresholds.py -- arithmetic of the threshold list (b1)-(b6) of S2L-A1 section 3.0, and Part 1's rate numbers.
All conditions are evaluated in log form at b = e^x (x = ln b), with G = floor(3*eta*floor((b+3)/5)) replaced by
its asymptotic value G = 0.6*eta*b (the floors change nothing at these sizes), B = b^(G/1000), H = e^(C0*b),
w = G/8, v = G/2, L = b/5.  Each condition is reduced to a range of x; we print the ranges and their intersection.
"""
import math
LN2 = math.log(2)
def conds(x, C0, eta):
    pass
    G_over_b = 0.6 * eta
    lnB_over_b = G_over_b * x / 1000          # ln B / b
    lnH_over_b = C0
    # (b2): 4 ln H <= G ln b - ln 5   (divide by b; ln 5 / b negligible)
    b2 = 4 * lnH_over_b <= G_over_b * x
    # (b5a): ln 1e4 + 5 lnH + 8 lnB - v ln b <= -G ln 2   (v = G/2)
    b5a = 5 * lnH_over_b + 8 * lnB_over_b - 0.5 * G_over_b * x <= -G_over_b * LN2
    # (b5b): ln 1e4 + 4 lnH + 10 lnB + (w + 6 - L) ln b <= -G ln 2   (w = G/8, L = b/5)
    b5b = 4 * lnH_over_b + 10 * lnB_over_b + (G_over_b / 8 - 0.2) * x <= -G_over_b * LN2
    # (b6b): 3 + ln(2B + 2) <= b  <=>  (ln 2 + ln B)/b <= 1 (to first order)
    b6b = lnB_over_b <= 1.0
    # (b6b'): the corrected form (3 + ln(2B+2))^2 <= b^3: 2 ln(ln B) <= 3 ln b, always true once x is moderate
    b6c = 2 * math.log(max(lnB_over_b, 1e-300)) + 2 * x <= 3 * x   # ln B = lnB_over_b * b, b = e^x
    return b2, b5a, b5b, b6b, b6c
for C0 in [1.0, 100.0, 250.0, 300.0, 1e8, 100000001.0]:
    for eta in [1 / 20, 1 / 100]:
        xs = [10 ** (k / 20) for k in range(0, 261)]   # x = ln b from 1 to 1e13
        ok_all = [x for x in xs if all(conds(x, C0, eta)[:4])]
        ok_fix = [x for x in xs if all(conds(x, C0, eta)[:3]) and conds(x, C0, eta)[4]]
        lo_b2 = min([x for x in xs if conds(x, C0, eta)[0]], default=None)
        hi_b6 = max([x for x in xs if conds(x, C0, eta)[3]], default=None)
        print(f"C0={C0:.0f} eta={eta:.3f}: (b2) needs ln b >= {lo_b2:.4g}; (b6) as stated needs ln b <= {hi_b6:.4g}; "
              f"(b2),(b5),(b6) jointly: {'x in [%.4g, %.4g]' % (ok_all[0], ok_all[-1]) if ok_all else 'EMPTY'}; "
              f"with (b6) corrected to ^2 <= b^3: {'x >= %.4g (up to the grid end 1e13)' % ok_fix[0] if ok_fix else 'EMPTY'}")
print()
print("Closed forms: (b2) <=> ln b >= 4 C0/(0.6 eta) = 6.67 C0/eta;  (b6) <=> (G/1000) ln b <= b - 3 - ln 2 approx, i.e.")
print("ln b <= 1000/(0.6 eta) = 1667/eta. Jointly satisfiable iff C0 <= 250 (to first order).")
print()
# Step 6 with the corrected (b6): b^(3/4 + 1/10) (3 + ln(2B+2))^2 <= b^4 ?
for eta in [1 / 20]:
    for x in [1e3, 1e5, 1e8, 1e9, 1e12]:
        lnB = 0.6 * eta * math.exp(min(x, 700)) * x / 1000 if x < 700 else None
        # in logs: ln[(3+ln(2B+2))^2] ~ 2 ln(0.6 eta b x / 1000) = 2 (ln(6e-4 eta) + x + ln x)
        lhs = 0.85 * x + 2 * (math.log(6e-4 * eta) + x + math.log(x))
        print(f"eta=1/20, ln b = {x:.0e}: ln[b^0.85 (3+ln(2B+2))^2] = {lhs:.4g} vs ln b^4 = {4 * x:.4g}: {'ok' if lhs <= 4 * x else 'FAILS'}")
print()
# Part 1 arithmetic
def Hn(p): return -p * math.log(p) - (1 - p) * math.log(1 - p)
eta = 1 / 20
for rho in [eta / 3.2e7, 3.78e-4, 3.80e-4]:
    lhs = Hn(rho / 2) + (rho / 2) * LN2; rhs = (0.06 * eta - rho / 2) * LN2
    print(f"Part 1: eta=1/20, rho={rho:.4g}: H(rho/2)+(rho/2)ln2 = {lhs:.4g}, (0.06 eta - rho/2) ln 2 = {rhs:.4g}: {'holds' if lhs < rhs else 'fails'}")
print(f"Sum_(k>=0) 2^(-k/40) = {1 / (1 - 2 ** (-1 / 40)):.4f} (the report writes <= 58)")
print(f"1/(1 - 2^(-3/20)) = {1 / (1 - 2 ** (-0.15)):.4f} (the report uses 11)")
print(f"e^(2 sqrt2 G/b) with G/b <= 0.6/20 = {math.exp(2 * math.sqrt(2) * 0.03):.4f} (the report: <= e^0.09)")
print(f"delta <= 16 rho b/(7*0.59 eta b) = {16 / (7 * 0.59):.4f} rho/eta (report 3.9); at rho = eps eta/8: {16 / (7 * 0.59) / 8:.4f} eps <= eps/2")
