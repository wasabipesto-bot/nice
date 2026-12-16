"""Compare all-digit independent runs (c12pairs_e brute) with the run's lines (own code).
python3 -I compare_full.py RUNDIR FULLDIR LABELS OUT     (LABELS: lines "b label")
Per base: the set of E lines (digit, side, end >= h) and the set of P lines (a, c, K(a), J(c)) must be identical;
the run's S line must say nice=0 bad=0 and pairs = number of P lines."""
import sys, os, gzip, bisect
d, fd, labf, out = sys.argv[1:5]
blocks = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
his = [x[2] for x in blocks]
lab = {}
for l in open(labf):
    t = l.split(); lab[int(t[0])] = t[1] if len(t) > 1 else '-'
def run_lines(b):
    i = bisect.bisect_left(his, b); r = []
    for ln in gzip.open(os.path.join(d, 'done', 'blk_%05d.out.gz' % i), 'rt'):
        t = ln.split()
        if len(t) > 1 and t[0] in 'EPS' and t[1] == str(b): r.append(ln.strip())
    return r
fo = open(out, 'w'); nd = 0; nb = 0
for fn in sorted(os.listdir(fd), key=lambda s: int(s.split('.')[0]) if s[0].isdigit() else 0):
    if not fn.endswith('.out'): continue
    b = int(fn[:-4]); mine = open(os.path.join(fd, fn)).read().split('\n')
    if not any(x.startswith('DONE') for x in mine): continue
    nb += 1
    rl = run_lines(b)
    rE = set(x for x in rl if x[0] == 'E'); rP = set(x for x in rl if x[0] == 'P'); rS = [x for x in rl if x[0] == 'S']
    mE = set(x for x in mine if x.startswith('E ')); mP = set(x for x in mine if x.startswith('P '))
    mS = [x for x in mine if x.startswith('S ')][0]
    diffs = []
    if rE != mE: diffs.append('E only run %s, only mine %s' % (sorted(rE - mE)[:5], sorted(mE - rE)[:5]))
    if rP != mP: diffs.append('P only run %s, only mine %s' % (sorted(rP - mP)[:5], sorted(mP - rP)[:5]))
    kv = dict(x.split('=') for x in rS[0].split()[2:]) if len(rS) == 1 else {}
    if not kv or kv['nice'] != '0' or kv['bad'] != '0' or int(kv['pairs']) != len(rP): diffs.append('S %s' % rS)
    nd += bool(diffs)
    fo.write('%d %s E=%d P=%d mine[%s] %s\n' % (b, lab.get(b, '-'), len(mE), len(mP), ' '.join(mS.split()[2:5]), 'OK' if not diffs else 'DIFF ' + ' | '.join(diffs)))
fo.write('bases compared %d, with differences %d\n' % (nb, nd))
