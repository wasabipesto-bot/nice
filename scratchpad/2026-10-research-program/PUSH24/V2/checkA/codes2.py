import sys, itertools
sys.path.insert(0,'.')
from codes import ok, triple_codes
c1 = triple_codes(1, (1,7,11))
print(ok(c1,1))
c = dict(c1); c.update(triple_codes(2,(16**4,16**5,16**6))); print('radix', ok(c,2))
# why does a second triple fail? e.g. u2+... : s1+s1+s1 = u1+v1+w1 also s-code relation 3*s2 = u2+v2+w2; cross: s1+s1+s2 vs ...
from itertools import combinations_with_replacement as cwr
def why(codes):
    seen={}
    for r in range(4):
        for E in cwr(list(codes), r):
            cc=sum(codes[l] for l in E)
            if cc in seen: return seen[cc], E
            seen[cc]=E
best=None
cnt=0
for mx in range(12, 140):
    for t in itertools.combinations(range(12, mx), 2):
        t2 = (t[0], t[1], mx)
        c2 = dict(c1); c2.update(triple_codes(2, t2))
        if not ok(c2, 2): continue
        cnt+=1
        th = max(c2.values()) + 1
        while best is None or th < best[0]:
            c = dict(c2); c[('T',0)] = th
            if ok(c, 2): best=(th, c); break
            th += 1
    if best is not None and 3*(mx+1) >= best[0]: break
print(cnt, best)
