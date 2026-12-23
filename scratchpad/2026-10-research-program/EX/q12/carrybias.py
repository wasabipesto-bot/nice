"""Carry bit kappa(n) = [n^3 mod b^mu + rho_2 >= b^mu], rho_2 = ((n+r)^3 - n^3) mod b^mu, against its translate
probability rho_2/b^mu. Prints E_n[kappa - rho_2/b^mu] and the correlation with the digit q2_0 = digit mu of
((n+r)^3 - n^3) mod b^(mu+1) (the bottom-window addend of corner 2), n uniform on [b^(L-1), b^L), L = mu + 4 (D = 1)."""
for b in (3, 5, 7):
    for mu in range(1, 9):
        L = mu + 4
        if b ** L > 1_600_000:
            break
        bm = b ** mu
        for r in (1, 2):
            tot = 0.0; N = 0; corr = [0.0] * b; cnt = [0] * b
            for n in range(b ** (L - 1), b ** L):
                E = (n + r) ** 3 - n ** 3
                rho = E % bm; z = (n ** 3) % bm
                kap = 1 if (rho > 0 and z + rho >= bm) else 0
                x = kap - rho / bm
                q0 = (E // bm) % b
                tot += x; N += 1; corr[q0] += x; cnt[q0] += 1
            print(f"b={b} mu={mu} r={r}: E[kappa - rho/b^mu] = {tot / N:+.5f};  by q2_0: " +
                  " ".join(f"{d}:{corr[d] / N:+.5f}" for d in range(b)))
