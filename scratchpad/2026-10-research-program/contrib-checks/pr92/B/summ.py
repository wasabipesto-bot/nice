"""Summarise exact ends of candidates: per modulus, longest end by family and by list membership.
Usage: python3 -I summ.py DIR m1 m2 ..."""
import sys, os
from math import ceil
d = sys.argv[1]
for m in sys.argv[2:]:
    mi = int(m); E = -(-mi // 10)
    cand = {}
    for line in open(os.path.join(d, 'cand_%s.txt' % m)):
        p = line.split(); cand[int(p[0])] = p[1:]
    ends = {}
    for line in open(os.path.join(d, 'ends_%s.txt' % m)):
        p = line.split(); ends[int(p[2])] = (int(p[3]), int(p[4]))
    assert set(ends) == set(cand), m
    best = {}
    long_ = []
    for x, (J, K) in ends.items():
        fam, head, ref, t0, H = cand[x]
        e = max(J, K)
        keys = ['all', 'list' if head != '-' else 'nonlist']
        for f in fam.split(','):
            keys.append(f[0])
        for k in keys:
            if k not in best or e > best[k][0]:
                best[k] = (e, x, J, K, fam, head, ref, t0, H)
        if e >= E: long_.append((x, J, K, fam, head, ref))
    print('m=%s bar=%d long=%d' % (m, E, len(long_)), long_[:5])
    for k in ('all', 'list', 'nonlist', 'S', 'C', 'R', 'r'):
        if k in best:
            e, x, J, K, fam, head, ref, t0, H = best[k]
            print('   %-8s max end %9d = %.6f m  x=%d J=%d K=%d fam=%s %s %s t0=%s H=%s' % (k, e, e / mi, x, J, K, fam, head, ref, t0, H))
