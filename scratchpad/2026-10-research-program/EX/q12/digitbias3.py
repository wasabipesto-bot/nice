"""Bottom-window digit deviation of n^3 for b = 5, mu = 4, 5 (L = mu + 4, D = 1) and b = 7, mu = 2, 3:
max_d |P(d_mu(n^3) = d) - 1/b|. Extends marginals.out."""
for b, mus in ((5, (4, 5)), (7, (2, 3))):
    for mu in mus:
        L = mu + 4; c0 = [0] * b; N = 0; bm = b ** mu
        for n in range(b ** (L - 1), b ** L):
            c0[(n ** 3 // bm) % b] += 1; N += 1
        print(f"b={b} L={L} mu={mu}: dev at mu {max(abs(c / N - 1 / b) for c in c0):.5f}; b^(-mu/3) = {b ** (-mu / 3):.5f}", flush=True)
