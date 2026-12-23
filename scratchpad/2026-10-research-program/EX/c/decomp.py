# Sanity check of the Bohr decomposition (CONDITIONAL.md, Lemma B) at small prime b. Pure Python.
# v = 1_D * e(theta_d); Spec = {h : |v^(h)| >= eps}; B = Bohr set radius rho = eps/pi;
# s = v * mu_B (normalized convolution), r = v - s. Checks every inequality of Lemma B numerically.
import cmath, math, random
random.seed(12345)
E = lambda x: cmath.exp(2j * math.pi * x)
def dft(f, b):  # f^(h) = mean_d f(d) e(-hd/b)
    w = [E(-k / b) for k in range(b)]
    return [sum(f[d] * w[(h * d) % b] for d in range(b)) / b for h in range(b)]
def realsup(f, b, grid):  # sup over beta=(j+t)/b of |mean f(d) e(-beta d)|
    best = 0.0
    for j in range(b):
        for t in range(grid + 1):
            beta = (j + t / grid) / b
            z = sum(f[d] * E(-beta * d) for d in range(b)) / b
            best = max(best, abs(z))
    return best
def wsum(f, b, grid):  # sum_j sup_t |mean f(d) e(-(j+t)d/b)|
    tot = 0.0
    for j in range(b):
        m = 0.0
        for t in range(grid + 1):
            beta = (j + t / grid) / b
            m = max(m, abs(sum(f[d] * E(-beta * d) for d in range(b)) / b))
        tot += m
    return tot
def make_v(b, mode):
    if mode == 'interval':
        D = list(range((b + 4) // 5))
    else:
        D = random.sample(range(b), (b + 4) // 5)
    v = [0j] * b
    hs = random.sample(range(1, b), 3)
    for d in D:
        if mode == 'random':
            v[d] = E(random.random())
        elif mode == 'char':
            v[d] = E(hs[0] * d / b)
        elif mode == 'two':
            z = E(hs[0] * d / b) + E(hs[1] * d / b)
            v[d] = z / abs(z) if abs(z) > 1e-12 else 1
        elif mode == 'interval':
            v[d] = E(random.random() * 0.2)
    return v
def run(b, eps, trials, grid, mode):
    worst = {}
    for _ in range(trials):
        v = make_v(b, mode)
        vh = dft(v, b)
        spec = [h for h in range(b) if abs(vh[h]) >= eps]
        k = len(spec); rho = eps / math.pi
        B = [x for x in range(b) if all(min((h * x / b) % 1, 1 - (h * x / b) % 1) <= rho for h in spec)]
        s = [sum(v[(d - x) % b] for x in B) / len(B) for d in range(b)]
        r = [v[d] - s[d] for d in range(b)]
        sh = dft(s, b); rh = dft(r, b)
        rec = dict(maxabs_s=max(abs(z) for z in s), k=k, k_bound=eps ** -2,
                   sup_rhat=max(abs(z) for z in rh), sup_rhat_bound=2 * eps,
                   F_r=realsup(r, b, grid), F_r_bound=2 * eps * (6 + 2 * math.log(1 / eps)),
                   l1_shat=sum(abs(z) for z in sh), l1_bound=(2 / rho) ** (k / 2),
                   B_over_b=len(B) / b, B_lower=(rho / 2) ** k,
                   W_s=wsum(s, b, grid), W_bound=sum(abs(z) for z in sh) * (4 + math.log(b)))
        for key, val in rec.items(): worst.setdefault(key, []).append(val)
    print(f"b={b} eps={eps} mode={mode} trials={trials} grid=1/{grid}")
    for key, vals in worst.items():
        print(f"  {key:15s} min={min(vals):.4g} max={max(vals):.4g}")
for b, eps, mode in [(61, 0.15, 'char'), (61, 0.08, 'two'), (61, 0.1, 'interval'), (101, 0.12, 'char'), (101, 0.07, 'two'), (101, 0.08, 'interval'), (101, 0.2, 'random')]:
    run(b, eps, 2, 16, mode)
