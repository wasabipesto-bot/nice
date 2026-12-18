"""PR 60 referee A: run ends.c at every m = 2^i 3^j (i, j >= 3) with m <= MMAX, and compare the digits with an end
>= E = ceil(.0888 m) with the claimed form x = 3y, gcd(y, m) = 1, y^3 = +-1 (mod m/6).
Also reports, for digits NOT of that form, the largest end seen (threshold printing at E/3).
Usage: python3 brute.py MMAX  (one process: runs ends sequentially)"""
import sys, subprocess, math, time

MMAX = int(sys.argv[1])
MMIN = int(sys.argv[2]) if len(sys.argv) > 2 else 0
fam = sorted(2**i * 3**j for i in range(3, 40) for j in range(3, 30) if MMIN <= 2**i * 3**j <= MMAX)

def form(x, m):
    if x % 3: return False
    y = x // 3
    if math.gcd(y, m) != 1: return False
    r = pow(y, 3, m // 6)
    return r == 1 or r == (m // 6) - 1

def cls(x, m):
    g = math.gcd(x * x, m); d = math.gcd(x ** 3, m)
    return g, d

for m in fam:
    t0 = time.time()
    E = (888 * m + 9999) // 10000
    thr = max(8, E // 3)
    out = subprocess.run(['./ends', str(m), str(thr)], capture_output=True, text=True).stdout.split('\n')
    longs, near = [], []
    for line in out:
        p = line.split()
        if not p or p[0] != 'x': continue
        x, J, K = int(p[1]), int(p[3]), int(p[5])
        if J >= E or K >= E:
            longs.append((x, J, K))
        elif not form(x, m):
            near.append((max(J, K), x, J, K))
    bad = [(x, J, K, cls(x, m)) for x, J, K in longs if not form(x, m)]
    good = [(x, J, K) for x, J, K in longs if form(x, m)]
    nform = sum(1 for x in range(3, m, 3) if form(x, m)) if m < 3 * 10**6 else -1
    i = (m & -m).bit_length() - 1
    j = 0; mm = m >> i
    while mm % 3 == 0: mm //= 3; j += 1
    near.sort(reverse=True)
    print(f'm {m} i {i} j {j} E {E} nform {nform} long {len(longs)} long_of_form {len(good)} '
          f'long_NOT_form {len(bad)} maxJK_form {max([max(J,K) for _,J,K in good], default=0)} '
          f'max_nonform_end {near[0][0] if near else "<"+str(thr)} sec {time.time()-t0:.1f}', flush=True)
    for r in bad[:20]:
        print('   NOTFORM x J K (g,d):', r, flush=True)
    for r in near[:3]:
        print('   near (end, x, J, K, g, d):', r, cls(r[1], m), flush=True)
