#!/usr/bin/env python3
"""Base list and blocks for the prime-m bridge run (conjecture 12, XII-6 bridge.c).

    python3 -I mkbases.py range MLO MHI NBLOCKS RUNDIR     every b = m + 1 with m prime, MLO < m < MHI
    python3 -I mkbases.py list FILE NBLOCKS RUNDIR         an explicit ascending list of bases (validation)

Writes RUNDIR/bases.txt (one base per line, ascending), RUNDIR/blocks/NNNN.txt (the bases of block NNNN),
RUNDIR/blocks.txt (lines "idx nbases first last sum_b"), RUNDIR/range.txt ("MLO MHI" or "list").
Blocks are contiguous runs of the ascending list with equal sum of b (the program's cost is k*b per base).
Primes: plain sieve of Eratosthenes over a bytearray (merge.py checks the list with a different sieve)."""
import sys, os


def primes_between(lo, hi):          # primes p with lo < p < hi
    s = bytearray([1]) * hi
    s[0] = s[1] = 0
    i = 2
    while i * i < hi:
        if s[i]:
            s[i * i::i] = bytearray(len(range(i * i, hi, i)))
        i += 1
    return [p for p in range(lo + 1, hi) if s[p]]


def main():
    a = sys.argv[1:]
    if a[0] == 'range':
        mlo, mhi, nb, d = int(a[1]), int(a[2]), int(a[3]), a[4]
        bases = [p + 1 for p in primes_between(mlo, mhi)]
        rng = '%d %d\n' % (mlo, mhi)
    elif a[0] == 'list':
        bases = [int(x) for x in open(a[1]).read().split()]
        nb, d = int(a[2]), a[3]
        rng = 'list\n'
        assert bases == sorted(set(bases))
    else:
        sys.exit(__doc__)
    assert all(b % 5 != 1 and 101 <= b < 16000001 for b in bases)   # the program skips b = 1 mod 5 and needs this range
    os.makedirs(os.path.join(d, 'blocks'), exist_ok=False)
    total = sum(bases)
    blocks, cur, acc = [], [], 0
    for b in bases:
        cur.append(b); acc += b
        if acc * nb >= total * (len(blocks) + 1) and len(blocks) < nb - 1:
            blocks.append(cur); cur = []
    if cur:
        blocks.append(cur)
    with open(os.path.join(d, 'bases.txt'), 'w') as f:
        f.write(''.join('%d\n' % b for b in bases))
    with open(os.path.join(d, 'blocks.txt'), 'w') as f:
        for i, bl in enumerate(blocks):
            f.write('%d %d %d %d %d\n' % (i, len(bl), bl[0], bl[-1], sum(bl)))
            with open(os.path.join(d, 'blocks', '%04d.txt' % i), 'w') as g:
                g.write(''.join('%d\n' % b for b in bl))
    with open(os.path.join(d, 'range.txt'), 'w') as f:
        f.write(rng)
    print('bases %d (first %d, last %d), sum of b %d, blocks %d (bases per block %d .. %d)' % (
        len(bases), bases[0], bases[-1], total, len(blocks), min(map(len, blocks)), max(map(len, blocks))))


main()
