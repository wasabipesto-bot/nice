# t1: exact strip average for cubes at small b, with free factors chosen by alternating maximisation.
# E = mean over n in [b^(L-1), b^L) of prod_{j in S} e(c d_j(n^3)^2/b) * prod_{free cube j} f_j(d_j(n^3)) * prod_{free square k} g_k(d_k(n^2)).
# Usage: python3 -I t1_adversary.py b L "S (cube positions, comma sep)" sweeps restarts seed [free=all|cube|none] [cls=-1 or residue mod b-1]
import sys, cmath, math, random
b, L = int(sys.argv[1]), int(sys.argv[2])
S = [int(x) for x in sys.argv[3].split(',')] if sys.argv[3] else []
sweeps, restarts, seed = int(sys.argv[4]), int(sys.argv[5]), int(sys.argv[6])
mode = sys.argv[7] if len(sys.argv) > 7 else 'all'
cls = int(sys.argv[8]) if len(sys.argv) > 8 else -1
rng = random.Random(seed)
ns = [n for n in range(b**(L-1), b**L) if cls < 0 or n % (b-1) == cls]
N = len(ns)
P3 = 3*L + 1
P2 = 2*L + 1
def digs(x, P):
    out = []
    for _ in range(P):
        out.append(x % b); x //= b
    return out
D3 = [digs(n**3, P3) for n in ns]
D2 = [digs(n**2, P2) for n in ns]
if len(sys.argv) > 9 and sys.argv[9] == 'ctrl':  # control: independent uniform digits, same shapes
    D3 = [[rng.randrange(b) for _ in range(P3)] for n in ns]
    D2 = [[rng.randrange(b) for _ in range(P2)] for n in ns]
pos = []  # free positions: (power, j)
if mode in ('all', 'cube'):
    pos += [(3, j) for j in range(P3) if j not in S]
if mode == 'all':
    pos += [(2, k) for k in range(P2)]
w = [cmath.exp(2j*math.pi*c*c/b) for c in range(b)]
flat = [1.0+0j]*N
for i in range(N):
    z = 1+0j
    for j in S: z *= w[D3[i][j]]
    flat[i] = z
base = sum(flat)/N
def run(start_random):
    fac = {p: [cmath.exp(2j*math.pi*rng.random()) if start_random else 1+0j for _ in range(b)] for p in pos}
    def dig(i, p): return D3[i][p[1]] if p[0] == 3 else D2[i][p[1]]
    prod = [flat[i] for i in range(N)]
    for i in range(N):
        for p in pos: prod[i] *= fac[p][dig(i, p)]
    best = abs(sum(prod))/N
    for sw in range(sweeps):
        for p in pos:
            A = [0j]*b
            f = fac[p]
            for i in range(N):
                d = dig(i, p)
                A[d] += prod[i]*f[d].conjugate()   # product without this factor (unimodular)
            tot = sum(A[d]*f[d] for d in range(b))
            ph = tot/abs(tot) if abs(tot) > 0 else 1
            newf = [ (A[d].conjugate()/abs(A[d]))*ph if abs(A[d]) > 1e-300 else 1+0j for d in range(b)]
            for i in range(N):
                d = dig(i, p)
                prod[i] *= newf[d]*f[d].conjugate()
            fac[p] = newf
        best = max(best, abs(sum(prod))/N)
    return best
res = [run(r > 0) for r in range(restarts)]
print(f"b={b} L={L} S={S} mode={mode} cls={cls} N={N} free_positions={len(pos)} |flat-only|={abs(base):.6f} "
      f"model b^(-|S|/2)={b**(-len(S)/2):.6f} sqrt(1/N)={N**-0.5:.6f} best_adversarial={max(res):.6f} restarts={['%.4f'%x for x in res]}")
