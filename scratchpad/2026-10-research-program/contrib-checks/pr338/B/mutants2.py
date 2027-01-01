# Referee B, pull request 338: mutants on the alphabet size, b = 9s, and the base in length_power.
import sys
from fractions import Fraction as F
from math import floor
sys.path.insert(0, '.')
from own_rows import nat_digits, low, win, letter

def alphabet_min(p, Q, s):
    b = p*Q; best = None; tight = 0; n = 0
    for h in range(p**s):
        for eta in range(p**s):
            Z = set(range(b)) - (set(low(b, Q**s*eta, s)) | set(win(b, Q, s, eta, h)))
            n += 1
            if len(Z) == b - 3*s: tight += 1
            best = len(Z) if best is None else min(best, len(Z))
    return best, tight, n

# b = 10s: min #Z is 7s (tight), so 8s in lowerCount would not be delivered, 6s is (room).
for p, Q, s in [(2, 5, 1), (2, 10, 2), (4, 5, 2), (5, 4, 2)]:
    m, tight, n = alphabet_min(p, Q, s)
    print('b=10s', (p, Q, s), 'min#Z', m, '7s', 7*s, '#Z==7s in', tight, 'of', n)
# b = 9s: min #Z can be 6s < 7s, so alphabet fails.
for p, Q, s in [(2, 9, 2), (3, 6, 2), (3, 9, 3)]:
    m, tight, n = alphabet_min(p, Q, s)
    print('b=9s ', (p, Q, s), 'min#Z', m, '7s', 7*s, 'fails' if m < 7*s else 'holds', '#Z==6s in', tight, 'of', n)

# length_power / leading: for b^s <= 2x < 2b^s, len digits((x b^s)^k) == 2sk and the top s digits are the
# first s fractional digits of (x/b^s)^k.  Exhaustive for b in 2..12, s in 1..3, k in 2, 3.
for b in range(2, 13):
    res = []
    for k in (2, 3):
        badlen = badlead = tot = 0
        for s in (1, 2, 3):
            B = b**s
            for x in range((B+1)//2, B):
                tot += 1
                d = list(reversed(nat_digits(b, (x*B)**k)))
                if len(d) != 2*s*k: badlen += 1
                t = F(x, B)
                if d[:s] != [letter(b, j, t**k) for j in range(s)]: badlead += 1
        res.append((k, tot, badlen, badlead, 2**k <= b))
    print('base', b, ' (k, points, wrong length, wrong head, 2^k<=b):', res)
