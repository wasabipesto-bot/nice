"""T5 (round-3 turn 2, Section 6): the divisor-cover criterion (28) on the advisor's example m = 2*2520*5003, g = d = 2,
alpha = 3/40.  Enumerates EVERY divisor r of m/d with B_T(r) > gamma (the advisor's two groups omit r = 5003*j, j >= 3),
groups: (i) the advisor's grouping plus each omitted r as its own group D = r; (ii) best simple grouping by D = r for every
uncovered r.  Reports the left side of (28) (must be < 1/2 - 8/b^3) for retained sets S = {r < R_S}, and the least R_S that works."""
import math
m = 2*2520*5003; b = m+1; d = g = 2; T = (math.ceil(3*m/40) - 5)//2
def BT(r): return (1 + r*r/(4*T*T))/math.sqrt(r) if r < T else math.sqrt(r)/T
def M(D):
    k = d*D; cg = 3 if g == 1 else 1
    return 2*b*k/(m*T)*cg*(1 + ((T-1)*g)//k) - 0.5
N = m//d
divs = sorted(r for r in range(1, int(N**0.5)+1) if N % r == 0)
divs = sorted(set(divs + [N//r for r in divs]))
glob = 2*b/T - 0.5
print("T =", T, "global mass 2b/T - 1/2 =", round(glob, 3), "; sqrt(m/d)/T =", math.sqrt(N)/T)
for gamma in (0.00376, 0.004, 0.0045):
    for RS in (225, 500, 1000, 2000, 5003, 11200):
        unc = [r for r in divs if r >= RS and BT(r) > gamma]
        # advisor grouping: divisors of 2520 in one group (D = 2520), {5003, 10006} in D = 10006, the rest singly
        g1 = [r for r in unc if 2520 % r == 0]; g2 = [r for r in unc if r in (5003, 10006)]; rest = [r for r in unc if r not in g1 and r not in g2]
        lhs = gamma*glob
        if g1: lhs += (max(BT(r) for r in g1) - gamma)*M(2520)
        if g2: lhs += (max(BT(r) for r in g2) - gamma)*M(10006)
        lhs += sum((BT(r) - gamma)*M(r) for r in rest)
        # singleton grouping for all
        lhs2 = gamma*glob + sum((BT(r) - gamma)*M(r) for r in unc)
        print(f"gamma {gamma} R_S {RS}: uncovered {len(unc)} (outside advisor's two groups: {rest[:12]}{'...' if len(rest) > 12 else ''}); LHS advisor-grouping+rest = {lhs:.4f}, all-singletons = {lhs2:.4f} (need < 0.5)")
