"""Referee A, pr360: the mutant 'drop b >= 10000': run units.analyse for every integer b from 2 to 199 and
b = 200, 297, ..., 9997 (step 97); report the smallest slow span length seen, any assertion failure, and
the smallest b where the worst clean count at #D = floor(3b/10) falls below 0.015 b."""
import sys
sys.path.insert(0, ".")
from fractions import Fraction as Q
from units import analyse
worst = None
fails = []
below = []
bs = list(range(2, 200)) + list(range(200, 10000, 97))
for b in bs:
    try:
        o = analyse(Q(b))
    except AssertionError as e:
        fails.append((b, e.args)); continue
    except (ValueError, TypeError) as e:  # empty pieces
        continue
    if o["undecided"]:
        fails.append((b, "undecided", o["undecided"]))
    s = float(o["min_slow_len"].split()[0])
    if worst is None or s < worst[0]:
        worst = (s, b)
    c = o["worst_loss_pref_r0=True"][2]
    if c < float(o["0.015b"]):
        below.append((b, c, o["pool"]))
print("bases tested", len(bs), "from", bs[0], "to", bs[-1])
print("smallest slow span length", worst)
print("assertion failures / undecided", fails[:20], len(fails))
print("bases with worst clean count < 0.015b", below[:30], len(below))
print("largest such base", below[-1] if below else None)
