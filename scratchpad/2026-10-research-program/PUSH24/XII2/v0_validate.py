"""V0: my J, K (xlib, b-adic inverse / rational expansion) against the liaison's lib (carry recurrence) on random
(b, x) and on every family digit of some bases; and digits() against naive divmod."""
import sys, random, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import xlib
sys.path.insert(1, '/home/claude/projects/nice/scratchpad/2026-10-research-program/ADVISOR/2026-12-12-c12-tests')
import lib as LL
random.seed(12)
bad = 0; n = 0
for _ in range(300):
    x = random.getrandbits(3000); b = random.randrange(3, 5000)
    d = []; y = x
    while y: y, r = divmod(y, b); d.append(r)
    if xlib.digits(x, b, len(d)) != d: bad += 1
print("digits mismatches", bad)
bad = 0
for _ in range(400):
    b = random.randrange(20, 4000); m = b - 1; L = -(-b // 5); x = random.randrange(1, m + 1)
    for f1, f2, nm in ((xlib.J, LL.J, 'J'), (xlib.K_fast, LL.K, 'K'), (xlib.K, LL.K, 'Kslow')):
        if nm == 'Kslow' and b > 800: continue
        n += 1
        if f1(b, x, L) != f2(b, x, L): bad += 1; print("MISMATCH", nm, b, x)
for b in (1001, 2001, 4005, 6009, 8889, 11689):
    m = b - 1; L = -(-b // 5)
    for x, t, p in xlib.family(b):
        for f1, f2, nm in ((xlib.J, LL.J, 'J'), (xlib.K_fast, LL.K, 'K')):
            n += 1
            if f1(b, x, L) != f2(b, x, L): bad += 1; print("MISMATCH fam", nm, b, x)
print("J/K comparisons", n, "mismatches", bad)
sys.exit(1 if bad else 0)
