# search small label codes: all multisets of <= 3 labels have distinct code sums, except {s,s,s} ~ {u,v,w} per switch
import sys, itertools
from itertools import combinations_with_replacement as cwr
def ok(codes, ns):
    labels = list(codes)
    seen = {}
    for r in range(4):
        for E in cwr(labels, r):
            c = sum(codes[l] for l in E)
            if c in seen:
                E0 = seen[c]
                pair = sorted([tuple(sorted(E0)), tuple(sorted(E))])
                good = False
                for nu in range(1, ns + 1):
                    if pair == sorted([tuple(sorted([('s', nu)] * 3)), tuple(sorted([('u', nu), ('v', nu), ('w', nu)]))]):
                        good = True
                if not good: return False
            else:
                seen[c] = E
    return True
def triple_codes(nu, t):
    E1, E2, E3 = t
    return {('s', nu): E1 + E2 + E3, ('u', nu): 3 * E1, ('v', nu): 3 * E2, ('w', nu): 3 * E3}
def search(ns, lim1=14, lim2=70):
    best = None
    for t1 in itertools.combinations(range(1, lim1), 3):
        c1 = triple_codes(1, t1)
        if not ok(c1, 1): continue
        if ns == 1:
            th = max(c1.values()) + 1
            while True:
                c = dict(c1); c[('T', 0)] = th
                if ok(c, 1): break
                th += 1
            if best is None or th < best[0]: best = (th, c)
        else:
            hi = t1[2]
            for t2 in itertools.combinations(range(hi + 1, lim2), 3):
                if best is not None and 3 * t2[2] >= best[0]: continue
                c2 = dict(c1); c2.update(triple_codes(2, t2))
                if not ok(c2, 2): continue
                th = max(c2.values()) + 1
                while best is None or th < best[0]:
                    c = dict(c2); c[('T', 0)] = th
                    if ok(c, 2):
                        best = (th, c); break
                    th += 1
    return best
if __name__ == '__main__':
    ns = int(sys.argv[1])
    print(search(ns, int(sys.argv[2]) if len(sys.argv) > 2 else 14, int(sys.argv[3]) if len(sys.argv) > 3 else 70))
