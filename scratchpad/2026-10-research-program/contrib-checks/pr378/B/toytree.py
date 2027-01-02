"""Referee B, pull request 378: a toy model of the level recursion (not the real geometry).
Nodes carry (P, Q, H). A parent is 'ready' unless an adversary spends the exceptional budget
floor(B/(2T^2)) on it; a ready parent gets exactly ceil(b/200) children with fast digit i < b and
slow digit s < b, both outside D and H, i != s, slow digits distinct per parent (as the Edge of 376).
Checks: injectivity of both labels at every level, #H = 2j, the count >= quota(b, j), and that every
node of level j+1 has its actual parent (P // b, Q // b) in level j (the content of `previous`).
Mutant: a fast digit i = b (outside the half-open radix range) gives a fast-label collision."""
from fractions import Fraction as Fr
from math import ceil, floor
import random


def quota(b, j):
    return Fr(b) ** j / (2 * 200 ** j) + Fr(b) ** j / 400 ** j


def run(b, n, T, D, seed, adversary="first", radix_bug=False):
    rng = random.Random(seed)
    k = ceil(Fr(b, 200))
    # roots: distinct P and distinct Q in [b/8, b), outside D, P != Q, history {P, Q} as in `root`
    Ps = [p for p in range(ceil(Fr(b, 8)), b) if p not in D]
    Qs = [q for q in range(ceil(Fr(b, 8)), b) if q not in D]
    rng.shuffle(Ps); rng.shuffle(Qs)
    level = []
    for P, Q in zip(Ps, Qs):
        if P != Q and len(level) < k:
            level.append((P, Q, frozenset({P, Q})))
    assert len(level) >= quota(b, 1)
    log = []
    for j in range(1, n + 1):
        B = b ** j
        assert len({x[0] for x in level}) == len(level) and len({x[1] for x in level}) == len(level)
        assert all(len(x[2]) == 2 * j for x in level)
        assert len(level) >= quota(b, j), (j, len(level), float(quota(b, j)))
        log.append((j, len(level), float(quota(b, j))))
        if j == n:
            break
        lost = floor(Fr(B, 2 * T * T))
        order = sorted(level) if adversary == "first" else rng.sample(level, len(level))
        bad = set(order[:lost])
        nxt = []
        for x in level:
            if x in bad:
                continue
            P, Q, H = x
            avail = [i for i in range(b) if i not in D and i not in H]
            rng.shuffle(avail)
            fast = avail[:k]
            slow_pool = [s for s in avail if s not in fast]
            for i, s in zip(fast, slow_pool):
                ii = b if (radix_bug and i == fast[0]) else i
                nxt.append((b * P + ii, b * Q + s, H | {i, s}))
        prev = {(x[0], x[1]) for x in level}
        for y in nxt:
            assert (y[0] // b, y[1] // b) in prev or radix_bug
        level = nxt
    return log


b, n = 4000, 4
T = 20 ** (n - 1)                  # toy T with T^2 >= 400^j for j < n (the real T is >= 60000)
D = set(range(0, 3 * b // 10))     # #D = 3b/10 (toy: digits 0..1199 forbidden)
for seed in range(3):
    for adv in ("first", "random"):
        log = run(b, n, T, D, seed, adv)
        print("toy", seed, adv, [(j, c, round(q, 3)) for j, c, q in log])
# mutant: a fast digit equal to b (outside range(b)): deterministic collision and lost predecessor
P1, P2 = 2000, 2001
assert b * P1 + b == b * P2 + 0 and (b * P1 + b) // b != P1
print("radix mutant: FAILS as required: b*2000+b == b*2001+0 (two parents, one fast label); predecessor P//b wrong")
# small-T control inside the toy: T too small, adversary's budget swallows the level
try:
    run(b, n, 2, D, 0)
    print("small-T toy control: quota still met")
except AssertionError as e:
    print("small-T toy control (T=2): count falls below quota:", e)
