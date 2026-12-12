"""Lemma E'_tau / W_tau / W3 from the definitions, at growing M (is the 0.981 margin an artefact?).
For bases b = 3M + 1 with 3 || m (M = m/3, 3 not | M), every G3 digit x = 3r (0<r<M, 3r^3 = t mod M, t = +-1):
 - longest window of distinct cube digits D(k) = floor(b {b^k x^3/m^3}), k in [-W, W] (W = min(2M, cap)) plus
   random far windows; compared with min over W3 rows (d = 1 and every odd prime d | M' with 9 s'^2 <= 4M) of
   sigma/2 + e0max + s';
 - on every wall S in a sample (from the definition: 2m | e0*Xt, 4m | s*Xt, Xt = tau(S-1) + 2P), the collision at
   e0 or at E = e0 + s' (E'_tau's conclusion), checked on the digits themselves.
Also the same for F digits (tau = 8t, 4 | m) with the d = 1 data (s = 2, s' = 16): bound M/2 + 18.
Usage: w3test.py Mlo Mhi step [fam]"""
import sys, math, random, time
Mlo, Mhi, step = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
fam = sys.argv[4] if len(sys.argv) > 4 else "G3"
random.seed(Mlo)
t0 = time.time()


def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True


def mdw(seq):
    last = {}; start = 0; best = 0
    for i, v in enumerate(seq):
        j = last.get(v)
        if j is not None and j >= start: start = j + 1
        last[v] = i
        if i - start + 1 > best: best = i - start + 1
    return best


worst = -1e9; worst_at = None; fails = 0; ndig = 0; wall_tests = wall_fail = 0; ratio = 0
for M in range(Mlo, Mhi, step):
    if fam == "G3":
        if M % 3 == 0: continue
        m = 3 * M
        if m % 9 == 0: continue
        digs = [(3 * r, t) for r in range(1, M) for t in (1, -1) if (3 * r ** 3 - t) % M == 0]
    else:
        m = 4 * M
        digs = [(2 * r, t) for r in range(1, 2 * M) for t in (1, -1) if (r ** 3 - t) % (2 * M) == 0]
    b = m + 1; m3 = m ** 3
    f = (M & -M).bit_length() - 1; Mp = M >> f
    for x, t in digs:
        X = x ** 3
        tau = X % m
        if tau > m // 2: tau -= m
        P = (X - tau) // m
        # bounds (G3: W3 rows; F: d = 1 row)
        bounds = []
        if fam == "G3":
            ds = [1] + [d for d in range(3, int(math.isqrt(Mp)) + 2) if Mp % d == 0 and isprime(d)]
            if isprime(Mp): ds.append(Mp)
            for d in ds:
                if f == 0:
                    s = 4 * d; sigma = M / d; e0max = 2 * d
                else:
                    s = 2 ** (f + 2) * d; sigma = 2 * Mp / d; e0max = 2 ** (f + 1) * d
                sp = s * (-(-16 // s))
                if 9 * sp * sp <= 4 * M:
                    bounds.append(sigma / 2 + e0max + sp)
        else:
            if 3 * 16 * 16 <= 2 * M:
                bounds.append(M / 2 + 18)
        if not bounds:
            continue
        bnd = min(bounds)
        Wn = min(2 * M, 150000)
        best = 0
        for start, length in ((-Wn, 2 * Wn + 1), (random.randrange(m * m), 2 * Wn)):
            cur = pow(b, start, m3) * X % m3; seq = []
            for _ in range(length):
                nb = cur * b; seq.append(nb // m3); cur = nb % m3
            best = max(best, mdw(seq))
        ndig += 1
        ratio = max(ratio, best / bnd)
        if best - M / 2 > worst: worst, worst_at = best - M / 2, (M, x, best, bnd)
        if best > bnd:
            fails += 1; print("W-FAIL", fam, M, x, t, best, bnd, flush=True)
        # E'_tau on walls found from the definition (d = 1 data)
        if fam == "G3":
            e0opts = (1, 2) if f == 0 else (2 ** (f + 1),); s = 4 if f == 0 else 2 ** (f + 2)
        else:
            e0opts = (1, 2); s = 2
        sp = s * (-(-16 // s))
        walls = [S for S in range(-M, M) if (s * (tau * (S - 1) + 2 * P)) % (4 * m) == 0]
        for S in random.sample(walls, min(40, len(walls))):
            Xt = tau * (S - 1) + 2 * P
            for e0 in e0opts:
                if (e0 - S) % 2 == 0 and (e0 * Xt) % (2 * m) == 0:
                    E = e0 + sp
                    def D(k):
                        return b * (pow(b, k, m3) * X % m3) // m3
                    wall_tests += 1
                    if D((S + e0) // 2) != D((S - e0) // 2) and D((S + E) // 2) != D((S - E) // 2):
                        wall_fail += 1; print("EPRIME-FAIL", fam, M, x, S, e0, E)
print("%s M in [%d,%d) step %d: digits %d, window>bound failures %d, max window/bound %.4f, max (window - M/2) = %s at %s; "
      "E' wall tests %d, failures %d; %.1fs" % (fam, Mlo, Mhi, step, ndig, fails, ratio, worst, worst_at, wall_tests, wall_fail, time.time() - t0))
