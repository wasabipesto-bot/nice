#!/usr/bin/env python3
"""Block list of the second C12 run (program c12x.c).   Python 3.6 or later, standard library only.

    python3 -I blocks2.py make RUNDIR    write RUNDIR/blocks2.txt (atomic, idempotent), checked against CHECKSUMS2
    python3 -I blocks2.py sums           print the two checksums (format of CHECKSUMS2)
    python3 -I blocks2.py info           print the block count, base count and total weight
    python3 -I blocks2.py version        print the package version

Bases: every b with 1,000,001 <= b <= 16,000,000 and b % 5 != 1 (12,000,000 bases; the program writes nothing for
b % 5 == 1).  Cost model (measured on x86, run2/IMPLEMENTATION.md): the time of a base is proportional to b, about
twice as much per unit of b when b % 5 == 0.  So each base has the integer weight
    w(b) = 2*b if b % 5 == 0, else b,
and the bases, in increasing order, are cut into NBLK blocks of nearly equal total weight: with C(b) = the sum of
w over the bases before b and W = the total weight, base b belongs to block floor(C(b) * NBLK / W).  Every block
is a run of consecutive bases.  blocks2.txt has one line per block:
    "idx first last nbases weight"      (first, last: the block's first and last base, inclusive)
and the program is run on a block as "c12x run first last".  The rule's output is compared with CHECKSUMS2
(sha256 of blocks2.txt and of the list "b\\n" of every base, block by block), so a different Python cannot
silently change the blocks."""
import sys, os, hashlib

PKGVER = 2                                     # package version: runjob2.sh, worker2.sh, calib2.sh carry the same
FIRST, LAST, NBLK, CHK = 1000001, 16000000, 21000, 'CHECKSUMS2'
if os.environ.get('C12X2_TEST') == '1':        # miniature for testing: 80 bases in 8 blocks, two with words (1,920,520 and 1,920,585)
    FIRST, LAST, NBLK, CHK = 1920501, 1920600, 8, 'CHECKSUMS2.test'
HERE = os.path.dirname(os.path.abspath(__file__))


def weight(b):
    return 2 * b if b % 5 == 0 else b


def bases():                                   # increasing, b % 5 != 1
    for b in range(FIRST, LAST + 1):
        if b % 5 != 1:
            yield b


def make_blocks():
    W = 0
    for b in bases():
        W += weight(b)
    out = []                                   # [idx, first, last, n, weight]
    C = 0
    for b in bases():
        k = C * NBLK // W
        if out and out[-1][0] == k:
            cur = out[-1]; cur[2] = b; cur[3] += 1; cur[4] += weight(b)
        else:
            if (out and k != out[-1][0] + 1) or (not out and k != 0):
                raise SystemExit('block rule error: block %d follows %d (a block would be empty)' % (k, out[-1][0] if out else -1))
            out.append([k, b, b, 1, weight(b)])
        C += weight(b)
    if len(out) != NBLK or C != W:
        raise SystemExit('block rule error: %d blocks, expected %d' % (len(out), NBLK))
    return out, W


def text_of(blocks):
    return ''.join('%d %d %d %d %d\n' % tuple(x) for x in blocks)


def sums(blocks, text):
    h = hashlib.sha256()
    for idx, first, last, n, w in blocks:
        bs = [b for b in range(first, last + 1) if b % 5 != 1]
        if len(bs) != n or sum(weight(b) for b in bs) != w:
            raise SystemExit('block rule error at block %d' % idx)
        h.update(''.join('%d\n' % b for b in bs).encode('ascii'))
    return [('blocks2.txt', hashlib.sha256(text.encode('ascii')).hexdigest()), ('bases', h.hexdigest())]


def main():
    a = sys.argv[1:]
    if a == ['version']:
        print(PKGVER); return
    if not a or a[0] not in ('make', 'sums', 'info') or (a[0] == 'make') != (len(a) == 2):
        sys.exit(__doc__)
    blocks, W = make_blocks()
    text = text_of(blocks)
    if a[0] == 'info':
        print('blocks %d; bases %d (%d..%d, b %% 5 != 1); total weight %d; weight per block %.4g'
              % (len(blocks), sum(x[3] for x in blocks), FIRST, LAST, W, W / float(NBLK)))
        return
    got = sums(blocks, text)
    if a[0] == 'sums':
        for k, v in got:
            print('%s  %s' % (v, k))
        return
    want = {}
    for line in open(os.path.join(HERE, CHK)):
        p = line.split()
        if len(p) == 2:
            want[p[1]] = p[0]
    bad = [k for k, v in got if want.get(k) != v]
    if bad:
        sys.exit('CHECKSUM MISMATCH (%s): the block rule did not reproduce %s; do not run' % (', '.join(bad), CHK))
    d = a[1]
    if not os.path.isdir(d):
        os.makedirs(d)
    fn = os.path.join(d, 'blocks2.txt')
    if os.path.exists(fn):
        if open(fn).read() != text:
            sys.exit('%s exists and differs from the rule: do not run' % fn)
    else:
        tmp = '%s.%s.%d' % (fn, os.uname()[1], os.getpid())
        with open(tmp, 'w') as f:
            f.write(text)
        os.replace(tmp, fn)                    # atomic; concurrent jobs write the same text
    print('blocks2.txt OK (sha256 %s...): %d blocks, %d bases %d..%d; matches %s'
          % (got[0][1][:16], len(blocks), sum(x[3] for x in blocks), FIRST, LAST, CHK))


main()
