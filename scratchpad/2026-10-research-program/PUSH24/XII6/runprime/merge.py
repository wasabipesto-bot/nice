#!/usr/bin/env python3
"""Merge and verify a prime-m bridge run.   python3 -I merge.py RUNDIR [partial]   (> MERGE.txt)

Checks:
 1. the base list: RUNDIR/bases.txt is exactly the concatenation of RUNDIR/blocks/NNNN.txt in order, ascending, and
    (if RUNDIR/range.txt is "MLO MHI") exactly {p + 1 : p prime, MLO < p < MHI} by an independent odd-only sieve
    (mkbases.py uses a full bytearray sieve); for a "list" run, every base is m + 1 with m prime (trial division);
 2. every block: done/blk_NNNN.out.gz exists (with "partial": missing blocks are counted, not an error), and its
    content is, for each base b of the block in order, the program's output for b ending with "DONE b b+1";
 3. every base: exactly one S line, for that b; every E/P/W line is for that b; no other line (anything else is an
    error line); the S checksum equals the FNV-1a-64 of the base's E/P/W lines plus its summary record (recomputed
    here exactly as in XII6/merge_check.py), the counts pairs/cong/nice agree, bad = 0, no SELFCHECK-FAIL word.
Prints totals (bases, pass-2 bases, E lines, end-passing pairs, words through the congruence; pairs and those words
by class of (a, c): CLS4 convention g = gcd(x^2, m), tau = x^3 mod m centred), every NICE word in full with its base
and digits, and the answer. Exit status 0 iff everything verifies (and, without "partial", every block is complete)."""
import sys, os, gzip, math, collections


def fnv(h, s):
    for ch in s.encode():
        h ^= ch; h = (h * 1099511628211) & 0xFFFFFFFFFFFFFFFF
    return h


def odd_sieve_primes(lo, hi):        # primes p with lo < p < hi; index i <-> 2i + 1
    n = hi // 2 + 1
    s = bytearray([1]) * n
    s[0] = 0
    i = 1
    while (2 * i + 1) ** 2 < hi + 2:
        if s[i]:
            p = 2 * i + 1
            s[(p * p) // 2::p] = bytearray(len(range((p * p) // 2, n, p)))
        i += 1
    out = [2] if lo < 2 < hi else []
    return out + [2 * i + 1 for i in range(n) if s[i] and lo < 2 * i + 1 < hi]


def isprime_td(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0: return False
        d += 2
    return True


def cls(x, m):
    t = pow(x, 3, m); t = t - m if 2 * t > m else t
    return (math.gcd(x * x, m), t)


def main():
    d = sys.argv[1]; partial = len(sys.argv) > 2 and sys.argv[2] == 'partial'
    ok = True
    blocks = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
    bases = [int(x) for x in open(os.path.join(d, 'bases.txt')).read().split()]
    blists = [[int(x) for x in open(os.path.join(d, 'blocks', '%04d.txt' % bl[0])).read().split()] for bl in blocks]
    if [i for i, *_ in blocks] != list(range(len(blocks))) or sum(blists, []) != bases or bases != sorted(set(bases)):
        print('LIST ERROR: blocks do not partition the ascending base list'); ok = False
    for bl, L in zip(blocks, blists):
        if (bl[1], bl[2], bl[3], bl[4]) != (len(L), L[0], L[-1], sum(L)):
            print('LIST ERROR: blocks.txt line %d' % bl[0]); ok = False
    rng = open(os.path.join(d, 'range.txt')).read().split()
    if rng[0] == 'list':
        if not all(isprime_td(b - 1) for b in bases): print('LIST ERROR: a base with m not prime'); ok = False
        print('list run: %d bases, every m = b - 1 prime (trial division)' % len(bases))
    else:
        mlo, mhi = int(rng[0]), int(rng[1])
        want = [p + 1 for p in odd_sieve_primes(mlo, mhi)]
        if bases != want:
            print('LIST MISMATCH against the independent sieve: %d bases listed, %d expected' % (len(bases), len(want))); ok = False
        else:
            print('base list = {p + 1 : p prime, %d < p < %d} (independent sieve): %d bases, first %d, last %d' % (
                mlo, mhi, len(want), want[0], want[-1]))
    tot = collections.Counter(); pcls = collections.Counter(); wcls = collections.Counter(); nice = []
    missing_blocks = 0; errors = 0
    for bl, L in zip(blocks, blists):
        fn = os.path.join(d, 'done', 'blk_%04d.out.gz' % bl[0])
        if not os.path.exists(fn):
            missing_blocks += 1; continue
        lines = gzip.open(fn, 'rt').read().split('\n')
        if lines and lines[-1] == '': lines.pop()
        segs, cur = [], []
        for ln in lines:
            cur.append(ln)
            if ln.startswith('DONE '): segs.append(cur); cur = []
        if cur: print('BLOCK %04d: trailing lines after the last DONE' % bl[0]); ok = False
        if len(segs) != len(L): print('BLOCK %04d: %d bases, %d expected' % (bl[0], len(segs), len(L))); ok = False
        for b, seg in zip(L, segs):
            m = b - 1
            if seg[-1] != 'DONE %d %d' % (b, b + 1): print('BASE %d: wrong DONE line %r' % (b, seg[-1])); ok = False; continue
            body = [x for x in seg[:-1] if x[:2] in ('E ', 'P ', 'W ')]
            S = [x for x in seg[:-1] if x.startswith('S ')]
            other = [x for x in seg[:-1] if x[:2] not in ('E ', 'P ', 'W ', 'S ')]
            if other:
                errors += len(other); print('BASE %d: ERROR/unexpected lines:' % b, other[:3]); ok = False
            if len(S) != 1 or int(S[0].split()[1]) != b or any(int(x.split()[1]) != b for x in body):
                print('BASE %d: bad S line count or base field' % b); ok = False; continue
            kv = dict(x.split('=') for x in S[0].split()[2:])
            h = 1469598103934665603
            for x in body: h = fnv(h, x + '\n')
            P = [x for x in body if x[0] == 'P']; W = [x for x in body if x[0] == 'W']
            nn = sum(1 for x in W if x.endswith('NICE'))
            if any(x.endswith('SELFCHECK-FAIL') for x in W): print('SELFCHECK-FAIL base %d' % b); ok = False
            h = fnv(h, '%d %d %s %d %d %s\n' % (b, len(P), kv['words'], len(W), nn, kv['bad']))
            if ('%016x' % h != kv['chk'] or int(kv['pairs']) != len(P) or int(kv['cong']) != len(W)
                    or int(kv['nice']) != nn or kv['bad'] != '0'):
                print('CHECK FAIL base %d' % b); ok = False
            tot['bases'] += 1; tot['pass2'] += kv['cut2'] != '0,0'; tot['E'] += sum(1 for x in body if x[0] == 'E')
            tot['pairs'] += len(P); tot['cong'] += len(W); tot['words'] += int(kv['words'])
            for x in P:
                t = x.split(); pcls[(cls(int(t[2]), m), cls(int(t[3]), m))] += 1
            for x in W:
                t = x.split(); wcls[(cls(int(t[2]), m), cls(int(t[3]), m))] += 1
                if t[-1] == 'NICE': nice.append(x)
    nblk = len(blocks) - missing_blocks
    print('blocks complete %d of %d; bases verified %d of %d' % (nblk, len(blocks), tot['bases'], len(bases)))
    if missing_blocks and not partial: print('MISSING BLOCKS: %d' % missing_blocks); ok = False
    print('pass-2 bases %d; E lines (digits with an end >= L/2) %d; end-passing pairs %d; words with u+v = L enumerated %d; '
          'words through the congruence %d; error lines %d' % (tot['pass2'], tot['E'], tot['pairs'], tot['words'], tot['cong'], errors))
    print('end-passing pairs by class (a: (g, tau), c: (g, tau)):', 'none' if not pcls else '')
    for k, v in pcls.most_common(): print('  %8d  a %s  c %s' % (v, k[0], k[1]))
    print('words through the congruence by class:', 'none' if not wcls else '')
    for k, v in wcls.most_common(): print('  %8d  a %s  c %s' % (v, k[0], k[1]))
    print('NICE two-run words found: %d' % len(nice))
    for x in nice:
        t = x.split(); print('  NICE base b=%s: digit a=%s repeated u=%s times, then digit c=%s repeated v=%s times   [%s]' % (t[1], t[2], t[4], t[3], t[5], x))
    print(('VERIFIED (partial: %d blocks not present)' % missing_blocks if partial and missing_blocks else 'VERIFIED') if ok else 'FAILED')
    sys.exit(0 if ok else 1)


main()
