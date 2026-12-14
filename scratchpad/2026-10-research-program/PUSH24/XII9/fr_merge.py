#!/usr/bin/env python3
"""XII-9: merge and verify the finite-range run.   python3 -I fr_merge.py fr_bases.txt fr [partial]  [> MERGE.txt]
(with a third argument "partial" the list is not compared with the full set of bases: for tests on a short list)

Checks, for every base b of the list: the file fr/b_<b>.out exists and ends with "DONE b b+1"; it has exactly one
S line; the S line's checksum equals the FNV-1a-64 of the base's E/P/W lines plus its summary record (recomputed
here, as in PUSH24/XII6/merge_check.py); the counts agree; no SELFCHECK-FAIL, bad = 0.  Also checks that the list
itself is exactly the set of b = 9M + 1 with M prime, 111112 <= M < 10^6 (own sieve).  Prints totals, every
end-passing pair count, every NICE word.  Exit status 0 iff everything verifies."""
import sys, os

def fnv(h, s):
    for ch in s.encode():
        h ^= ch; h = (h * 1099511628211) & 0xFFFFFFFFFFFFFFFF
    return h

def main():
    listfn, d = sys.argv[1], sys.argv[2]
    bases = [int(x) for x in open(listfn).read().split()]
    ok = True
    n = 10 ** 6
    s = bytearray([1]) * (n + 1); s[0:2] = b'\x00\x00'
    i = 2
    while i * i <= n:
        if s[i]: s[i * i::i] = bytearray(len(range(i * i, n + 1, i)))
        i += 1
    want = [9 * M + 1 for M in range(111112, 10 ** 6) if s[M]]
    if len(sys.argv) > 3 and sys.argv[3] == 'partial': print('partial list: %d of %d bases, all in the full set: %s' % (len(bases), len(want), set(bases) <= set(want)))
    elif bases != want: print('LIST MISMATCH: %d bases in the file, %d expected' % (len(bases), len(want))); ok = False
    tot = dict(bases=0, pairs=0, cong=0, pass2=0, E=0); nice = []; missing = []
    for b in bases:
        fn = os.path.join(d, 'b_%d.out' % b)
        if not os.path.exists(fn): missing.append(b); continue
        lines = open(fn).read().split('\n')
        if lines and lines[-1] == '': lines.pop()
        if not lines or lines[-1] != 'DONE %d %d' % (b, b + 1): missing.append(b); continue
        body = [ln for ln in lines if ln[:2] in ('E ', 'P ', 'W ')]
        S = [ln for ln in lines if ln.startswith('S ')]
        if len(S) != 1 or int(S[0].split()[1]) != b or any(int(ln.split()[1]) != b for ln in body):
            print('BAD FILE', b); ok = False; continue
        kv = dict(x.split('=') for x in S[0].split()[2:])
        h = 1469598103934665603
        for x in body: h = fnv(h, x + '\n')
        npairs = sum(1 for x in body if x[0] == 'P'); ncong = sum(1 for x in body if x[0] == 'W')
        nn = sum(1 for x in body if x[0] == 'W' and x.endswith('NICE'))
        if any(x.endswith('SELFCHECK-FAIL') for x in body): print('SELFCHECK-FAIL', b); ok = False
        h = fnv(h, '%d %d %s %d %d %s\n' % (b, npairs, kv['words'], ncong, nn, kv['bad']))
        if '%016x' % h != kv['chk'] or int(kv['pairs']) != npairs or int(kv['cong']) != ncong or kv['bad'] != '0' or int(kv['nice']) != nn:
            print('CHECK FAIL', b); ok = False
        nice += [x for x in body if x[0] == 'W' and x.endswith('NICE')]
        tot['bases'] += 1; tot['pairs'] += npairs; tot['cong'] += ncong; tot['pass2'] += kv['cut2'] != '0,0'
        tot['E'] += sum(1 for x in body if x[0] == 'E')
    if missing: print('MISSING or incomplete: %d bases, first %s' % (len(missing), missing[:8])); ok = False
    print('bases in the list %d, verified %d; digits with an end >= L/2: %d lines; pass-2 bases %d; end-passing pairs %d; words through the congruence %d' % (
        len(bases), tot['bases'], tot['E'], tot['pass2'], tot['pairs'], tot['cong']))
    print('NICE words: %d' % len(nice))
    for x in nice: print('  ' + x)
    print('VERIFIED' if ok else 'FAILED')
    sys.exit(0 if ok else 1)

main()
