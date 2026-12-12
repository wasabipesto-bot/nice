"""t1_chi.py b L [samples] : from hist_b{b}_L{L}.txt, for each class (w, t) with >= 2000 roots, estimate
sup over the minor set m of |chi(theta)|/|A| (random samples + coordinate hill-climb), and compare with
|A|^(-1/2) and with the model value max over the samples of |mu_theta|^w.  theta_{b-1} = 0 (as in the reduction).
Minor set: distance > 1/4 (Euclidean, mod Z^{b-1}) from every P_J = (J c/(b-1))_c."""
import sys, cmath, math, random, collections
b, L = int(sys.argv[1]), int(sys.argv[2])
S = int(sys.argv[3]) if len(sys.argv) > 3 else 3000
random.seed(1)
d = b - 1
cls = collections.defaultdict(list)
for line in open(f"hist_b{b}_L{L}.txt"):
    x = list(map(int, line.split()))
    cls[(x[0], x[1])].append((x[2], x[3:3 + d]))

def dist2(th):
    best = 9
    for J in range(d):
        s = 0.0
        for c in range(d):
            y = th[c] - J * c / d
            y -= round(y)
            s += y * y
        best = min(best, s)
    return best

def chi(th, rows):
    tot = 0j
    for cnt, v in rows:
        ph = 0.0
        for c in range(d):
            ph += th[c] * v[c]
        tot += cnt * cmath.exp(2j * math.pi * ph)
    return abs(tot)

def mu(th):
    # twisted model: max over J of |mu_{theta - P_J}|
    return max(abs(1 + sum(cmath.exp(2j * math.pi * (th[c] - J * c / d)) for c in range(d))) / b for J in range(d))

print(f"b={b} L={L}")
for (w, t), rows in sorted(cls.items()):
    A = sum(c for c, _ in rows)
    if A < 2000:
        continue
    # compress: distinct vectors
    best = (0, None); mmax = 0
    for _ in range(S):
        th = [random.uniform(-.5, .5) for _ in range(d)]
        if dist2(th) <= 1 / 16:
            continue
        r = chi(th, rows) / A
        mmax = max(mmax, mu(th) ** w)
        if r > best[0]:
            best = (r, th)
    deep = 0
    for _ in range(S):
        th = [random.uniform(-.5, .5) for _ in range(d)]
        if dist2(th) <= 0.35 ** 2:
            continue
        deep = max(deep, chi(th, rows) / A)
    # hill-climb from best
    r, th = best
    step = 0.05
    while step > 1e-3:
        improved = False
        for c in range(d):
            for s in (step, -step):
                th2 = list(th); th2[c] += s
                if dist2(th2) <= 1 / 16:
                    continue
                r2 = chi(th2, rows) / A
                if r2 > r:
                    r, th, improved = r2, th2, True
        if not improved:
            step /= 2
    print(f" w={w} t={t} |A|={A} distinct={len(rows)} sup_m|chi|/|A|~{r:.3e} at dist {math.sqrt(dist2(th)):.3f}"
          f" theta={[round(x,3) for x in th]}  |A|^-1/2={A**-.5:.2e}  model max|mu|^w(samples)={mmax:.2e} twisted model at argmax={mu(th)**w:.2e}; sup over dist>0.35 (samples)={deep:.2e}")
