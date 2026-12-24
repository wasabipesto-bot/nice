# Corollary P* of W3/C4-QW.md against the pinned JoinPasses (my own program; pinned transcription in pinned2.py,
# copied from my referee files of W3/C4-QT.md).  For every pinned b in [7, Bmax], every pair of suffixes y1 < y2 and
# every class X (|X| >= 2) of prefixes with equal windows at y1 and at y2 ((W*) on X x {y1, y2}) that is NOT a (W)
# rectangle (some window differs from window(0, y)), every pair of X x {y1, y2} is checked:
#   full: JoinPasses(x, y) == [n in A_b, D(x), E(y) without repeat, v(y) avoiding E(y), D(x) avoiding E(y) and v(y)],
#   v(y) = the common window (Corollary P*); digit part: the same without n in A_b (which is the same on both sides).
# Mutant: v(y) replaced by window(0, y) (Theorem P's form) must give digit-part mismatches.
import os, sys, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pinned2 import params, window, forced, join_passes, common_top, low, in_A

def rule(b, x, y, v, digits_only):
    L, s, e = params(b); B = b ** s; n = x * B + y
    D = common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s) + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s)
    E = low(b, y * y, s) + low(b, y ** 3, s)
    ok = (len(D) == len(set(D)) and len(E) == len(set(E)) and not (set(v) & set(E))
          and not (set(D) & (set(E) | set(v))))
    return ok if digits_only else (ok and in_A(b, n))

def digit_part(b, x, y, w):
    f = forced(b, x, y)
    return len(f) == len(set(f)) and not (set(f) & set(w))

Bmax = int(sys.argv[1]); rects = 0; pairs = 0; mis_full = 0; mis_dig = 0; mut = 0; passes = 0
for b in range(7, Bmax + 1):
    L, s, e = params(b); U, B = b ** (s + e), b ** s
    xs = range(U // b, U)
    win = {(x, y): tuple(window(b, x, y)) for x in xs for y in range(B)}
    w0 = {y: tuple(window(b, 0, y)) for y in range(B)}
    for y1, y2 in itertools.combinations(range(B), 2):
        cls = {}
        for x in xs:
            cls.setdefault((win[(x, y1)], win[(x, y2)]), []).append(x)
        for (v1, v2), X in cls.items():
            if len(X) < 2 or (v1 == w0[y1] and v2 == w0[y2]):
                continue
            rects += 1
            for x in X:
                for y, v in ((y1, v1), (y2, v2)):
                    pairs += 1
                    jp = join_passes(b, x, y); passes += jp
                    if jp != rule(b, x, y, list(v), False):
                        mis_full += 1
                    if digit_part(b, x, y, list(win[(x, y)])) != rule(b, x, y, list(v), True):
                        mis_dig += 1
                    if digit_part(b, x, y, list(win[(x, y)])) != rule(b, x, y, list(w0[y]), True):
                        mut += 1
    print('b=%d done' % b, flush=True)
print('P*: (W*) rectangles with |Y| = 2 that are not (W): %d; pairs %d (passing JoinPasses %d): full mismatches %d, digit-part mismatches %d; mutant v(y) := window(0, y): %d digit-part mismatches'
      % (rects, pairs, passes, mis_full, mis_dig, mut))
