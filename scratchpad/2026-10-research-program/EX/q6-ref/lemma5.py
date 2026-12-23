# Referee realisation of Lemma 5 (Q-DEGREE-LOWERING.md) at a small base (own code, pure Python).
# g = 1 on V = {floor(m^3/b^mu) mod b^w : b^(L-1) <= m < b^L}, random signs off V.
# Prints |V|, the exact sup of |g^(h)| = b^-w |sum_v g(v) e(-hv/b^w)| over all h, the report's bound,
# and the twisted-box (box-norm) average Lambda(g) over all admissible n0, r, r' < R, s, s' < S, computed exactly.
import cmath, random, sys

def fft(a):  # mixed-radix recursive DFT, sum_v a[v] e(-hv/N)
    N = len(a)
    if N == 1:
        return a[:]
    p = next(q for q in (2, 3, 5, 7, 11, 13) if N % q == 0) if N > 1 else 1
    subs = [fft(a[k::p]) for k in range(p)]
    M = N // p
    out = [0j] * N
    for h in range(N):
        s = 0j
        for k in range(p):
            s += subs[k][h % M] * cmath.exp(-2j * cmath.pi * k * h / N)
        out[h] = s
    return out

b, L, mu, w, R, S = (int(x) for x in sys.argv[1:7])
seeds = int(sys.argv[7])
N = b ** w
M = b ** mu
V = set((m ** 3 // M) % N for m in range(b ** (L - 1), b ** L))
best = None
for seed in range(seeds):
    rnd = random.Random(seed)
    g = [1.0 if v in V else rnd.choice((-1.0, 1.0)) for v in range(N)]
    G = fft([complex(x) for x in g])
    sup = max(abs(z) for z in G) / N
    if best is None or sup < best[0]:
        best = (sup, seed, g)
sup, seed, g = best
import math
bound = len(V) / N + 2 * math.sqrt(math.log(8 * N) / N)
print(f"b={b} L={L} mu={mu} w={w}: |V|={len(V)} |V|/b^w={len(V)/N:.5f}; best of {seeds} seeds (seed {seed}): "
      f"sup_h |g^(h)| = {sup:.5f}; report's bound |V|/b^w + 2 sqrt(ln(8N)/N) = {bound:.5f}")
F = lambda m: g[(m ** 3 // M) % N]
I0 = range(b ** (L - 1), b ** L - R - S * M)
tot = 0.0; cnt = 0
for n0 in I0:
    for r in range(R):
        for r2 in range(R):
            for s in range(S):
                for s2 in range(S):
                    tot += F(n0 + r + s * M) * F(n0 + r2 + s * M) * F(n0 + r + s2 * M) * F(n0 + r2 + s2 * M)
                    cnt += 1
print(f"R={R} S={S}: |I0|={len(I0)}, Lambda(g) = E_n0 box^4 = {tot/cnt:.6f} over {cnt} terms "
      f"(the same with g replaced by the window of a digit product would be a box norm of a flat word)")
