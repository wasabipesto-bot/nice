#!/usr/bin/env python3
"""C10D probe: the digit sum s_b(P(n)) of an integer polynomial P in ANY base b >= 2, for n uniform on
I_w = {n >= n0 : b^(w-1) <= P(n) < b^w}, against the model (b-1) * nu(s) * U_w(s), where
nu(s) = #{x mod b-1 : P(x) = s mod b-1}/(b-1) and U_w is the EXACT law of the sum of w uniform digits.
Reported: total variation distance sample-model, the same without the residue factor, and the sampling noise.
Usage: probe.py B W NSAMPLES c_d,...,c_1,c_0   (coefficients, leading first)"""
import sys, math, random
def P_of(co):
    def P(n):
        v = 0
        for c in co: v = v*n + c
        return v
    return P
def first_at_least(P, target, lo):
    # least n >= lo with P(n) >= target, P increasing on [lo, inf) (checked by the caller); exact integers
    hi = max(lo, 1)
    while P(hi) < target: hi *= 2
    while lo < hi:
        mid = (lo + hi)//2
        if P(mid) >= target: hi = mid
        else: lo = mid + 1
    return lo
def exact_U(b, w):
    u = [1.0/b]*b
    for _ in range(w - 1):
        v = [0.0]*(len(u) + b - 1); acc = 0.0
        for i in range(len(v)):
            if i < len(u): acc += u[i]
            if i - b >= 0: acc -= u[i - b]
            v[i] = acc/b
        u = v
    return u
def run_edge(b, w, N, co, E, seed=17):
    """Model with edges: (1/N) sum_n (b-1) 1[s = P(n) mod b-1] U_{w-2E}(s - edge_sum(n)), edge = E low + E high digits.
    Half of the sample builds the model, the other half is compared with it (so the noise is honest)."""
    P = P_of(co); m1 = b - 1
    n0 = 4*sum(abs(c) for c in co) + 2
    lo = first_at_least(P, b**(w - 1), n0); hi = first_at_least(P, b**w, n0)
    rng = random.Random(seed); U = exact_U(b, w - 2*E); L = w*(b - 1) + 1
    model = [0.0]*L; hist = [0]*L; pairs = {}
    for i in range(N):
        n = rng.randrange(lo, hi); v = P(n); r = v % m1; digs = []
        while v: v, dig = divmod(v, b); digs.append(dig)
        s = sum(digs)
        if i % 2: hist[s] += 1
        else:
            e = sum(digs[:E]) + sum(digs[w - E:]); pairs[(r, e)] = pairs.get((r, e), 0) + 1
    half = N//2
    for (r, e), cnt in pairs.items():
        wgt = cnt/half*m1
        for x in range(len(U)):
            s = x + e
            if (s - r) % m1 == 0: model[s] += wgt*U[x]
    tv = sum(abs(hist[s]/half - model[s]) for s in range(L))/2
    sd = math.sqrt(w*(b*b - 1)/12); c = w*(b - 1)/2
    eff = sum(1 for s in range(L) if model[s] > 1e-7 and abs(s - c) <= 2*sd)
    return f"b={b} w={w} P={co} E={E}: TV(sample, edge-aware model)={tv:.4f} (noise ~{0.4*math.sqrt(eff/half):.3f}); model mass {sum(model):.4f}"
def run(b, w, N, co, seed=17):
    P = P_of(co); d = len(co) - 1; m1 = b - 1
    n0 = 4*sum(abs(c) for c in co) + 2          # beyond every real root and critical point: P increasing, positive
    assert all(P(n + 1) > P(n) > 0 for n in range(n0, n0 + 50))
    lo = first_at_least(P, b**(w - 1), n0); hi = first_at_least(P, b**w, n0)
    assert hi - lo > 1000, "interval too short"
    roots = [0]*m1
    for x in range(m1): roots[P(x) % m1] += 1
    rng = random.Random(seed); hist = {}; bad = 0
    for _ in range(N):
        n = rng.randrange(lo, hi); v = P(n); r = v % m1; s = 0
        while v: v, dig = divmod(v, b); s += dig
        if (s - r) % m1: bad += 1
        hist[s] = hist.get(s, 0) + 1
    U = exact_U(b, w); c = w*(b - 1)/2; sd = math.sqrt(w*(b*b - 1)/12)
    tv = tv0 = mass = 0.0; cells = 0
    for s in range(len(U)):
        pm = roots[s % m1]*U[s]; ph = hist.get(s, 0)/N
        tv += abs(ph - pm); tv0 += abs(ph - U[s]); mass += pm
        if roots[s % m1] and U[s] > 1e-9: cells += 1
    mean = sum(s*c2 for s, c2 in hist.items())/N
    eff = sum(1 for s in range(len(U)) if roots[s % m1] and abs(s - c) <= 2*sd)
    noise = 0.4*math.sqrt(eff/N)
    return (f"b={b} w={w} P={co} n in [{lo},{hi}) N={N}: off-lattice {bad}; TV(sample,model)={tv/2:.4f} "
            f"(noise ~{noise:.3f}); TV without residue factor={tv0/2:.4f}; model mass {mass:.4f}; "
            f"mean-centre={mean - c:+.2f} (sd {sd:.1f}); residues hit {sum(1 for r in roots if r)}/{m1}")
if __name__ == '__main__':
    b, w, N = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]); co = [int(x) for x in sys.argv[4].split(',')]
    if len(sys.argv) > 5:
        for E in [int(x) for x in sys.argv[5].split(',')]: print(run_edge(b, w, N, co, E), flush=True)
    else: print(run(b, w, N, co), flush=True)
