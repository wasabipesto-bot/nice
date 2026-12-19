"""Referee A, PR 92: control of rowdp.c against exhaustive subsets (own data, small J)."""
import subprocess, os, random
from itertools import combinations
HERE = os.path.dirname(os.path.abspath(__file__))
rng = random.Random(9201)
n_ok = 0
for J in (3, 5, 7):
    for trial in range(15):
        x = [rng.randrange(1, 1000) for _ in range(J + 1)]
        keys = [(d, e, jm) for d in (1, 2, 3, 4, 6, 2 * J + 1) for e in (1, 2, 3, 5, 7, 2 * J, 2 * J + 1) for jm in range(1, J + 2)]
        inp = '%d\n%s\n%d\n%s\n' % (J, ' '.join(map(str, x)), len(keys), '\n'.join('%d %d %d' % k for k in keys))
        out = list(map(int, subprocess.run([os.path.join(HERE, 'rowdp')], input=inp, capture_output=True, text=True, check=True).stdout.split()))
        for (d, e, jm), got in zip(keys, out):
            pos = [j for j in range(-J, J + 1) if abs(j) >= jm and j != 0]
            best = 0
            for s in range(len(pos) + 1):
                for c in combinations(pos, s):
                    if all(c[i + 1] - c[i] >= d for i in range(len(c) - 1)) and all(c[i + 2] - c[i] >= e for i in range(len(c) - 2)):
                        best = max(best, sum(x[abs(j)] for j in c))
            assert best == got, (J, d, e, jm, best, got)
            n_ok += 1
print('rowdp agrees with exhaustive enumeration on', n_ok, 'cases')
