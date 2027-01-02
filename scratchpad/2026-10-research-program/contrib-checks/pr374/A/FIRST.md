# FIRST (referee A, pull request 374)

Written 2027-01-02 about 12:05 UTC, after reading the statements (the four modules are short and the proofs sit
between the statements, so the proof text was seen at the same reading) and before any computation of mine.

## The statements in my words, from the notes and the record

Notation. L = (2/3 - 1/1000)^2, R = (2/3 + 1/1000)^3. On the square-fast piece (q = 3/2, t in [1/2, 2/3]) the fast
label is P = floor of the fast span start, x/B = t^2; the slope is S'/F' = (3/2)t = (3/2)(x/B)^(1/2), increasing in x.
On the cube-fast piece (q = 2/3, t in [2/3, 199/200]) x/B = t^3, the slope is 2/(3t) = (2/3)(x/B)^(-1/3), decreasing.

1. (cost) For every real B >= 10000 and every finite D: #clean(B, D) <= #seeds(B, D) + B/200, where seeds keeps the
   clean cells with cube label >= B/8 and, on the square side, P + 1 <= B L, on the cube side, B R <= P.
   Expected proof: three label strips, each inclusive with floored ends, counted by width + 2, charged through the
   injective labels of C4.114. My own constant: widths B(4/9 - L) + 1, B(R - 8/27) + 1, 1, so the loss is at most
   B(4/9 - L + R - 8/27) + 9, about 0.0026677 B + 9, which is <= B/200 from about B = 3859.
2. (count_seeds) For B >= 4.9e69, #D <= 3B/10: #seeds >= 15B/1000 - B/200 = B/100.
3. (Guard, propagate) Guard(q, B, P, Q): B/8 <= P, P + 1 <= B, same for Q, and the side test at scale B. For i < b and
   s < b: (bP + i, bQ + s) is guarded at scale bB. By: b(P + 1) <= bB L and bB R <= bP.
4. (guard_slope) For x in the closed [P, P + 1]: slope_q(x/B) <= 2000/2003. On the square side the sharper bound
   (3/2)sqrt(L) = 1997/2000 holds (1997/2000 < 2000/2003 since 1997*2003 = 2000^2 - 9); on the cube side
   2/(3 R^(1/3)) = 2000/2003 exactly.
5. (gap1000) For B >= 100000 and a Portion with the guarded labels: 1000(a + 16/B) <= 999 with a the slope at lo.
   My threshold: 16000/B <= 999 - 2000000/2003 = 997/2003, i.e. B >= 16000*2003/997 (about 32144.4).
6. (start_seeds) Natural b >= 10000: every seed is guarded, is a C4.120 Portion with its two labels, labels distinct
   and outside D.

## What would break it, tests, weak points

- A retained unit whose slope at its right end (square) or left end (cube) exceeds 2000/2003; a discarded label outside
  the three strips; a strip whose inclusive count exceeds width + 2; a child (i < b, s < b) leaving [bB/8, bB] or
  failing the side test; the loss above B/200 at B = 10000 or at the threshold.
- Tests: exact rational scans of all unit starts at several scales (integral and non-integral B, integral cutoffs
  B L or B R, non-integral B/8), extreme child digits, untrimmed units at the split as controls.
- Where I expect weakness: (a) whether the strip near the split covers the square labels with P + 1 > BL only up to
  4B/9 (the square label of the pool is below 4B/9 by the band's high end); (b) the lower label bound for the slow label
  of square-fast cells (cube label floored below B/8); (c) the integrality that start_seeds needs for P + 1 <= b;
  (d) that a fixed trim of width 1/1000 in t replaces the record's shrinking strip |t - 2/3| <= b^(-1/2) only in
  the sense that it contains it for b >= 10^6, and costs Theta(b) once.
