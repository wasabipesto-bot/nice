# PR 320, referee A: what must be shown (written before reading NOTES.md and check.py)

Read before this file: TRANSFER.md §§1, 3, 4 (C4.37); the Lean statements of CRMean, CRAtom, CRSigns, CRRecord
(the tactic proofs are in the same short files and were seen); Letters.lean and Split.lean of bin-signs (C4.46).

## What §4 of the record says at this step (from (5) to the bound for the clean indicator)

1. "Assign independent fair signs to the b letters." A sign vector s in {+,-}^b, uniform (2^b choices).
2. "Require the first r pairs to be internally repetition-free in Z, all signs positive": G_s(t) = 1 if the 2r
   prefix letters (digits 1..r of t^2 and t^3) are pairwise distinct, in Z, and all have sign +; else 0.
   This is a test of the first r digits, bounded by one: admissible in (5).
3. "and the remaining m pairs internally repetition-free in Z, all signs negative": phi_s(z) = 1 if the 2m letters
   read from the square of side b^(-m) containing z = b^r P(t) mod 1 are distinct, in Z, all sign -; constant on
   those half-open squares, bounded by one: admissible in (5).
4. "Multiplying the sign average by 4^i gives the exact clean indicator": E_s[G_s phi_s] = 2^(-2i)·C when both
   words are repetition-free (2r + 2m = 2i distinct letters on disjoint words get opposite forced signs), and 0
   when they share a letter. So 4^i·E_s[G_s phi_s] = C_Z(prefix word, fine word) exactly (C = joint clean).
5. "This identity holds as well after refreshing the final pair independently uniformly by Pi": the same identity
   with phi_s replaced by Pi phi_s (uniform child of the parent of side b^(1-m)); linearity of the average.
6. Hence E_t[C(obs)] - E_t[C(refreshed)] = 4^i·E_s E_t[G_s (phi_s - Pi phi_s)], and (5) applied to each s with
   |.| <= K b^(-gamma i/2), K uniform in G, phi: the difference is <= 4^i K b^(-gamma i/2).
7. Then the ordered-extension count (z*-2i+2)(z*-2i+1) turns the refreshed term into (p_i/p_(i-1))A_(i-1):
   NOT part of this step (claim 321/PR 322).

Cost at this step: the factor 4^i = 2^(2i) (the number of letters, 2 per pair), no other loss; it is used then
divided by p_i >= 4^(-i), giving 16^i b^(-gamma i/2). "b sufficiently large": 4^i b^(-gamma i/2) < 1 iff
b^(gamma/2) > 4, i.e. b > 16^(1/gamma); gamma < 1/500 (since min(c, 1-4c) <= 1/5) so b > 16^500 ~ 10^602.

## What a Lean statement must contain to do the same work

- The observed-minus-refreshed functional on the SAME sample as (5)/PR 318's `paired` (empirical N xi over the
  window), with the prefix word a function of `Shift.digits R t` only and the fine word a function of the
  b^(-m) address of the torus point only; the refreshed term = equal-weight mean over the b^2 children of the
  parent address at b^(m-1) (identification with the area average Pi is in 318, not here).
- The clean indicator: both words injective, letters outside the forbidden set (complement of Z), words disjoint.
- A separation identity C/2^(n+l) = fair average of products g(x)f(y), |g|,|f| <= 1, valid for every pair of
  words (also with repeats: then C = 0 and the identity must still give 0), every alphabet and forbidden set,
  n or l = 0 included. The record's sign identity gives 2^(-#distinct letters); with the indicator factor in
  front this equals 2^(-(n+l)) on the support. A Lean route need not be the sign average; any fair tree works.
- Linearity of the functional in K over the reals with complex values, the SAME functional for observed and
  refreshed (one map), so the tree passes through with constant 1.
- `atom`: on K = g(x)f(y) the functional equals exactly the quantity 318 bounds, with U = g o p (bounded by one
  on the realized pairs) and phi = f o q o address(b^m) (UnitTest, Flat(b^m)); m >= 1 so that m - 1 is honest.
- Final constant 2^(n+l)·C0·b^(-gamma i/2), and 4^i·... when n + l = 2i (needs m <= i).

## Where I expect it to be weakest

- Whether Bins.signs normalises by 2^(n+l) or by 2^(#distinct); words with repeats; empty words; an empty
  alphabet; F = everything.
- Whether `delta`'s refreshed term reads the same prefix pair p(digits R t) (not re-drawn) and the same parent.
- The corner identity (child corner decodes to q(combine b u a)): floors at exact grid points, b^(m-1)*b = b^m.
- Size: the bound exceeds the trivial bound 2 for all b below about 10^602 at the record's range; the
  statement's range itself starts at b >= 500,010, i >= 50,001, where 4^i C0 b^(-gamma i/2) is astronomically
  large. So the content is asymptotic only.
