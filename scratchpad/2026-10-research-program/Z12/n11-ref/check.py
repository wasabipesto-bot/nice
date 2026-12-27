# N11 referee: own checks. Pure Python, exact enumeration.
# Usage: python3 check.py lemma K0 K1 | sample K | witness F1 | cond W F
import sys, cmath, math, random

TAU = 2j*math.pi

def S(u, v, K):
    M = 1 << K
    return sum(cmath.exp(TAU*((u*n*n + v*n*n*n) % M)/M) for n in range(1, M, 2))

def cls(u, v, K):
    # class of a primitive pair (u, v) mod 2^K (not both even)
    if u % 2 == 1 and v % 4 == 2: return "diag"
    if v % 2 == 1: return "v odd"
    return "u odd, 4|v"

def lemma(K0, K1):
    print("K  class        pairs  max|S|/2^(K-1)  min|S|/2^(K-1)  2^-(K-3)/2")
    for K in range(K0, K1+1):
        M = 1 << K
        stats = {}
        # precompute n^2, n^3 mod M for odd n
        sq = [(n*n) % M for n in range(1, M, 2)]; cu = [(n*n*n) % M for n in range(1, M, 2)]
        roots = [cmath.exp(TAU*j/M) for j in range(M)]
        for u in range(M):
            for v in range(M):
                if u % 2 == 0 and v % 2 == 0: continue
                s = abs(sum(roots[(u*a + v*c) % M] for a, c in zip(sq, cu)))/(M//2)
                c = cls(u, v, K)
                lo, hi, k = stats.get(c, (9, 0, 0))
                stats[c] = (min(lo, s), max(hi, s), k+1)
        for c, (lo, hi, k) in sorted(stats.items()):
            print(f"{K:2d} {c:12s} {k:6d}  {hi:.6f}        {lo:.6f}        {2**(-(K-3)/2):.6f}")

def sample(K, N=400):
    M = 1 << K; rng = random.Random(K)
    sq = [(n*n) % M for n in range(1, M, 2)]; cu = [(n*n*n) % M for n in range(1, M, 2)]
    roots = [cmath.exp(TAU*j/M) for j in range(M)]
    stats = {}
    for _ in range(N):
        for c in ["diag", "v odd", "u odd, 4|v"]:
            u = rng.randrange(M); v = rng.randrange(M)
            if c == "diag": u |= 1; v = (v & ~3) | 2
            elif c == "v odd": v |= 1
            else: u |= 1; v &= ~3
            s = abs(sum(roots[(u*a + v*cc) % M] for a, cc in zip(sq, cu)))/(M//2)
            lo, hi, k = stats.get(c, (9, 0, 0)); stats[c] = (min(lo, s), max(hi, s), k+1)
    for c, (lo, hi, k) in sorted(stats.items()):
        print(f"{K:2d} {c:12s} {k:6d}  {hi:.6f}        {lo:.6f}        {2**(-(K-3)/2):.6f}  (random sample)")

def witness(F1):
    print("F   |avg odd n e(-n^2/2^F)|   |avg odd n e(-(n^2+2n^3)/2^F)|   2^-(F-3)/2   |avg all n e(-n^2/2^F)|")
    for F in range(3, F1+1):
        M = 1 << F
        a = sum(cmath.exp(-TAU*((n*n) % M)/M) for n in range(1, M, 2))/(M//2)
        m = sum(cmath.exp(-TAU*((n*n + 2*n**3) % M)/M) for n in range(1, M, 2))/(M//2)
        al = sum(cmath.exp(-TAU*((n*n) % M)/M) for n in range(M))/M
        print(f"{F:2d}  {abs(a):.3e}                {abs(m):.6f}                      {2**(-(F-3)/2):.6f}     {abs(al):.6f}")

def cond(W, F, diag_only=False):
    # n = n0 + 2^W t, n0 odd < 2^W; phase u*floor(n^2/2^W)/2^f + v*floor(n^3/2^W)/2^g, averaged over t mod 2^max(f,g)
    # (the 2-adic part of an inner frequency; the l-part and odd part separate by CRT).
    print(f"W={W}: per level pair (f,g): max over odd u (level f), odd v (level g), odd n0 of |avg_t|; diagonal g = f-1 detail")
    for f in range(0, F+1):
        for g in range(0, F+1):
            if f == 0 and g == 0: continue
            if diag_only and g != f-1: continue
            T = 1 << max(f, g)
            best = 0; info = None; supp = {}
            for u in (range(1, 1 << f, 2) if f else [0]):
                for v in (range(1, 1 << g, 2) if g else [0]):
                    for n0 in range(1, 1 << W, 2):
                        s = 0
                        for t in range(T):
                            n = n0 + (t << W)
                            ph = ((u*((n*n) >> W)) % (1 << f)) / (1 << f) if f else 0
                            ph += ((v*((n**3) >> W)) % (1 << g)) / (1 << g) if g else 0
                            s += cmath.exp(TAU*ph)
                        s = abs(s)/T
                        if s > 1e-9: supp[(u, v)] = supp.get((u, v), 0) + 1
                        if s > best: best, info = s, (u, v, n0)
            frac = max(supp.values())/(1 << (W-1)) if supp else 0
            tag = "DIAG" if g == f-1 and f >= 1 else ""
            if best > 1e-9 or tag:
                print(f"f={f} g={g} {tag:4s} max|avg|={best:.4f} at (u,v,n0)={info}; largest fraction of n0 classes with nonzero avg = {frac:.4f}"
                      f"  [2^-(f-2)={2**(-(f-2)):.4f}, 2^-(W-2)={2**(-(W-2)):.4f}, 2^-(f-W)/2={2**(-(f-W)/2):.4f}]")
    print("all other (f,g) pairs with f>=2 or g>=1: average exactly 0 (not printed)")

if __name__ == "__main__":
    a = sys.argv
    if a[1] == "lemma": lemma(int(a[2]), int(a[3]))
    elif a[1] == "sample": sample(int(a[2]))
    elif a[1] == "witness": witness(int(a[2]))
    elif a[1] == "cond": cond(int(a[2]), int(a[3]))
    elif a[1] == "condiag": cond(int(a[2]), int(a[3]), True)
