"""Floating-point (HiGHS) evaluation of M(b, D) for evidence (W2/p12).  NOT a proof: numerical LP optimum.
M(b, D) = max q(pand) over laws q on count profiles of b that match the uniform model's law of the equality
pattern of a random (D-1)-tuple of positions (equivalently every label-symmetric polynomial of degree < D in the
counts; MB/PROOF.md Lemma 1).  Rows: r_mu(lam)/r_mu(model) for mu |- J = D - 1 (patrows.c).
Also prints the Christoffel upper bound 1/||G_k||^2 (k = floor((D-1)/2), MB Th. 2), exact.
Usage: python patdrv.py b D [D ...]
"""
import sys, os, subprocess, time
from fractions import Fraction as Fr
from math import comb, lgamma, log, exp
import numpy as np
from scipy.optimize import linprog

HERE = os.path.dirname(os.path.abspath(__file__))


def partitions(n, maxp=None):
    if maxp is None:
        maxp = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxp), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def table(b, J, path):
    states = [p for n in range(J + 1) for p in partitions(n)]
    idx = {p: i for i, p in enumerate(states)}
    lines = [f"{J} {len(states)}"]
    for p in states:
        w = sum(p)
        tr = []
        for k in range(1, J + 1):
            q = tuple(sorted(p + (k,), reverse=True))
            tr.append(idx[q] if w + k <= J else -1)
        lines.append(f"{w} " + " ".join(map(str, tr)))
    tops = [p for p in states if sum(p) == J]
    lines.append(str(len(tops)))
    for p in tops:
        mult = {}
        for x in p:
            mult[x] = mult.get(x, 0) + 1
        l = len(p)
        sc = sum(lgamma(m + 1) for m in mult.values())  # prod m_k!
        sc += J * log(b) - (lgamma(b + 1) - lgamma(b - l + 1)) - (lgamma(b + 1) - lgamma(b - J + 1))
        lines.append(f"{idx[p]} {sc:.17g}")
    open(path, 'w').write("\n".join(lines) + "\n")
    return tops


def christoffel(b, k):
    tot = Fr(0)
    for s in range(k + 1):
        a = sum(comb(s, t) * (-1) ** (s - t) * Fr(b ** t, ff(b, t)) for t in range(s + 1))
        tot += comb(b, s) * a
    return tot


def ff(x, k):
    r = 1
    for i in range(k):
        r *= x - i
    return r


def run(b, D):
    J = D - 1
    tp = os.path.join(HERE, f"tab_{b}_{D}.txt")
    out = os.path.join(HERE, f"rows_{b}_{D}.bin")
    tops = table(b, J, tp)
    t0 = time.time()
    subprocess.run([os.path.join(HERE, "patrows"), str(b), tp, out], check=True)
    t1 = time.time()
    T = len(tops)
    A = np.fromfile(out, dtype=np.float64).reshape(-1, T).T  # T x nprof
    prof = [l.split() for l in open(out + ".prof")]
    lp = np.array([float(p[0]) for p in prof])
    pi = np.exp(lp)
    pand = [i for i, p in enumerate(prof) if len(p) == b + 1 and all(x == '1' for x in p[1:])][0]
    rhs_err = np.max(np.abs(A @ pi - 1.0))
    # column scaling (HiGHS rejects |a| > 1e15): y_lam = q_lam * s_lam with s_lam = max(1, max_mu A[mu, lam])
    sc = np.maximum(1.0, A.max(axis=0))
    A = A / sc
    c = np.zeros(A.shape[1]); c[pand] = -1.0 / sc[pand]
    res = linprog(c, A_eq=A, b_eq=np.ones(T), bounds=(0, None), method='highs',
                  options={'primal_feasibility_tolerance': 1e-10, 'dual_feasibility_tolerance': 1e-10})
    if res.status == 0:
        res.x = res.x / sc
    t2 = time.time()
    M = -res.fun if res.status == 0 else float('nan')
    k = J // 2
    G = christoffel(b, k)
    chris = 1 / float(G)
    supp = np.argsort(-res.x)[:8] if res.status == 0 else []
    sup = "; ".join(f"{''.join(prof[i][1:]) if len(prof[i]) < 30 else ' '.join(prof[i][1:])}:{res.x[i]:.3g}"
                    for i in supp if res.x[i] > 1e-9)
    s = (f"b={b} D={D} J={J}: profiles {A.shape[1]}, rows {T}, model-check max|E_U r - 1| = {rhs_err:.2e}; "
         f"HiGHS status {res.status} ({res.message.strip()[:40]}); M_float = {M:.6e}; ln M/b = {log(M)/b if M>0 else float('nan'):.4f}; "
         f"Christoffel k={k}: 1/||G_k||^2 = {chris:.6e}; ratio M*||G_k||^2 = {M*float(G):.4f}; "
         f"times rows {t1-t0:.1f}s lp {t2-t1:.1f}s\n  support: {sup}")
    print(s, flush=True)
    os.remove(out)
    return M


if __name__ == '__main__':
    b = int(sys.argv[1])
    for D in map(int, sys.argv[2:]):
        run(b, D)
