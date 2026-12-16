# reading B: recompute a random tenth of the classes of the table of Proposition 6 from the definitions of Lemma U,
# and check Lemma U (2), (3), (4) on real bases with exact rationals (own code).
import random, sys
from fractions import Fraction as Fr
from math import gcd, floor

def C2(k): return k * (k - 1) // 2

def classdata(h, a, Z, eps, N, k):
    """quantities of Lemma U computed with the integer N (any representative)"""
    c = (2 * Z * a + a * a * N) % h
    qh = (2 * Z * a + a * a * N - c) // h
    ct = (-c * pow(1 + c * N, -1, h)) % h
    e = 3 * a + 3 * Z * a * a * N + a ** 3 * N * N
    psp = 3 * Z * a * a + a ** 3 * N
    Psi = h * e * k + psp - eps * c * h
    psik = Psi % (h * h)
    tau0 = Fr(psik, h * h)
    X = (Z + a * N) ** 3
    Jk = (X * C2(k) - eps * qh + Psi // (h * h)) % h
    w1 = (Fr(-eps * (c * h + a * a) + ct * Jk * h, h * h)) % 1
    w2 = (w1 + Fr(ct, h)) % 1
    return psik, tau0, Jk, w1, w2, c, qh, ct, e, psp, Psi

def arcs_measure_a(w, tau0):
    # measure of (I1 - w) ∩ [0, 1 - tau0), I1 = [0, 1/10], on the circle [0,1)
    lo = (-w) % 1
    segs = [(lo, lo + Fr(1, 10))] if lo + Fr(1, 10) <= 1 else [(lo, Fr(1)), (Fr(0), lo + Fr(1, 10) - 1)]
    tot = Fr(0)
    for s, t in segs:
        tot += max(Fr(0), min(t, 1 - tau0) - max(s, Fr(0)))
    return tot

def arcs_measure_b(w, tau0):
    lo = (-w) % 1
    segs = [(lo, lo + Fr(1, 10))] if lo + Fr(1, 10) <= 1 else [(lo, Fr(1)), (Fr(0), lo + Fr(1, 10) - 1)]
    tot = Fr(0)
    for s, t in segs:
        tot += max(Fr(0), min(t, Fr(1)) - max(s, 1 - tau0))
    return tot

def arc_z(w):
    lo = (-w) % 1
    if lo + Fr(1, 10) <= 1: return Fr(1, 10)
    return max(1 - lo, lo + Fr(1, 10) - 1)

def best_for_class(h, a, Z, eps, Nr):
    w = 2 * h * h
    best = Fr(0)
    for k0 in range(w):
        psik, tau0, Jk, w1, w2, *_ = classdata(h, a, Z, eps, Nr, k0)
        if psik != 0:
            best = max(best, arcs_measure_a(w1, tau0), arcs_measure_b(w2, tau0))
        else:
            best = max(best, arc_z(w1))
    return best

if __name__ == '__main__':
    random.seed(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    frac = float(sys.argv[2]) if len(sys.argv) > 2 else 0.1
    classes = []
    for h in (2, 3, 9):
        for a in range(1, h):
            for Z in (1, -1):
                for eps in (1, -1):
                    for Nr in range(h ** 3):
                        if gcd((Z + a * Nr) % h, h) != 1: continue
                        classes.append((h, a, Z, eps, Nr))
    print('classes', len(classes))
    sample = [c for c in classes if random.random() < frac]
    worst = Fr(1); bad = 0
    for cl in sample:
        b = best_for_class(*cl)
        if b < Fr(1, 20): bad += 1; print('FAIL', cl, b)
        if b < worst: worst = b; wc = cl
    print('sampled', len(sample), 'failures', bad, 'least best-measure', worst, float(worst), wc)
    # invariance check (Lemma U(5)): same class data for N and N + h^3 * r
    viol = 0
    for cl in random.sample(sample, min(200, len(sample))):
        h, a, Z, eps, Nr = cl
        for k in range(2 * h * h):
            d0 = classdata(h, a, Z, eps, Nr, k)[:5]
            for r in (1, 7):
                d1 = classdata(h, a, Z, eps, Nr + r * h ** 3, k + 2 * h * h * r)[:5]
                if d0 != d1: viol += 1
    print('Lemma U(5) invariance violations', viol)
