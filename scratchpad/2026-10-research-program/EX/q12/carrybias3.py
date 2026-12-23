"""Same statistic as carrybias.py at b = 3, mu = 10 (L = 14)."""
b, mu = 3, 10; L = mu + 4; bm = b ** mu
for r in (1, 2):
    tot = 0.0; corr = [0.0] * b; N = 0
    for n in range(b ** (L - 1), b ** L):
        E = (n + r) ** 3 - n ** 3; rho = E % bm; z = (n ** 3) % bm
        kap = 1 if (rho > 0 and z + rho >= bm) else 0
        x = kap - rho / bm; q0 = (E // bm) % b
        tot += x; corr[q0] += x; N += 1
    print(f"b={b} mu={mu} r={r}: E[kappa - rho/b^mu] = {tot / N:+.5f};  by q2_0: " + " ".join(f"{d}:{corr[d] / N:+.5f}" for d in range(b)), flush=True)
