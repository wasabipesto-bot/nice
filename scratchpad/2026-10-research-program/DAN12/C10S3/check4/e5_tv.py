# E5: TV( exact law of s3 on [1,m] , (b-1) nu_m(s) U_w(s) ), w = #digits of m^3, small fixed bases, m growing,
# m inside the length class (m^3/b^(w-1) = 1.728 and 5.83) and, for contrast, a sub-interval [m - ceil(m/b)+1, m].
# Would contradict the statement (sanity level) if TV did not decrease with w (roughly like 1/sqrt(w)).
import sys, math, random, time

def icbrt(N):
    if N < 2: return N
    x = 1 << ((N.bit_length()+2)//3 + 1)
    while True:
        y = (2*x + N//(x*x))//3
        if y >= x: break
        x = y
    while x**3 > N: x -= 1
    while (x+1)**3 <= N: x += 1
    return x

def ndig(N, b):
    k = 0; p = 1
    while p <= N: p *= b; k += 1
    return k

def make_ds(b, ch):
    B = b**ch; t = [0]*B
    for i in range(1, B): t[i] = t[i//b] + i % b
    return B, t

def U(b, w):  # exact integer counts of sums of w digits
    u = [1]
    for _ in range(w):
        n = len(u) + b - 1; out = [0]*n; acc = 0
        for x in range(n):
            if x < len(u): acc += u[x]
            if x - b >= 0 and x - b < len(u): acc -= u[x-b]
            out[x] = acc
        u = out
    return u

def class_counts(b, m1, m2):
    return [(m2 - c)//(b-1) - (m1 - c)//(b-1) for c in range(b-1)]

def model(b, w, m1, m2):
    M = m2 - m1; cc = class_counts(b, m1, m2)
    cube_cls = [0]*(b-1)
    for c in range(b-1): cube_cls[pow(c, 3, b-1)] += cc[c]
    u = U(b, w); tot = b**w
    return {s: (b-1)*cube_cls[s % (b-1)]/M * u[s]/tot for s in range(len(u))}

def tv(hist, n, mod):
    keys = set(hist) | set(mod)
    return 0.5*sum(abs(hist.get(s, 0)/n - mod.get(s, 0.0)) for s in keys)

def exact_series(b, nmax, ratios):
    B, t = make_ds(b, 6)
    def ds(N):
        s = 0
        while N: N, r = divmod(N, B); s += t[r]
        return s
    cps = []
    for w in range(4, 40):
        for r in ratios:
            m = icbrt(int(r*b**(w-1)))
            if m <= nmax and ndig(m**3, b) == w: cps.append((m, w, r))
    cps.sort()
    s3 = [0]*(nmax+1)
    for n in range(1, nmax+1): s3[n] = ds(n*n*n)
    out = []
    for m, w, r in cps:
        hist = {}
        for n in range(1, m+1): hist[s3[n]] = hist.get(s3[n], 0) + 1
        T = tv(hist, m, model(b, w, 0, m))
        # sub-interval of length ceil(m/b)
        Ms = -(-m//b); m1 = m - Ms
        hs = {}
        for n in range(m1+1, m+1): hs[s3[n]] = hs.get(s3[n], 0) + 1
        Ts = tv(hs, Ms, model(b, w, m1, m))
        out.append((r, w, m, T, Ts))
        print(f"b={b} r={r} w={w:2d} m={m:8d} TV[1,m]={T:.4f} sqrt(w)TV={math.sqrt(w)*T:.3f}   TV[sub, M={Ms}]={Ts:.4f}", flush=True)
    return out

def sampled(b, w, r, nsamp, seed):
    random.seed(seed)
    m = icbrt(int(r*b**(w-1)))
    assert ndig(m**3, b) == w
    B, t = make_ds(b, 3)
    hist = {}
    for _ in range(nsamp):
        n = random.randint(1, m); N = n*n*n; s = 0
        while N: N, q = divmod(N, B); s += t[q]
        hist[s] = hist.get(s, 0) + 1
    mod = model(b, w, 0, m)
    T = tv(hist, nsamp, mod)
    floor = 0.5*sum(math.sqrt(2*p*(1-min(p,1))/(math.pi*nsamp)) for p in mod.values() if p > 0)
    print(f"b={b} r={r} w={w:3d} sampled n={nsamp} TV={T:.4f} (sampling floor ~{floor:.4f}) sqrt(w)TV={math.sqrt(w)*T:.3f}", flush=True)

if __name__ == "__main__":
    which = sys.argv[1]
    t0 = time.time()
    if which == "exact":
        for b, nmax in [(7, 1_200_000), (8, 1_200_000)]:
            exact_series(b, nmax, [1.728, 5.83])
    else:
        for w in [9, 30, 60, 120]:
            for r in [1.728, 5.83]:
                sampled(67, w, r, 300_000 if w > 9 else 0, 7) if w > 9 else None
        # w=9 exact for b=67: m up to ~ 67^(8/3)*1.8 ~ 133k
        B, t = make_ds(67, 3)
        for r in [1.728, 5.83]:
            m = icbrt(int(r*67**8)); w = ndig(m**3, 67); hist = {}
            for n in range(1, m+1):
                N = n*n*n; s = 0
                while N: N, q = divmod(N, B); s += t[q]
                hist[s] = hist.get(s, 0) + 1
            T = tv(hist, m, model(67, w, 0, m))
            print(f"b=67 r={r} w={w} m={m} exact TV={T:.4f} sqrt(w)TV={math.sqrt(w)*T:.3f}", flush=True)
    print("elapsed", round(time.time()-t0, 1))
