"""PR 122 referee B: analyse denum outputs (law of D on real roots, unconditional and given balanced parts)."""
import glob, math, sys

E1 = math.exp(-1); A = 1 - E1; V = E1 - 2 * E1 * E1

def Phi(x): return 0.5 * (1 + math.erf(x / math.sqrt(2)))

def occ_law(n, m):
    P = [0.0] * (m + 1); P[0] = 1.0
    for _ in range(n):
        Q = [0.0] * (m + 1)
        for k in range(m + 1):
            if P[k]:
                Q[k] += P[k] * k / m
                if k < m: Q[k + 1] += P[k] * (m - k) / m
        P = Q
    return P

def conv(a, b):
    c = [0.0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): c[i + j] += x * y
    return c

def law_from(ms, b):
    L = [1.0]
    for m in ms: L = conv(L, occ_law(m, m))
    L = L + [0.0] * (b + 1 - len(L))
    return L[:b + 1]

def stats(h):
    n = sum(h)
    if n == 0: return 0, float('nan'), float('nan')
    mu = sum(k * x for k, x in enumerate(h)) / n
    var = sum(k * k * x for k, x in enumerate(h)) / n - mu * mu
    return n, mu, var

def ks_gauss(h, b):
    n = sum(h); s = math.sqrt(V * b); F = 0.0; worst = 0.0; worstcc = 0.0
    for k, x in enumerate(h):
        g_lo = Phi((k - A * b) / s)           # value just below the jump at k: F(k-) vs Phi
        worst = max(worst, abs(F - g_lo))
        F += x / n
        worst = max(worst, abs(F - g_lo))
        worstcc = max(worstcc, abs(F - Phi((k + 0.5 - A * b) / s)))
    return worst, worstcc

def ks_law(h, L):
    n = sum(h); F = 0.0; G = 0.0; w = 0.0
    for k in range(len(L)):
        F += (h[k] / n if k < len(h) else 0); G += L[k]; w = max(w, abs(F - G))
    return w

def ks_emp(h1, h2):
    n1, n2 = sum(h1), sum(h2); F1 = F2 = 0.0; w = 0.0
    for a, c in zip(h1, h2):
        F1 += a / n1; F2 += c / n2; w = max(w, abs(F1 - F2))
    return w

def main(d):
    rows = []
    files = sorted(glob.glob(d + '/ex_*.txt') + glob.glob(d + '/sm_*.txt'), key=lambda f: int(f.split('_')[-1][:-4]))
    print("b kind n_all P(E2) | given E2: mean-ab var/(vb) KS_Gauss KS_Gauss_cc KS_model2 KS_uncond | uncond: mean-ab var/(vb) KS_Gauss KS_model0 | E3: n KS_model3 KS_Gauss | per-class max KS_model2 (classes>=2000) | sieve: n KS_model2 | ref b^-1/4 t^3/4")
    for f in files:
        lines = open(f).read().split('\n')
        hdr = lines[0].split(); b = int(hdr[1]); kind = 'exh' if f.split('/')[-1].startswith('ex') else 'smp'
        M = b - 1
        H = {0: {}, 2: {}, 3: {}}
        for ln in lines[1:]:
            if not ln.startswith('H'): continue
            p = ln.split(); k = int(p[0][1:]); c = int(p[1]); H[k][c] = [int(x) for x in p[2:]]
        pool = {k: [sum(H[k][c][D] for c in range(M)) for D in range(b + 1)] for k in H}
        ms2 = [b // 2, b - b // 2]; ms3 = [b // 3, 2 * b // 3 - b // 3, b - 2 * b // 3]
        L0 = occ_law(b, b); L2 = law_from(ms2, b); L3 = law_from(ms3, b)
        n0, mu0, v0 = stats(pool[0]); n2, mu2, v2 = stats(pool[2]); n3, mu3, v3 = stats(pool[3])
        g2, g2cc = ks_gauss(pool[2], b); g0, _ = ks_gauss(pool[0], b); g3, _ = ks_gauss(pool[3], b)
        k2 = ks_law(pool[2], L2); k0 = ks_law(pool[0], L0); k3 = ks_law(pool[3], L3); ku = ks_emp(pool[2], pool[0])
        target = (b * (b - 1) // 2) % M
        sieve = [c for c in range(M) if (c * c + c ** 3) % M == target]
        hs = [sum(H[2][c][D] for c in sieve) for D in range(b + 1)]
        ks_s = ks_law(hs, L2) if sum(hs) else float('nan')
        pc = [ks_law(H[2][c], L2) for c in range(M) if sum(H[2][c]) >= 2000]
        pcm = max(pc) if pc else float('nan')
        ref = b ** -0.25 * math.log(b) ** 0.75
        print(f"{b} {kind} {n0} {n2/n0:.4f} | {mu2-A*b:+.3f} {v2/(V*b):.3f} {g2:.4f} {g2cc:.4f} {k2:.4f} {ku:.4f} | "
              f"{mu0-A*b:+.3f} {v0/(V*b):.3f} {g0:.4f} {k0:.4f} | {n3} {k3:.4f} {g3:.4f} | {pcm:.4f} ({len(pc)}) | "
              f"{sum(hs)} {ks_s:.4f} | {ref:.3f}")
        # model reference values
        mm2 = sum(k * x for k, x in enumerate(L2)); vm2 = sum(k * k * x for k, x in enumerate(L2)) - mm2 ** 2
        mm0 = sum(k * x for k, x in enumerate(L0)); vm0 = sum(k * k * x for k, x in enumerate(L0)) - mm0 ** 2
        rows.append((b, mm2 - A * b, vm2 / (V * b), mm0 - A * b, vm0 / (V * b), ks_gauss([x * 1e12 for x in L2], b)[0],
                     ks_gauss([x * 1e12 for x in L0], b)[0]))
    print("\nmodel laws: b | E2 model: mean-ab var/(vb) KS_Gauss | uncond model: mean-ab var/(vb) KS_Gauss")
    for r in rows: print(f"{r[0]} | {r[1]:+.3f} {r[2]:.3f} {r[5]:.4f} | {r[3]:+.3f} {r[4]:.3f} {r[6]:.4f}")

if __name__ == '__main__':
    main(sys.argv[1])
