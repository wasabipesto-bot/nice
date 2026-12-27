# pr206 referee B: Monte Carlo of the fixed-letter lemma, NOTES.md §2 (2), at toy size (own code, stdlib only).
# nu_s[U subset S] = E_root[ weight * 1(U subset S) ], root y mod p^s uniform with y = 2 mod p,
# words V_k = R^s (R^-s y^k mod p^s), k = 2, 3 (low-to-high base-b digits), weight as in NOTES §2 (zero on a zero,
# a repeat, or > floor(p/2) uses of one offset bin mod R; else prod_a p^k_a/(p - 1[a=0])_(k_a)).
# Usage: python3 fl.py p R nsamples seed
import sys, random, resource, math
for r in (getattr(resource, 'RLIMIT_AS', None), getattr(resource, 'RLIMIT_DATA', None)):
    if r is None: continue
    try:
        resource.setrlimit(r, (2 * 2**30, 2 * 2**30)); break
    except Exception:
        pass
p, R, n, seed = map(int, sys.argv[1:5])
rng = random.Random(seed)
b = p * R; L = (b + 3) // 5; s = L // 2
ps = p ** s; Rinv = pow(R ** s, -1, ps); Rs = R ** s
lam = 1 - 2 * s / b
mass = 0.0; mass_unw = 0.0
inS = [0.0] * b; inS_unw = [0.0] * b
pair_u = None
for _ in range(n):
    y = 2 + p * rng.randrange(p ** (s - 1))
    letters = []
    for k in (2, 3):
        V = Rs * ((Rinv * pow(y, k, ps)) % ps)
        for _i in range(s):
            V, d = divmod(V, b); letters.append(d)
    if 0 in letters or len(set(letters)) != 2 * s: continue
    uses = {}
    for d in letters: uses[d % R] = uses.get(d % R, 0) + 1
    if max(uses.values()) > p // 2: continue
    w = 1.0
    for a, k in uses.items():
        top = p - (1 if a == 0 else 0)
        for j in range(k): w *= p / (top - j)
    mass += w; mass_unw += 1
    L_ = set(letters)
    for u in range(1, b):
        if u not in L_: inS[u] += w; inS_unw[u] += 1
D0 = None
print(f'p={p} R={R} b={b} s={s} samples={n} lambda_s={lam:.4f}')
print(f'total mass nu_s(1) ~ {mass / n:.4f}   unweighted valid fraction {mass_unw / n:.4f}')
by_bin = {}
for u in range(1, b):
    by_bin.setdefault(u % R, []).append(inS[u] / n)
dev = max(abs(inS[u] / n - lam) for u in range(1, b))
print(f'max_u |nu_s[u in S] - lambda_s| = {dev:.4f}  (letters u = 1..b-1, including the level-0 letters)')
print('bin c: mean nu_s[u in S] over the letters of the bin;  same for the normalized unweighted law (mutant)')
for c in sorted(by_bin):
    us = [u for u in range(1, b) if u % R == c]
    unw = sum(inS_unw[u] for u in us) / len(us) / max(mass_unw, 1)
    print(f'  c={c:3d} weighted {sum(by_bin[c]) / len(by_bin[c]):.4f}   unweighted/normalized {unw:.4f}')
