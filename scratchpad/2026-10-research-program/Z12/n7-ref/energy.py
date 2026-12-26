# N7 referee, check A(iv): where does the centred test of the low transfer put its energy? (pure Python, exact counts)
# f = fluct b k 1 D with D = range b on (Z/B)^2, B = b^(k+1), K = b^k:
#   f(x,y) = test(v ++ [x//K, y//K]) - n(n-1)/b^2 * test(v), v = low k digits of x and of y, n = b - 2k,
#   test(w) = 1 iff the digits of w are distinct.
# N_p = #{s < B : B | 2 p1 s + 3 p2 s^2} counted directly.
# rho_f = sum_{p not killed} (N_p/B)|c_p|^2 / sum_p |c_p|^2   (the saving this f needs: X <= 2/rho_f suffices)
# cap   = max_{p not killed} N_p/B                            (the uniform route: X <= 2/cap)
# E2    = energy fraction on non-killed modes with l^(k+1) | p1, p2 (the modes of N7.0); rhoE2 = their share of rho_f.
import cmath, sys
def run(b, l, k):
    B, K = b**(k+1), b**k
    n = b - 2*k; fill = n*(n-1)/b**2
    def info(x):
        ds = [(x // b**i) % b for i in range(k)]
        m = 0; ok = True
        for d in ds:
            if m >> d & 1: ok = False
            m |= 1 << d
        return m, ok, x // K
    I = [info(x) for x in range(B)]
    f = [[0.0]*B for _ in range(B)]
    for x in range(B):
        mx, okx, tx = I[x]
        for y in range(B):
            my, oky, ty = I[y]
            if not (okx and oky and (mx & my) == 0): continue
            u = mx | my
            full = 1.0 if (not (u >> tx & 1) and not (u >> ty & 1) and tx != ty) else 0.0
            f[x][y] = full - fill
    W = [cmath.exp(-2j*cmath.pi*t/B) for t in range(B)]
    def dft(v):
        return [sum(v[x]*W[(x*q) % B] for x in range(B) if v[x] != 0) for q in range(B)]
    rows = [dft(r) for r in f]
    c = [[0j]*B for _ in range(B)]
    for q2 in range(B):
        col = dft([rows[x][q2] for x in range(B)])
        for q1 in range(B): c[q1][q2] = col[q1]
    tot = rho = e2 = r2 = 0.0; cap = 0.0
    sq = [s*s % B for s in range(B)]
    for p1 in range(B):
        for p2 in range(B):
            w = abs(c[p1][p2])**2; tot += w
            if (p1*K) % B == 0 and (p2*K) % B == 0: continue
            N = sum(1 for s in range(B) if (2*p1*s + 3*p2*sq[s]) % B == 0)
            r = N / B; cap = max(cap, r); rho += r*w
            if l != 2 and p1 % l**(k+1) == 0 and p2 % l**(k+1) == 0: e2 += w; r2 += r*w
    print(f"b={b} k={k} B={B} rho_f={rho/tot:.3e} cap={cap:.3e} b^-(k+1)/2={b**(-(k+1)/2):.3e} "
          f"E2={e2/tot:.3e} rhoE2={r2/tot:.3e}", flush=True)
for b, l, k in [(6, 3, 1), (8, 2, 1), (10, 5, 1), (14, 7, 1), (6, 3, 2)]:
    run(b, l, k)
