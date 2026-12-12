"""X4 / E2: the size of the smallest certifying truncation at larger bases, estimated by sampling frequencies.

Same subtrees and product event E_e as e1 (square: e = 2). The full spectrum N = b^w is too large above b = 13,
so draw R frequencies A uniformly from [0, N), compute tau_A = ghat(A) S(A) exactly for each, and estimate
k_est = N * (fraction of sampled A with |tau_A| >= c), where c is the smallest threshold such that the
estimated tail sum_{|tau| < c} |tau| (scaled by N/R) is <= 1. A certificate R(k) < 1 needs (exact identity
R(k) = sum_rest |tau| - Re sum_rest tau, so it needs) the dropped terms' l1 mass to be about 1 or below unless
they are aligned on the positive real axis; k_est is the number of terms that must be kept for that.
Also reports T_est = N * mean |tau| (estimate of the absolute certificate T) and the ell-1 mass of ghat.
With 'check' as 4th argument runs on b = 12 with the full spectrum to compare k_est to e1's exact k*.
usage: python3 -I e2_sampled_kstar.py b s j R [maxsub]
"""
import sys, cmath, math, random

def digits(x, b):
    out = []
    while x:
        out.append(x % b); x //= b
    return out

def nice_range(b):
    lo = 1
    while len(digits(lo*lo, b)) + len(digits(lo**3, b)) < b: lo += 1
    hi = lo
    while len(digits(hi*hi, b)) + len(digits(hi**3, b)) == b: hi += 1
    return lo, hi

def main():
    b, s, j, R = (int(a) for a in sys.argv[1:5])
    maxsub = int(sys.argv[5]) if len(sys.argv) > 5 else 6
    e = 2
    lo, hi = nice_range(b)
    Ln = len(digits(lo, b)); w = len(digits(lo**e, b)); N = b**w
    TP = 2*math.pi
    groups = {}
    for n in range(lo, hi):
        lead = n // b**(Ln - j) if j else 0
        groups.setdefault((n % b**s, lead), []).append(n)
    rnd = random.Random(777)
    full = (R <= 0)
    print(f"# b={b} s={s} j={j} N={N} R={'full' if full else R} subtrees={len(groups)}")
    print("# r lead | X nice E | k_est k_est/X | T_est  sum|ghat|")
    done = 0
    for (r, lead), pts in sorted(groups.items(), key=lambda kv: -len(kv[1])):
        if done >= maxsub: break
        d2 = [digits(n*n, b) for n in pts]; d3 = [digits(n**3, b) for n in pts]
        l2 = len(d2[0]); l3 = len(d3[0])
        c2 = [t for t in range(l2) if all(d[t] == d2[0][t] for d in d2)]
        c3 = [t for t in range(l3) if all(d[t] == d3[0][t] for d in d3)]
        U = [d2[0][t] for t in c2] + [d3[0][t] for t in c3]
        if len(set(U)) < len(U): continue
        C = sorted(set(range(b)) - set(U))
        X = len(pts)
        nice = sum(1 for a, c in zip(d2, d3) if len(set(a + c)) == b)
        cntE = sum(1 for d in d2 if all(d[t] in C for t in range(w) if t not in c2))
        allowed = [list(range(b)) if t in c2 else C for t in range(w)]
        pw = [n*n for n in pts]
        def ghat(A):
            g = 1+0j
            for t in range(w):
                M = b**(w - t)
                g *= sum(cmath.exp(-1j*TP*d*(A % M)/M) for d in allowed[t])/b
            return g
        As = range(N) if full else [rnd.randrange(N) for _ in range(R)]
        mags = []; gl1 = 0.0
        for A in As:
            g = ghat(A)
            gl1 += abs(g)
            if abs(g) < 1e-15: mags.append(0.0); continue
            S = sum(cmath.exp(1j*TP*((A*m) % N)/N) for m in pw)
            mags.append(abs(g*S))
        scale = N/len(mags)
        mags.sort()
        acc = 0.0; idx = 0
        while idx < len(mags) and (acc + mags[idx])*scale <= 1.0:
            acc += mags[idx]; idx += 1
        k_est = (len(mags) - idx)*scale
        T_est = sum(mags)*scale
        print(f"{r:7d} {lead:3d} | {X:4d} {nice:2d} {cntE:4d} | {k_est:12.4g} {k_est/X:10.4g} | {T_est:10.4g} {gl1*scale:10.4g}")
        done += 1

main()
