"""PR 110 referee B: exact / numerical checks of the finite lemmas of PROOF.md section 4 (own code).
(i)  K(gamma) = E_{z mod d} e(g2 (r+Qz)^2 + g3 (r+Qz)^3): d | lcm(d2,d3) Q^3; |K|^4 <= Pr_{u,v}(d3 | 6uv) <= 6 tau(d3)/d3.
(ii) window lemma: d <= b^A, (d,b)=1, g/d nonzero: among any A+2 consecutive i some ||b^i g/d|| >= 0.9/b.
(iii) large sieve: sum_l |F(b^i t_l)|^2 <= (1+4pi)(b/|U|)^k over fractions of denominator <= R prime to b, b^k >= b R^2.
(iv) geometric factor: |sin(pi t)| / (n |sin(pi t/n)|) <= pi ||t|| / (2|t|) for |t/n| <= 1/2.
(v)  (8): E_U e(t floor(z+U)) = sum_l sinc^2(t+l) e((t+l) z).
"""
import cmath, math, random, sys
from fractions import Fraction
from math import gcd

def e(x): return cmath.exp(2j * math.pi * x)
def tau(n): return sum(1 for i in range(1, n + 1) if n % i == 0)
def dist(x):  # ||x|| for Fraction
    f = x - math.floor(x); return min(f, 1 - f)

out = []
def log(*a):
    s = " ".join(str(x) for x in a); print(s); out.append(s); sys.stdout.flush()

# (i)
E = {d: [e(j / d) for j in range(d)] for d in range(1, 41)}; PR = {}
worst = 0.0; viol = 0; ncase = 0; viol_lcm = 0
for b in (7, 8, 9, 13, 16, 17):
    Q = b - 1
    for d in range(2, 41):
        if gcd(d, b) != 1: continue
        for g2 in range(d):
            for g3 in range(d):
                if math.lcm(d // gcd(g2, d) if g2 else 1, d // gcd(g3, d) if g3 else 1) != d: continue
                for r in (0, 1, Q // 2):
                    # coefficients in z: cubic g3 Q^3, quadratic Q^2 (g2 + 3 r g3)
                    c3 = Fraction(g3 * Q**3, d) % 1; c2 = Fraction(Q * Q * (g2 + 3 * r * g3), d) % 1
                    d3 = c3.denominator; d2 = c2.denominator
                    if (math.lcm(d2, d3) * Q**3) % d: viol_lcm += 1
                    K = sum(E[d][(g2 * (r + Q * z)**2 + g3 * (r + Q * z)**3) % d] for z in range(d)) / d
                    if (d, d3) not in PR: PR[(d, d3)] = sum(1 for u in range(d) for v in range(d) if (6 * u * v) % d3 == 0) / d**2
                    pr = PR[(d, d3)]
                    ncase += 1
                    if abs(K)**4 > pr + 1e-9: viol += 1
                    if pr > 6 * tau(d3) / d3 + 1e-12: viol += 1
                    if d3 >= d ** 0.25:
                        worst = max(worst, abs(K)**4 * math.sqrt(d3) / 12)
log("(i) cases", ncase, "violations |K|^4<=Pr<=6tau/d3:", viol, " d not | lcm(d2,d3)Q^3:", viol_lcm,
    " max |K|^4 sqrt(d3)/12 (d3>=d^1/4):", round(worst, 4))

# (ii)
bad = 0; tot = 0
for b in (7, 8, 9, 13, 16, 17, 19, 27, 32):
    for A in (1, 2):
        for d in range(2, b**A + 1):
            if gcd(d, b) != 1: continue
            for g in range(1, d):
                x = Fraction(g, d); ds = [dist(x * b**i) for i in range(0, 3 * (A + 2))]
                for i0 in range(0, 2 * (A + 2)):
                    tot += 1
                    if all(ds[i] < Fraction(9, 10 * b) for i in range(i0, i0 + A + 2)): bad += 1
log("(ii) windows", tot, "without a position ||b^i g/d|| >= .9/b:", bad)

# (iii)
random.seed(110)
worst = 0
for b in (7, 8, 9, 13):
    for R in (3, 5, 8, 12):
        k = math.ceil(2 * math.log(R) / math.log(b) - 1e-12) + 1
        if b**k > 4000: continue
        pts = sorted({Fraction(g, q) for q in range(1, R + 1) if gcd(q, b) == 1 for g in range(q)})
        for trial in range(6):
            U = random.sample(range(b), random.randint(b // 2, b - 1))
            xs = [sum(dd * b**i for i, dd in enumerate(t)) for t in __import__('itertools').product(U, repeat=k)]
            for i in range(3):
                tot2 = 0.0
                for t in pts:
                    tt = (t * b**i) % 1
                    F = sum(e(-x * tt) for x in xs) / len(U)**k
                    tot2 += abs(F)**2
                bound = (1 + 4 * math.pi) * (b / len(U))**k
                worst = max(worst, tot2 / bound)
log("(iii) max (sum |F|^2) / ((1+4pi)(b/|U|)^k):", round(worst, 4))

# (iv)
worst = 0
for n in (2, 3, 5, 10, 100):
    for _ in range(20000):
        t = random.uniform(-n / 2, n / 2)
        if abs(t) < 1e-9: continue
        lhs = abs(math.sin(math.pi * t)) / (n * abs(math.sin(math.pi * t / n)))
        rhs = math.pi * min(t % 1, 1 - t % 1) / (2 * abs(t))
        if rhs > 0: worst = max(worst, lhs / rhs)
log("(iv) max lhs/rhs:", round(worst, 6))

# (v)
worst = 0
for _ in range(300):
    t = random.uniform(-3, 3); z = random.uniform(-5, 5)
    N = 4000
    lhs = sum(e(t * math.floor(z + (j + .5) / N)) for j in range(N)) / N
    rhs = sum((math.sin(math.pi * (t + l)) / (math.pi * (t + l)))**2 * e((t + l) * z) if abs(t + l) > 1e-12 else e(0)
              for l in range(-3000, 3001))
    worst = max(worst, abs(lhs - rhs))
log("(v) max |E_U e(t floor(z+U)) - series|:", worst)
open("out_lemmas.txt", "w").write("\n".join(out) + "\n")
