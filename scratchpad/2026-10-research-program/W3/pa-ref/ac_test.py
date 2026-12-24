#!/usr/bin/env python3
# Referee's toy-size test of the SHAPE of Lemma AC / AC' of W3/P4-TBA.md (not of its constants: with
# B0 = 2^226 delta^-74 the lemma is empty for every X below 2^226).
#
# For phi(x) = g1 x + g2 x^2 + g3 x^3 and S = sum_{Y1 <= x < Y2} e(phi(x)), delta := |S|/X.
# For an integer Q >= 1:  M(Q) := max_i ||Q g_i|| X^i.
#   joint cost  c_joint := min_{Q <= QMAX} log max(Q, M(Q)) / log(1/delta)
#       (the least e with ONE Q <= delta^-e and all three ||Q g_i|| <= delta^-e X^-i)
#   separate cost c_sep := max_i min_{Q <= QMAX} log max(Q, ||Q g_i|| X^i) / log(1/delta)
#       (each coefficient with a denominator of its own)
# Criterion fixed before the run: FAIL if a tested phase with delta >= 0.1 has c_joint > 4.
# (For a complete cubic sum mod q = p^3, delta = q^(-1/3) and Q = q, so c_joint = 3 occurs honestly.)
import cmath, math, random, sys, time

QMAX = 4096
TWO_PI_I = 2j * math.pi

def sums(g, X, Y1, Y2, grad=False):
    g1, g2, g3 = g
    s = 0j; s1 = 0j; s2 = 0j; s3 = 0j
    for x in range(Y1, Y2):
        ph = ((g3 * x + g2) * x + g1) * x
        z = cmath.exp(TWO_PI_I * (ph - math.floor(ph)))
        s += z
        if grad:
            s1 += x * z; s2 += x * x * z; s3 += x * x * x * z
    if grad:
        return s, (s1, s2, s3)
    return s

def dist(t):
    return abs(t - round(t))

def costs(g, X, delta):
    L = math.log(1.0 / delta)
    best = None; bestQ = None
    sep = [None, None, None]
    Xp = (X, X * X, X * X * X)
    for Q in range(1, QMAX + 1):
        m = [dist(Q * g[i]) * Xp[i] for i in range(3)]
        v = max(Q, max(m))
        if best is None or v < best:
            best = v; bestQ = Q
        for i in range(3):
            w = max(Q, m[i])
            if sep[i] is None or w < sep[i]:
                sep[i] = w
    return math.log(max(best, 1.0)) / L, bestQ, max(math.log(max(w, 1.0)) for w in sep) / L

def climb(g, X, Y1, Y2, iters=120):
    # gradient ascent on |S|^2 in the scaled coordinates u_i = g_i X^i
    Xp = (X, X * X, X * X * X)
    u = [g[i] * Xp[i] for i in range(3)]
    def val(u):
        gg = [u[i] / Xp[i] for i in range(3)]
        return abs(sums(gg, X, Y1, Y2)) ** 2
    step = 0.05
    cur = val(u)
    for _ in range(iters):
        gg = [u[i] / Xp[i] for i in range(3)]
        s, ss = sums(gg, X, Y1, Y2, grad=True)
        # d|S|^2/dg_i = -4 pi Im(conj(S) S_i);  in u_i: divide by X^i
        gr = [-4 * math.pi * (s.conjugate() * ss[i]).imag / Xp[i] for i in range(3)]
        nrm = math.sqrt(sum(t * t for t in gr))
        if nrm == 0:
            break
        moved = False
        st = step
        for _b in range(12):
            un = [u[i] + st * gr[i] / nrm for i in range(3)]
            vn = val(un)
            if vn > cur:
                u = un; cur = vn; moved = True; step = min(st * 1.6, 0.5)
                break
            st /= 2
        if not moved:
            break
    return [u[i] / Xp[i] for i in range(3)], math.sqrt(cur)

def report(name, rows, X):
    # rows: (delta, c_joint, Q, c_sep, tag)
    big = [r for r in rows if r[0] >= 0.1]
    mid = [r for r in rows if 0.05 <= r[0] < 0.1]
    print("%-34s tested %5d | delta>=0.1: %4d, max c_joint %.2f, max c_sep %.2f, max Q %4s | 0.05<=delta<0.1: %4d, max c_joint %.2f" % (
        name, len(rows), len(big), max([r[1] for r in big], default=float("nan")), max([r[3] for r in big], default=float("nan")),
        max([r[2] for r in big], default="-"), len(mid), max([r[1] for r in mid], default=float("nan"))))
    worst = sorted(big, key=lambda r: -r[1])[:3]
    for r in worst:
        print("      worst: delta=%.3f c_joint=%.2f Q=%d c_sep=%.2f %s" % r)
    return big

def main():
    rnd = random.Random(20261224)
    t0 = time.time()
    allbig = []
    for X in (128, 256):
        print("---- X = %d (trivial cost at delta=0.1: %.1f)" % (X, math.log(X ** 3 / 2) / math.log(10)))
        def one(g, Y1, Y2, tag, thr=0.05):
            s = sums(g, X, Y1, Y2)
            delta = abs(s) / X
            if delta < thr or delta >= 0.999999:
                return (delta, float("nan"), 0, float("nan"), tag), False
            cj, Q, cs = costs(g, X, delta)
            return (delta, cj, Q, cs, tag), True
        # F1: planted common denominator plus perturbation
        rows = []
        for _ in range(300):
            q0 = rnd.randint(1, 16)
            sc = rnd.choice((0.0, 0.3, 1.0, 3.0))
            g = [rnd.randrange(q0) / q0 + sc * (rnd.random() - 0.5) / X ** (i + 1) for i in range(3)]
            r, ok = one(g, 0, X, "q0=%d pert=%.1f" % (q0, sc))
            if ok: rows.append(r)
        allbig += report("F1 planted, one denominator", rows, X)
        # F2: three independent denominators
        rows = []
        for _ in range(1500):
            qs = [rnd.randint(1, 12) for _i in range(3)]
            sc = rnd.choice((0.0, 0.5, 2.0))
            g = [rnd.randrange(qs[i]) / qs[i] + sc * (rnd.random() - 0.5) / X ** (i + 1) for i in range(3)]
            r, ok = one(g, 0, X, "q=(%d,%d,%d) lcm=%d pert=%.1f" % (qs[0], qs[1], qs[2], math.lcm(*qs), sc))
            if ok: rows.append(r)
        allbig += report("F2 planted, three denominators", rows, X)
        # F3: random real coefficients
        rows = []; mx = 0.0
        for _ in range(3000):
            g = [rnd.random() for _i in range(3)]
            s = sums(g, X, 0, X)
            mx = max(mx, abs(s) / X)
            if abs(s) / X >= 0.05:
                r, ok = one(g, 0, X, "random")
                if ok: rows.append(r)
        print("F3 random reals: 3000 tested, max delta %.3f (sqrt(1/X) = %.3f)" % (mx, X ** -0.5))
        allbig += report("F3 random reals (delta>=0.05)", rows, X)
        # F4: local maxima of |S| from random starts and from mismatched-denominator starts
        rows = []
        for k in range(70 if X == 128 else 40):
            if k % 2 == 0:
                g = [rnd.random() for _i in range(3)]
                tag = "climb from random"
            else:
                qs = [rnd.randint(2, 9) for _i in range(3)]
                g = [rnd.randrange(1, qs[i]) / qs[i] + 2.0 * (rnd.random() - 0.5) / X ** (i + 1) for i in range(3)]
                tag = "climb from q=(%d,%d,%d)" % tuple(qs)
            g2, v = climb(g, X, 0, X)
            r, ok = one(g2, 0, X, tag)
            if ok: rows.append(r)
        allbig += report("F4 local maxima (full range)", rows, X)
        # F5: sub-intervals (delta relative to X, as in Lemma AC')
        rows = []
        for k in range(600):
            Y1 = rnd.randrange(0, X // 2); Y2 = rnd.randrange(Y1 + X // 4, X + 1)
            if k % 3 == 0:
                q0 = rnd.randint(1, 12); sc = rnd.choice((0.0, 1.0, 3.0))
                g = [rnd.randrange(q0) / q0 + sc * (rnd.random() - 0.5) / X ** (i + 1) for i in range(3)]
                tag = "sub[%d,%d) q0=%d" % (Y1, Y2, q0)
            elif k % 3 == 1:
                qs = [rnd.randint(1, 10) for _i in range(3)]
                g = [rnd.randrange(qs[i]) / qs[i] + (rnd.random() - 0.5) / X ** (i + 1) for i in range(3)]
                tag = "sub[%d,%d) q=(%d,%d,%d)" % (Y1, Y2, qs[0], qs[1], qs[2])
            else:
                if k % 30 != 2:
                    continue
                g = [rnd.random() for _i in range(3)]
                g, v = climb(g, X, Y1, Y2, iters=80)
                tag = "sub[%d,%d) climb" % (Y1, Y2)
            r, ok = one(g, Y1, Y2, tag)
            if ok: rows.append(r)
        allbig += report("F5 sub-intervals", rows, X)
        print("   elapsed %.1f s" % (time.time() - t0))
    bad = [r for r in allbig if r[1] > 4]
    print("\nTOTAL phases with delta >= 0.1: %d ; with c_joint > 4: %d ; max c_joint %.2f ; max (c_joint - c_sep) %.2f" % (
        len(allbig), len(bad), max(r[1] for r in allbig), max(r[1] - r[3] for r in allbig)))
    print("VERDICT (rule fixed before the run):", "FAIL" if bad else "no failure of the one-denominator shape at toy size")

if __name__ == "__main__":
    main()
