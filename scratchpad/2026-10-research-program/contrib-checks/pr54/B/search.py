# Exact search for nice two-run numbers [a]^u[c]^v (u,v>=1, u+v=L, a!=0) in base b = 9*2^i+1 using the
# necessary filter v <= J(c), u <= K(a), then full verification of n^2, n^3 digits with Python integers.
import sys
def digits(n, b):
    out = []
    while n: n, r = divmod(n, b); out.append(r)
    return out
def nice(n, b):
    d = digits(n * n, b) + digits(n ** 3, b)
    return len(d) == b and len(set(d)) == b
for i in range(2, 18):
    m = 9 << i; b = m + 1; L = -(-b // 5)
    J = {}; K = {}
    for ln in open(f"c_{i}.txt"):
        x, j, k = map(int, ln.split()); J[x] = j; K[x] = k
    J[0] = 0; J[m] = 2; K[m] = 2   # endpoints: bounded ends (<= 2), taken generously
    cand = 0; found = []; onerun = []
    Ks = sorted(((K[a], a) for a in range(1, m) ), reverse=True)
    for c in range(0, m + 1):
        jc = J.get(c, 0)
        if jc == 0: continue
        for ka, a in Ks:
            if ka + jc < L: break
            for v in range(max(1, L - ka), min(jc, L - 1) + 1):
                u = L - v
                cand += 1
                n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
                if a == c: onerun.append((a, u, v, nice(n, b)))
                elif nice(n, b): found.append((a, u, c, v))
    print(f"i={i} b={b} L={L} candidates={cand} nice_two_run={found} one-run candidates checked={len(onerun)} nice={[o for o in onerun if o[3]]}", flush=True)
