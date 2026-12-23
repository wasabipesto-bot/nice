"""Reads counts_*.txt (rtree output), checks exactly:
  U_k >= T_k (ucalc.fact), Conjecture 1 ratios T_{i+1}/((b-2i)T_i), T_k/(T1*prod), U_k/(T1*prod),
  and the class lines for g = gcd(r0,b): excess T^g_{i+1} - (b-2i) T^g_i where positive."""
import glob, sys
from fractions import Fraction as Fr
sys.path.insert(0, ".")
import ucalc

T = {}
G = {}
for fn in sorted(glob.glob("counts_*.txt")):
    for line in open(fn):
        w = line.split()
        if w[0] == "T":
            T[(int(w[1]), int(w[2]))] = int(w[3])
        elif w[0] == "G":
            G[(int(w[1]), int(w[2]), int(w[3]))] = int(w[4])
bases = sorted({b for b, k in T})
for b in bases:
    K = max(k for bb, k in T if bb == b)
    t1 = T[(b, 1)]
    form = b - ucalc_s if False else None
    print("b=%d T1=%d (formula %d) depth %d" % (b, t1, ucalc.T1(b), K))
    worst = (0, 0)
    for k in range(2, min(K, b // 2) + 1):
        Tk = T[(b, k)]
        prod = t1
        for i in range(1, k):
            prod *= b - 2 * i
        U = ucalc.fact(b, k)
        ok = U >= Tk
        r = Fr(Tk, (b - 2 * (k - 1)) * T[(b, k - 1)]) if T[(b, k - 1)] else None
        print("  k=%d T=%d U=%.6g U>=T:%s  T/B=%.4f U/B=%.4f  ratio(i=%d)=%s" % (
            k, Tk, float(U), ok, Tk / prod, float(U / prod), k - 1, "%.4f" % float(r) if r is not None else "-"))
        if not ok:
            print("  *** U < T ***")
    for g in range(1, b + 1):
        if b % g:
            continue
        for i in range(1, min(K, b // 2)):
            a, c = G.get((b, g, i), 0), G.get((b, g, i + 1), 0)
            if c > (b - 2 * i) * a:
                print("  class g=%d i=%d: T^g_i=%d T^g_{i+1}=%d > %d (excess %d)" % (g, i, a, c, (b - 2 * i) * a, c - (b - 2 * i) * a))
