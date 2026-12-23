# t3: the outside model's turn-2 experiment (65): zero-diagonal block test. b=7, L=6, mu=5, r=1, u=7^5.
# X(m) = floor(m^3/7^5) mod 7^7, blocks x0,x1,x2 (two digits each), top digit z; F_i = e(c_i z/7) * A_i0(x0) A_i1(x1) A_i2(x2),
# c = (1,1,1,2), signs (+,-,-,+). The common-translation diagonal is exactly 0 for every choice of the 12 free functions.
# Lambda_block = sup |E_n F1(X(n)) conj F2(X(n+r)) conj F3(X(n+u)) F4(X(n+r+u))| (lower bound by alternating maximisation).
# Controls: 'rand' = independent uniform blocks and top digits; 'perm' = each of the 13 arrays (12 blocks + top phase)
# permuted independently over the sample index (keeps every histogram, kills cross-block correlation).
# Usage: python3 -I t3_blocks.py cube|rand|perm restarts sweeps seed [b L]
import sys, cmath, math, random
mode, restarts, sweeps, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
b = int(sys.argv[5]) if len(sys.argv) > 5 else 7
L = int(sys.argv[6]) if len(sys.argv) > 6 else 6
mu = L - 1; R = 1; U = b**mu; W = L + 1   # window digits: 2*L - mu = L+1
nb = (W - 1)//2                            # two-digit blocks below the top digit
q = b*b
rng = random.Random(seed)
ns = list(range(b**(L-1), b**L - U - R))
N = len(ns)
sign = [1, -1, -1, 1]; c = [1, 1, 1, 2]
blocks = []; fixed = [1+0j]*N
for i, sh in enumerate([0, R, U, R+U]):
    Xs = [((m+sh)**3 // b**mu) % b**W for m in ns]
    for k in range(nb):
        blocks.append([(X // b**(2*k)) % q for X in Xs])
    for t in range(N):
        z = (Xs[t] // b**(W-1)) % b
        fixed[t] *= cmath.exp(2j*math.pi*sign[i]*c[i]*z/b)
if mode == 'rand':
    blocks = [[rng.randrange(q) for _ in range(N)] for _ in blocks]
    fixed = [cmath.exp(2j*math.pi*rng.randrange(b)/b) for _ in range(N)]
elif mode == 'perm':
    def perm(a):
        idx = list(range(N)); rng.shuffle(idx); return [a[j] for j in idx]
    blocks = [perm(x) for x in blocks]; fixed = perm(fixed)
best = 0.0; runs = []
for rs in range(restarts):
    a = [[cmath.exp(2j*math.pi*rng.random()) for _ in range(q)] for _ in blocks]
    prod = fixed[:]
    for aa, x in zip(a, blocks):
        for t in range(N): prod[t] *= aa[x[t]]
    rb = 0.0
    for sw in range(sweeps):
        order = list(range(len(blocks))); rng.shuffle(order)
        for j in order:
            x = blocks[j]; aj = a[j]
            sums = [0j]*q
            for t in range(N):
                rest = prod[t]*aj[x[t]].conjugate()
                prod[t] = rest
                sums[x[t]] += rest
            new = [s.conjugate()/abs(s) if abs(s) > 0 else 1+0j for s in sums]
            for t in range(N): prod[t] *= new[x[t]]
            a[j] = new
        rb = max(rb, abs(sum(prod))/N)
    runs.append(round(rb, 4)); best = max(best, rb)
print(f"mode={mode} b={b} L={L} N={N} blocks={len(blocks)} params={len(blocks)*q} best={best:.4f} runs={runs}", flush=True)
