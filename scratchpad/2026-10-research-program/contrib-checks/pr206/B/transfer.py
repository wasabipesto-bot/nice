# pr206 referee B: the quantity A_i of TRANSFER.md §1 on a grid t = (j + xi)/N in I = [1/2, 3/4), exact rationals.
# Usage: python3 transfer.py b num den xi_num xi_den Dmax seed
#   N = num/den; Z = [1, b) minus a random set of floor(b/5) letters (z* >= 3b/4 for b >= 20).
# Prints A_i/p_i for i = 0..Dmax, with the count of passing grid points.
import sys, random, resource, math
for r in (getattr(resource, 'RLIMIT_AS', None), getattr(resource, 'RLIMIT_DATA', None)):
    if r is None: continue
    try:
        resource.setrlimit(r, (2 * 2**30, 2 * 2**30)); break
    except Exception:
        pass
b, num, den, xn, xd, Dmax, seed = map(int, sys.argv[1:8])
rng = random.Random(seed)
Zc = set(rng.sample(range(1, b), b // 5)) | {0}
zs = b - len(Zc)
def p_i(i):
    v = 1.0
    for k in range(2 * i): v *= (zs - k) / b
    return v
# t = (j + xn/xd) * den / num = ((j*xd + xn) * den) / (xd * num)
Dn = xd * num
bD = b ** Dmax
cnt = [0] * (Dmax + 1)
j0 = 0
# smallest j with t >= 1/2 :  2*(j*xd+xn)*den >= Dn
j0 = max(0, -(-(Dn - 2 * xn * den) // (2 * xd * den)) - 2)
j = j0; pts = 0
while True:
    T = (j * xd + xn) * den
    if 4 * T >= 3 * Dn: break
    if 2 * T >= Dn:
        pts += 1
        h2 = (bD * T * T) // (Dn * Dn); h3 = (bD * T ** 3) // (Dn ** 3)
        d2, d3 = [], []
        for _ in range(Dmax):
            h2, a = divmod(h2, b); h3, c = divmod(h3, b); d2.append(a); d3.append(c)
        d2.reverse(); d3.reverse()
        seen = set(Zc); f = Dmax
        for i in range(Dmax):
            u, v = d2[i], d3[i]
            if u == v or u in seen or v in seen: f = i; break
            seen.add(u); seen.add(v)
        for i in range(f + 1): cnt[i] += 1
    j += 1
print(f'b={b} N={num}/{den}={num/den:.6g} xi={xn}/{xd} log_b N={math.log(num/den)/math.log(b):.3f} points={pts} z*={zs}')
for i in range(Dmax + 1):
    print(f'  i={i:2d} passes={cnt[i]:8d}  A_i/p_i={cnt[i] / pts / p_i(i):.4f}  (sd {1/math.sqrt(max(cnt[i],1)):.3f})')
