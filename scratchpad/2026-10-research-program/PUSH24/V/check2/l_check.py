# Independent numerical test of PROOF.md Lemma 3.1 (a), (b) and of the envelope of Lemma 3.3:
#   eps(x) = (1/b) sum_a p(a) e(-a x),  p = f - 1,  S = ||p||_2
#   (a) |eps| <= S/sqrt(b);  (b) sum_a sup_{[a/b,(a+1)/b]} |eps| <= (1+2pi) S
#   L3.3: sup_{cell a} |phi_f| <= g(a) := min(1, env(a) + eps*(a)), sum g <= ln b + 4 + (1+2pi) S
# Sup over a cell is estimated by the max over R+1 equally spaced samples (both endpoints included),
# i.e. from below; R = 8 and R = 32 are compared to show the estimate has converged.
# (A first version added the global derivative slack (1/(2bR)) sup|eps'|; that slack is ~ pi sqrt(b) S/R
# summed over the cells and swamped the quantity at b = 4096, so it was dropped.)
import cmath, math, random, sys

def fft(a):
    n = len(a)
    a = list(a)
    j = 0
    for i in range(1, n):
        bit = n >> 1
        while j & bit:
            j ^= bit; bit >>= 1
        j |= bit
        if i < j:
            a[i], a[j] = a[j], a[i]
    length = 2
    while length <= n:
        w = cmath.exp(-2j * math.pi / length)
        half = length // 2
        ws = [w ** k for k in range(half)]
        for s in range(0, n, length):
            for k in range(half):
                u = a[s + k]; v = a[s + k + half] * ws[k]
                a[s + k] = u + v; a[s + k + half] = u - v
        length <<= 1
    return a

def env(b, a):
    m = min(a, b - a)
    return 1.0 if m <= 1 else 1.0 / (2 * (m - 1))

def analyse(b, f, R):
    p = [f[a] - 1 for a in range(b)]
    S = math.sqrt(sum(abs(x) ** 2 for x in p))
    n = b * R
    E = fft(p + [0] * (n - b))                 # E[m] = b * eps(m/(bR))
    F = fft(list(f) + [0] * (n - b))           # b * phi_f(m/(bR))
    dmax = (2 * math.pi / b) * sum(a * abs(p[a]) for a in range(b))
    dphi = (2 * math.pi / b) * sum(a for a in range(b))
    slack = 0.0
    sup_eps_all = max(abs(x) for x in E) / b
    epsstar = []
    sumg = 0.0
    worst_env = -1e9
    for a in range(b):
        idx = [(a * R + r) % n for r in range(R + 1)]
        es = max(abs(E[i]) for i in idx) / b + slack
        epsstar.append(es)
        g = min(1.0, env(b, a) + es)
        sumg += g
        ph = max(abs(F[i]) for i in idx) / b      # sampled |phi_f| on the cell (lower estimate)
        worst_env = max(worst_env, ph - g)
    return S, sup_eps_all, sum(epsstar), sumg, worst_env

def phases_to_f(th):
    return [cmath.exp(2j * math.pi * t) for t in th]

def run(b, R, rng, out):
    tests = []
    # random small phases scaled to target S (Theorem V regime: box of radius rho0)
    for S_target in (0.5, 2.0, 10.0):
        th = [rng.uniform(-1, 1) for _ in range(b)]
        sc = S_target / (2 * math.pi * math.sqrt(sum(t * t for t in th)))
        tests.append(("rand-small S~%g" % S_target, [t * sc for t in th]))
    tests.append(("rand-full", [rng.random() for _ in range(b)]))
    tests.append(("one-digit c=b-1, 1/2", [0.0] * (b - 1) + [0.5]))
    tests.append(("one-digit c=b/2, 1/2", [0.5 if a == b // 2 else 0.0 for a in range(b)]))
    tests.append(("linear a/(2b)", [a / (2 * b) for a in range(b)]))
    tests.append(("linear 3a/b", [3 * a / b for a in range(b)]))
    tests.append(("alternating high freq", [0.5 * (a % 2) for a in range(b)]))
    tests.append(("chirp a^2/(2b)", [a * a / (2 * b) for a in range(b)]))
    if b & (b - 1) == 0:
        tests.append(("Thue-Morse", [0.5 * (bin(a).count("1") % 2) for a in range(b)]))
    for name, th in tests:
        f = phases_to_f(th)
        S, se, sstar, sumg, we = analyse(b, f, R)
        ratio = sstar / S if S > 0 else 0
        okA = se <= S / math.sqrt(b) + 1e-12
        okB = sstar <= (1 + 2 * math.pi) * S + 1e-12
        bound = math.log(b) + 4 + (1 + 2 * math.pi) * S
        okG = sumg <= bound + 1e-9
        okE = we <= 1e-9
        out.append((b, name, S, ratio, okA, okB, sumg, bound, okG, we, okE))

if __name__ == "__main__":
    rng = random.Random(20261212)
    out = []
    R = int(sys.argv[1]) if len(sys.argv) > 1 else 8
    for b in [16, 64, 256, 1024, 4096]:
        if R * b <= 2 ** 17:
            run(b, R, random.Random(20261212 + b), out)
    nf = 0
    print("R = %d samples per cell; b | test | S | sum eps*/S (sampled)" % R + " | (a) | (b) | sum g | ln b+4+(1+2pi)S | ok | max(sampled|phi_f| - g) | ok")
    for r in out:
        b, name, S, ratio, okA, okB, sumg, bound, okG, we, okE = r
        nf += (not okA) + (not okB) + (not okG) + (not okE)
        print("%5d | %-24s | %8.3f | %6.3f | %s | %s | %9.3f | %9.3f | %s | %+.2e | %s" %
              (b, name, S, ratio, okA, okB, sumg, bound, okG, we, okE))
    print("max ratio sum eps*/S over all tests: %.3f (bound 1+2pi = %.3f)" % (max(r[3] for r in out), 1 + 2 * math.pi))
    print("failures:", nf)
