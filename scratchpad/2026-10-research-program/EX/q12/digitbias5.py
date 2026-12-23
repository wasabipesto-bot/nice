"""b = 3, mu = 11 (L = 15): bottom-window digit deviation of n^3 (extends digitbias2.out)."""
b, mu = 3, 11; L = mu + 4; bm = b ** mu; c0 = [0] * b; N = 0
for n in range(b ** (L - 1), b ** L):
    c0[(n ** 3 // bm) % b] += 1; N += 1
print(f"b=3 L={L} mu={mu}: dev at mu {max(abs(c / N - 1 / b) for c in c0):.5f}; 2*3^(-(mu+4)/3) = {2 * 3 ** (-(mu + 4) / 3):.5f}")
