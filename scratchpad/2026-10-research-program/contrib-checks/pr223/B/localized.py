# Referee B, PR 223: the orthogonality `localized` on the actual directions, exactly.
# For a character chi=(u,v) of (Z/b^m)^2: P_T chi = chi iff p^l | u and p^l | v (else 0);
# P_{d_a} chi = chi iff p^m | a(2u + 3 a v) (c a unit, p > 3; the line is R^m c (2a, 3a^2) z), else 0.
# So sum_i E|P_i (1-P_T) f|^2 = sum_chi |f^(chi)|^2 [chi not in T-perp] #{i : chi in d_i-perp}, and
# `localized` holds for every f iff no chi outside T-perp is constant on two of the lines.
import sys, resource, random
from fractions import Fraction as Fr

def cap_memory(gb=2.0):
    lim = int(gb * 2**30)
    try:
        soft, hard = resource.getrlimit(resource.RLIMIT_AS)
        resource.setrlimit(resource.RLIMIT_AS, (lim, hard))
        print("memory cap set: RLIMIT_AS soft")
        return
    except Exception as e:
        print("RLIMIT_AS not settable here:", type(e).__name__, "- using an in-process watchdog on peak RSS")
    import threading, os, time, sys as _s
    def watch():
        while True:
            rss = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
            if _s.platform == "darwin":
                rss_b = rss
            else:
                rss_b = rss * 1024
            if rss_b > lim:
                print("MEMORY BOUND EXCEEDED, exiting", flush=True)
                os._exit(3)
            time.sleep(0.5)
    threading.Thread(target=watch, daemon=True).start()

def maxcount(p, m, k, dirs):
    l = m - k
    PM = p ** m
    best, arg = 0, None
    for u in range(PM):
        for v in range(PM):
            if u % p ** l == 0 and v % p ** l == 0:
                continue
            c = sum(1 for a in dirs if (a * (2 * u + 3 * a * v)) % PM == 0)  # exact for non-units too
            if c > best:
                best, arg = c, (u, v)
    return best, arg

def span_check(p, m, k, a1, a2, c):
    PM = p ** m
    S = set()
    for x in range(PM):
        for y in range(PM):
            S.add(((c * (2 * a1 * x + 2 * a2 * y)) % PM, (c * (3 * a1 * a1 * x + 3 * a2 * a2 * y)) % PM))
    return all(((p ** k * t1) % PM, (p ** k * t2) % PM) in S for t1 in range(PM) for t2 in range(PM))

def main():
    cap_memory()
    a0 = 2
    print("== one block (v fixed, u < p^k), O's conditioning a = a0 mod p, a0 = 2")
    for p in (5, 7):
        for m in (2, 3, 4):
            if p ** (3 * m) > 3 * 10 ** 7:
                continue
            for k in range(0, m):
                worst = 0
                for v in range(p ** (m - k - 1)):
                    dirs = [a0 + p * (u + p ** k * v) for u in range(p ** k)]
                    c, _ = maxcount(p, m, k, dirs)
                    worst = max(worst, c)
                print(f"p={p} m={m} k={k}: max over chi outside T-perp of #lines in block on which chi is constant = {worst} (localized needs <= 1)")
    print("\n== MUTANT: union of two blocks v=0 and v=1")
    for p, m, k in ((5, 3, 1), (5, 4, 1), (5, 4, 2), (7, 3, 1)):
        dirs = [a0 + p * (u + p ** k * v) for v in (0, 1) for u in range(p ** k)]
        c, arg = maxcount(p, m, k, dirs)
        print(f"p={p} m={m} k={k}: max count {c} at chi mod p^m = {arg}")
    # the contribution's obstruction example, exactly
    p, m, k = 5, 3, 1
    PM = p ** m
    for a in (2, 27):
        print(f"obstruction: a={a}: 30*2a - 10*3a^2 = {60*a - 30*a*a} = 0 mod 125: {(60*a - 30*a*a) % PM == 0};"
              f" a = 2 + 5(u + 5v) with (u,v) = {((a-2)//5) % 5, ((a-2)//5)//5}")
    print("grid shift (5,0) phase 30*5 mod 125 =", (30 * 5) % 125, "(nonzero => chi not grid-invariant)")
    print("\n== MUTANT: root not conditioned mod p")
    for p, m, k in ((5, 2, 1), (5, 3, 1), (7, 2, 1)):
        dirs_all = [u for u in range(p ** (k + 1))]
        dirs_units = [u for u in range(p ** (k + 1)) if u % p]
        c1, arg1 = maxcount(p, m, k, dirs_all)
        c2, arg2 = maxcount(p, m, k, dirs_units)
        print(f"p={p} m={m} k={k}: block a < p^(k+1) incl. multiples of p: max count {c1} at {arg1}; units only: {c2}")
    print("\n== directions: grid p^k(Z/p^m)^2 inside im d_a + im d_a' for every pair in one block (c = R^-i mod p^m, here c=1 and c=3)")
    for p, m, k in ((5, 2, 1), (5, 3, 1), (5, 3, 2), (7, 2, 1)):
        for c in (1, 3):
            bad = 0; tot = 0
            for v in range(p ** (m - k - 1)):
                dirs = [a0 + p * (u + p ** k * v) for u in range(p ** k)]
                for x in range(len(dirs)):
                    for y in range(x + 1, len(dirs)):
                        tot += 1
                        if not span_check(p, m, k, dirs[x], dirs[y], c):
                            bad += 1
            print(f"p={p} m={m} k={k} c={c}: pairs failing span {bad} of {tot}")
    # mutant for span: pair from two blocks
    print("MUTANT span, pair (2,27) at p=5 m=3 k=1:", span_check(5, 3, 1, 2, 27, 1))
    print("\n== physical-space cross-check of localized, p=5, R=2, m=2, k=1, block v=0, random real f, exact")
    p, R, m, k = 5, 2, 2, 1
    b = p * R; BM = b ** m; PM = p ** m; Rm = R ** m; l = m - k
    rng = random.Random(7)
    cc = 3  # any unit c mod p^m
    for trial in range(2):
        f = {(w2, w3): rng.choice((-1, 1, 0, 2)) for w2 in range(BM) for w3 in range(BM)}
        grid = [(Rm * ((p ** k * t1) % PM) % BM, Rm * ((p ** k * t2) % PM) % BM) for t1 in range(PM) for t2 in range(PM)]
        grid = sorted(set(grid))
        res = {}
        for (w2, w3), val in f.items():
            res[(w2, w3)] = Fr(val) - Fr(sum(f[((w2 + g2) % BM, (w3 + g3) % BM)] for g2, g3 in grid), len(grid))
        total = Fr(0)
        for blocks in ([0],):
            for u in range(p ** k):
                a = 2 + p * u
                line = sorted(set((Rm * ((cc * 2 * a * z) % PM) % BM, Rm * ((cc * 3 * a * a * z) % PM) % BM) for z in range(PM)))
                s = Fr(0)
                for (w2, w3) in f:
                    av = sum(res[((w2 + d2) % BM, (w3 + d3) % BM)] for d2, d3 in line) / len(line)
                    s += av * av
                total += s / len(f)
        Ef2 = Fr(sum(v * v for v in f.values()), len(f))
        print(f"trial {trial}: sum_i E|P_i(1-P_T)f|^2 = {float(total):.6f} <= E|f|^2 = {float(Ef2):.6f}: {total <= Ef2}")

if __name__ == "__main__":
    main()
