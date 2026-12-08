#!/usr/bin/env python3
"""C10S3 probe: the digit sum s3(n) of n^3 in base b = 2^k for n uniform on I_w = {n : b^(w-1) <= n^3 < b^w},
against the model (b-1) * nu(s) * U_w(s), with U_w replaced by its Gaussian approximation (error about 0.2/w).
Reported: the total variation distance between the sample and the model, and the same for a model WITHOUT the
cube-residue factor (nu replaced by 1/(b-1)), to show that the lattice structure is real."""
import sys, math, random
def icbrt_ceil(x):
    # least r with r^3 >= x, by integer Newton iteration (exact for any size)
    if x <= 0: return 0
    r = 1 << ((x.bit_length() + 2)//3)
    while True:
        t = (2*r + x//(r*r))//3
        if t >= r: break
        r = t
    while r**3 < x: r += 1
    while (r-1)**3 >= x: r -= 1
    return r
def run(b, w, N, seed=17):
    k = b.bit_length() - 1; mask = b - 1; m1 = b - 1
    lo = icbrt_ceil(b**(w-1)); hi = icbrt_ceil(b**w)
    roots = [0]*m1
    for x in range(m1): roots[pow(x, 3, m1)] += 1
    rng = random.Random(seed); hist = {}; bad = 0
    for _ in range(N):
        n = rng.randrange(lo, hi); v = n**3; s = 0
        while v: s += v & mask; v >>= k
        if (s - pow(n, 3, m1)) % m1: bad += 1
        hist[s] = hist.get(s, 0) + 1
    c = w*(b-1)/2; var = w*(b*b-1)/12; sd = math.sqrt(var)
    smin = int(c - 6*sd); smax = int(c + 6*sd)
    tv = 0.0; tv0 = 0.0; mass = 0.0
    for s in range(smin, smax + 1):
        g = math.exp(-(s-c)**2/(2*var))/(sd*math.sqrt(2*math.pi))
        pm = roots[s % m1]*g          # (b-1) nu(s) U_w(s), nu = roots/(b-1)
        ph = hist.get(s, 0)/N
        tv += abs(ph - pm); tv0 += abs(ph - g); mass += pm
    out = sum(c2 for s, c2 in hist.items() if s < smin or s > smax)/N
    mean = sum(s*c2 for s, c2 in hist.items())/N
    cells = sum(1 for s in range(smin, smax+1) if roots[s % m1])
    noise = math.sqrt(cells/N)*0.4      # rough size of TV from sampling alone
    return (f"b={b} w={w} N={N}: off-lattice {bad}; TV(sample, model)={tv/2:.4f} (sampling noise ~{noise:.3f}); "
            f"TV(sample, model without the cube-residue factor)={tv0/2:.4f}; model mass {mass:.4f}; "
            f"mean-centre={mean-c:+.1f} (sd {sd:.0f}); cube residues mod {m1}: {sum(1 for r in roots if r)} of {m1}")
if __name__ == '__main__':
    b, w, N = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    print(run(b, w, N), flush=True)
