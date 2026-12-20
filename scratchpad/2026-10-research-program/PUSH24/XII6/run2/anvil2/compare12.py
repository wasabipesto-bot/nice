#!/usr/bin/env python3
"""Compare the second C12 run (c12x.c) with the first (bridge.c), base by base.   (Python 3.6+)

    python3 -I compare12.py RUN2DIR RUN1DIR [partial]
        RUN2DIR: blocks2.txt + done/NNNNN.gz (this package); RUN1DIR: blocks.txt + done/blk_NNNNN.out.gz (first run).
        Without "partial": every base of both runs, and both must have the same bases (b in (10^6, 1.6*10^7],
        b % 5 != 1).  With "partial": only the bases in the run-2 blocks present; each must be in run 1.
    python3 -I compare12.py --files RUN1FILE RUN2FILE
        raw output files (plain or .gz) of the two programs; every base of RUN2FILE must be in RUN1FILE.

Required (DESIGN.md section 4, item 5), per base:
  - nice = 0 in both runs (S lines, and no NICE word); the first run's bad = 0;
  - the low ends agree: every J line "J b c J" of run 2 is an "E b c J J" line of run 1 and conversely, the
    first run's value taken as min(J, L - 1) (run 2 caps at L - 1; the number capped is reported).
Diagnostic only (reported, not required): at b % 5 == 0 each A line "A b a P" of run 2 with P + 3 >= h should have an "E b a K K"
line in run 1 with K - P in {2, 3}; A lines at b % 5 != 0 are counted.
Prints every difference (the first 500 of each kind in full, then counts) and "RUNS AGREE" (exit 0) or
"RUNS DIFFER" (exit 1)."""
import sys, os, gzip, bisect

MAXPRINT = 500


def open_text(fn):
    if fn.endswith('.gz'):
        return gzip.open(fn, 'rb').read().decode('ascii')
    return open(fn, 'rb').read().decode('ascii')


def per_base(texts, kind):
    """Yield (b, info) in file order from an iterable of output texts.  kind 1: bridge.c, 2: c12x.c."""
    for text in texts:
        cur = []
        for ln in text.split('\n'):
            if not ln or ln.startswith('DONE '):
                continue
            p = ln.split()
            if p[0] != 'S':
                cur.append(p); continue
            b = int(p[1])
            kv = dict(x.split('=', 1) for x in p[2:] if '=' in x)
            info = {'L': int(kv['L']), 'nice': int(kv['nice']), 'bad': int(kv.get('bad', '0')),
                    'J': [], 'K': {}, 'A': [], 'nicew': [], 'other': []}
            for q in cur:
                if len(q) < 2 or q[1] != str(b):
                    info['other'].append(' '.join(q)); continue
                if kind == 1 and q[0] == 'E' and q[3] == 'J':
                    info['J'].append((int(q[2]), int(q[4])))
                elif kind == 1 and q[0] == 'E' and q[3] == 'K':
                    info['K'][int(q[2])] = int(q[4])
                elif kind == 2 and q[0] == 'J':
                    info['J'].append((int(q[2]), int(q[3])))
                elif kind == 2 and q[0] == 'A':
                    info['A'].append((int(q[2]), int(q[3])))
                elif q[0] == 'W' and q[-1] != 'not':
                    info['nicew'].append(' '.join(q))
            cur = []
            yield b, info


def dir_texts(d, kind, keep):
    """Texts of the block files of a run directory, in block order; keep(first, last) selects blocks."""
    if kind == 1:
        for line in open(os.path.join(d, 'blocks.txt')):
            i, lo, hi, n, s = map(int, line.split())
            if keep(lo + 1, hi):
                fn = os.path.join(d, 'done', 'blk_%05d.out.gz' % i)
                if not os.path.exists(fn):
                    raise SystemExit('run 1 block %05d (%d..%d) is missing: %s' % (i, lo + 1, hi, fn))
                yield open_text(fn)
    else:
        for line in open(os.path.join(d, 'blocks2.txt')):
            i, first, last, n, w = map(int, line.split())
            if keep(first, last):
                yield open_text(os.path.join(d, 'done', '%05d.gz' % i))


class Diff:
    def __init__(self):
        self.count = {}

    def add(self, kind, msg):
        c = self.count.get(kind, 0) + 1
        self.count[kind] = c
        if c <= MAXPRINT:
            print('%s: %s' % (kind, msg))
        elif c == MAXPRINT + 1:
            print('%s: (further differences of this kind counted, not printed)' % kind)


def compare(it1, it2, need_all_run1, diff, st):
    """Merge-join by base.  need_all_run1: a base of run 1 absent from run 2 is a difference."""
    x1 = next(it1, None)
    for b, r2 in it2:
        while x1 is not None and x1[0] < b:
            if need_all_run1:
                diff.add('BASE ONLY IN RUN 1', str(x1[0]))
            x1 = next(it1, None)
        if x1 is None or x1[0] != b:
            diff.add('BASE ONLY IN RUN 2', str(b)); continue
        r1 = x1[1]; x1 = next(it1, None)
        st['bases'] += 1
        L = (b + 3) // 5
        if r1['L'] != L or r2['L'] != L:
            diff.add('LENGTH', 'b=%d L run1 %d run2 %d expected %d' % (b, r1['L'], r2['L'], L))
        for tag, r in (('RUN 1', r1), ('RUN 2', r2)):
            if r['nice'] != 0 or r['nicew']:
                diff.add('NICE IN ' + tag, 'b=%d nice=%d %s' % (b, r['nice'], ' | '.join(r['nicew'])))
            if r['other']:
                diff.add('STRAY LINE IN ' + tag, 'b=%d %s' % (b, r['other'][0]))
        if r1['bad'] != 0:
            diff.add('RUN 1 bad != 0', 'b=%d bad=%d' % (b, r1['bad']))
        j1 = set()
        for x, J in r1['J']:
            if (x, min(J, L - 1)) in j1:
                st['run1_dup'] += 1
            if J > L - 1:
                st['run1_capped'] += 1
            j1.add((x, min(J, L - 1)))
        j2 = set(r2['J'])
        if len(j2) != len(r2['J']):
            diff.add('DUPLICATE J LINE IN RUN 2', 'b=%d' % b)
        st['J1'] += len(j1); st['J2'] += len(j2)
        for x, J in sorted(j1 - j2):
            diff.add('LOW END ONLY IN RUN 1', 'b=%d c=%d J=%d (run 2: %s)' % (b, x, J, [v for (y, v) in j2 if y == x] or 'no line'))
        for x, J in sorted(j2 - j1):
            diff.add('LOW END ONLY IN RUN 2', 'b=%d c=%d J=%d (run 1: %s)' % (b, x, J, [v for (y, v) in j1 if y == x] or 'no line'))
        st['J_same'] += len(j1 & j2)
        for a, P in r2['A']:
            if b % 5 != 0:
                st['A_not0'] += 1; continue
            st['A0'] += 1
            K = r1['K'].get(a)
            if K is None and P + 3 < (L + 1) // 2:
                st['A_low'] += 1                  # K <= P + 3 < h: run 1 lists ends >= h only
            elif K is None:
                st['A_noK'] += 1
                if st['A_noK'] <= 20: print('diagnostic: b=%d A a=%d P=%d has no E..K line in run 1' % (b, a, P))
            elif K - P in (2, 3):
                st['A_ok'] += 1
            else:
                st['A_off'] += 1
                if st['A_off'] <= 20: print('diagnostic: b=%d A a=%d P=%d, run 1 K=%d (K - P = %d)' % (b, a, P, K, K - P))
    if need_all_run1:
        while x1 is not None:
            diff.add('BASE ONLY IN RUN 1', str(x1[0])); x1 = next(it1, None)


def main():
    a = sys.argv[1:]
    diff = Diff()
    st = dict((k, 0) for k in ('bases', 'J1', 'J2', 'J_same', 'run1_dup', 'run1_capped', 'A0', 'A_ok', 'A_off', 'A_noK', 'A_low', 'A_not0'))
    if len(a) == 3 and a[0] == '--files':
        it1 = per_base([open_text(a[1])], 1)
        it2 = per_base([open_text(a[2])], 2)
        compare(it1, it2, False, diff, st); mode = 'files'
    elif len(a) in (2, 3) and a[0] != '--files' and (len(a) == 2 or a[2] == 'partial'):
        d2, d1 = a[0], a[1]; partial = len(a) == 3
        present = []
        for line in open(os.path.join(d2, 'blocks2.txt')):
            i, first, last, n, w = map(int, line.split())
            if os.path.exists(os.path.join(d2, 'done', '%05d.gz' % i)):
                present.append((first, last))
            elif not partial:
                raise SystemExit('run 2 block %05d is missing (use "partial" to compare what is there)' % i)
        firsts = [f for f, l in present]
        pset = set(present)

        def keep1(lo, hi):          # does the run-1 block lo..hi meet a present run-2 block?
            if not partial:
                return True
            k = bisect.bisect_right(firsts, hi) - 1
            return k >= 0 and present[k][1] >= lo
        it1 = per_base(dir_texts(d1, 1, keep1), 1)
        it2 = per_base(dir_texts(d2, 2, lambda f, l: (f, l) in pset), 2)
        compare(it1, it2, not partial, diff, st); mode = 'partial' if partial else 'full'
    else:
        sys.exit(__doc__)
    print('mode %s: bases compared %d' % (mode, st['bases']))
    print('low ends: run 1 E..J lines %d (duplicate lines %d, values above L - 1 capped %d), run 2 J lines %d, '
          'identical %d' % (st['J1'], st['run1_dup'], st['run1_capped'], st['J2'], st['J_same']))
    print('diagnostic A lines at b %% 5 == 0: %d; K - P in {2, 3}: %d; other K - P: %d; no E..K line although '
          'P + 3 >= h: %d; P + 3 < h (not listed by run 1): %d; A lines at b %% 5 != 0: %d'
          % (st['A0'], st['A_ok'], st['A_off'], st['A_noK'], st['A_low'], st['A_not0']))
    if diff.count:
        for k in sorted(diff.count):
            print('DIFFERENCES %s: %d' % (k, diff.count[k]))
        print('RUNS DIFFER')
        sys.exit(1)
    print('RUNS AGREE: every base in both, nice = 0 in both, low-end lines identical')


main()
