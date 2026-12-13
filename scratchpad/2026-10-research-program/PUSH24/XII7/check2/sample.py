"""Independent re-run of computation G2.
mode 'blocks': compat probe (author's window conventions) on every prime of the given author blocks; compare
               nprimes, ndigits, maxsteps, nundecided with the B line.
mode 'random N seed': full probe (all square positions) on N random primes of the range + 50 smallest + 50 largest.
"""
import sys, os, random, time
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from myprobe import probe, cube_roots

LO, HI = 6880923, 14287922
def isprime(n):
    if n < 2 or n % 2 == 0: return n == 2
    i = 3
    while i * i <= n:
        if n % i == 0: return False
        i += 2
    return True
TAUS = [t for t in range(-12, 13) if t]
rng = random.Random(12345)

def digits_of(m):
    out = []
    for t in TAUS:
        rs = cube_roots(t, m, rng)
        exp = 1 if m % 3 == 2 else (3 if pow(t % m, (m - 1) // 3, m) == 1 else 0)
        assert len(rs) == exp, (m, t, rs)
        for x in rs:
            if x not in (1, m - 1): out.append((t, x))
    return out

def run_prime(m, compat):
    b = m + 1; E0 = -(-m // 10)
    nd = mx = nu = 0; worst = None
    for (t, x) in digits_of(m):
        lo, hi, st, w = probe(b, x, E0, compat)
        nd += 1; nu += lo + hi
        if lo or hi: print('UNDECIDED', m, x, t, lo, hi, flush=True)
        if st > mx: mx = st; worst = (x, t)
    return nd, mx, nu, worst

gap = '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII7/gap_6880923_14287922.out'
blocks = {int(l.split()[1]): tuple(map(int, l.split()[1:])) for l in open(gap) if l.startswith('B ')}
t0 = time.time()
if sys.argv[1] == 'blocks':
    for f in map(int, sys.argv[2:]):
        _, l, npr, nd_a, mx_a, nu_a = blocks[f]
        p = nd = mx = nu = 0
        for m in range(f, l + 1):
            if isprime(m):
                a, b_, c, _w = run_prime(m, True); p += 1; nd += a; mx = max(mx, b_); nu += c
        print('block %d..%d  mine: %d %d %d %d   author: %d %d %d %d   %s' % (f, l, p, nd, mx, nu, npr, nd_a, mx_a, nu_a,
              'AGREE' if (p, nd, mx, nu) == (npr, nd_a, mx_a, nu_a) else 'DIFFER'), flush=True)
else:
    N, seed = int(sys.argv[2]), int(sys.argv[3])
    r = random.Random(seed)
    ps = set()
    m = LO
    while len(ps) < 50:
        if isprime(m): ps.add(m)
        m += 1
    small_last = m
    m = HI - 1; c = 0
    while c < 50:
        if isprime(m): ps.add(m); c += 1
        m -= 1
    while len(ps) < N + 100:
        m = r.randrange(LO, HI)
        if isprime(m): ps.add(m)
    tot = nd = nu = mx = 0; worst = None
    for m in sorted(ps):
        a, b_, c, w = run_prime(m, False); tot += 1; nd += a; nu += c
        if b_ > mx: mx = b_; worst = (m, w)
    print('random seed %d: %d primes, %d digits, undecided %d, max steps %d at %s, %.1fs' % (seed, tot, nd, nu, mx, worst, time.time() - t0))
