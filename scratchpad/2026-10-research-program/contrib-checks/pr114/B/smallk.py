# PR114 referee B: true proportion of S(n) = b/2 on A_b (per eligible class mod b-1), b = 2^k, small k.
# Exhaustive where feasible (k <= 3), uniform random sample within each class otherwise. Own code from definitions.
import sys, random, math
def blen(x, k):  # number of base-2^k digits of x >= 1
    return (x.bit_length() + k - 1) // k
def S(n, k):
    b = 1 << k; h = b >> 1; c = 0
    for x in (n*n, n*n*n):
        while x:
            if (x & (b-1)) < h: c += 1
            x >>= k
    return c
def tot(n, k): return blen(n*n, k) + blen(n**3, k)
def Ib(k):
    b = 1 << k; L = (b + 3)//5
    lo, hi = b**(L-1), b**L   # I_b inside [lo, hi)
    # total length nondecreasing in n: first n with tot >= b, first n with tot >= b+1
    def first(target):
        a, z = lo, hi
        while a < z:
            m = (a+z)//2
            if tot(m, k) >= target: z = m
            else: a = m+1
        return a
    s, e = first(b), first(b+1)
    assert all(tot(x, k) == b for x in (s, e-1)) if e > s else True
    return s, e
def main():
    random.seed(20261220)
    for k in [int(x) for x in sys.argv[1].split(',')]:
        b = 1 << k; c = b - 1
        if k % 4 == 0: print(f"k={k}: 4|k, I_b empty by C10 Lemma 1.1"); continue
        s, e = Ib(k)
        R = [r for r in range(c) if (r*r*(r+1)) % c == 0] if c > 1 else [0]
        nsamp = int(sys.argv[2]); tgt = 0.79/math.sqrt(b); asym = math.sqrt(2/(math.pi*b))
        print(f"k={k} b={b} |I_b|={e-s} classes={len(R)} 0.79/sqrt(b)={tgt:.5f} sqrt(2/(pi b))={asym:.5f}", flush=True)
        allh = alln = 0
        for r in R:
            if c == 1: n1 = s
            else: n1 = s + ((r - s) % c)
            M = 0 if n1 >= e else (e - 1 - n1)//c + 1
            if M == 0: print(f"  r={r}: empty"); continue
            if M <= nsamp: ms = range(M); ex = True
            else: ms = (random.randrange(M) for _ in range(nsamp)); ex = False
            hit = tot_ = 0
            for m in ms:
                n = n1 + c*m; tot_ += 1
                if S(n, k) == b//2: hit += 1
            p = hit/tot_; se = math.sqrt(p*(1-p)/tot_) if not ex else 0
            allh += hit; alln += tot_
            print(f"  r={r}: M={M} {'exact' if ex else 'sample'} n={tot_} P={p:.5f} (se {se:.5f})  P*sqrt(b)={p*math.sqrt(b):.4f}", flush=True)
        print(f"  pooled P*sqrt(b)={allh/alln*math.sqrt(b):.4f} (classes weighted by their sample sizes)", flush=True)
main()
