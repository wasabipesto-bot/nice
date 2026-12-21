#!/usr/bin/env python3
"""Compare the sampled second run (c12x.c, this directory's driver) with the first run (bridge.c), base by base.
(Python 3.6+, standard library only.)

    python3 -I compare_sample.py RUN1_LINES RUNDIR LIST [LIST ...] [--partial]
        RUN1_LINES: run1_lines.txt.gz (the first run's lines of the sampled bases, made by extract_run1.py);
        RUNDIR: the run directory (its out/w*.txt are the second run's outputs, FAILURES its failed bases);
        LIST: the base lists of the run (sample_bases.txt, extra_bases.txt).
        Without --partial: every listed base must be in both runs, no other base may be in run 2, FAILURES must be
        empty or absent.  With --partial: only the bases present in run 2 are compared (each must be listed and in
        run 1); listed bases not yet run are counted.

The rules are those of anvil2/compare12.py, whose functions sign_sparse, word_lengths, per_base and class Diff
are copied below unchanged, and whose per-base checks (the body of its compare() loop) are copied unchanged into
compare_base().  Required per base: nice = 0 in both runs and no NICE word; the first run's bad = 0; L = (b + 3)//5
in both; the set of run-2 J lines (b, c, J) equals the set of run-1 "E b c J J" lines with J capped at L - 1; every
W word of run 2 is a W word of run 1 with the same verdict; a W word of run 1 missing from run 2 is accepted only
if len(n^2) + len(n^3) != b, computed exactly.  The A-line diagnostic is printed as in compare12.py (not required).
What is new here: the second run's outputs come from per-worker files in any order (both runs are read into a dict
by base); a base twice in run 2, a listed base missing from either run, a base of run 2 not listed, and any line
of FAILURES are differences.  Prints every difference and "RUNS AGREE" (exit 0) or "RUNS DIFFER" (exit 1)."""
import sys, os, gzip, glob

MAXPRINT = 500


def open_text(fn):
    if fn.endswith('.gz'):
        return gzip.open(fn, 'rb').read().decode('ascii')
    return open(fn, 'rb').read().decode('ascii')


# ---- copied unchanged from anvil2/compare12.py: sign_sparse, word_lengths, per_base, Diff ----
def sign_sparse(terms, b):
    """Exact sign of sum(coef * b**e) for a dict {e: coef} of integers, without forming the huge powers."""
    items = sorted(((e, c) for e, c in terms.items() if c), reverse=True)
    if not items:
        return 0
    rest = [0] * (len(items) + 1)
    for i in range(len(items) - 1, -1, -1):
        rest[i] = rest[i + 1] + abs(items[i][1])
    S, cur = items[0][1], items[0][0]
    for i in range(1, len(items)):
        e, c = items[i]
        gap = cur - e
        if S != 0 and (gap > 12 or b ** gap > rest[i]):
            return 1 if S > 0 else -1          # |S| b^cur > (sum of the rest) b^e >= |rest of the sum|
        S = S * b ** gap + c if gap <= 12 else c
        cur = e
    return (S > 0) - (S < 0)


def word_lengths(b, a, c, u, v):
    """Exact numbers of base-b digits of n^2 and n^3 for n = [a]^u [c]^v (u digits a on top of v digits c)."""
    m = b - 1; L = u + v; d = c - a
    # N = m*n = a b^L + d b^v - c (an integer polynomial in b with three terms)
    base = [(L, a), (v, d), (0, -c)]
    out = []
    for k in (2, 3):
        poly = {0: 1}
        for _ in range(k):
            nxt = {}
            for e1, c1 in poly.items():
                for e2, c2 in base:
                    nxt[e1 + e2] = nxt.get(e1 + e2, 0) + c1 * c2
            poly = nxt
        mk = m ** k
        length = None
        for K in range(k * L - 1, k * L - k - 3, -1):      # n^k < b^(kL); its top digit is within k+1 places
            t = dict(poly); t[K] = t.get(K, 0) - mk        # sign of N^k - m^k b^K = sign of n^k - b^K
            if sign_sparse(t, b) >= 0:
                length = K + 1; break
        if length is None:
            raise SystemExit('word_lengths: no length found for b=%d a=%d c=%d u=%d v=%d' % (b, a, c, u, v))
        out.append(length)
    return out[0], out[1]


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
                    'J': [], 'K': {}, 'A': [], 'nicew': [], 'other': [], 'W': {}}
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
                elif q[0] == 'W':
                    info['W'][tuple(int(x) for x in q[2:6])] = q[6]
                    if q[-1] != 'not':
                        info['nicew'].append(' '.join(q))
            cur = []
            yield b, info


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
# ---- end of the copied part ----


def compare_base(b, r1, r2, diff, st):
    """The body of compare12.py's compare() loop for one base present in both runs, unchanged."""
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
    w1, w2 = r1['W'], r2['W']
    st['W1'] += len(w1); st['W2'] += len(w2)
    for key in sorted(w2):
        if key not in w1:
            diff.add('WORD ONLY IN RUN 2', 'b=%d a=%d c=%d u=%d v=%d %s' % ((b,) + key + (w2[key],)))
        elif w1[key] != w2[key]:
            diff.add('VERDICT DIFFERS', 'b=%d a=%d c=%d u=%d v=%d run 1 %s, run 2 %s' % ((b,) + key + (w1[key], w2[key])))
        else:
            st['W_same'] += 1
    for key in sorted(w1):
        if key in w2:
            continue
        l2, l3 = word_lengths(b, *key)
        if l2 + l3 != b:
            st['W_len'] += 1
        else:
            diff.add('WORD ONLY IN RUN 1 (lengths sum to b)', 'b=%d a=%d c=%d u=%d v=%d %s; len(n^2) %d + len(n^3) %d = b'
                     % ((b,) + key + (w1[key], l2, l3)))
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


def load(texts, kind, diff, tag):
    d = {}
    for b, info in per_base(texts, kind):
        if b in d:
            diff.add('BASE TWICE IN ' + tag, str(b))
        d[b] = info
    return d


def main():
    a = sys.argv[1:]
    partial = '--partial' in a
    a = [x for x in a if x != '--partial']
    if len(a) < 3:
        sys.exit(__doc__)
    run1fn, rundir, lists = a[0], a[1], a[2:]
    diff = Diff()
    st = dict((k, 0) for k in ('bases', 'J1', 'J2', 'J_same', 'run1_dup', 'run1_capped', 'A0', 'A_ok', 'A_off', 'A_noK', 'A_low', 'A_not0', 'W1', 'W2', 'W_same', 'W_len'))
    want = set()
    for fn in lists:
        for line in open(fn):
            if line.strip():
                want.add(int(line.split()[0]))
    files2 = sorted(glob.glob(os.path.join(rundir, 'out', 'w*.txt')))
    if not files2:
        sys.exit('no run-2 output files in %s/out' % rundir)
    r1 = load([open_text(run1fn)], 1, diff, 'RUN 1')
    r2 = load((open_text(fn) for fn in files2), 2, diff, 'RUN 2')
    # every DONE marker of run 2 must be "DONE b b" for a base with an S line just before it
    for fn in files2:
        prev = None
        for ln in open_text(fn).split('\n'):
            if ln.startswith('S '):
                prev = int(ln.split()[1])
            elif ln.startswith('DONE '):
                x = ln.split()
                if len(x) != 3 or x[1] != x[2] or prev is None or int(x[1]) != prev:
                    diff.add('BAD DONE LINE IN RUN 2', '%s: %s' % (os.path.basename(fn), ln))
                prev = None
    fails = []
    ffn = os.path.join(rundir, 'FAILURES')
    if os.path.exists(ffn):
        fails = [ln.strip() for ln in open(ffn) if ln.strip()]
    for ln in fails:
        diff.add('RUN 2 FAILURE (non-zero exit)', ln)
    for b in sorted(set(r2) - want):
        diff.add('BASE IN RUN 2 NOT LISTED', str(b))
    todo = sorted(want & set(r2)) if partial else sorted(want)
    notrun = 0
    for b in todo:
        if b not in r1:
            diff.add('BASE NOT IN RUN 1', str(b)); continue
        if b not in r2:
            diff.add('BASE NOT IN RUN 2', str(b)); continue
        compare_base(b, r1[b], r2[b], diff, st)
    if partial:
        notrun = len(want - set(r2))
    print('mode %s: listed bases %d, compared %d, not yet run %d, run-2 failures %d'
          % ('partial' if partial else 'full', len(want), st['bases'], notrun, len(fails)))
    print('low ends: run 1 E..J lines %d (duplicate lines %d, values above L - 1 capped %d), run 2 J lines %d, '
          'identical %d' % (st['J1'], st['run1_dup'], st['run1_capped'], st['J2'], st['J_same']))
    print('words through the congruence: run 1 %d, run 2 %d; in both with the same verdict %d; only in run 1 and '
          'failing the length condition (accepted) %d' % (st['W1'], st['W2'], st['W_same'], st['W_len']))
    print('diagnostic A lines at b %% 5 == 0: %d; K - P in {2, 3}: %d; other K - P: %d; no E..K line although '
          'P + 3 >= h: %d; P + 3 < h (not listed by run 1): %d; A lines at b %% 5 != 0: %d'
          % (st['A0'], st['A_ok'], st['A_off'], st['A_noK'], st['A_low'], st['A_not0']))
    if diff.count:
        for k in sorted(diff.count):
            print('DIFFERENCES %s: %d' % (k, diff.count[k]))
        print('RUNS DIFFER')
        sys.exit(1)
    print('RUNS AGREE: every compared base in both, nice = 0 in both, low-end lines identical, words consistent')


main()
