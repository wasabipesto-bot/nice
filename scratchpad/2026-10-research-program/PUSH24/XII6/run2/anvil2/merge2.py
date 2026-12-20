#!/usr/bin/env python3
"""Merge and verify the second C12 run (our side).   python3 -I merge2.py RUNDIR [partial]      (Python 3.6+)

Reads RUNDIR/blocks2.txt and RUNDIR/done/NNNNN.gz and checks:
 1. blocks2.txt: indices 0..n-1, consecutive blocks with no gap or overlap, first base 1,000,002 (the first with
    b % 5 != 1 above 10^6), last base 16,000,000, nbases recomputed;
 2. the S lines, read block by block, give exactly the bases of an enumeration written here (5t + r, r = 2..5,
    t = 200000..3199999; not the block rule): every base present exactly once and in increasing order;
 3. every block file ends with "DONE first last" and has no line other than J, A, W, S; each base's lines come in
    the order J, A, W, then its S line, and all name that base; J lines: x increasing, h <= J <= L - 1
    (h = (L+1) div 2); A lines: 1 <= a <= m - 1, increasing; W lines: u + v = L, u, v >= 1, "not" or "NICE";
 4. every S line: L = (b+3) div 5, need = 5L - b, nA = number of A lines, dsok = number of W lines, nice = number
    of NICE words, nJ >= number of J lines, surv >= dsok, and the checksum chk recomputed (FNV-1a 64 over the
    base's J/A/W lines, then "b need Hc Lc H2 surv dsok nice nA nJ").
Prints the totals, every NICE word in full, "NICE two-run words found: N", and VERIFIED (exit 0) or FAILED
(exit 1) with every problem.  With "partial", missing blocks are listed and skipped (VERIFIED (partial))."""
import sys, os, gzip

FIRST, LAST = 1000001, 16000000
if os.environ.get('C12X2_TEST') == '1':
    FIRST, LAST = 1920501, 1920600
MASK = (1 << 64) - 1
PRIME = 1099511628211
OFFSET = 1469598103934665603
MAXPRINT = 200


def expected_bases():
    """The bases FIRST..LAST with b % 5 != 1, as 5t + r (r = 2, 3, 4, 5): an enumeration independent of blocks2.py."""
    t0 = (FIRST - 1) // 5
    for t in range(t0, LAST // 5 + 1):
        for r in (2, 3, 4, 5):
            b = 5 * t + r
            if FIRST <= b <= LAST:
                yield b


def fnv(h, s):
    for c in s.encode('ascii'):
        h = ((h ^ c) * PRIME) & MASK
    return h


class Report:
    def __init__(self):
        self.problems = 0

    def bad(self, msg):
        self.problems += 1
        if self.problems <= MAXPRINT:
            print('PROBLEM: ' + msg)
        elif self.problems == MAXPRINT + 1:
            print('PROBLEM: (further problems counted, not printed)')


def check_base(b, body, sline, rep, tot, nice_words):
    m = b - 1
    L = (b + 3) // 5
    h = (L + 1) // 2
    f = sline.split()
    kv = {}
    for x in f[2:]:
        if '=' not in x:
            rep.bad('base %d: malformed S line %r' % (b, sline[:200])); return
        k, v = x.split('=', 1)
        kv[k] = v
    need_keys = ('L', 'need', 'Hc', 'Lc', 'H2', 'survH', 'survL', 'nA', 'nJ', 'surv', 'dsok', 'nice', 'chk')
    if any(k not in kv for k in need_keys):
        rep.bad('base %d: S line lacks a field: %r' % (b, sline[:200])); return
    try:
        iv = dict((k, int(kv[k])) for k in ('L', 'need', 'Hc', 'Lc', 'H2', 'nA', 'nJ', 'surv', 'dsok', 'nice'))
    except ValueError:
        rep.bad('base %d: non-numeric S field %r' % (b, sline[:200])); return
    order = {'J': 0, 'A': 1, 'W': 2}
    last_kind = 0; lastJ = -1; lastA = 0; nJ = nA = nW = nN = 0
    hs = OFFSET
    for ln in body:
        p = ln.split()
        k = p[0]
        if order[k] < last_kind:
            rep.bad('base %d: lines out of order (%r)' % (b, ln))
        last_kind = order[k]
        if len(p) < 2 or p[1] != str(b):
            rep.bad('base %d: line of another base %r' % (b, ln)); continue
        try:
            if k == 'J':
                if len(p) != 4: raise ValueError
                x, J = int(p[2]), int(p[3])
                if not (x > lastJ and 0 <= x <= m and h <= J <= L - 1):
                    rep.bad('base %d: J line out of range or order %r' % (b, ln))
                lastJ = x; nJ += 1; tot['J'] += 1
            elif k == 'A':
                if len(p) != 4: raise ValueError
                a, P = int(p[2]), int(p[3])
                if not (a > lastA and 1 <= a <= m - 1 and P >= 1):
                    rep.bad('base %d: A line out of range or order %r' % (b, ln))
                lastA = a; nA += 1; tot['A'] += 1
            else:
                if len(p) != 7 or p[6] not in ('not', 'NICE'): raise ValueError
                a, c, u, v = int(p[2]), int(p[3]), int(p[4]), int(p[5])
                if not (u + v == L and u >= 1 and v >= 1 and 1 <= a <= m and 0 <= c <= m and a != c):
                    rep.bad('base %d: W line inconsistent %r' % (b, ln))
                nW += 1; tot['W'] += 1
                if p[6] == 'NICE':
                    nN += 1; nice_words.append(ln)
        except ValueError:
            rep.bad('base %d: malformed line %r' % (b, ln))
        hs = fnv(hs, ln + '\n')
    hs = fnv(hs, '%d %d %d %d %d %d %d %d %d %d' % (b, iv['need'], iv['Hc'], iv['Lc'], iv['H2'], iv['surv'],
                                                   iv['dsok'], iv['nice'], iv['nA'], iv['nJ']))
    errs = []
    if iv['L'] != L: errs.append('L=%d, expected %d' % (iv['L'], L))
    if iv['need'] != 5 * L - b: errs.append('need=%d, expected %d' % (iv['need'], 5 * L - b))
    if iv['nA'] != nA: errs.append('nA=%d but %d A lines' % (iv['nA'], nA))
    if iv['dsok'] != nW: errs.append('dsok=%d but %d W lines' % (iv['dsok'], nW))
    if iv['nice'] != nN: errs.append('nice=%d but %d NICE words' % (iv['nice'], nN))
    if iv['nJ'] < nJ: errs.append('nJ=%d < %d J lines' % (iv['nJ'], nJ))
    if iv['surv'] < iv['dsok']: errs.append('surv < dsok')
    if '%016x' % hs != kv['chk']: errs.append('checksum %s, recomputed %016x' % (kv['chk'], hs))
    if errs:
        rep.bad('base %d: %s' % (b, '; '.join(errs)))
    tot['bases'] += 1; tot['surv'] += iv['surv']; tot['nice_S'] += iv['nice']
    tot['H2'] += iv['H2'] > 0
    tot['b0'] += b % 5 == 0


def main():
    a = sys.argv[1:]
    if not a or len(a) > 2 or (len(a) == 2 and a[1] != 'partial'):
        sys.exit(__doc__)
    d = a[0]; partial = len(a) == 2
    rep = Report()
    blocks = []
    for k, line in enumerate(open(os.path.join(d, 'blocks2.txt'))):
        p = line.split()
        if len(p) != 5 or not all(x.isdigit() for x in p):
            rep.bad('blocks2.txt line %d malformed' % (k + 1)); continue
        blocks.append(tuple(int(x) for x in p))
    # 1. the block list
    prev = None
    for k, (i, first, last, n, w) in enumerate(blocks):
        cnt = sum(1 for b in range(first, last + 1) if b % 5 != 1)
        if i != k or first % 5 == 1 or last % 5 == 1 or first > last or n != cnt:
            rep.bad('blocks2.txt: block %d inconsistent' % k)
        if prev is not None:
            gap = [b for b in range(prev + 1, first) if b % 5 != 1]
            if gap or first <= prev:
                rep.bad('blocks2.txt: gap or overlap before block %d' % k)
        prev = last
    want_first = FIRST + 1 if FIRST % 5 == 1 else FIRST
    if not blocks or blocks[0][1] != want_first or blocks[-1][2] != LAST:
        rep.bad('blocks2.txt does not run from %d to %d' % (want_first, LAST))
    # 2-4. the block files
    exp = expected_bases()
    tot = dict((k, 0) for k in ('bases', 'J', 'A', 'W', 'surv', 'nice_S', 'H2', 'b0', 'lines'))
    nice_words = []; missing = []
    for i, first, last, n, w in blocks:
        fn = os.path.join(d, 'done', '%05d.gz' % i)
        if not os.path.exists(fn):
            missing.append(i)
            for b in range(first, last + 1):
                if b % 5 != 1:
                    next(exp, None)
            continue
        try:
            text = gzip.open(fn, 'rb').read().decode('ascii')
        except Exception as e:
            rep.bad('block %05d: unreadable (%s)' % (i, e)); continue
        lines = text.split('\n')
        if lines and lines[-1] == '':
            lines.pop()
        tot['lines'] += len(lines)
        if not lines or lines[-1] != 'DONE %d %d' % (first, last):
            rep.bad('block %05d: last line is not "DONE %d %d"' % (i, first, last))
        else:
            lines.pop()
        body = []; nb = 0
        for ln in lines:
            k = ln[:2]
            if k in ('J ', 'A ', 'W '):
                body.append(ln); continue
            if k != 'S ':
                rep.bad('block %05d: unexpected line %r' % (i, ln[:200])); continue
            try:
                b = int(ln.split()[1])
            except (ValueError, IndexError):
                rep.bad('block %05d: malformed S line %r' % (i, ln[:200])); body = []; continue
            want = next(exp, None)
            nb += 1
            if b != want:
                rep.bad('base sequence: block %05d has base %d where %s was expected; stopping the sequence check'
                        % (i, b, want))
                return finish(rep, tot, nice_words, missing, partial, len(blocks))
            check_base(b, body, ln, rep, tot, nice_words)
            body = []
        if body:
            rep.bad('block %05d: J/A/W lines after its last S line' % i)
        if nb != n:
            rep.bad('block %05d: %d bases, %d expected' % (i, nb, n))
    rest = next(exp, None)
    if rest is not None:
        rep.bad('base sequence: base %d and later are missing at the end' % rest)
    finish(rep, tot, nice_words, missing, partial, len(blocks))


def finish(rep, tot, nice_words, missing, partial, nblocks):
    nexp = sum(1 for _ in expected_bases())
    print('blocks complete %d of %d; bases verified %d of %d (%d..%d, b %% 5 != 1)'
          % (nblocks - len(missing), nblocks, tot['bases'], nexp, FIRST, LAST))
    if missing:
        print('MISSING BLOCKS: %d (first: %s)' % (len(missing), ' '.join('%05d' % i for i in missing[:20])))
    print('lines %d; J lines (low ends >= h) %d; A lines (top digits with exact P_a) %d; W lines (words through the '
          'digit sum) %d; words tested (surv) %d; bases with a second high pass %d; bases with b %% 5 == 0: %d'
          % (tot['lines'], tot['J'], tot['A'], tot['W'], tot['surv'], tot['H2'], tot['b0']))
    print('NICE two-run words found: %d' % len(nice_words))
    for x in nice_words:
        p = x.split()
        print('  NICE base b=%s: digit a=%s repeated u=%s times, then digit c=%s repeated v=%s times   [%s]'
              % (p[1], p[2], p[4], p[3], p[5], x))
    ok = rep.problems == 0 and (partial or not missing)
    print('problems: %d' % rep.problems)
    print(('VERIFIED (partial: %d blocks not present)' % len(missing) if missing else 'VERIFIED') if ok else 'FAILED')
    sys.exit(0 if ok else 1)


main()
