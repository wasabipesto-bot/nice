#!/usr/bin/env python3
"""F12C referee: the tightening of freq_lf (BLUEPRINT-F12C §4) on small exact blocks, from the F12B
definitions (qY, bdig, qsum, binc, sres), written independently of ledger_check.py.
For each block and each h != 0 (2|h| <= b): E = qsum computed from the labels; the bins c_j, S_j of
qsum_expand; the expansion identity is checked; for every bin j0 with |E| <= 2|c_j0||S_j0| (the
output (★) of freq_bin), with A = ceil(b/|E|) (least A with b <= A|E|):
  d1 = least d >= 1 with m | d·ν·X, r = gcd(X,m)·d1, p = rν/m, e0 = signed residue of 2pX;
  check (T1) b <= 2A|S|, (T2') b <= 2A·m·|c|, |c|·2|p|·m <= r·b, |p| <= A·r,
  drift |S|·|e0| <= r·m (if m ∤ 2pX), |e0| < 2A·r, and the Weyl bound at the true order
  |S| <= m/A' + A'^2 for every A' >= 1 with A'^2 <= d1.
Also counts how often d1 < 16A^2 holds (it is only claimed under 64A^3 <= m, false at this size)."""
import cmath, math, random, sys

TOL = 1e-9
def ee(x):
    return cmath.exp(2j * math.pi * x)

def qY(m, X, U, al, be, k):
    return X + m * (U - (k + 1) * X) + m * m * (al + be * k + X * (k * (k - 1) // 2))

def bdig(b, p, Y):
    M = (b - 1) ** p
    return b * (Y % M) // M

def sres(M):
    return range(-(M // 2), M - M // 2)

def binc(M, theta):
    # (1/M) Σ_{y<M} e(-θ y / M) in closed form (θ = j + h/b is never an integer multiple of M here);
    # spot-checked against the direct sum below
    q = ee(-theta / M)
    return (1 - ee(-theta)) / (M * (1 - q))

def binc_direct(M, theta):
    return sum(ee(-theta * y / M) for y in range(M)) / M

for (M_, th) in [(125, 0.3), (343, -2.7), (1000, 17.25)]:
    assert abs(binc(M_, th) - binc_direct(M_, th)) < 1e-9

random.seed(2026)
stats = dict(blocks=0, h=0, star=0, d1small=0, fail=0, expand=0)
fails = []
def chk(name, ok):
    if not ok:
        stats['fail'] += 1
        if len(fails) < 20:
            fails.append(name)

worst = dict(p=0.0, e0=0.0, cnum=0.0, drift=0.0, weyl=0.0)
for m in [5, 6, 7, 8, 9, 10, 11]:
    b = m + 1
    M = m ** 3
    for blkno in range(12):
        X = random.randint(1, m - 1)
        U, al, be = (random.randint(-m * m, m * m) for _ in range(3))
        k1 = random.randint(0, 5)
        N = random.randint(1, m)
        stats['blocks'] += 1
        labs = [bdig(b, 3, qY(m, X, U, al, be, k1 + i)) for i in range(N)]
        g = math.gcd(X, m)
        Ys = [qY(m, X, U, al, be, k1 + i) for i in range(N)]
        for h in sres(b):
            if h == 0:
                continue
            stats['h'] += 1
            E = sum(ee(h * l / b) for l in labs)
            aE = abs(E)
            if aE < 1e-6:
                continue
            kappa = h / b
            cs = {}
            Ss = {}
            tot = 0
            for j in sres(M):
                nu = h + j * b
                S = sum(ee(nu * Y / M) for Y in Ys)
                c = binc(M, j + kappa)
                cs[j] = c; Ss[j] = S
                tot += c * S
            if abs(tot - E) > 1e-6 * max(1, aE):
                stats['expand'] += 1
            A = math.ceil(b / aE - 1e-12)
            for j0 in sres(M):
                c, S = abs(cs[j0]), abs(Ss[j0])
                if aE > 2 * c * S + TOL:
                    continue
                stats['star'] += 1
                nu = h + j0 * b
                d1 = next(d for d in range(1, m + 1) if (d * nu * X) % m == 0)
                if d1 < 16 * A * A:
                    stats['d1small'] += 1
                r = g * d1
                chk("m | rν", (r * nu) % m == 0)
                p = r * nu // m
                chk("p != 0", p != 0)
                chk("T1", b <= 2 * A * S + TOL)
                chk("T2'", b <= 2 * A * m * c + TOL)
                chk("|c|2|p|m <= rb", c * 2 * abs(p) * m <= r * b + TOL)
                worst['cnum'] = max(worst['cnum'], c * 2 * abs(p) * m / (r * b))
                chk("|p| <= A r", abs(p) <= A * r)
                worst['p'] = max(worst['p'], abs(p) / (A * r))
                x = (2 * p * X) % m
                if x != 0:
                    e0 = x if 2 * x <= m else x - m
                    chk("drift", S * abs(e0) <= r * m + TOL)
                    worst['drift'] = max(worst['drift'], S * abs(e0) / (r * m))
                    chk("|e0| < 2Ar", abs(e0) < 2 * A * r)
                    worst['e0'] = max(worst['e0'], abs(e0) / (2 * A * r))
                Ap = 1
                while Ap * Ap <= d1:
                    chk("weyl", S <= m / Ap + Ap * Ap + TOL)
                    worst['weyl'] = max(worst['weyl'], S / (m / Ap + Ap * Ap))
                    Ap += 1
print(stats)
print("worst ratios:", {k: round(v, 4) for k, v in worst.items()})
print("first failures:", fails)
sys.exit(1 if stats['fail'] or stats['expand'] else 0)
