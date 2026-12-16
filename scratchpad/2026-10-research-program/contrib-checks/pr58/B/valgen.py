import sys; sys.path.insert(0,'.')
from gen import generate, member
for i in range(5, 17):
    m = 3 << i
    for six in (False, True):
        S = set(generate(i, six))
        B = {x for x in range(1, m) if member(x, m, six)}
        assert S == B, (i, six, len(S), len(B))
    print(i, len(S), len(B), 'ok')
