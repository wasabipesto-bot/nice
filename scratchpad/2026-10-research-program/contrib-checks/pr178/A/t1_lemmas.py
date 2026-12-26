"""Referee A, PR 178: exact/finite tests of the lemmas with a finite form.
Own code from the mathematics; standard library only."""
import cmath, math, random, sys
from fractions import Fraction as Fr
from decimal import Decimal as Dm, getcontext
from math import gcd

rng = random.Random(20261226)
out = []
def rep(*a):
    s = " ".join(str(x) for x in a); out.append(s); print(s, flush=True)

# (a) curvature identity and mixed-difference bound, 80-digit decimals
getcontext().prec = 80
worst = Dm(0); okb = 0
for _ in range(2000):
    W = Dm(rng.randint(10, 10**6)); j = rng.randint(0, int(W) - 1)
    t = Dm(rng.random()) * Dm("0.5"); x = Dm(rng.random()) * Dm("0.25"); y = Dm(rng.random()) * Dm("0.25")
    z = lambda s: ((Dm(j) + s) / W).sqrt()
    a, bb, c, d = z(t), z(t + x), z(t + y), z(t + x + y)
    lhs = (bb + c - a - d) * W * W * (a + bb) * (c + d) * (a + c) * (bb + d)
    rhs = x * y * (a + bb + c + d)
    worst = max(worst, abs(lhs - rhs) / max(rhs, Dm(10) ** -70))
    # mixed difference between x*y*min|z''| and x*y*max|z''| on [t, t+x+y]
    zpp = lambda s: 1 / (4 * W * W * z(s) ** 3)
    delta = a + d - bb - c
    lo, hi = x * y * zpp(t + x + y), x * y * zpp(t)
    okb += (delta < 0) and (lo <= -delta <= hi)
rep("(a) curvature identity: max relative residual", "%.3e" % worst, "; mixed difference inside xy[min,max]|z''| and negative in", okb, "of 2000")

# (b) twist difference identity (line 156-158), exact rationals
bad = 0
for _ in range(2000):
    p3, p2, p1, p0, n, d, h, r = (Fr(rng.randint(-10**6, 10**6), rng.randint(1, 10**4)) for _ in range(8))
    P = lambda X: p3 * X**3 + p2 * X**2 + p1 * X + p0
    lhs = P(n + d * (r + h)) - P(n + d * r)
    rhs = 3 * p3 * d**3 * h * r**2 + (6 * p3 * d**2 * h * n + 3 * p3 * d**3 * h**2 + 2 * p2 * d**2 * h) * r + (P(n + d * h) - P(n))
    bad += lhs != rhs
rep("(b) twist difference identity failures:", bad, "of 2000")

# (c) G_t = F(z+t) conj F(z) on the Q-grid equals the carry-pattern product with linear centres 2c(t_i+delta_i)
def digits_hi(u, b, w):  # most significant first
    return [(u // b**(w - 1 - i)) % b for i in range(w)]
badc = 0; tested = 0
for b in [2, 3, 4, 5, 6, 8, 9, 10, 12]:
    w = 4; Q = b**w
    for _ in range(3000):
        cs = [rng.randrange(b) for _ in range(w)]  # any integers (units or not)
        u, v = rng.randrange(Q), rng.randrange(Q)
        cin = rng.randrange(2)  # incoming carry from below the grid (tail)
        s = (u + v + cin) % Q
        F = lambda uu: sum(cs[i] * digits_hi(uu, b, w)[i] ** 2 for i in range(w)) % b
        lhs = (F(s) - F(u)) % b
        du, dv = digits_hi(u, b, w), digits_hi(v, b, w)
        carry = cin; rhs = 0
        for i in range(w - 1, -1, -1):
            delta = carry
            rhs += cs[i] * (2 * du[i] * (dv[i] + delta) + (dv[i] + delta) ** 2)
            carry = 1 if du[i] + dv[i] + delta >= b else 0
        badc += lhs != rhs % b; tested += 1
rep("(c) carry linearisation G_t: failures", badc, "of", tested)

# (d) digit Fourier factorisation on Z/b^w and the majorant constant C/(1+|u|)
def factor(Ai, J, theta, b):  # (1/b) sum_{v in J} e((Ai - theta) v / b)
    return sum(cmath.exp(2j * math.pi * (Ai - theta) * v / b) for v in J) / b
maxdev = 0.0; Cmax = 0.0
for b in [3, 4, 5, 6, 7]:
    w = 3; Q = b**w
    for _ in range(4):
        A = [rng.randrange(b) for _ in range(w)]
        J = []
        for _i in range(w):
            lo = rng.randrange(b); hi = rng.randrange(lo, b); J.append(range(lo, hi + 1))
        wt = []
        for z in range(Q):
            dz = digits_hi(z, b, w)
            wt.append(cmath.exp(2j * math.pi * sum(A[i] * dz[i] for i in range(w)) / b) if all(dz[i] in J[i] for i in range(w)) else 0)
        for m in range(Q):
            direct = sum(wt[z] * cmath.exp(-2j * math.pi * m * z / Q) for z in range(Q)) / Q
            prod = 1
            for i in range(w):
                prod *= factor(A[i], J[i], Fr(m, b**i) % b, b)
                # offset of digit i of m (least significant end) from the centre A_i
                mi = (m // b**i) % b; u = ((mi - A[i] + b // 2) % b) - b // 2
                Cmax = max(Cmax, abs(factor(A[i], J[i], float(Fr(m, b**i) % b), b)) * (1 + abs(u)))
            maxdev = max(maxdev, abs(direct - prod))
rep("(d) digit Fourier factorisation: max |direct - product| = %.2e; max |factor|*(1+|u|) = %.3f" % (maxdev, Cmax))

# (e) section 5: sum_a |Phi^(a)| <= prod_i cost(phi_i) on Z/b^w, digits from the least significant end
def cost(phi, b, grid=200):
    tot = 0.0
    for m in range(b):
        tot += max(abs(sum(phi[x] * cmath.exp(-2j * math.pi * (m + g / grid) * x / b) for x in range(b)) / b) for g in range(grid + 1))
    return tot
viol = 0; ratios = []; costs_arb = []; costs_one = []
for b in [3, 4, 5, 6, 7]:
    w = 4 if b <= 5 else 3; Q = b**w
    for trial in range(3):
        phis = []
        for i in range(w):
            kind = rng.randrange(3)
            if kind == 0: phis.append([1] * b)
            elif kind == 1: phis.append([cmath.exp(2j * math.pi * rng.random()) for _ in range(b)])
            else: phis.append([1 if rng.random() < 0.5 else -1 for _ in range(b)])
        vals = []
        for u in range(Q):
            pr = 1
            for i in range(w): pr *= phis[i][(u // b**i) % b]
            vals.append(pr)
        mass = sum(abs(sum(vals[u] * cmath.exp(-2j * math.pi * a * u / Q) for u in range(Q)) / Q) for a in range(Q))
        bound = 1.0
        for i in range(w):
            c_ = cost(phis[i], b); bound *= c_
            (costs_one if phis[i] == [1] * b else costs_arb).append((b, round(c_, 3)))
        viol += mass > bound * (1 + 1e-9); ratios.append(round(mass / bound, 3))
rep("(e) sec.5 mass <= product of costs: violations", viol, "; mass/bound ratios", ratios)
rep("    cost of unused digit (b, cost; compare C log 2b):", sorted(set(costs_one)))
rep("    max cost of an arbitrary factor / b:", max(c / b for b, c in costs_arb))

# (f) at most gcd(2,b) preimages of t -> (2ct + w) mod b for units c
badf = 0
for b in range(2, 80):
    for c in range(1, b):
        if gcd(c, b) != 1: continue
        for w_ in (0, 1, b - 1):
            cnt = {}
            for t_ in range(b): cnt[(2 * c * t_ + w_) % b] = cnt.get((2 * c * t_ + w_) % b, 0) + 1
            badf += max(cnt.values()) > gcd(2, b)
rep("(f) fibres larger than gcd(2,b):", badf)

# (g) small-twist count: #{Y' < D : D^2 | p*du*(Y-Y')} <= p+1 for 0<|du|<D
badg = 0; worstg = 0
for b in [2, 3, 4, 5, 6]:
    for l in [1, 2, 3]:
        D = b**l
        if D > 64: continue
        for p in range(1, 13):
            for du in range(1, D):
                for Y in range(0, D, max(1, D // 7)):
                    cnt = sum(1 for Yp in range(D) if (p * du * (Y - Yp)) % (D * D) == 0)
                    badg += cnt > p + 1; worstg = max(worstg, cnt / (p + 1))
rep("(g) class count above p+1:", badg, "; max count/(p+1) =", round(worstg, 3))

# (h) box inequality E[f f f f] >= (E f)^4 on random sets
badh = 0
for _ in range(300):
    D = rng.randint(2, 12); dens = rng.random()
    f = [[1 if rng.random() < dens else 0 for _ in range(D)] for _ in range(D)]
    Ef = sum(map(sum, f)) / D**2
    box = sum(f[x][y] * f[xp][y] * f[x][yp] * f[xp][yp] for x in range(D) for xp in range(D) for y in range(D) for yp in range(D)) / D**4
    badh += box < Ef**4 - 1e-12
rep("(h) box inequality failures:", badh, "of 300")
open("t1_out.txt", "w").write("\n".join(out) + "\n")
