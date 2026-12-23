# Analysis of lowcount output: ratios rho = actual/model per (d, x, s), and the depth-1 posterior prediction
# pred(d, x, s) = sum_{s'} W_{2,2d}(s' | s) rho_1^{(x,s')}, with W(s'|s) = P_2^{s'} K(s' -> s) / P_{2d}^s (r = 1, A empty).
import sys, math
from fractions import Fraction as Fr

lines = [l.split() for l in open(sys.argv[1]) if l.strip() and not l.startswith('#')]
hdr = [l for l in open(sys.argv[1]) if l.startswith('#')][0]
b = int(hdr.split('b=')[1].split()[0]); D = int(hdr.split('D=')[1].split()[0]); tot = int(hdr.split('total=')[1])
cnt = {}
for d, x, a0, a1, a2 in lines:
    cnt[(int(d), int(x))] = (int(a0), int(a1), int(a2))

def P(n, s):  # model: n iid letters contain x exactly s times, others distinct (from b - 1 letters)
    return Fr(math.comb(n, s) * math.perm(b - 1, n - s), b ** n)
def K(n, sp, s, nn):  # sp -> s with nn further letters after n letters
    dl = s - sp
    if dl < 0 or dl > nn: return Fr(0)
    F = b - 1 - (n - sp)
    return Fr(math.comb(nn, dl) * (math.perm(F, nn - dl) if F >= nn - dl else 0), b ** nn)

print(f"b={b} D={D} (n uniform mod b^D = {tot})")
print("d s | model P      | rho_max_x rho_aggr rho_min_x | pred_max  max|rho-pred|")
for d in range(1, D + 1):
    for s in range(3):
        Pm = P(2 * d, s)
        rho = [Fr(cnt[(d, x)][s], tot) / Pm for x in range(b)]
        aggr = Fr(sum(cnt[(d, x)][s] for x in range(b)), tot) / (b * Pm)
        preds = []
        for x in range(b):
            pr = Fr(0)
            for sp in range(3):
                P1 = P(2, sp)
                if P1 == 0: continue
                rho1 = Fr(cnt[(1, x)][sp], tot) / P1
                pr += P1 * K(2, sp, s, 2 * d - 2) / Pm * rho1
            preds.append(pr)
        dev = max(abs(rho[x] - preds[x]) for x in range(b))
        print(f"{d} {s} | {float(Pm):.6e} | {float(max(rho)):9.4f} {float(aggr):8.4f} {float(min(rho)):9.4f} | "
              f"{float(max(preds)):8.4f} {float(dev):8.4f}")
# Lemma T sanity: posterior weights are stochastic
for d in range(1, D + 1):
    for s in range(3):
        w = sum(P(2, sp) * K(2, sp, s, 2 * d - 2) for sp in range(3)) / P(2 * d, s)
        assert w == 1, (d, s, w)
print("posterior weights W_{2,2d}(.|s) sum to 1 exactly for all d, s (Chapman-Kolmogorov)")
