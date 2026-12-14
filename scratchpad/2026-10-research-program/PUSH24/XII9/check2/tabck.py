# Independent re-implementation of Computation T (PROOF.md section 3), written from the statements of
# Lemmas 4, 5, 6 only.  Two bounds per class:
#   (i)  the author's uniform formula S9 / S1 re-coded from the text;
#   (ii) a tighter rigorous bound: sup of D_T over the exact admissible interval of T/(3M) (resp. T/m),
#        computed by interval subdivision with the Lipschitz constant of sinc^2 (pi), and kappa at its max.
# Lists from (i) must equal the author's; lists from (ii) must be subsets (and show the margin).
import sys
from math import sin, pi, sqrt, gcd, floor
A = 177 / 2000

def F(t):
    t = abs(t)
    return 0.0 if t >= 2 else (2 - t + sin(pi * t) / pi) / 4

def sinc2(u):
    if u == 0: return 1.0
    s = sin(pi * u) / (pi * u); return s * s

def kap(z):
    z = abs(z)
    return 1.0 if z == 0 else (pi * z / sin(pi * z)) ** 2

def Ebar(m, d):
    b = m + 1; t = (A * m - 6) / 2
    return sqrt(m / d) / t * (2 * b / t - 0.5) + 3 * pi ** 2 / (4 * b ** 3)

def run(M0, B=20.0):
    m0 = 9 * M0; b0 = m0 + 1
    wb = {j: 2 * F(j / 9) + 17 / (9 * b0) for j in range(1, 18)}
    t0 = (A * m0 - 6) / 2
    thr9 = 0.5 - Ebar(m0, 9); thr1 = 0.5 - Ebar(m0, 1)
    # ---- 3 | x
    lo9, hi9 = 1.5 * A - 1 / M0, 1.5 * A          # T/(3M)
    tmax9 = floor(B / lo9)
    def sup_sinc2(c, lo, hi, n=64):
        # rigorous upper bound of sinc^2(theta*c) for theta in [lo, hi]: grid + Lipschitz (|d/du sinc^2| <= pi)
        best = 0.0; h = (hi - lo) / n
        for k in range(n + 1):
            best = max(best, sinc2((lo + k * h) * c))
        return min(1.0, best + pi * c * h / 2)
    L9a, L9b = [], []
    for q0 in range(1, 18):
        for t in range(1, tmax9 + 1):
            # admissibility from Lemma 5: no prime other than 3 divides gcd(q0,t); 3|q0 => 3|t; 9|q0 => 9 !| t
            g = gcd(q0, t)
            while g % 3 == 0: g //= 3
            if g > 1: continue
            if q0 % 3 == 0 and t % 3: continue
            if q0 % 9 == 0 and t % 9 == 0: continue
            sa = sb = 0.0
            for j in range(1, 18):
                if j % q0 == 0:
                    i = j // q0
                    k = kap(i * t / (3 * M0))
                    sa += wb[j] * min(1.0, (sinc2(1.5 * A * i * t) + pi * i * t / M0) * k)
                    sb += wb[j] * min(1.0, sup_sinc2(i * t, lo9, hi9) * k)
                else:
                    sa += wb[j] / (4 * B * B); sb += wb[j] / (4 * B * B)
            if sa >= thr9: L9a.append((q0, t, round(sa, 4)))
            if sb >= thr9: L9b.append((q0, t, round(sb, 4)))
    # ---- 3 !| x
    lo1, hi1 = A / 2 - 3 / m0, A / 2              # T/m
    tmax1 = floor(9 * B / lo1)
    P = [p for p in range(1, 18) if p % 3]
    def pr(j):
        g = gcd(j, 9); return j // g, 9 // g
    L1a, L1b = [], []
    for q0 in P:
        for tau in range(1, tmax1 + 1):
            if gcd(q0, tau) != 1: continue
            if (tau - q0) % 9 and (tau + q0) % 9: continue
            sa = sb = 0.0
            for j in range(1, 18):
                p, r = pr(j); w = wb[j] / sqrt(r); ex = (r - 1) * r * r / t0 ** 2
                if p % q0 == 0:
                    i = p // q0
                    k = kap(i * tau / (m0 * r))
                    sa += w * (min(1.0, (sinc2(A / 2 * i * tau / r) + 3 * pi * i * tau / (m0 * r)) * k) + ex)
                    sb += w * (min(1.0, sup_sinc2(i * tau / r, lo1, hi1) * k) + ex)
                else:
                    sa += w * (1 / (4 * B * B) + ex); sb += w * (1 / (4 * B * B) + ex)
            if sa >= thr1: L1a.append((q0, tau, round(sa, 4)))
            if sb >= thr1: L1b.append((q0, tau, round(sb, 4)))
    # empty-case bounds
    e9 = sum(wb.values()) / (4 * B * B)
    e1 = sum(wb[j] / sqrt(pr(j)[1]) * (1 / (4 * B * B) + (pr(j)[1] - 1) * pr(j)[1] ** 2 / t0 ** 2) for j in range(1, 18))
    return dict(thr9=thr9, thr1=thr1, tmax9=tmax9, tmax1=tmax1, e9=e9, e1=e1, L9a=L9a, L9b=L9b, L1a=L1a, L1b=L1b)

for M0 in [int(a) for a in sys.argv[1:]] or [1000000]:
    r = run(M0)
    print('M0', M0, 'thr9 %.6f thr1 %.6f tmax9 %d tmax1 %d S9_empty %.6f S1_empty %.6f' % (r['thr9'], r['thr1'], r['tmax9'], r['tmax1'], r['e9'], r['e1']))
    for key in ('L9a', 'L9b', 'L1a', 'L1b'):
        L = r[key]; byq = {}
        for q, t, s in L: byq.setdefault(q, []).append(t)
        print(' ', key, len(L), {q: v for q, v in sorted(byq.items())})
    # margins: the excluded classes closest to the threshold (author formula)
