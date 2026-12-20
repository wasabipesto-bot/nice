# PR 132 referee B: moduli for the main test of no_long; calls ./ends (one process at a time).
import subprocess, sys
def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        y = pow(a, d, n)
        if y in (1, n - 1): continue
        for _ in range(s - 1):
            y = y * y % n
            if y == n - 1: break
        else: return False
    return True
def nextprimes(n, k):
    out = []
    while len(out) < k:
        if isprime(n): out.append(n)
        n += 1
    return out
groups = []
# A: at and just above m = 10^6 t^2 (hypothesis holds), t = 7, 9, 11, 13
for t in (7, 9, 11, 13):
    m0 = 10 ** 6 * t * t
    groups.append(('A-at-bound t=%d' % t, [m0, m0 + 2 * t, m0 + 4 * t]))
# A': shape m = 4RP (the shape of `shape`), R = t, just above the bound; and 8RP
for R in (7, 9, 11, 13):
    P0 = -(-10 ** 6 * R * R // (4 * R))
    groups.append(('A-4RP R=%d' % R, [4 * R * P for P in nextprimes(P0, 3)]))
groups.append(('A-8RP R=7', [56 * P for P in nextprimes(-(-49 * 10 ** 6 // 56), 2)]))
# A'': many cube roots: 2^5 * 7*13*19*31*37 (t = 7 at the bound) and 2*7*13*19*31*37*43
groups.append(('A-manyroots', [32 * 1983163, 2 * 1983163 * 43]))
# B: m >= 1.6e7 but BELOW the size bound
groups.append(('B-28P below bound t=7', [28 * P for P in nextprimes(16000000 // 28 + 1, 3)] + [28 * P for P in nextprimes(1700000, 1)]))
groups.append(('B-manyroots below bound t=7', [16 * 1983163]))
groups.append(('B-4P t=P (size bound fails badly)', [4 * P for P in nextprimes(4000000, 6)]))
groups.append(('B-8P t=P', [8 * P for P in nextprimes(2000000, 3)]))
for name, ms in groups:
    print('##', name, flush=True)
    r = subprocess.run(['./ends'] + [str(m) for m in ms], capture_output=True, text=True)
    print(r.stdout, end='', flush=True)
    if r.stderr: print('STDERR', r.stderr, flush=True)
print('ALL DONE', flush=True)
