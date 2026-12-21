#!/usr/bin/env python3
"""Read the first run's merged results (RUN1DIR = blocks.txt + done/blk_NNNNN.out.gz) on eventeo.  (Python 3)

    python3 -I extract_run1.py top RUN1DIR LO HI OUT
        every base b in (LO, HI] at which the first run wrote a P line (end-passing pair) or a W line (word through
        the congruence); OUT: "b nP nW" per base, ascending.
    python3 -I extract_run1.py extract RUN1DIR OUT.gz LIST [LIST ...]
        the first run's lines of exactly the bases in the lists, in the first run's order: for each S line whose
        base is listed, the lines written before it since the previous S line (E/P/W lines, and anything else
        that might stand there) and the S line itself; DONE lines are dropped.  Bases of a list that have no
        S line in the first run are reported on stderr (there must be none).

A base's lines precede its S line in the first run's files (bridge.c writes E/P/W, then S); the grouping is the one
compare12.py's per_base uses."""
import sys, os, gzip


def blocks(d):
    for line in open(os.path.join(d, 'blocks.txt')):
        i, lo, hi, n, s = map(int, line.split())
        yield i, lo, hi, os.path.join(d, 'done', 'blk_%05d.out.gz' % i)


def groups(fn):
    """(b, [lines]) per S line of one block file."""
    cur = []
    with gzip.open(fn, 'rt', encoding='ascii') as f:
        for ln in f:
            ln = ln.rstrip('\n')
            if not ln or ln.startswith('DONE '):
                continue
            cur.append(ln)
            if ln.startswith('S '):
                yield int(ln.split()[1]), cur
                cur = []
    if cur:
        raise SystemExit('lines after the last S line in %s' % fn)


def main():
    a = sys.argv[1:]
    if len(a) == 5 and a[0] == 'top':
        d, lo, hi, out = a[1], int(a[2]), int(a[3]), a[4]
        res = []
        for i, blo, bhi, fn in blocks(d):
            if bhi <= lo or blo >= hi:
                continue
            for b, g in groups(fn):
                if lo < b <= hi:
                    nP = sum(1 for x in g if x.startswith('P '))
                    nW = sum(1 for x in g if x.startswith('W '))
                    if nP or nW:
                        res.append((b, nP, nW))
        res.sort()
        with open(out, 'w') as f:
            f.write(''.join('%d %d %d\n' % r for r in res))
        print('top (%d, %d]: %d bases with a P or W line; P lines %d, W lines %d'
              % (lo, hi, len(res), sum(r[1] for r in res), sum(r[2] for r in res)))
    elif len(a) >= 4 and a[0] == 'extract':
        d, out = a[1], a[2]
        want = set()
        for fn in a[3:]:
            for line in open(fn):
                if line.strip():
                    want.add(int(line.split()[0]))
        found = set(); nlines = 0
        with gzip.open(out, 'wt', encoding='ascii') as f:
            for i, blo, bhi, fn in blocks(d):
                for b, g in groups(fn):
                    if b in want:
                        if b in found:
                            raise SystemExit('base %d twice in the first run' % b)
                        found.add(b); nlines += len(g)
                        f.write('\n'.join(g) + '\n')
        miss = sorted(want - found)
        for b in miss[:50]:
            sys.stderr.write('NOT IN RUN 1: %d\n' % b)
        print('extract: %d bases wanted, %d found, %d missing, %d lines written' % (len(want), len(found), len(miss), nlines))
        if miss:
            sys.exit(1)
    else:
        sys.exit(__doc__)


main()
