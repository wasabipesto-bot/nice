# Referee B, PR 223: rebuild O's words from the CRT definition and test (1) of O §3.2 and its parts.
# Exact integer / rational arithmetic only. Usage: python3 words.py p R r m a0 seed [searchiters]
import sys, random, resource
from fractions import Fraction as Fr

def cap_memory(gb=2.5):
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

def egcd(a, b):
    if b == 0:
        return a, 1, 0
    g, x, y = egcd(b, a % b)
    return g, y, x - (a // b) * y

def crt(r1, m1, r2, m2):
    g, s, t = egcd(m1, m2)
    assert g == 1
    return (r1 * t * m2 + r2 * s * m1) % (m1 * m2)

def main():
    p, R, r, m, a0, seed = map(int, sys.argv[1:7])
    iters = int(sys.argv[7]) if len(sys.argv) > 7 else 2
    maxl = int(sys.argv[8]) if len(sys.argv) > 8 else None
    cap_memory()
    rng = random.Random(seed)
    i = r + m
    b = p * R
    BM = b ** m
    PI, PR, PM = p ** i, p ** r, p ** m
    Ri = R ** i
    assert r >= m >= 1 and a0 % p != 0 and a0 < p
    print(f"case p={p} R={R} r={r} m={m} i={i} a0={a0} b={b} b^m={BM} roots={p**(i-1)}")
    cinv = pow(Ri, -1, PI)  # R^{-i} mod p^i (O's notation)

    E1 = crt(0, Ri, 1, PI)  # CRT idempotent: 0 mod R^i, 1 mod p^i (extended Euclid), checked on every root below
    BI = Ri * PI

    def V(y, e):  # O: unique integer in [0,b^i), 0 mod R^i, y^e mod p^i; built by CRT, not by the formula
        return (pow(y, e, PI) * E1) % BI

    def W(y):
        return (V(y, 2) // b ** r, V(y, 3) // b ** r)

    # 1. Every root: CRT word sanity, the line identity of O §3.2, and the two word mutants.
    bad_crt = bad_line = 0
    mut_noRi_line = mut_noc_crt = 0
    counts = {}  # (a, w2, w3) -> count of roots
    Wx = {}      # x -> W(x) (z = 0)
    br = b ** r
    for h in range(p ** (i - 1)):
        y = a0 + p * h
        v2, v3 = V(y, 2), V(y, 3)
        if not (0 <= v2 < BI and 0 <= v3 < BI and v2 % Ri == 0 and (v2 - y * y) % PI == 0 and v3 % Ri == 0 and (v3 - y ** 3) % PI == 0):
            bad_crt += 1
        w = (v2 // br, v3 // br)
        a = y % PM
        x = y % PR
        z = y // PR
        counts[(a, w)] = counts.get((a, w), 0) + 1
        if z == 0:
            Wx[x] = w
    # line identity, checked on every root y = x + p^r z against W(x) (the root with z = 0)
    cm = cinv % PM
    Rm = R ** m
    for h in range(p ** (i - 1)):
        y = a0 + p * h
        x, z, a = y % PR, y // PR, y % PM
        wx = Wx[x]
        wy = (V(y, 2) // br, V(y, 3) // br)
        l2 = Rm * ((cm * 2 * a * z) % PM) % BM
        l3 = Rm * ((cm * 3 * a * a * z) % PM) % BM
        if ((wx[0] + l2) % BM, (wx[1] + l3) % BM) != wy:
            bad_line += 1
        if R > 1:
            # mutant A: word without the factor R^i
            def Wn(yy):
                return ((cinv * pow(yy, 2, PI)) % PI // br, (cinv * pow(yy, 3, PI)) % PI // br)
            wnx, wny = Wn(x), Wn(y)
            if ((wnx[0] + l2) % BM, (wnx[1] + l3) % BM) != wny:
                mut_noRi_line += 1
            # mutant B: c dropped (V = R^i (y^e mod p^i)): CRT residue property
            vb = Ri * pow(y, 2, PI)
            if (vb - y * y) % PI != 0:
                mut_noc_crt += 1
    print("CRT word property failures:", bad_crt)
    print("line identity W(x+p^r z) = W(x) + R^m R^-i (2a,3a^2) z failures:", bad_line, "of", p ** (i - 1))
    if R > 1:
        print("MUTANT word without R^i: line identity failures:", mut_noRi_line)
        print("MUTANT word with c dropped: CRT residue failures (square):", mut_noc_crt)

    # 2. Delta_a, exact.
    alist = [a for a in range(PM) if a % p == a0]
    N = BM * BM
    per_a = p ** r  # roots per class mod p^m
    Delta = {}
    for a in alist:
        s = Fr(0)
        seen = 0
        for (aa, w), cnt in counts.items():
            if aa == a:
                s += abs(Fr(cnt, per_a) - Fr(1, N))
                seen += 1
        s += (N - seen) * Fr(1, N)
        Delta[a] = s
    EDelta = sum(Delta.values()) / len(alist)
    print("Delta_a:", {a: float(d) for a, d in Delta.items()})
    print("E_a Delta_a =", EDelta, "~", float(EDelta))

    xs = sorted(Wx)
    for l in range(1, (maxl or m) + 1):
        k = m - l
        bk, Rl = b ** k, R ** l
        # 3. refresh: O's digit refresh set vs Lean's shift set, every word value of one coordinate
        mism = 0
        for wv in range(BM):
            w0, hi = wv % bk, wv // bk
            Oset = sorted(w0 + bk * hh for hh in range(b ** l) if hh % Rl == hi % Rl)
            Lset = sorted((wv + bk * Rl * j) % BM for j in range(p ** l))
            if Oset != Lset:
                mism += 1
        print(f"\n-- l={l} k={k}: O refresh set != Lean shift set for {mism} of {BM} word values")
        shifts = [bk * Rl * j % BM for j in range(p ** l)]
        RHS = Fr(1, p ** k) + 4 * EDelta
        print(f"RHS p^-k + 4 E Delta = {float(RHS):.6f}")

        def proj(f, diag=False):
            # Pi f on all N words; f is a list indexed w2*BM+w3 of ints; returns p^{2l} * Pi f (ints)
            out = [0] * N
            for w2 in range(BM):
                for w3 in range(BM):
                    s = 0
                    if diag:
                        for t in shifts:
                            s += f[((w2 + t) % BM) * BM + (w3 + t) % BM]
                        s *= len(shifts)
                    else:
                        for t2 in shifts:
                            base = ((w2 + t2) % BM) * BM
                            for t3 in shifts:
                                s += f[base + (w3 + t3) % BM]
                    out[w2 * BM + w3] = s
            return out
        P2 = p ** (2 * l)
        lines = {}
        for a in alist:
            lines[a] = [(Rm * ((cm * 2 * a * z) % PM) % BM, Rm * ((cm * 3 * a * a * z) % PM) % BM) for z in range(PM)]

        def lineavg(g):  # A_a(w) * p^m for all a, w (ints); g already scaled
            A = {}
            for a in alist:
                L = lines[a]
                Aa = [0] * N
                for w2 in range(BM):
                    for w3 in range(BM):
                        Aa[w2 * BM + w3] = sum(g[((w2 + d2) % BM) * BM + (w3 + d3) % BM] for d2, d3 in L)
                A[a] = Aa
            return A

        def evaluate(f, G, diag=False):
            Pf = proj(f, diag)
            g = [P2 * f[j] - Pf[j] for j in range(N)]   # p^{2l}(f - Pi f)
            A = lineavg(g)                                # p^{m+2l} * line average
            scale = P2 * PM
            C = Fr(sum(G[x] * A[x % PM][Wx[x][0] * BM + Wx[x][1]] for x in xs), len(xs) * scale)
            J = Fr(sum(A[x % PM][Wx[x][0] * BM + Wx[x][1]] ** 2 for x in xs), len(xs) * scale * scale)
            U = Fr(sum(sum(v * v for v in A[a]) for a in alist), len(alist) * N * scale * scale)
            Ef2 = Fr(sum(v * v for v in f), N)
            return C, J, U, Ef2, A, scale

        def report(name, f, G, diag=False):
            C, J, U, Ef2, A, sc = evaluate(f, G, diag)
            ok1 = C * C <= RHS
            ok2 = C * C <= J
            ok3 = J <= U + 4 * EDelta
            ok4 = U <= Ef2 / p ** k
            print(f"{name:28s} |C|^2={float(C*C):.6f} <=RHS:{ok1}  chain: |C|^2<=E_x|A|^2:{ok2} "
                  f"E_x|A|^2={float(J):.6f}<=U+4ED:{ok3}  U=E_aE_w|A|^2={float(U):.6f}<=E|f|^2/p^k={float(Ef2/p**k):.6f}:{ok4}")
            return C, A, sc

        tests = []
        ones = [1] * len(xs)
        Gone = {x: 1 for x in xs}
        for t in range(3):
            f = [rng.choice((-1, 1)) for _ in range(N)]
            G = {x: rng.choice((-1, 1)) for x in xs}
            tests.append((f"random signs {t}", f, G))
        for t in range(2):
            f = [0] * N
            f[rng.randrange(N)] = 1
            tests.append((f"indicator {t}, G=1", f, Gone))
        # an indicator of a refresh-class block: f = 1 on words whose top l digits of the square word are 0
        f = [1 if (j // BM) // bk == 0 else 0 for j in range(N)]
        tests.append(("top digits of square = 0", f, Gone))
        best = Fr(0)
        for name, f, G in tests:
            C, A, sc = report(name, f, G)
            best = max(best, C * C)
        # worst-sign search: alternate best G given f and best f given G (real +-1)
        for start in range(iters):
            f = [rng.choice((-1, 1)) for _ in range(N)]
            for it in range(3):
                Pf = proj(f)
                g = [P2 * f[j] - Pf[j] for j in range(N)]
                A = lineavg(g)
                G = {x: (1 if A[x % PM][Wx[x][0] * BM + Wx[x][1]] >= 0 else -1) for x in xs}
                # mu_G(w) * (#x * p^m), then lambda = mu - Pi mu ; best f = sign(lambda)
                mu = [0] * N
                for x in xs:
                    w2, w3 = Wx[x]
                    for d2, d3 in lines[x % PM]:
                        mu[((w2 + d2) % BM) * BM + (w3 + d3) % BM] += G[x]
                Pmu = proj(mu)
                lam = [P2 * mu[j] - Pmu[j] for j in range(N)]
                f = [1 if v >= 0 else -1 for v in lam]
            C, A, sc = report(f"worst-sign search {start}", f, G)
            best = max(best, C * C)
        # characters: exact worst-G |C| = P_a(chi constant on line a), chi not killed by Pi_l
        mx = Fr(0)
        arg = None
        for u in range(PM):
            for v in range(PM):
                if u % p ** l == 0 and v % p ** l == 0:
                    continue
                cnt = sum(1 for a in alist if (2 * u + 3 * a * v) % PM == 0)
                fr = Fr(cnt, len(alist))
                if fr > mx:
                    mx, arg = fr, (u, v)
        print(f"characters: max worst-G |C| = {mx} at (u,v) mod p^m = {arg}; squared {float(mx*mx):.6f} <= p^(l-m)={float(Fr(p**l, p**m)):.6f}: {mx*mx <= Fr(p**l, p**m)}")
        best = max(best, mx * mx)
        print(f"max |C|^2 over all tests = {float(best):.6f} ; RHS = {float(RHS):.6f} ; holds: {best <= RHS}")
        # mutant: tied refresh j2 = j3 (object and inequality)
        fdiff = [rng.choice((-1, 1)) for _ in range(N)]
        Pa, Pb = proj(fdiff), proj(fdiff, diag=True)
        ndiff = sum(1 for j in range(N) if Pa[j] != Pb[j])
        print(f"MUTANT tied refresh: Pi_l f differs from tied average on {ndiff} of {N} words (random f)")
        for name, f, G in tests[:3]:
            report("tied: " + name, f, G, diag=True)

if __name__ == "__main__":
    main()
