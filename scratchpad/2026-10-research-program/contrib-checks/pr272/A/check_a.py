# Referee A, pull request 272: exact checks written from the recorded definitions (no contributed code used).
# Standard library only; a few seconds.
import sys
from fractions import Fraction as F
from math import gcd, comb

out = []
def say(*a):
    out.append(" ".join(str(x) for x in a))

# 1. Taylor.coeff 800 4, exactly (definitions: TaylorRate.coeff, Absolute.constant/coarse, Tuple.rateK,
#    Avoid.constant, Avoid.cost).
def cost(n, f): return n*n + 5*n*f + (2*n + 1)
def avoid_const(n):
    return (8*(F(3, 2)**(2*(n+1)) - 1)*(2*(n+1)) + (4 + cost(n, n))) * F(4, 3)**(2*n+1)
def rateK(n): return 3*n*(avoid_const(n) + 1) + 4*n*n*(3**(2*(n+1)) + (n+1))
def coarse(n, a): return (2 + 4*3**(2*(n+1)))*a
def constant(n, a): return max(rateK(n), 10*coarse(n, a))
def stepSize(a, M): return 2*a*(M+1)
def coeff(n, M): return constant(n, n) + (4*n+1)*stepSize(n, M)*coarse(n, n)
def block(a): return (a+1)*((a+1)*(a+1)+a+2)+a+10
for lab, n in (("fixed n=800", 800), ("growing a=0", block(0)), ("growing a=6", block(6)), ("growing a=7", block(7))):
    c = coeff(n, 4)
    X = 100*c
    ip = X.numerator // X.denominator
    s = str(ip)
    say(f"{lab}: n={n}; 100*coeff(n,4) integer part has {len(s)} digits, leading {s[:8]}...; "
        f"rateK > 10*coarse: {rateK(n) > 10*coarse(n, n)}; 640n^3 <= coeff: {640*n**3 <= c}")

# 2. depth(b) = ((b+3)//5)//2 : 1 <= s and 8s <= b for 8 <= b <= 10000; first failures below 8.
bad = [b for b in range(8, 10001) if not (1 <= ((b+3)//5)//2 and 8*(((b+3)//5)//2) <= b)]
low = [b for b in range(0, 8) if not (1 <= ((b+3)//5)//2 and 8*(((b+3)//5)//2) <= b)]
say("floors: failures in [8,10000]:", bad, "; failures in [0,7]:", low)
# 5/(8*4^s) >= 1/(2*9^s) for s <= 400
say("written: 5*9^s >= 4*4^s for all s<=400:", all(5*9**s >= 4*4**s for s in range(401)))

# 3. Bins.falling: p^k <= 2^k * (m)_k for m >= p-1, k <= p//2 (p <= 80, m in p-1..p+2); where it first fails beyond the cap.
def desc(m, k):
    r = 1
    for j in range(k): r *= (m - j)
    return r
okf = True; beyond = []
for p in range(2, 81):
    for m in range(p-1, p+3):
        for k in range(0, p//2+1):
            if not (desc(m, k) > 0 and p**k <= 2**k*desc(m, k)): okf = False
    k = p//2 + 1
    if k <= p-1 and p**k > 2**k*desc(p-1, k): beyond.append(p)
say("falling holds for all p<=80, m in [p-1,p+2], k<=p//2:", okf, "; fails at k=p//2+1, m=p-1 for", len(beyond), "of p<=80, e.g.", beyond[:6])

# 4. The extraction on small cases, exactly.
def letter(b, z, j):
    e = 2 if j % 2 == 0 else 3
    return z**e // b**(j//2) % b
def good_digits(b, z, s, last=True, zero_ok=False, within=False, swap=False):
    L = [letter(b, z, j) for j in range(2*s)]
    if swap: L = [L[j+1] if j % 2 == 0 else L[j-1] for j in range(2*s)]
    n = 2*s if last else 2*s - 1
    for j in range(n):
        if not zero_ok and L[j] == 0: return False
        for k in range(j):
            if within and (k % 2) != (j % 2): continue
            if L[k] == L[j]: return False
    return True
def G(p, R, s, **kw):
    b = p*R
    return [eta for eta in range(p**s) if (gcd(p, eta) == 1 or kw.get("nocop")) and
            good_digits(b, R**s*eta, s, **{k: v for k, v in kw.items() if k != "nocop"})]
def path_letters(p, R, s, c, y):
    b = p*R; ps = p**s
    rep = {e: R**s*((c*pow(y, e)) % ps) for e in (2, 3)}
    return [rep[2 if j % 2 == 0 else 3] // b**(j//2) % b for j in range(2*s)]
def mass(p, R, letters):
    # legal: nonzero and fresh; weight prod_c p^k/(m_c)_k for k <= p//2 else 0; m_c = p-1 for c=0 else p
    for j, x in enumerate(letters):
        if x == 0 or x in letters[:j]: return F(0), False
    w = F(1); capped = False
    for c in range(R):
        k = sum(1 for x in letters if x % R == c)
        m = p-1 if c == 0 else p
        if k > p//2: return F(0), True
        w *= F(p**k, desc(m, k))
    return w, capped
rows = []; tot = dict(cases=0, units=0, good=0, roots=0, legal=0, capped=0, mass58=0, viol=0, wmax_viol=0,
                     letter_mismatch=0, inj_fail=0, img_fail=0, nonunit=0)
mut = dict(den_ps=0, w2s=0, nolast=0, zero=0, within=0, nocop=0, swap=0)
for p in (5, 7, 11, 13):
    for R in (1, 2, 3, 4):
        if gcd(p, R) != 1: continue
        for s in (1, 2, 3):
            if p**s > 2200: continue
            b = p*R; ps = p**s
            Gs = set(G(p, R, s))
            units = sum(1 for e in range(ps) if gcd(e, p) == 1)
            c0 = pow(R**s, -1, ps)
            reps = (c0, c0 + ps, c0 + 7*ps)
            imgs = []
            M = F(0); legal_idx = []
            for a in range(p**(s-1)):
                y = 2 + p*a
                Ls = [path_letters(p, R, s, c, y) for c in reps]
                eta = (c0*y) % ps
                if any(Lc != Ls[0] for Lc in Ls): tot["letter_mismatch"] += 1
                if Ls[0] != [letter(b, R**s*eta, j) for j in range(2*s)]: tot["letter_mismatch"] += 1
                if (R**s*eta - y) % ps != 0: tot["letter_mismatch"] += 1
                if gcd(eta, p) != 1: tot["nonunit"] += 1
                w, cap = mass(p, R, Ls[0])
                if w > 4**s: tot["wmax_viol"] += 1
                M += w
                lg = all(x != 0 and x not in Ls[0][:j] for j, x in enumerate(Ls[0]))
                if lg:
                    legal_idx.append(a); imgs.append(eta)
                    if w == 0: tot["capped"] += 1
                    if eta not in Gs: tot["img_fail"] += 1
            if len(set(imgs)) != len(imgs): tot["inj_fail"] += 1
            slice_ = {e for e in Gs if (R**s*e) % p == 2}
            if set(imgs) != slice_: tot["img_fail"] += 1
            nu = M / p**(s-1)
            tot["cases"] += 1; tot["units"] += units; tot["good"] += len(Gs); tot["roots"] += p**(s-1)
            tot["legal"] += len(legal_idx)
            if nu >= F(5, 8):
                tot["mass58"] += 1
                if not (5*p**(s-1) <= 8*4**s*len(legal_idx) and 5*p**(s-1) <= 8*4**s*len(Gs)): tot["viol"] += 1
                # mutants of the count: denominator p^s (claims 5p^s <= 8*4^s*#), weight bound 2^s
                if not (5*p**s <= 8*4**s*len(legal_idx)): mut["den_ps"] += 1
                if not (5*p**(s-1) <= 8*2**s*len(legal_idx)): mut["w2s"] += 1
            # mutants of the digit test: does the mutated class set differ from G_s?
            if set(G(p, R, s, last=False)) != Gs: mut["nolast"] += 1
            if set(G(p, R, s, zero_ok=True)) != Gs: mut["zero"] += 1
            if set(G(p, R, s, within=True)) != Gs: mut["within"] += 1
            if set(G(p, R, s, nocop=True)) != Gs: mut["nocop"] += 1
            if set(G(p, R, s, swap=True)) != Gs: mut["swap"] += 1
            rows.append(f"p={p} R={R} s={s}: |G_s|={len(Gs)} units={units} roots={p**(s-1)} legal={len(legal_idx)} "
                        f"slice={len(slice_)} nu={float(nu):.4f}")
say("small cases:", tot)
say("mutants (cases where the mutated statement fails / the mutated class set differs):", mut)
out.extend(rows)
print("\n".join(out))
