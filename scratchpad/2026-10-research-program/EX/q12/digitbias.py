"""Marginal law of the bottom window digit d_mu(n^3), mu = L-D-3, for n uniform on [b^(L-1), b^L):
max_d |P(d) - 1/b|, and the part of it carried by n divisible by p (b = p^e). Exact enumeration."""
import sys
for b, p in ((3, 3), (5, 5), (7, 7)):
    for L in range(4, 11 if b == 3 else (8 if b == 5 else 6)):
        mu = L - 4
        if mu < 0 or b ** L > 3 * 10 ** 6:
            continue
        cnt = [0] * b; cntp = [0] * b; N = 0
        for n in range(b ** (L - 1), b ** L):
            d = (n ** 3 // b ** mu) % b; cnt[d] += 1; N += 1
            if n % p == 0:
                cntp[d] += 1
        dev = max(abs(c / N - 1 / b) for c in cnt)
        Np = sum(cntp); devp = max(abs(c - Np / b) for c in cntp) / N
        print(f"b={b} L={L} mu={mu}: max|P(d)-1/b| = {dev:.5f}; from p|n: {devp:.5f}; p^(-mu/3) = {p ** (-mu / 3):.5f}")
