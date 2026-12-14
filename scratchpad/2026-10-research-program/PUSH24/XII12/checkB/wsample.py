"""wsample.py -- referee B: verify randomly drawn witnesses from the author's binary files with my own digit code.
Usage: python3 wsample.py SEED OUTDIR BLOCK_LO...   (reads OUTDIR/w_<lo>.bin read-only)"""
import sys, os, struct, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from refb import is_prime, real_digit_mod, badic_digit_formula

seed, outdir, blocks = int(sys.argv[1]), sys.argv[2], [int(a) for a in sys.argv[3:]]
rng = random.Random(seed)
PER = 2000 // (2 * len(blocks))          # digits per block; each digit gives two witnesses
tot = dict(witnesses=0, ok=0, bad=0, fails_recorded=0, primes_checked=0, class_ok=0, complete_blocks=0)
for lo in blocks:
    data = open(os.path.join(outdir, f'w_{lo}.bin'), 'rb').read()
    assert data[:8] == b'XII12W1\0'
    Mlo, Mhi = struct.unpack_from('<QQ', data, 8); pos = 24
    recs, Ms = [], []
    while data[pos:pos + 8] != b'XII12END':
        M, nn = struct.unpack_from('<IB', data, pos); pos += 5; Ms.append(M)
        for _ in range(nn):
            xp, t, a, b_, c, d = struct.unpack_from('<Ibiiii', data, pos); pos += 21
            recs.append((M, xp, t, a, b_, c, d))
    # completeness of the prime list for this block (own sieve)
    r = int(Mhi ** 0.5) + 2
    small = bytearray([1]) * (r + 1); small[0] = small[1] = 0
    for p in range(2, int(r ** 0.5) + 1):
        if small[p]: small[p * p::p] = bytes(len(range(p * p, r + 1, p)))
    seg = bytearray([1]) * (Mhi - Mlo)
    for p in range(2, r + 1):
        if small[p]:
            st = max(p * p, (Mlo + p - 1) // p * p)
            if st < Mhi: seg[st - Mlo::p] = bytes(len(range(st, Mhi, p)))
    primes = [Mlo + i for i in range(Mhi - Mlo) if seg[i] and Mlo + i >= 5]
    del seg
    cnt = {}
    for rr in recs: cnt.setdefault(rr[0], set()).add((rr[1], rr[2]))
    if primes == Ms: tot['complete_blocks'] += 1
    else: print('PRIME LIST DIFFERS', lo)
    sample = rng.sample(recs, PER)
    for (M, xp, t, jc, js, ic, is_) in sample:
        assert is_prime(M) and Mlo <= M < Mhi
        # class: x' in K3 and the class of M has exactly the size the file lists (own count)
        exp_n = 2 if M % 3 == 2 else (6 if pow(3, (M - 1) // 3, M) == 1 else 0)
        tot['primes_checked'] += 1
        if (3 * pow(xp, 3, M) - t) % M == 0 and 0 < xp < M and len(cnt[M]) == exp_n and \
           all((3 * pow(a, 3, M) - tt) % M == 0 for a, tt in cnt[M]): tot['class_ok'] += 1
        m = 3 * M; b = m + 1; L = (b + 4) // 5; U = -(-13 * m // 100); x = 3 * xp; X = x ** 3
        assert 8 <= U <= L - 1
        # low end: square position js in [2, U-1], cube position jc in [3, U-1]
        for end in ('J', 'K'):
            tot['witnesses'] += 1
            if end == 'J':
                if jc < 0 or js < 0: tot['fails_recorded'] += 1; continue
                good = 3 <= jc <= U - 1 and 2 <= js <= U - 1 and \
                    badic_digit_formula(-X, 3, m, jc) == badic_digit_formula(x * x, 2, m, js)
            else:
                if ic < 0 or is_ < 0: tot['fails_recorded'] += 1; continue
                z2 = 0
                while real_digit_mod(x * x, 2, m, z2) == 0: z2 += 1
                z3 = 0
                while real_digit_mod(X, 3, m, z3) == 0: z3 += 1
                good = z3 <= ic <= U - 5 and z2 <= is_ <= U - 4 and \
                    real_digit_mod(X, 3, m, ic) == real_digit_mod(x * x, 2, m, is_)
            tot['ok' if good else 'bad'] += 1
            if not good: print('BAD', end, M, xp, t, jc, js, ic, is_)
    print('block', lo, Mlo, Mhi, 'records', len(recs), 'primes', len(Ms), 'sampled', PER, flush=True)
print('WSAMPLE', tot)
