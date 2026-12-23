"""Digit-marginal deviation of n^3 over the cube window [mu, l3), n uniform on [b^(L-1), b^L), D = 1 (and D = 2 for b = 3):
for each window position j, dev_j = max_d |P(d_j(n^3) = d) - 1/b|. Prints the profile (bottom ... top) and its max.
The first-order (mean-field) part of Delta is a signed sum of these deviations over the four corners."""
for b, Ls, Ds in ((3, range(5, 12), (1, 2)), (5, range(4, 8), (1,)), (7, range(4, 6), (1,)), (9, (4,), (1,)), (11, (4,), (1,))):
    for D in Ds:
        for L in Ls:
            mu = L - D - 3; l3 = 2 * L + 4 * D
            if mu < 0:
                continue
            W = l3 - mu
            cnt = [[0] * b for _ in range(W)]; N = 0
            for n in range(b ** (L - 1), b ** L):
                x = n ** 3 // b ** mu
                for j in range(W):
                    cnt[j][x % b] += 1; x //= b
                N += 1
            dev = [max(abs(c / N - 1 / b) for c in row) for row in cnt]
            prof = ' '.join(f'{d:.3f}' for d in dev)
            print(f'b={b} L={L} D={D} mu={mu}: max dev {max(dev):.4f} (bottom {dev[0]:.4f}, top {dev[-1]:.4f}); profile: {prof}')
