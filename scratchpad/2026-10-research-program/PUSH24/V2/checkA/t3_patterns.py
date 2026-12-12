# Experiment 3a: Lemmas 6.2 and 6.3 (decoding, separation, order) by exhaustive enumeration of patterns, every setting.
import sys, time
sys.path.insert(0, '.')
from high import *
from itertools import product
t0 = time.time()
b = int(sys.argv[1]); nsmax = int(sys.argv[2])
p, d, ups = base_consts(b)
P = d ** 3
m, q = 8, 2
C = [2 * p + 3] * m; Dm = [[0, -2 * p + 1, -p - 1] for _ in range(m)]
for ns in range(1, nsmax + 1):
    types = [((3 * nu) % p) + 1 for nu in range(ns)]
    Hh = High(b, P, m, q, C, Dm, 1, 3, d * d * 5, types)
    w, h, G, T = Hh.w, Hh.h, Hh.G, Hh.T
    labels = list(Hh.code)
    # 6.2: decoding
    bycode = {}
    for r in range(4):
        for E in cwr(labels, r):
            bycode.setdefault(sum(Hh.code[l] for l in E), []).append(E)
    coll = [v for v in bycode.values() if len(v) > 1]
    assert all(len(v) == 2 for v in coll) and len(coll) == ns
    for v in coll:
        nus = set(l[1] for E in v for l in E); assert len(nus) == 1
        nu = nus.pop()
        assert sorted(map(sorted, v)) == sorted([sorted([('s', nu)] * 3), sorted([('u', nu), ('v', nu), ('w', nu)])])
    theta = Hh.code[('T', 0)]
    for code, v in bycode.items():
        for E in v:
            assert code <= len(E) * theta and (code < len(E) * theta or all(l == ('T', 0) for l in E))
    npat = 0; nset = 0
    for etav in product([0, P], repeat=ns):
        eta = {nu + 1: etav[nu] for nu in range(ns)}
        mons = Hh.monomials(eta)
        pats = []
        for r in range(4):
            for comb in cwr(range(len(mons)), r):
                pos = sum(mons[i][1] for i in comb)
                E = tuple(sorted((mons[i][0][0], mons[i][0][1]) for i in comb))
                code = sum(Hh.code[l] for l in E)
                low = tuple(sorted(mons[i][0] for i in comb))
                pats.append((pos, code, E, low))
        pats.sort()
        npat = len(pats); nset += 1
        for (p1, c1, E1, l1), (p2, c2, E2, l2) in zip(pats, pats[1:]):
            gap = p2 - p1
            if gap < w + h:
                # must be a designed pair: {u,v,w} below {s,s,s} with all upper copies
                nu = E1[0][1]
                assert E1 == tuple(sorted([('u', nu), ('v', nu), ('w', nu)])) and E2 == (('s', nu),) * 3, (E1, E2)
                assert all(t[2] == 'up' for t in l2) and gap == h + 3 * eta[nu], (l2, gap)
            assert c1 <= c2          # 6.3(b): order of positions = order of codes
        # stronger form of (a): any two patterns (not only adjacent)  -- adjacent suffices after sorting, except
        # for patterns adjacent to a designed pair: check the neighbours of each pair are >= w+h from both members
        for i in range(len(pats) - 1):
            if pats[i + 1][0] - pats[i][0] < w + h:
                if i > 0: assert pats[i][0] - pats[i - 1][0] >= w + h and pats[i+1][0] - pats[i-1][0] >= w + h
                if i + 2 < len(pats): assert pats[i + 2][0] - pats[i + 1][0] >= w + h
        # (c)
        for pos, code, E, low in pats:
            assert 0 <= pos <= len(E) * T and (pos < len(E) * T or all(l == ('T', 0) for l in E))
            if E: assert pos >= G - 3 * h - 3 * Hh.Z[ns]
    print('b=%d ns=%d: P=%d h=%d w=%d G=%d T~%.2e; %d patterns x %d settings: 6.2, 6.3(a),(b),(c) hold  (%.1fs)' % (b, ns, P, h, w, G, T, npat, nset, time.time() - t0))
