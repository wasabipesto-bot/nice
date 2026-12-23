"""Agreement profile of the four corners: for each cube-window position j (0 = digit mu) and square-window position,
the fraction of box elements (n; r, s) whose corner digits satisfy X1_j = X3_j and X2_j = X4_j ('13|24'), or
X1_j = X2_j and X3_j = X4_j ('12|34'). At a position where either holds for every element, a unimodular factor
cancels identically (it enters as |phi|^2 |phi|^2); only the modulus of phi_j matters there."""
import sys
b, L, D = map(int, sys.argv[1:4])
mu = L - D - 3; l3 = 2 * L + 4 * D; l2 = L + 4 * D; R = b ** D
Wc, Ws = l3 - mu, l2 - mu
a13 = [0] * Wc; a12 = [0] * Wc; s13 = [0] * Ws; s12 = [0] * Ws; N = 0
Jlo, Jhi = b ** (L - 1), b ** L
for r in range(1, R):
    for s in range(-(R - 1), R):
        if s == 0: continue
        h = [0, r, s * b ** mu, r + s * b ** mu]
        lo = max(Jlo - x for x in h); hi = min(Jhi - x for x in h)
        lo = max(lo, Jlo); hi = min(hi, Jhi)
        for n in range(lo, hi):
            X = [((n + x) ** 3 // b ** mu) % b ** Wc for x in h]
            Y = [((n + x) ** 2 // b ** mu) % b ** Ws for x in h]
            for j in range(Wc):
                d = [(v // b ** j) % b for v in X]
                a13[j] += d[0] == d[2] and d[1] == d[3]; a12[j] += d[0] == d[1] and d[2] == d[3]
            for j in range(Ws):
                d = [(v // b ** j) % b for v in Y]
                s13[j] += d[0] == d[2] and d[1] == d[3]; s12[j] += d[0] == d[1] and d[2] == d[3]
            N += 1
print(f'b={b} L={L} D={D} elems={N}')
print('cube   13|24: ' + ' '.join(f'{x / N:.2f}' for x in a13))
print('cube   12|34: ' + ' '.join(f'{x / N:.2f}' for x in a12))
print('square 13|24: ' + ' '.join(f'{x / N:.2f}' for x in s13))
print('square 12|34: ' + ' '.join(f'{x / N:.2f}' for x in s12))
