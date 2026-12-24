#!/usr/bin/env python3
# Second toy-size test of the shape of Lemma AC / AC' (referee).  Written AFTER ac_test.py returned FAIL by its
# own rule; that rule was unsuitable for two reasons seen in its output: (1) the cost log max(Q, M)/log(1/delta)
# has no constant, so every phase with delta near 1 and Q = 2 "fails" (the lemma itself has the constant 2^226);
# (2) at X = 128, 256 the sums with 0.1 <= delta <= 0.25 are within a factor 3 of sqrt(X), where EVERY phase has a
# joint Q of cost about X^1.5 by Dirichlet's theorem in three dimensions, so nothing is tested there.
#
# Rule of this run, fixed before it:  for phi(x) = g1 x + g2 x^2 + g3 x^3, S over [Y1, Y2) inside [0, X),
# delta = |S|/X,  C_joint := min_{Q <= 4096} max(Q, max_i ||Q g_i|| X^i),
# C_sep := max_i min_{Q <= 4096} max(Q, ||Q g_i|| X^i).
#   FAIL if some tested phase with delta >= 0.3 has C_joint > 64 * delta^-3.
# (64 delta^-3 <= 2371 for delta >= 0.3; the Dirichlet baseline X^1.5 is 3718 at X = 240, 32768 at X = 1024.)
import cmath, math, random, sys, time

QMAX = 4096
TPI = 2j * math.pi

def ssum(g, Y1, Y2):
    g1, g2, g3 = g
    s = 0j
    for x in range(Y1, Y2):
        ph = ((g3 * x + g2) * x + g1) * x
        s += cmath.exp(TPI * (ph - math.floor(ph)))
    return s

def dist(t):
    return abs(t - round(t))

def costs(g, X):
    Xp = (X, X * X, X * X * X)
    best = None; bq = None
    sep = [None] * 3
    for Q in range(1, QMAX + 1):
        m = (dist(Q * g[0]) * Xp[0], dist(Q * g[1]) * Xp[1], dist(Q * g[2]) * Xp[2])
        v = max(Q, m[0], m[1], m[2])
        if best is None or v < best:
            best = v; bq = Q
        for i in range(3):
            w = max(Q, m[i])
            if sep[i] is None or w < sep[i]:
                sep[i] = w
    return best, bq, max(sep)

class Fam:
    def __init__(self, name):
        self.name = name; self.n = 0; self.big = []
    def add(self, g, X, Y1, Y2, tag):
        self.n += 1
        d = abs(ssum(g, Y1, Y2)) / X
        if d >= 0.3:
            C, Q, Cs = costs(g, X)
            self.big.append((C * d ** 3, d, C, Q, Cs, tag))
        return d
    def report(self):
        b = self.big
        if not b:
            print("%-44s tested %6d | delta>=0.3: 0" % (self.name, self.n)); return
        print("%-44s tested %6d | delta>=0.3: %5d | max C_joint*delta^3 = %7.2f | max C_joint = %7.1f | max Q = %4d | max C_joint/C_sep = %6.2f | over 64 delta^-3: %d" % (
            self.name, self.n, len(b), max(r[0] for r in b), max(r[2] for r in b), max(r[3] for r in b), max(r[2] / r[4] for r in b),
            sum(1 for r in b if r[0] > 64)))
        for r in sorted(b, key=lambda r: -r[0])[:3]:
            print("      largest C*delta^3: %.2f  delta=%.3f C_joint=%.1f Q=%d C_sep=%.1f  %s" % r)
        for r in sorted(b, key=lambda r: -r[2] / r[4])[:2]:
            print("      largest joint/sep: %.2f  delta=%.3f C_joint=%.1f Q=%d C_sep=%.1f  %s" % (r[2] / r[4], r[1], r[2], r[3], r[4], r[5]))

def main():
    rnd = random.Random(1224)
    t0 = time.time()
    fams = []
    # E1: every triple of fractions with denominators <= 12 (first non-zero numerator <= half: conjugation), X = 240
    X = 240
    fr = sorted({(a, q) for q in range(1, 13) for a in range(q) if math.gcd(a, q) == 1}, key=lambda t: t[0] / t[1])
    E1 = Fam("E1 all fractions, denominators <= 12, X=240"); E2 = Fam("E2 same, random sub-intervals, X=240")
    hist = {}
    for (a3, q3) in fr:
        if 2 * a3 > q3:
            continue
        for (a2, q2) in fr:
            for (a1, q1) in fr:
                g = (a1 / q1, a2 / q2, a3 / q3)
                tag = "g=(%d/%d, %d/%d, %d/%d) lcm=%d" % (a1, q1, a2, q2, a3, q3, math.lcm(q1, q2, q3))
                d = E1.add(g, X, 0, X, tag)
                L = math.lcm(q1, q2, q3)
                if d > hist.get(L, 0.0):
                    hist[L] = d
                if rnd.random() < 0.05:
                    Y1 = rnd.randrange(0, X // 2); Y2 = rnd.randrange(Y1 + X // 3, X + 1)
                    E2.add(g, X, Y1, Y2, tag + " sub[%d,%d)" % (Y1, Y2))
    fams += [E1, E2]
    print("E1: largest delta by lcm of the three denominators (complete sums, X = 240):")
    ks = sorted(hist)
    print("   " + "  ".join("%d:%.3f" % (L, hist[L]) for L in ks if L <= 60))
    print("   lcm > 60: largest delta = %.3f (at lcm %d); number of lcm values > 60 with delta >= 0.3: %d" % (
        max(hist[L] for L in ks if L > 60), max((L for L in ks if L > 60), key=lambda L: hist[L]), sum(1 for L in ks if L > 60 and hist[L] >= 0.3)))
    print("   elapsed %.1f s" % (time.time() - t0))
    # P1, P2 at X = 1024
    X = 1024
    P1 = Fam("P1 planted one denominator <= 40, X=1024")
    for _ in range(300):
        q0 = rnd.randint(1, 40); sc = rnd.choice((0.0, 0.3, 1.0, 3.0))
        g = [rnd.randrange(q0) / q0 + sc * (rnd.random() - 0.5) / X ** (i + 1) for i in range(3)]
        P1.add(g, X, 0, X, "q0=%d pert=%.1f" % (q0, sc))
    P2 = Fam("P2 planted three denominators <= 16, X=1024")
    for _ in range(1200):
        qs = [rnd.randint(1, 16) for _i in range(3)]; sc = rnd.choice((0.0, 0.5, 2.0))
        g = [rnd.randrange(qs[i]) / qs[i] + sc * (rnd.random() - 0.5) / X ** (i + 1) for i in range(3)]
        P2.add(g, X, 0, X, "q=(%d,%d,%d) lcm=%d pert=%.1f" % (qs[0], qs[1], qs[2], math.lcm(*qs), sc))
    P3 = Fam("P3 planted, sub-intervals, X=1024")
    for _ in range(500):
        qs = [rnd.randint(1, 12) for _i in range(3)]; sc = rnd.choice((0.0, 1.0, 3.0))
        if rnd.random() < 0.5:
            qs = [qs[0]] * 3
        g = [rnd.randrange(qs[i]) / qs[i] + sc * (rnd.random() - 0.5) / X ** (i + 1) for i in range(3)]
        Y1 = rnd.randrange(0, X // 2); Y2 = rnd.randrange(Y1 + X // 3, X + 1)
        P3.add(g, X, Y1, Y2, "q=(%d,%d,%d) pert=%.1f sub[%d,%d)" % (qs[0], qs[1], qs[2], sc, Y1, Y2))
    fams += [P1, P2, P3]
    print("   elapsed %.1f s" % (time.time() - t0))
    print()
    tot = 0; bad = 0
    for F in fams:
        F.report()
        tot += len(F.big); bad += sum(1 for r in F.big if r[0] > 64)
    print("\nTOTAL phases with delta >= 0.3: %d ; with C_joint > 64 delta^-3: %d" % (tot, bad))
    print("VERDICT (rule of this run):", "FAIL" if bad else "no large sum without one small common denominator was found")
    print("total %.1f s" % (time.time() - t0))

if __name__ == "__main__":
    main()
