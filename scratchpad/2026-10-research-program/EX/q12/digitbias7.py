"""b = 7, mu = 4, 5 (L = mu + 4): bottom-window digit deviation of n^3 (extends digitbias3.out)."""
b = 7
for mu in (4, 5):
    L = mu + 4; bm = b ** mu; c0 = [0] * b; N = 0
    for n in range(b ** (L - 1), b ** L):
        c0[(n ** 3 // bm) % b] += 1; N += 1
    print(f"b=7 L={L} mu={mu}: dev at mu {max(abs(c / N - 1 / b) for c in c0):.5f}; b^(-mu/3) = {b ** (-mu / 3):.5f}", flush=True)
