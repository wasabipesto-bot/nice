#!/usr/bin/env python3
"""Block list of the Anvil run (conjecture 12, XII-6 bridge.c).

    python3 -I blocks.py make RUNDIR      write RUNDIR/blocks.txt (atomic, idempotent) and check it against CHECKSUMS
    python3 -I blocks.py sums             print the checksums (blocks.txt and the base lists of T1 and T2)
    python3 -I blocks.py tier T1|T2       print the largest base of the tier
    python3 -I blocks.py version          print the package version

The bases are every b with 10^6 < b <= 16,000,000 and b % 5 != 1 (the program prints nothing for b = 1 mod 5:
no nice number exists there).  No list is shipped: the blocks are given by a rule.  Two segments,
(10^6, 8*10^6] in N1 blocks and (8*10^6, 16*10^6] in N2 blocks; in a segment (lo, hi] with n blocks the boundaries are
x_i = isqrt(lo^2 + i*(hi^2 - lo^2)//n), so every block has about the same sum of b (the cost is k*b per base,
5.0e9 per block).  Block i covers the bases lo_i < b <= hi_i; blocks.txt lines are
    "idx lo hi nbases sumb"           (nbases, sumb: of the bases b in (lo, hi] with b % 5 != 1)
Tier T1 = blocks with hi <= 8,000,000 (a prefix of the list), tier T2 = all blocks."""
import sys, os, hashlib

PKGVER = 2                                     # package version (runjob.sh, calib.sh, worker.sh carry the same)
LO, T1, BMAX = 1_000_000, 8_000_000, 16_000_000
N1, N2 = 5040, 15360
CHK = 'CHECKSUMS'
if os.environ.get('C12_TEST') == '1':          # miniature for testing the machinery: 40 bases, 8 blocks
    T1, BMAX, N1, N2, CHK = 1_000_025, 1_000_050, 4, 4, 'CHECKSUMS.test'
TIERS = {'T1': T1, 'T2': BMAX}
HERE = os.path.dirname(os.path.abspath(__file__))


def cnt1(n):                      # #{1 <= b <= n : b % 5 == 1}
    return (n + 4) // 5 if n >= 1 else 0


def sum1(n):                      # sum of those b
    c = cnt1(n)
    return c * (2 + 5 * (c - 1)) // 2


def nb(lo, hi):                   # #{lo < b <= hi : b % 5 != 1}
    return (hi - lo) - (cnt1(hi) - cnt1(lo))


def sb(lo, hi):                   # sum of those b
    return (hi * (hi + 1) // 2 - lo * (lo + 1) // 2) - (sum1(hi) - sum1(lo))


def isqrt(n):                     # floor(sqrt(n)), exact, integers only (math.isqrt needs Python 3.8)
    if n < 0:
        raise ValueError('isqrt of a negative number')
    if n == 0:
        return 0
    x = 1 << ((n.bit_length() + 1) // 2)       # x >= sqrt(n)
    while True:                                 # Newton from above: decreases strictly to floor(sqrt(n))
        y = (x + n // x) // 2
        if y >= x:
            break
        x = y
    assert x * x <= n < (x + 1) * (x + 1)
    return x


def boundaries():
    xs = []
    for lo, hi, n in ((LO, T1, N1), (T1, BMAX, N2)):
        seg = [isqrt(lo * lo + i * (hi * hi - lo * lo) // n) for i in range(n + 1)]
        assert seg[0] == lo and seg[-1] == hi and all(a < b for a, b in zip(seg, seg[1:]))
        xs += seg if not xs else seg[1:]
    return xs


def blocks_text():
    xs = boundaries()
    return ''.join('%d %d %d %d %d\n' % (i, a, b, nb(a, b), sb(a, b)) for i, (a, b) in enumerate(zip(xs, xs[1:])))


def baselist_sha(text, tier_hi):  # sha256 of "b\n" for every base of the tier, expanded from the blocks
    h = hashlib.sha256()
    for line in text.splitlines():
        i, lo, hi, n, s = map(int, line.split())
        if hi > tier_hi:
            break
        bs = [b for b in range(lo + 1, hi + 1) if b % 5 != 1]
        assert len(bs) == n and sum(bs) == s
        h.update(''.join('%d\n' % b for b in bs).encode())
    return h.hexdigest()


def sums(text):
    return {'blocks.txt': hashlib.sha256(text.encode()).hexdigest(),
            'bases-T1': baselist_sha(text, T1), 'bases-T2': baselist_sha(text, BMAX)}


def main():
    a = sys.argv[1:]
    if a[:1] == ['version']:
        print(PKGVER); return
    if a[:1] == ['tier']:
        print(TIERS[a[1]]); return
    text = blocks_text()
    if a[:1] == ['sums']:
        for k, v in sums(text).items():
            print('%s  %s' % (v, k))
        return
    if a[:1] != ['make'] or len(a) != 2:
        sys.exit(__doc__)
    want = dict(reversed(l.split()) for l in open(os.path.join(HERE, CHK)) if l.strip())
    got = sums(text)
    bad = [k for k in got if got[k] != want.get(k)]
    if bad:
        sys.exit('CHECKSUM MISMATCH %s: the block rule did not reproduce the shipped list; do not run' % bad)
    d = a[1]
    os.makedirs(d, exist_ok=True)
    fn = os.path.join(d, 'blocks.txt')
    if os.path.exists(fn):
        if open(fn).read() != text:
            sys.exit('%s exists and differs from the rule: do not run' % fn)
    else:
        tmp = '%s.%s.%d' % (fn, os.uname().nodename, os.getpid())
        with open(tmp, 'w') as f:
            f.write(text)
        os.replace(tmp, fn)       # atomic; concurrent jobs write identical text
    n1 = sum(1 for l in text.splitlines() if int(l.split()[2]) <= T1)
    print('blocks.txt OK (sha256 %s): %d blocks, T1 = blocks 0..%d (%d bases), T2 = all (%d bases); base lists match CHECKSUMS'
          % (got['blocks.txt'][:16], len(text.splitlines()), n1 - 1, nb(LO, T1), nb(LO, BMAX)))


main()
