# PR 196, referee B: first reading (statement only, before the proof)

## The statement in my words

For every integer b >= 2, every s >= 1, every e in {0,1}, with L = 2s+e, B = b^s: for all finite sets
X of integers in [0, b^e B) and Y of integers in [0, B), and every function f : Y -> [0,b), IF for every
(x,y) in X x Y and every i in [0,s) the digit at position L+i of (xB+y)^3 differs from f(y), THEN
|X||Y| <= b^(e+2) * B * tau(B) * (122 b^5)^q, q = 1 + ceil(log2 s).

Note: the window digits of (xB+y)^3 at positions L..L+s-1 depend only on (xB+y)^3 mod b^(3s+e), i.e. on
x (all of x < b^(s+e)) and y. The hypothesis is per suffix y; f may vary with y.

Refutation would be: a rectangle at some (b,s,e) with mn above the bound. The trivial bound is mn <= b^e B^2,
so the claim says something only when B > b^2 tau(B) (122 b^5)^q, i.e. s larger than roughly
2 + 5q + q log_b 122 + log_b tau(B): about s >= 40 at large b, s >= ~60 at b = 10. Therefore NO exact search
at tiny parameters can refute (1) itself; small cases can only test the intermediate lemmas (the one-step
estimate) and any explicit sub-claims whose constants bite at small sizes.

## Application to the pinned join (derived from Statements-7eb2feab.lean and C4-PROVE Lemma 1.1)

joinWindow = digits i < s of W = floor(n^3/b^L) mod B, i.e. positions L..L+s-1 of n^3: the same window.
forcedDigits starts with lowDigits b (n^2) s, whose entry 0 is n^2 mod b = y^2 mod b when s >= 1 (b | B).
The third clause of JoinPasses says no forced digit is in the window: so f(y) = y^2 mod b is missing from
the window of every passing pair. Ranges: JoinInput gives b^(L-s-1) <= x < b^(L-s) = b^(s+e) = b^e B and
y < B; Nodup gives distinct elements, so m = |X|, n = |Y| as sets. s = rootLen/2, e = rootLen mod 2.
s = 0 (b <= 6): B = 1, Y subset of {0}, n <= 1, x < b^e with e = L = 1, so m <= b - 1 (x >= 1) and mn <= b.
Prime power remark: if b | y then y^2 mod b = y^3 mod b = 0 both forced, Nodup fails, so no pair with b | y
passes; an all-pass rectangle has b not dividing any y.

## Small exact cases planned

- the one-step estimate (2) (once I read it) on all subsets / structured subsets at small moduli;
- exact maximum of mn over rectangles with one missing digit per suffix at tiny (b,s,e), against (1)
  and the trivial bound (expected: (1) vacuous there; the test can only show consistency);
- real all-pass rectangles of the pinned join at b = 7..20 (s = 1..3).

## Where a proof of this shape is likely weakest

- the passage from "digit d missing at one position" to a density/variance statement for cube residues
  mod b^(L+k+1): cubes of an arithmetic progression x B + y are a cubic polynomial in x; a variance over
  translations needs equidistribution of pairwise differences, which needs a gcd/period argument;
- the iteration: fixing residues to reach a higher digit loses a factor per step; q ~ log2 s steps
  each costing A = 122 b^5; the uniformity in y (f varies with y) and the tau(B) from gcd(y, B) classes;
- the endpoints e = 0/1, s = 1, and whether positions L+k used are inside the window (k <= s-1).
