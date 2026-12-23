"""Bottom-window digit deviation of n^3 for b = 3, mu = 8, 9 (L = mu + 4, D = 1): max_d |P(d_mu(n^3) = d) - 1/3| and
the same for the next position mu + 1. Extends digitbias.out / marginals.out."""
b = 3
for mu in (8, 9):
    L = mu + 4; c0 = [0] * b; c1 = [0] * b; N = 0
    for n in range(b ** (L - 1), b ** L):
        x = n ** 3 // b ** mu
        c0[x % b] += 1; c1[(x // b) % b] += 1; N += 1
    print(f"b=3 L={L} mu={mu}: dev at mu {max(abs(c / N - 1 / b) for c in c0):.5f}, at mu+1 {max(abs(c / N - 1 / b) for c in c1):.5f}, 3^(-mu/3) = {3 ** (-mu / 3):.5f}")
