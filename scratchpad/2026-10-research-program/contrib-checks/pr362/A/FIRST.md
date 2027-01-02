# FIRST.md, referee A, pull request 362 (`first-volume`, claim 361)

Written after reading the statement section of `NOTES.md` (lines 1 to 31), the statements of the imported
declarations, and the six Lean files whole for the scan of the brief's rule 5 (so the short Lean proofs were
seen before this page was written; the notes' proof section, lines 33 to 69, was not yet read).

## The statement in my own words

For every natural b with b >= 4.9*10^69 (exactly (700*(10^4)^8)^2 = 49*10^68), every finite set Z of naturals
with #({0,...,b-1} \ Z) <= 3b/10 (Z may contain numbers >= b; they never matter): let I = [1/2, 199/200) and
E = { t in I : the two letters L2 = floor(b t^2) - b floor(t^2), L3 = floor(b t^3) - b floor(t^3) are both in Z
and L2 != L3 } (this is C4.106's `clean b 1 Z`, i.e. C4.97's `event` at depth 1 restricted to I). Then
(i) Lebesgue vol(E) >= 3/800; (ii) vol(E)/(99/200) >= 1/132; (iii) for every real xi and every real N >= 3200b,
among the integers j with 1/2 <= (j+xi)/N < 199/200 at least the fraction 1/200 have (j+xi)/N in E
(the ratio #good/#wide as Lean states it). (iv) For Z a subset of {0,...,b-1} with 10#Z >= 7b, (ii) and (iii).

## What would refute it

A b >= 4.9*10^69 and an alphabet with 3b/10 omissions for which E has measure below 3/800: not reachable by
computation. What can be tested: the same inequalities at small b (no content claimed there: a failure at small b
is not a refutation, a pass is not evidence for large b), each inner lemma on exact data, and the constants.

## Small exact cases

- The length lemma: X1 - X0 > 1/2, B/4 <= X0, X1 <= B(199/200)^2 gives sqrt(X1/B) - sqrt(X0/B) > 1/(4B):
  decidable exactly in rationals by squaring twice; the sharp constant is 1/(3.98B) (approached at the top).
- The letter convention at t in I (t^2, t^3 in [1/8, 1)): the letter is the plain floor; at t = 1 it is not.
- The vol(E) inequality itself at small b, for the contributor's alphabets and for worst (greedy) alphabets:
  volumes from breakpoints sqrt(k/b), cbrt(m/b), ordered exactly by the integer test k^3 vs m^2 b.
- The grid proportions of check.py, recounted with my own code.

## Where a proof of this shape is weakest

- The identification of E with the event: leading zeros, the integer-part subtraction, the cast from naturals
  to integers, the order of the two entries of `written b 1 t`.
- The pullback on the cube-fast piece: inverting t^3 at the span endpoints needs rpow on nonnegative input only.
- The strict right ends (Ico) and the Fits condition hi <= digit + 1: a closed right end would break the floor.
- Disjointness across the split: rests entirely on 360's `separate` (taken as given).
- The grid step: C4.106's `proportions` needs only 0 < b and N >= 5; the margin 1/132 - 1/400 >= 1/200 must be
  checked exactly (it is 4/52800).
