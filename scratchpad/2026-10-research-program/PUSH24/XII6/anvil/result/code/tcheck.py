"""Targeted independent check of the run's lines for a list of bases (own code).
python3 -I tcheck.py C12PAIRS_E RUNDIR TSAMPLE OUT
For each base b: the cluster's E, P, S lines; independent J, K (c12pairs_e endsl) for every digit named in an E or
P line and for every candidate digit x with |centred(Q x^3 mod m)| <= 1000 for some Q <= 4 (c12pairs_e cand).
Checks: every E value equals ours; every candidate with our end >= h is listed; every P line's K(a), J(c) equal ours
and K(a) + J(c) >= L; every pair among the evaluated digits with K(a) + J(c) >= L is listed; S nice=0 bad=0.
One line per base: "b labels nE nP ncand  OK|DIFF ..."."""
import sys, os, gzip, subprocess, bisect
exe, d, samp, out = sys.argv[1:5]
blocks = [tuple(map(int, l.split())) for l in open(os.path.join(d, 'blocks.txt'))]
his = [x[2] for x in blocks]
cache = {}
def lines_of(b):
    i = bisect.bisect_left(his, b); blk = blocks[i]; assert blk[1] < b <= blk[2]
    if i not in cache:
        cache.clear(); per = {}
        for ln in gzip.open(os.path.join(d, 'done', 'blk_%05d.out.gz' % i), 'rt'):
            t = ln.split()
            if t[0] in ('E', 'P', 'W', 'S'): per.setdefault(int(t[1]), []).append(t)
        cache[i] = per
    return cache[i].get(b, [])
fo = open(out, 'w'); nbad = 0
for l in open(samp):
    b, labels = l.split()[0], l.split()[1]; b = int(b); m = b - 1; L = (b + 4) // 5; h = (L + 1) // 2
    ls = lines_of(b)
    E = [t for t in ls if t[0] == 'E']; Pl = [t for t in ls if t[0] == 'P']; S = [t for t in ls if t[0] == 'S']
    cand = subprocess.run([exe, 'cand', str(b), '1000', '4'], stdout=subprocess.PIPE, check=True).stdout.decode().split('\n')
    xs = set(int(c.split()[1]) for c in cand if c)
    ncand = len(xs)
    for t in E: xs.add(int(t[2]))
    for t in Pl: xs.add(int(t[2])); xs.add(int(t[3]))
    inp = ''.join('%d %d\n' % (b, x) for x in sorted(xs))
    res = subprocess.run([exe, 'endsl'], input=inp.encode(), stdout=subprocess.PIPE, check=True).stdout.decode().split('\n')
    JK = {}
    for r in res:
        if r: u = list(map(int, r.split())); JK[u[1]] = (u[2], u[3])
    diffs = []
    listedE = set()
    for t in E:
        x, w, v = int(t[2]), t[3], int(t[4]); listedE.add((x, w))
        mine = JK[x][0] if w == 'J' else JK[x][1]
        if mine != v: diffs.append('E%s(%d)=%d mine %d' % (w, x, v, mine))
    for x, (J, K) in JK.items():
        if J >= h and (x, 'J') not in listedE: diffs.append('unlisted J(%d)=%d' % (x, J))
        if K >= h and (x, 'K') not in listedE: diffs.append('unlisted K(%d)=%d' % (x, K))
    listedP = set()
    for t in Pl:
        a, c, K, J = map(int, t[2:6]); listedP.add((a, c))
        if JK[a][1] != K or JK[c][0] != J or K + J < L or a == c: diffs.append('P(%d,%d) %d,%d mine %d,%d' % (a, c, K, J, JK[a][1], JK[c][0]))
    hiK = [(x, v[1]) for x, v in JK.items() if v[1] > 0]; hiJ = [(x, v[0]) for x, v in JK.items() if v[0] > 0]
    mJ = max([v for _, v in hiJ] + [0])
    for a, K in hiK:
        if K + mJ < L: continue
        for c, J in hiJ:
            if a != c and K + J >= L and (a, c) not in listedP: diffs.append('unlisted pair (%d,%d)' % (a, c))
    if len(S) != 1: diffs.append('S lines %d' % len(S))
    else:
        kv = dict(x.split('=') for x in S[0][2:])
        if kv['nice'] != '0' or kv['bad'] != '0' or int(kv['pairs']) != len(Pl): diffs.append('S ' + ' '.join(S[0]))
    nbad += bool(diffs)
    fo.write('%d %s nE=%d nP=%d ncand=%d evaluated=%d %s\n' % (b, labels, len(E), len(Pl), ncand, len(JK), 'OK' if not diffs else 'DIFF ' + '; '.join(diffs[:20])))
    fo.flush()
fo.write('bases %d with differences\n' % nbad)
