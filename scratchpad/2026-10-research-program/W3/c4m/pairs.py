# pairs.py (brief C4M): for e = 0, the largest number of suffixes y < B at which two prefixes at distance d share
# the window, for d = 1, 2, 3 (exhaustive over all valid x); to see whether a block of two close prefixes can carry
# many suffixes (the per-block form of the missing statement).  Usage: python3 pairs.py b s
import sys
b, s = map(int, sys.argv[1:3])
B = b ** s; U = B; N = B * U; MM = B * N
xs = range(U // b, U)
win = {}
for x in xs:
    for y in range(B):
        win[(x, y)] = ((x * B + y) ** 3 % MM) // N
for d in (1, 2, 3):
    best = (0, None)
    for x in xs:
        if x + d >= U: break
        c = sum(1 for y in range(B) if win[(x, y)] == win[(x + d, y)])
        if c > best[0]: best = (c, x)
    print(f"b={b} s={s} e=0 d={d}: max shared windows {best[0]} (x={best[1]}), sqrt(B)={B ** 0.5:.1f}, ratio {best[0] / B ** 0.5:.3f}")
