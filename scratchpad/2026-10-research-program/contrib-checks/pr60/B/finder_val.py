# referee B: validate finder.py against ends.c (mode 0 output on stdin): a finder hit must imply that end < E.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from finder import first_collision
m = int(sys.argv[1]); E = -(-888 * m // 10000)
bad = hits = nohit_short = nohit_long = 0
for line in sys.stdin:
    x, J, K = map(int, line.split())
    for side, end in (('low', J), ('high', K)):
        h = first_collision(m, x, side, 10 ** 9)
        if h is not None:
            hits += 1
            if end >= E: bad += 1; print('BAD', x, side, end, h)
        else:
            if end >= E: nohit_long += 1
            else: nohit_short += 1
print(f"m={m} E={E} ends={hits + nohit_short + nohit_long} finder_hits={hits} bad={bad} "
      f"no_hit_but_short={nohit_short} no_hit_and_long={nohit_long}")
