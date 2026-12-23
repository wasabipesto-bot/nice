# Literal transcription of Basic.lean (Niceness): len, word, rootBound, lengthRoots, DigitSumOK,
# sieveRoots, PairBalanced, evenDoubled, oddDoubled, AtLevel, Q.  Usage: python3 -I qlit.py b [b ...]
import sys
from collections import Counter

def digits(b, x):            # Nat.digits: least significant first, no leading zeros, [] for 0
    out = []
    while x > 0:
        out.append(x % b); x //= b
    return out

def length(b, x): return len(digits(b, x))
def word(b, n): return digits(b, n**2) + digits(b, n**3)
def rootBound(b): return (b - 2) // 5 + 1

def sieveRoots(b):
    for n in range(b ** rootBound(b)):
        if length(b, n**2) + length(b, n**3) == b and (n**2 + n**3 - b*(b-1)//2) % (b-1) == 0:
            yield n

def level(b, w):
    c = Counter(w)
    m = b // 2
    if any(c[2*i] + c[2*i+1] != 2 for i in range(m)):
        return None
    ev = sum(1 for i in range(m) if c[2*i] == 2)
    od = sum(1 for i in range(m) if c[2*i+1] == 2)
    return (ev, od)

for b in map(int, sys.argv[1:]):
    A = 0; Q = Counter(); unequal = 0; ex = {}
    for n in sieveRoots(b):
        A += 1
        lv = level(b, word(b, n))
        if lv is None: continue
        if lv[0] != lv[1]: unequal += 1; continue
        Q[lv[0]] += 1; ex.setdefault(lv[0], []).append(n)
    print(f"b={b} |A_b|={A} Q={dict(sorted(Q.items()))} pairbalanced_with_unequal_counts={unequal} roots={ {j: v[:6] for j, v in sorted(ex.items())} }")
