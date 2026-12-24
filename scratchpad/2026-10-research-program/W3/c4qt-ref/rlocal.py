# Theorem R of W3/C4-QT.md at one prime, local and exhaustive over maximal rectangles of a chosen vertex set
# (my own program, from the definition).  Base b = c * p^a (c a unit at p); the congruence at p is
#   p^N | z * (z^2 + 3 z y + 3 y^2),  z = b^s x,  N = a(3s+e).
# Vertex sets: x = p^xi * x', y = p^eta * y' (and y = 0); x' contains the units < UX and, for every y' and both
# roots lambda of l^2 + 3l + 3 mod p^a, the unit with c^s x' = lambda y' (mod p^a) (so that (L)-pairs are plentiful).
# Every maximal rectangle (closure of the y-neighbourhoods) is classified: (R-S) by the minima, (R-L) by (i)-(iv),
# exactly one must hold; class counts |W|, |V| and (|W|+1)|V|.  Random subsets (inside and across maximal
# rectangles) test the "if and only if".  Mutants: (ii) with a - 2 xi0 + 1; the bound (|W|+1)|V| <= 3.
import sys, random

def vp(n, p):
    if n == 0:
        return 10 ** 6
    k = 0
    while n % p == 0:
        n //= p; k += 1
    return k

def roots(p, k):
    m = p ** k
    return [l for l in range(m) if (l * l + 3 * l + 3) % m == 0]

def run(p, a, s, e, c, UX, UY, seed):
    rng = random.Random(seed)
    N = a * (3 * s + e); P = p ** N; b = c * p ** a; bs = pow(b, s, P); t = 1 if p == 3 else 0
    cs = pow(c, s, p ** a)
    yu = [u for u in range(1, UY) if u % p]
    xu = set(u for u in range(1, UX) if u % p)
    if p % 3 == 1:
        m = p ** a; inv = pow(cs, -1, m)
        for l in roots(p, a):
            for v in yu:
                xu.add((l * v * inv) % m or m)
    xu = sorted(u for u in xu if u % p)
    xs = [p ** xi * u for xi in range(0, a * (s + e) + 2) for u in xu]
    ys = [0] + [p ** eta * u for eta in range(0, a * (2 * s + e) + 2) for u in yu]
    def cong(x, y):
        z = bs * x % P
        return z * ((z * z + 3 * z * y + 3 * y * y) % P) % P == 0
    nb = {}
    for j, y in enumerate(ys):
        mask = 0
        for i, x in enumerate(xs):
            if cong(x, y):
                mask |= 1 << i
        nb[j] = mask
    def RS(X, Y):
        al = min(vp(x, p) for x in X); ga = min(vp(y, p) for y in Y)
        return 3 * al >= a * e and 2 * al + ga + t >= a * (s + e) and al + 2 * ga + t >= a * (2 * s + e)
    def RL(X, Y, mut=False):
        if not (e == 1 and p % 3 == 1):
            return False, None
        xi0 = min(vp(x, p) for x in X)
        if not 3 * xi0 < a:
            return False, None
        k = a - 3 * xi0; m = p ** k
        if any(y == 0 or vp(y, p) != a * s + xi0 for y in Y):
            return False, None
        lim = a - 2 * xi0 + (1 if mut else 0)
        if any(not (vp(x, p) == xi0 or vp(x, p) >= lim) for x in X):
            return False, None
        W = set(); V = set(y // p ** (a * s + xi0) % m for y in Y)
        csk = pow(c, s, m)
        for x in X:
            if vp(x, p) == xi0:
                xp = x // p ** xi0
                u = csk * xp % m
                W.add(u)
                for v in V:
                    if (u * u + 3 * u * v + 3 * v * v) % m:
                        return False, None
        return True, (len(W), len(V))
    # closure
    gens = set(v for v in nb.values() if v)
    closed = set(gens); frontier = list(gens)
    while frontier:
        nf = []
        for c1 in frontier:
            for g in gens:
                i2 = c1 & g
                if i2 and i2 not in closed:
                    closed.add(i2); nf.append(i2)
        frontier = nf
        if len(closed) > 200000:
            print('closure too large'); break
    fails = 0; nL = 0; nS = 0; vals = {}; mutfail = 0; mut3 = 0; xi0pos = 0
    for cm in closed:
        X = [xs[i] for i in range(len(xs)) if cm >> i & 1]
        Y = [ys[j] for j in nb if nb[j] & cm == cm]
        rs = RS(X, Y); rl, cl = RL(X, Y)
        if rs == rl:
            fails += 1
        if rl:
            nL += 1; vals[cl] = vals.get(cl, 0) + 1
            if (cl[0] + 1) * cl[1] > 3:
                mut3 += 1
            if min(vp(x, p) for x in X) > 0:
                xi0pos += 1
            if not RL(X, Y, mut=True)[0]:
                mutfail += 1
        if rs:
            nS += 1
    # random subsets: the "iff"
    rfail = 0; ncong = 0; trials = 0
    cl_list = list(closed)
    for _ in range(20000):
        trials += 1
        if rng.random() < 0.6 and cl_list:
            cm = rng.choice(cl_list)
            Xi = [i for i in range(len(xs)) if cm >> i & 1]
            Yi = [j for j in nb if nb[j] & cm == cm]
            X = [xs[i] for i in rng.sample(Xi, min(len(Xi), rng.randint(1, 4)))]
            Y = [ys[j] for j in rng.sample(Yi, min(len(Yi), rng.randint(1, 4)))]
            if rng.random() < 0.3:
                X.append(rng.choice(xs))
        else:
            X = rng.sample(xs, rng.randint(1, 3)); Y = rng.sample(ys, rng.randint(1, 3))
        allc = all(cong(x, y) for x in X for y in Y)
        ncong += allc
        rs = RS(X, Y); rl = RL(X, Y)[0]
        if allc != (rs or rl) or (rs and rl):
            rfail += 1
            if rfail <= 3:
                print('IFF FAIL', p, a, s, e, X, Y, allc, rs, rl)
    print('R p=%d a=%d s=%d e=%d c=%d: |xs|=%d |ys|=%d maximal rectangles %d (R-S %d, R-L %d, failures of exactly-one %d; R-L with xi0>0: %d); (|W|,|V|) counts %s; mutant (ii)+1 fails on %d; mutant (|W|+1)|V|<=3 fails on %d; random subsets %d (%d congruent): iff failures %d'
          % (p, a, s, e, c, len(xs), len(ys), len(closed), nS, nL, fails, xi0pos, sorted(vals.items()), mutfail, mut3, trials, ncong, rfail), flush=True)

for (p, a, s, e, c) in [(7, 1, 1, 1, 2), (7, 2, 1, 1, 2), (7, 4, 1, 1, 2), (7, 4, 2, 1, 3), (7, 5, 1, 1, 2), (13, 1, 2, 1, 2), (13, 4, 1, 1, 2),
                        (3, 2, 1, 1, 2), (3, 4, 1, 0, 2), (2, 4, 1, 1, 3), (5, 3, 1, 1, 2), (7, 4, 1, 0, 2)]:
    run(p, a, s, e, c, UX=50 if p ** a > 50 else p ** a + 1, UY=20, seed=p * 100 + a)
