#!/usr/bin/env python3
"""Merge and verify the Anvil run (our side).   python3 -I merge.py RUNDIR T1|T2 [partial]   (> MERGE-T?.txt)

Checks, for the tier:
 1. blocks.txt: indices 0..n-1, contiguous intervals (lo, hi] from 10^6 to the tier's last base, nbases and sum of b
    recomputed by enumeration;
 2. every base: the S lines of done/blk_NNNNN.out.gz, read in block order, give exactly the sequence
    b = 10^6 + 1, ..., B (tier end) with b % 5 != 1, by an enumeration written here (not the block rule): every base
    present exactly once, in order;
 3. every block file: E/P/W lines then one S line per base, all for that base, and the last line "DONE lo+1 hi+1";
    no other line (an error line); every S checksum (FNV-1a 64 of the base's E/P/W lines plus its summary record,
    as XII6/merge_check.py) recomputes, counts pairs/cong/nice agree with the lines, bad = 0, no SELFCHECK-FAIL.
Prints totals (bases, pass-2 bases, E lines, end-passing pairs, words enumerated, words through the congruence,
error lines), pairs and congruence words by class of (a, c) (CLS4: g = gcd(x^2, m), tau = x^3 mod m centred), every
NICE word in full, "NICE two-run words found: N", and VERIFIED (exit 0) or FAILED.  With "partial", missing blocks
are counted, the base sequence is checked within the blocks present, and the rest still verified."""
import sys, os, gzip, math, collections

LO, TIER_HI = 1_000_000, {'T1': 8_000_000, 'T2': 16_000_000}
if os.environ.get('C12_TEST') == '1':
    TIER_HI = {'T1': 1_000_025, 'T2': 1_000_050}


def fnv(h, s):
    for ch in s.encode():
        h ^= ch; h = (h * 1099511628211) & 0xFFFFFFFFFFFFFFFF
    return h


def cls(x, m):
    t = pow(x, 3, m); t = t - m if 2 * t > m else t
    return (math.gcd(x * x, m), t)


def main():
    d, tier = sys.argv[1], sys.argv[2]; partial = sys.argv[3:4] == ['partial']
    hi_t = TIER_HI[tier]; ok = True
    allb = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
    blocks = [x for x in allb if x[2] <= hi_t]
    prev = LO
    for k, (i, lo, hi, n, s) in enumerate(blocks):
        bs = [b for b in range(lo + 1, hi + 1) if b % 5 != 1]
        if i != k or lo != prev or hi <= lo or n != len(bs) or s != sum(bs):
            print('LIST ERROR: blocks.txt line %d' % k); ok = False
        prev = hi
    if prev != hi_t:
        print('LIST ERROR: the blocks end at %d, not at %d' % (prev, hi_t)); ok = False
    expected = (b for b in range(LO + 1, hi_t + 1) if b % 5 != 1)       # the independent enumeration
    nexp = sum(1 for b in range(LO + 1, hi_t + 1) if b % 5 != 1)
    tot = collections.Counter(); pcls = collections.Counter(); wcls = collections.Counter(); nice = []
    missing = []; errors = 0
    for i, lo, hi, n, s in blocks:
        fn = os.path.join(d, 'done', 'blk_%05d.out.gz' % i)
        if not os.path.exists(fn):
            missing.append(i)
            if partial:
                for b in range(lo + 1, hi + 1):         # skip this block's share of the enumeration
                    if b % 5 != 1: next(expected)
            continue
        lines = gzip.open(fn, 'rt').read().split('\n')
        if lines and lines[-1] == '': lines.pop()
        if not lines or lines[-1] != 'DONE %d %d' % (lo + 1, hi + 1):
            print('BLOCK %05d: last line is not DONE %d %d' % (i, lo + 1, hi + 1)); ok = False
        else:
            lines.pop()
        body = []; nb = 0
        for ln in lines:
            t = ln.split(' ', 2)
            if t[0] in ('E', 'P', 'W') and len(t) == 3:
                body.append(ln); continue
            if t[0] != 'S':
                errors += 1; ok = False; print('BLOCK %05d: ERROR/unexpected line %r' % (i, ln[:200])); continue
            b = int(t[1]); nb += 1
            want = next(expected, None)
            if b != want:
                print('BASE SEQUENCE: block %05d has S for %d where %s was expected' % (i, b, want)); ok = False
                return finish(False, tot, pcls, wcls, nice, missing, errors, len(blocks), nexp)
            m = b - 1
            if any(int(x.split()[1]) != b for x in body):
                print('BASE %d: E/P/W line of another base' % b); ok = False
            kv = dict(x.split('=') for x in t[2].split())
            h = 1469598103934665603
            for x in body: h = fnv(h, x + '\n')
            P = [x for x in body if x[0] == 'P']; Wl = [x for x in body if x[0] == 'W']
            nn = sum(1 for x in Wl if x.endswith(' NICE'))
            if any(x.endswith('SELFCHECK-FAIL') for x in Wl): print('SELFCHECK-FAIL base %d' % b); ok = False
            h = fnv(h, '%d %d %s %d %d %s\n' % (b, len(P), kv['words'], len(Wl), nn, kv['bad']))
            if ('%016x' % h != kv['chk'] or int(kv['pairs']) != len(P) or int(kv['cong']) != len(Wl)
                    or int(kv['nice']) != nn or kv['bad'] != '0'):
                print('CHECK FAIL base %d' % b); ok = False
            tot['bases'] += 1; tot['pass2'] += kv['cut2'] != '0,0'; tot['E'] += sum(1 for x in body if x[0] == 'E')
            tot['pairs'] += len(P); tot['cong'] += len(Wl); tot['words'] += int(kv['words'])
            for x in P:
                u = x.split(); pcls[(cls(int(u[2]), m), cls(int(u[3]), m))] += 1
            for x in Wl:
                u = x.split(); wcls[(cls(int(u[2]), m), cls(int(u[3]), m))] += 1
                if u[-1] == 'NICE': nice.append(x)
            body = []
        if body:
            print('BLOCK %05d: E/P/W lines after the last S line' % i); ok = False
        if nb != n:
            print('BLOCK %05d: %d bases, %d expected' % (i, nb, n)); ok = False
    if next(expected, None) is not None:
        print('BASE SEQUENCE: bases missing at the end of the tier'); ok = False
    if missing and not partial:
        ok = False
    finish(ok, tot, pcls, wcls, nice, missing, errors, len(blocks), nexp)


def finish(ok, tot, pcls, wcls, nice, missing, errors, nblocks, nexp):
    partial = sys.argv[3:4] == ['partial']
    print('tier %s: blocks complete %d of %d; bases verified %d of %d (b in (10^6, %d], b %% 5 != 1)' % (
        sys.argv[2], nblocks - len(missing), nblocks, tot['bases'], nexp, TIER_HI[sys.argv[2]]))
    if missing:
        print('MISSING BLOCKS: %d (first %s)' % (len(missing), ' '.join('%05d' % i for i in missing[:20])))
    print('bases %d, pass-2 bases %d, E lines (digits with an end >= L/2) %d, end-passing pairs %d, words with u+v = L '
          'enumerated %d, words through the congruence %d, error lines %d' % (
              tot['bases'], tot['pass2'], tot['E'], tot['pairs'], tot['words'], tot['cong'], errors))
    print('end-passing pairs by class (a: (g, tau), c: (g, tau)):', 'none' if not pcls else '')
    for k, v in pcls.most_common(): print('  %8d  a %s  c %s' % (v, k[0], k[1]))
    print('words through the congruence by class:', 'none' if not wcls else '')
    for k, v in wcls.most_common(): print('  %8d  a %s  c %s' % (v, k[0], k[1]))
    print('NICE two-run words found: %d' % len(nice))
    for x in nice:
        t = x.split()
        print('  NICE base b=%s: digit a=%s repeated u=%s times, then digit c=%s repeated v=%s times   [%s]' % (
            t[1], t[2], t[4], t[3], t[5], x))
    print(('VERIFIED (partial: %d blocks not present)' % len(missing) if partial and missing else 'VERIFIED')
          if ok else 'FAILED')
    sys.exit(0 if ok else 1)


main()
