"""Referee B, pull request 360: smallest b (20..1200) where Good.separated (sq.lo - cb.lo >= 1) fails on the
actual successful units, and the smallest slow width seen there. Uses units.py (same folder).
Started once on the M4 and stopped unfinished by the referee (no output kept)."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from units import analyse, TIES
neg = []
for b in range(20, 1201):
    st, _ = analyse(b, masks=1, full=False)
    if st["mingap"] is not None and st["mingap"] < 0:
        neg.append((b, float(st["mingap"])))
print("b with a successful unit where sq.lo - cb.lo < 1:", len(neg), "first", neg[:5], "last", neg[-3:])
print("ties", len(TIES))
