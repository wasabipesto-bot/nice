"""val_cover.py -- independent Python transcription of the cover check (PROOF-NOTES.md, Theorem 2 with (16)),
compared with `cover one b N`.  Independent pieces: classes from the digits themselves (gcd over every x),
divisors by trial, the curvature numerator u by enumerating x mod r*d (the C code uses a cube-residue test),
need(j) in exact rationals.  Also checks soundness of u against the true minimum over the class digits.
Usage: python3 -I val_cover.py COVERBIN NUM DEN b1 b2 ...   (window N = h - 6 if NUM = 0, else ceil(NUM m/DEN))
Prints MISMATCH / UNSOUND lines and a summary."""
import sys, subprocess
from math import gcd, isqrt
from fractions import Fraction

def divisors(n):
    ds = []
    for i in range(1, isqrt(n) + 1):
        if n % i == 0:
            ds.append(i)
            if i * i != n: ds.append(n // i)
    return sorted(ds)

def primes_of(n):
    ps = []; p = 2
    while p * p <= n:
        if n % p == 0:
            ps.append(p)
            while n % p == 0: n //= p
        p += 1
    if n > 1: ps.append(n)
    return ps

def u_super(m, d, a, M, r):
    if r <= 2 or gcd(r, d) != 1: return 1
    Mp = M // gcd(a, M)
    vals = set()
    for x in range(r * d):
        t = pow(x, 3, r * d)
        if t % d: continue
        y = (t // d) % r
        if gcd(y, r) != 1: continue
        v = y * Mp % r
        vals.add(min(v, r - v))
    us = min(vals)
    cap = 65 if 65 <= r // 2 else r // 2
    return min(us, cap)

def check(cover, b, N, stats):
    m = b - 1
    out = subprocess.run([cover, 'one', str(b), str(N)], capture_output=True, text=True).stdout.split('\n')
    cres = {}
    for ln in out[1:]:
        if not ln.strip(): continue
        f = ln.split()
        g = int(f[1][2:]); dd = int(f[2][2:]); par = f[4].split('=')[1].rstrip(':')
        cres[(g, dd, par)] = (f[5], int(f[6][2:]))
    # classes from digits
    cls = {}
    for x in range(1, m):
        g = gcd(x * x % m, m)
        if g > 9: continue
        d = gcd(pow(x, 3, m), m)
        cls.setdefault((g, d), []).append(x)
    if set((g, d) for (g, d, _) in cres) != set(cls):
        print('MISMATCH classes', b, sorted(cls), sorted(set((g, d) for (g, d, _) in cres))); stats['mis'] += 1; return
    ps = primes_of(m); dv = divisors(m)
    for (g, d), xs in cls.items():
        n = m // d
        for par, pname in ((0, 'even'), (1, 'odd')):
            cands = []
            for a in dv:
                if a < 2 or n % a or a % 2 != par: continue
                D = d * a; M = m // D
                if a + 3 * M > N: continue
                r = a // gcd(a, M)
                if r == 1: continue
                u = u_super(m, d, a, M, r)
                # soundness of u: true min over the class digits of the numerator of ||Y M / a|| (denominator r)
                ut = min(min((x ** 3 // d) * M % a, a - (x ** 3 // d) * M % a) for x in xs) // (a // r)
                if ut < u:
                    print('UNSOUND-u', b, g, d, a, u, ut); stats['unsound'] += 1
                stats['u'] += 1
                cands.append((a, D, M, r, u))
            res = ('fail', 0)
            if cands:
                runmax = 0; j = 0
                while True:
                    j += 1
                    need = None
                    for (a, D, M, r, u) in cands:
                        if any(j % p == 0 and M % p == 0 for p in ps): continue
                        if a * j + 3 * M > N: continue
                        S = (N - a * j) // M; H = (S - 1) ** 2 // 4
                        q = Fraction(b * max(4 * D * H * u, 2 * D * r), m * H * u)
                        qq = q.numerator // q.denominator
                        need = qq if need is None else min(need, qq)
                    if need is None: break
                    runmax = max(runmax, need)
                    if runmax <= j: res = ('PASS', j); break
            stats['checks'] += 1
            if cres.get((g, d, pname)) != res:
                print('MISMATCH', b, g, d, pname, 'C', cres.get((g, d, pname)), 'py', res); stats['mis'] += 1
            elif res[0] == 'PASS': stats['pass'] += 1

if __name__ == '__main__':
    cover, num, den = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    stats = dict(checks=0, mis=0, unsound=0, u=0, pass_=0, pass_n=0); stats['pass'] = 0
    nb = 0
    for bs in sys.argv[4:]:
        b = int(bs)
        if b % 5 == 1: continue
        m = b - 1; L = (b + 4) // 5; h = (L + 1) // 2
        N = h - 6 if num == 0 else -(-num * m // den)
        check(cover, b, N, stats); nb += 1
    print(f"val_cover: bases {nb}, class-parity checks {stats['checks']} (PASS {stats['pass']}), u bounds checked {stats['u']}, mismatches {stats['mis']}, unsound u {stats['unsound']}")
