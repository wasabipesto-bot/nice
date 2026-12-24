#!/usr/bin/env python3
# Referee's toy-size test of the MECHANISM of Lemma ME of W3/P4-TBA.md, written without looking at the
# author's W3/pa/me_test.py.  Pure Python, exact integer digits.
#
# Fibre: n = H b^m + x b^s + a, 0 <= x < X = b^(m-s).  A "mark" sits at a top position (e, e*m - 1) (the first
# level below e*m; it varies with x on the fibre), a "pattern" position g levels below it, in either power.
#
# Section 1 (sharp marks):   D := (1/2) sum_{w,v} | #{x: mark digit = w, pattern digit = v} - #{x: mark = w}/b | / X,
#   the total-variation distance between the joint law and (law of the mark) x (uniform digit); also on a
#   sub-interval of x (normalised by X, as in the lemma); "noise" = the same with the pattern digit replaced by
#   a seeded pseudo-random digit.
# Section 2 (smooth marks of 3.2, rho_2 = 1: N = b^3, eta = b^-2): the same with the weights psi_w(theta_p(n)).
# Section 3 (the Claim at the level of exponential sums): |S(g_M, h)|/X for S = sum_x e(g_M n^eM/b^(tM+1) + h n^eP/b^(tP+1)),
#   |g_M| < N = b^3 (every frequency a mark of 3.2 with rho_2 = 1 can carry), h a pattern frequency, b not dividing h.
#   Predicted by the proof: the mark can cancel or bend the pattern's phase only while b^g <~ N, i.e. gap g <= 2 rho_2 = 2
#   (same power: g_M = -h b^g makes the phase vanish identically; other power: a stationary point); beyond that
#   the sums are small for every allowed g_M.
import cmath, math, random, sys, time

def fibre(b, m, s, H, a):
    X = b ** (m - s)
    n0 = H * b ** m + a
    bs = b ** s
    return X, n0, bs

def sec1(b, m, s, fibres, G=6, sub=None):
    print("\n== Section 1: sharp marks, b=%d m=%d s=%d X=%d ; rows = gap g, columns = (mark power, pattern power)" % (b, m, s, b ** (m - s)))
    combos = [(2, 3), (3, 2), (2, 2), (3, 3)]
    rnd = random.Random(7)
    res = {}
    for (H, a) in fibres:
        X, n0, bs = fibre(b, m, s, H, a)
        lo, hi = (0, X) if sub is None else (int(sub[0] * X), int(sub[1] * X))
        # tables[(c, g)][w*b+v]
        tabs = {(c, g): [0] * (b * b) for c in range(4) for g in range(1, G + 1)}
        noise = {c: [0] * (b * b) for c in range(4)}
        pw = {(e, k): b ** (e * m - 1 - k) for e in (2, 3) for k in range(0, G + 1)}
        for x in range(lo, hi):
            n = n0 + x * bs
            n2 = n * n
            n3 = n2 * n
            dm = {2: (n2 // pw[(2, 0)]) % b, 3: (n3 // pw[(3, 0)]) % b}
            r = rnd.randrange(b)
            for g in range(1, G + 1):
                d2 = (n2 // pw[(2, g)]) % b
                d3 = (n3 // pw[(3, g)]) % b
                tabs[(0, g)][dm[2] * b + d3] += 1
                tabs[(1, g)][dm[3] * b + d2] += 1
                tabs[(2, g)][dm[2] * b + d2] += 1
                tabs[(3, g)][dm[3] * b + d3] += 1
            for c, (eM, eP) in enumerate(combos):
                noise[c][dm[eM] * b + r] += 1
        def tv(t):
            tot = 0.0
            for w in range(b):
                row = t[w * b:(w + 1) * b]
                mw = sum(row)
                tot += sum(abs(z - mw / b) for z in row)
            return 0.5 * tot / X
        for c in range(4):
            for g in range(1, G + 1):
                res.setdefault((c, g), []).append(tv(tabs[(c, g)]))
            res.setdefault((c, 0), []).append(tv(noise[c]))
    print("fibres (H,a): %s%s" % (fibres, "" if sub is None else "  sub-interval x in [%.2f X, %.2f X), normalised by X" % sub))
    print(" g   | " + " | ".join("mark n^%d x pattern n^%d" % c for c in combos))
    for g in list(range(1, G + 1)) + [0]:
        print(("%4s | " % (g if g else "noise")) + " | ".join("%9.5f - %9.5f   " % (min(res[(c, g)]), max(res[(c, g)])) for c in range(4)))
    return res

def make_psi(b, rho2=1, grid=1 << 14):
    N = b ** (1 + 2 * rho2)
    eta = float(b) ** (-1 - rho2)
    cN = 1.0 / (1.0 - 0.5 * float(b) ** (-rho2))
    # periodic part of the antiderivative of the Fejer kernel: P(t) = sum_{g=1}^{N-1} (1 - g/N) sin(2 pi g t)/(pi g)
    tab = [0.0] * (grid + 1)
    coef = [(1.0 - g / N) / (math.pi * g) for g in range(1, N)]
    for k in range(grid // 2 + 1):
        t = k / grid
        acc = 0.0
        for g in range(1, N):
            acc += coef[g - 1] * math.sin(2 * math.pi * g * t)
        tab[k] = acc
        tab[grid - k] = -acc
    def Gf(t):
        fl = math.floor(t)
        u = (t - fl) * grid
        k = int(u)
        if k >= grid:
            k = grid - 1
        fr = u - k
        return fl + (t - fl) + tab[k] * (1 - fr) + tab[k + 1] * fr
    def psi_all(theta):
        # psi_w(theta) for w = 0..b-1
        return [cN * (Gf(theta - w / b + eta) - Gf(theta - (w + 1) / b - eta)) for w in range(b)]
    return psi_all, N, eta, cN

def sec2(b, m, s, fibres, G=6):
    t0 = time.time()
    psi_all, N, eta, cN = make_psi(b)
    print("\n== Section 2: smooth marks psi_w (rho_2 = 1, N = %d, eta = %.4g, c_N = %.4f), b=%d m=%d s=%d X=%d  [table %.1f s]" % (
        N, eta, cN, b, m, s, b ** (m - s), time.time() - t0))
    # sanity of the marks: psi_w >= 1 on I_w, <= c_N, sum of psi over a fine grid = c_N (1/b + 2 eta)
    mn = min(psi_all((0.0 + k / 50.0) / b)[0] for k in range(51))
    mx = max(max(psi_all(k / 997.0)) for k in range(997))
    av = sum(psi_all(k / 4999.0)[1] for k in range(4999)) / 4999.0
    print("marks: min of psi_0 on I_0 = %.6f (>= 1 wanted), max = %.6f (<= c_N), mean of psi_1 = %.6f (c_N(1/b+2eta) = %.6f)" % (
        mn, mx, av, cN * (1.0 / b + 2 * eta)))
    combos = [(2, 3), (3, 2), (2, 2), (3, 3)]
    res = {}
    for (H, a) in fibres:
        X, n0, bs = fibre(b, m, s, H, a)
        tabs = {(c, g): [0.0] * (b * b) for c in range(4) for g in range(1, G + 1)}
        pw = {(e, k): b ** (e * m - 1 - k) for e in (2, 3) for k in range(0, G + 1)}
        modM = {e: b ** (e * m) for e in (2, 3)}        # mark level t = e*m - 1, so b^(t+1) = b^(e m)
        for x in range(X):
            n = n0 + x * bs
            n2 = n * n
            n3 = n2 * n
            ps = {2: psi_all((n2 % modM[2]) / modM[2]), 3: psi_all((n3 % modM[3]) / modM[3])}
            for g in range(1, G + 1):
                d2 = (n2 // pw[(2, g)]) % b
                d3 = (n3 // pw[(3, g)]) % b
                for c, (eM, eP) in enumerate(combos):
                    v = d3 if eP == 3 else d2
                    t = tabs[(c, g)]
                    p = ps[eM]
                    for w in range(b):
                        t[w * b + v] += p[w]
        for c in range(4):
            for g in range(1, G + 1):
                t = tabs[(c, g)]
                tot = 0.0
                for w in range(b):
                    row = t[w * b:(w + 1) * b]
                    mw = sum(row)
                    tot += sum(abs(z - mw / b) for z in row)
                res.setdefault((c, g), []).append(0.5 * tot / X)
    print("fibres (H,a): %s ; D_smooth := (1/2) sum_{w,v} |sum_x psi_w (1[v] - 1/b)| / X" % (fibres,))
    print(" g   | " + " | ".join("mark n^%d x pattern n^%d" % c for c in combos))
    for g in range(1, G + 1):
        print(("%4s | " % g) + " | ".join("%9.2e - %9.2e   " % (min(res[(c, g)]), max(res[(c, g)])) for c in range(4)))
    print("   [%.1f s]" % (time.time() - t0))
    return res

def sec3(b, m, s, H, a, G=(1, 2, 3, 4, 5, 6)):
    t0 = time.time()
    X, n0, bs = fibre(b, m, s, H, a)
    N = b ** 3
    print("\n== Section 3: exponential sums, b=%d m=%d s=%d X=%d H=%d a=%d, mark at (eM, eM*m-1), pattern at (eP, eP*m-1-g), |g_M| < N = %d" % (b, m, s, X, H, a, N))
    ns = [n0 + x * bs for x in range(X)]
    pows = {2: [n * n for n in ns], 3: [n * n * n for n in ns]}
    hs = [1, 2, 3, b + 1]
    print(" gap | combo (eM,eP) | max over tested (g_M, h) of |S|/X | at (g_M, h) | value at g_M = 0 (same h) | max over h at g_M=0")
    out = {}
    for (eM, eP) in ((2, 3), (3, 2), (2, 2), (3, 3)):
        for g in G:
            tM = eM * m - 1
            tP = eP * m - 1 - g
            Dn = b ** (max(tM, tP) + 1)
            cM = b ** (max(tM, tP) - tM)
            cP = b ** (max(tM, tP) - tP)
            modM = b ** (tM + 1); modP = b ** (tP + 1)
            rM = [v % modM for v in pows[eM]]
            rP = [v % modP for v in pows[eP]]
            best = (0.0, None); best0 = 0.0; at0 = {}
            for h in hs:
                gset = {0, 1, -1, 3, -3, b, -b, b * b, -b * b, N - 1, -(N - 1), 2 * b * b + 5, -(2 * b * b + 5)}
                if eM == eP:
                    for sg in (1, -1):
                        c = sg * h * b ** g
                        if abs(c) < N:
                            gset.add(c)
                else:
                    # stationary-phase candidates: d/du [h b^g (u+H)^eP + g_M (u+H)^eM] = 0 at some u in [0,1]
                    for u in (0.1, 0.3, 0.5, 0.7, 0.9):
                        c = -round(h * b ** g * eP * (u + H) ** (eP - 1) / (eM * (u + H) ** (eM - 1)))
                        if abs(c) < N:
                            gset.add(c)
                for gM in sorted(gset):
                    sr = 0.0; si = 0.0
                    for i in range(X):
                        num = (gM * rM[i] * cM + h * rP[i] * cP) % Dn
                        ang = 2 * math.pi * (num / Dn)
                        sr += math.cos(ang); si += math.sin(ang)
                    v = math.hypot(sr, si) / X
                    if v > best[0]:
                        best = (v, (gM, h))
                    if gM == 0:
                        at0[h] = v
                        best0 = max(best0, v)
            out[(eM, eP, g)] = (best, best0)
            print(" %3d | (%d,%d)        | %.5f | %-12s | %.5f | %.5f" % (g, eM, eP, best[0], best[1], at0[best[1][1]], best0))
    print("   [%.1f s]  (X^-1/2 = %.5f)" % (time.time() - t0, X ** -0.5))
    return out

if __name__ == "__main__":
    which = sys.argv[1] if len(sys.argv) > 1 else "123"
    T0 = time.time()
    if "1" in which:
        sec1(7, 8, 2, [(H, 1) for H in range(1, 7)] + [(3, 10)])
        sec1(7, 8, 2, [(2, 1), (5, 1)], sub=(0.37, 0.81))
        sec1(5, 9, 2, [(H, 1) for H in range(1, 5)])
        sec1(6, 8, 3, [(H, 1) for H in (1, 3, 5)] + [(2, 5), (4, 35)])
    if "2" in which:
        sec2(5, 8, 2, [(H, 1) for H in range(1, 5)])
        sec2(7, 7, 2, [(1, 1), (6, 1)])
    if "3" in which:
        sec3(7, 7, 2, 3, 1)
        sec3(5, 8, 2, 1, 1)
    print("\ntotal %.1f s" % (time.time() - T0))
