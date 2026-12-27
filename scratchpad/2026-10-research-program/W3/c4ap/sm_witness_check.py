#!/usr/bin/env python3
"""Re-check the single-mask witnesses printed by allpass.py with the pinned JoinPasses and the key conditions."""
import re
import sys
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import join_passes, D_list, E_list

for fn in sys.argv[1:]:
    b = None
    for line in open(fn):
        m = re.match(r"b=(\d+) ", line)
        if m:
            b = int(m.group(1))
            continue
        m = re.match(r"\s+SM witness X=\[(.*)\] Y=\[(.*)\]", line)
        if m and b:
            X = [int(t) for t in m.group(1).split(",")]
            Y = [int(t) for t in m.group(2).split(",")]
            ok = all(join_passes(b, x, y) for x in X for y in Y)
            sm = (len({frozenset(D_list(b, x)) for x in X}) == 1 and len({x % (b - 1) for x in X}) == 1
                  and len({frozenset(E_list(b, y)) for y in Y}) == 1 and len({y % (b - 1) for y in Y}) == 1)
            print(f"b={b} {len(X)}x{len(Y)} all pairs pass (pinned): {ok}; single mask: {sm}")
