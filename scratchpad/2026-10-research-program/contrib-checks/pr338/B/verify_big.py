# Referee B, pull request 338: the two large certificates re-checked through the slow `letter` path (Fractions).
import sys
from fractions import Fraction as F
sys.path.insert(0, '.')
from lower import verify
for b, p, U in [(110, 5, [1, 6, 15, 19, 21, 22, 27, 30, 31, 42, 45, 51, 59, 64, 68, 69, 72, 75, 78, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109]),
                (100, 4, [14, 16, 20, 23, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 41, 57, 58, 64, 67, 72, 79, 88, 90, 92, 98, 99])]:
    print(b, p, 'xi=0: good points for Z = range b minus U:', verify(b, p, F(0), U), flush=True)
