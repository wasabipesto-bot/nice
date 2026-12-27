# N9 referee, part C: kill attempt on CommonSparse with common chi = 1 (beta = 0) off T.
# n uniform mod b^(G+1) (exact: digits 0..G of n^2 depend only on n mod b^(G+1); the band is equidistributed
# mod b^(G+1) inside its classes mod b-1, which is coprime to b). T = a set of low-guard positions plus the bottom
# middle position G. With chi = 1 elsewhere the middle word is f_G(y mod b); its transform lives on k/b, and only
# k = 0 has denominator coprime to b, so the projected middle is mean(f_G) (up to O(H^3/V), ignored).
# gap(f) = E_n prod_{i in T} f_i(d_i(n^2)) - E_n prod_{i in T, i<G} f_i(d_i(n^2)) * mean(f_G).
# Upper bound: sum of |kernel| over digit tuples. Lower bound: explicit masks from alternating maximisation.
# Usage: python3 kill.py b G
import sys, cmath, math, random, itertools

b, G = int(sys.argv[1]), int(sys.argv[2])
B = b**(G+1)
cnt = {}
def digs(x): return [x // b**i % b for i in range(G+1)]
D = [digs(n*n % B) for n in range(B)]

def run(T):
    low = [i for i in T if i < G]
    # kernel K[tuple_low + (d,)] = P(tuple, d) - P(tuple)/b
    P = {}
    for dd in D:
        key = tuple(dd[i] for i in low) + (dd[G],)
        P[key] = P.get(key, 0) + 1/B
    K = {}
    for key in itertools.product(range(b), repeat=len(low)+1):
        pt = sum(P.get(key[:-1]+(d,), 0) for d in range(b))
        K[key] = P.get(key, 0) - pt/b
    ub = sum(abs(v) for v in K.values())
    best = 0
    rng = random.Random(1)
    for start in range(6):
        f = [[cmath.exp(2j*math.pi*rng.random()) for _ in range(b)] for _ in range(len(low)+1)]
        for it in range(30):
            for j in range(len(low)+1):
                acc = [0j]*b
                for key, v in K.items():
                    pr = v
                    for jj in range(len(low)+1):
                        if jj != j: pr *= f[jj][key[jj]]
                    acc[key[j]] += pr
                f[j] = [cmath.exp(-1j*cmath.phase(a)) if abs(a) > 0 else 1 for a in acc]
        val = abs(sum(v*math.prod(f[jj][key[jj]] for jj in range(len(low)+1)) for key, v in K.items()))
        best = max(best, val)
    return best, ub

print(f"b={b} G={G}: n uniform mod b^(G+1); 2^-(G+1)/2 = {2**(-(G+1)/2):.5f}")
print("T (positions of n^2)     t   lower(found)  upper(sum|K|)   b^-(G-t)/2")
Ts = [[G]] + [list(range(G-t, G+1)) for t in range(1, G+1)] + [list(range(0, t)) + [G] for t in range(1, G)]
for T in Ts:
    t = len(T) - 1
    if b**(t+1) > 2000: continue
    lo, ub = run(T)
    print(f"{str(T):24s} {t:2d}   {lo:.6f}      {ub:.6f}       {b**(-(G-t)/2):.6f}")
    sys.stdout.flush()
