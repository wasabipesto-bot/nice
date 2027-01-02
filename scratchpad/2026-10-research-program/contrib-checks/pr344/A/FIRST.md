# PR 344 (grid-start), referee A: the statement before the proof (written from NOTES.md "Bounds" and the assignment only)

## The statement in my own words
For every natural b >= 1, every natural T >= 0, every finite set Z of naturals, every real xi and every real
N > 0: with I = [1/2, 199/200), D = b^T, t_j = (j + xi)/N (j in Z, all integers), E = {t in I : the 2T letters
letter(b, k, t^2), letter(b, k, t^3), k < T (letter(b,k,x) = floor(b^(k+1)x) - b floor(b^k x)) are pairwise
distinct and each lies in Z}, H = #{j : t_j in E}, W = #{j : t_j in I}:
- (discrepancy) E is Lebesgue measurable and |H - N vol(E)| <= 2D - 1;
- (proportions) if moreover N >= 5, then |H/W - vol(E)/(99/200)| <= 8D/N (Lean: H/W = 0 if W = 0).
No quantifier over Z's size, over xi in [0,1), or over N integral.

## Derivation on paper (before reading the proof)
On I, u(t) = floor(D t^2) and v(t) = floor(D t^3) are nondecreasing and right-continuous; every letter at
depth < T of x is a digit of floor(D x) (for x >= 0), so the event depends on (u, v) only. The level sets of
(u, v) on I are half-open intervals [a, c) (right-continuity; the last one ends at 199/200, excluded). u + v
rises strictly at each change, and on I u ranges in [floor(D/4), D - 1], v in [floor(D/8), D - 1] (t^2 < 0.990025,
t^3 < 0.98508), so the number K of pieces is at most 2D - 1 - floor(D/4) - floor(D/8) <= 2D - 1. Simultaneous
jumps (t = 2/3, b = 27, T = 1: 27*4/9 = 12 and 27*8/27 = 8) only lower K.
For a half-open interval [a, c) the grid count is ceil(Nc - xi) - ceil(Na - xi), which differs from N(c - a) by
strictly less than 1. Summing over the good pieces gives |H - N vol E| < K <= 2D - 1. Better: adjacent good pieces
telescope, so the error is < R, the number of maximal intervals of E, and R <= ceil(K/2) <= D. Expect: the
constant 2D - 1 holds with room; the mutant b^T cannot fail (room); 2b^T - 2 fails at T = 0 (D = 1: W = 0 for
N = 1, xi = 0, against 99/200).
W = ceil(199N/200 - xi) - ceil(N/2 - xi), |W - 99N/200| < 1. Proportions: |H 99/200 - W vol| <= (99/200)|e1| +
vol |e2| <= (99/200)(2D), so the error is <= 2D/W, and 2D/W <= 8D/N when W >= N/4, i.e. N >= 200/49. Also
|H/W - vol/(99/200)| <= 1 always (both in [0,1]), so the statement is trivial for N <= 8D and N >= 5 is never
needed: expect the mutant N >= 4 to be room (even N > 0). Constant 4: expect room as well (error < (R+1)/W).

## What would refute it; small exact tests
A triple (b, T, Z, xi, N) with the count error above 2D - 1. Tests: b in {1,2,3,4,6,8,10,27}, T in {0,1,2},
cells from exact endpoints sqrt(a/D), cbrt(a/D) (algebraic: compare by integer powers), counts by exact
ceilings of rationals and of algebraic numbers (decided by integer comparisons), vol(E) bounded by intervals.
Degenerate cases: T = 0 (E = I, the statement is |W - 99N/200| <= 1), b = 1 (all letters 0; E empty for T >= 1),
Z empty, Z with letters >= b, xi negative or large, N < 1 (W may be 0).

## Where I expect the weakness
Not in the inequality (it has room) but in what it is used for: (i) the measure is Lebesgue on I, not the
record's probability on I (normalisation 99/200); (ii) the link to C4.104/C4.105 needs the start as a LOWER bound
of share/normalizer at depth T = depth delta, for every Z subset of range b with 7s letters and every xi in [0,1):
the continuous bound that replaces it remains an unproved hypothesis; (iii) whether 8D <= alpha N is actually
delivered by C4.105's sizes, and at what cost (the new 2 depth <= s).
