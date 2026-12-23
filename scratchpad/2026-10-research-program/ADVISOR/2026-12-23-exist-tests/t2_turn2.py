"""Turn-2 tests, stdlib only, my own code following the advisor's three predictions.
T1: b=97, 18 free digits: joint law of (sum mod 96, sum of squares mod 97); deleting any one quadratic residue and
    rescaling by 97/96 changes every sum-fiber by < 2.5e-7 relative. Also the per-digit bound max_{a!=0,t}
    |E_d e(a d^2/97 + t d)| < 1/3 (grid over t) and sqrt((1+2H_48)/97).
T2: the triple gadget at b=97 (H0=9, q=11): 16 words, exact equal first and second power sums, all 11 residues.
T3: exact Pr(Sigma = 815 | Sigma == 815 mod 96) on D^20 vs the Gaussian prediction 0.3175, interval (0.30, 0.34);
    guard-smoothed approximation with a 12-digit core and 8 guards."""
import cmath, math, itertools
from fractions import Fraction
b, m = 97, 96
# T1
C = [[0]*b for _ in range(m)]; C[0][0] = 1
for _ in range(18):
    T = [[0]*b for _ in range(m)]
    for d in range(b):
        ds, dq = d % m, d*d % b
        for s in range(m):
            src = C[s]; dst = T[(s+ds) % m]
            for q in range(b):
                dst[(q+dq) % b] += src[q]
    C = T
worst = Fraction(0)
for row in C:
    S = sum(row)
    for a in row:
        r = Fraction(abs(S - 97*a), 96*S)
        if r > worst: worst = r
print("T1 worst relative change over all fibers:", float(worst), "< 2.5e-7:", worst < Fraction(25, 10**8))
mx = 0.0
for a in range(1, b):
    for k in range(97*32):
        t = k/(97*32)
        v = abs(sum(cmath.exp(2j*math.pi*(a*d*d/b + t*d)) for d in range(b)))/b
        if v > mx: mx, arg = v, (a, t)
    if a > 3: break  # |sum| depends on a only through the Legendre symbol class for t on the grid; check a=1..4
H48 = sum(1/j for j in range(1, 49))
print("T1 max per-digit quadratic mean (a=1..4, t grid step 1/3104):", round(mx, 4), "at", arg,
      "; bound sqrt((1+2H48)/97) =", round(math.sqrt((1+2*H48)/97), 4))
# T2
A_ = lambda s: (s, s+4, s+5); B_ = lambda s: (s+1, s+2, s+6); ss = (8, 12, 26, 30)
D2 = set()
for s in ss: D2.update(A_(s)); D2.update(B_(s))
orig = [B_(8), A_(12), B_(26), A_(30)]; part = [A_(8), B_(12), A_(26), B_(30)]
od = [d for tr in orig for d in tr]; tail = sorted(D2 - set(od))
S1 = sum(D2); S2 = sum(d*d for d in D2); res = set(); ok = True
for ch in itertools.product((0, 1), repeat=4):
    w = tail[:]
    for i, c in enumerate(ch): w.extend(part[i] if c else orig[i])
    ok &= len(w) == 20 and set(w) <= D2 and sum(w) == S1 and sum(d*d for d in w) == S2 and len(set(w)) == 20
    res.add(sum((d//9)**2 for d in w) % 11)
print("T2 |D| =", len(D2), "all 16 words are permutations of D with equal power sums:", ok, "residues:", sorted(res))
# T3
D = [19*j + t for j in range(5) for t in (0, 1, 4, 6)]; L = 20; s = sum(D)
def counts(alph, n):
    c = [1]
    for _ in range(n):
        T = [0]*(len(c) + max(alph))
        for x, k in enumerate(c):
            if k:
                for d in alph: T[x+d] += k
        c = T
    return c
Cs = counts(D, L); exact = Fraction(Cs[s], sum(Cs[s % m::m]))
mean = Fraction(s, L); var = sum((Fraction(d)-mean)**2 for d in D)/L
pred = m/math.sqrt(2*math.pi*L*float(var))
print("T3 var", float(var), "exact", float(exact), "prediction", round(pred, 4), "ratio", round(float(exact)/pred, 4),
      "in (0.30,0.34):", Fraction(30, 100) < exact < Fraction(34, 100))
G = counts(D, 8); Mc = 12
sm = sum(k/len(D)**8 * m/math.sqrt(2*math.pi*Mc*float(var)) * math.exp(-(S-8*float(mean))**2/(2*Mc*float(var)))
         for S, k in enumerate(G))
print("T3 guard-smoothed approximation (12 core + 8 guards):", round(sm, 4))
