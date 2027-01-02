# Referee A, pull request 350: first statement (written before the checks)

Order, said plainly: the statements and proofs of the nine Lean modules sit in the same files, and the notes were
read in the same first pass, so this file was written after one reading of the contribution, before any
recomputation. It records what I set out to check, not a reading free of the proofs.

## What C4.38 §2.3 asserts (its notes, lines 173 to 235)

Fix j >= 1 (not depending on b), B = b^j, m = b^(j+1), g(u) = u^(3/2) (fast) or u^(2/3) (slow). Fix weights
w_r in [0, 1], r = 0..b-1, the same for every parent. For every level-j long parent with index A (integer,
A = floor(b^j F) for the parent's t) and every subinterval J' of {0..b-1} (chosen per parent), and every arc I of
the circle (chosen per parent), with phases X_r = m g((bA + r)/m) mod 1:
  | sum_{r in J'} w_r 1_I(X_r) - |I| sum_{r in J'} w_r | = o(b),
for all long parents except o(b^j) of them; the exceptional set may depend on w but not on J' or I; the o(b)
and o(b^j) are uniform in w. Quantifiers: w, then E, then (parent outside E, J', I).

## What a finite statement must contain to replace it

An explicit error e(b) = o(b) and an explicit exceptional count c(b) B = o(B), with: the mask fixed before E;
E independent of the cut and of the arc; every arc (wrapping, lengths 0 and 1, both endpoint conventions);
every cut u <= v <= b; both powers; the parent indices covering the range the record's parents occupy
(A/B in [1/8, 1) for t in [1/2, 199/200), fast t^2 and slow t^3); constants independent of j.

## What would refute it; small cases

- A point set with nonnegative weights and small low Fourier sums but a large discrepancy (refutes the
  discrepancy lemma); the signed control shows positivity is needed.
- At small b the parent statement cannot be tested at its hypotheses (b >= (32 T^4)^5); only the inner
  lemmas (below_peak, digit_mass, the Cauchy-Schwarz step, the Chebyshev step) can be tested there.

## Where I expect weakness

- The quantifier order (E before the arc) and whether E secretly depends on the arc or on rho.
- The conventions of `test` (Int.fract (y - a) < l: half-open) and of `Arc` at the endpoints, l = 0, l = 1.
- The passage from the ell^2 bound of `power_scale` (one mode) to the sum over 2D modes (a factor 2D from
  Cauchy-Schwarz, then 2D modes: 4D^2 times 64).
- The error is absolute (against b), so it says nothing for short cuts; the exceptional count is against B,
  not against the number of long clean parents; the nontrivial range is far beyond computation.
- At fixed tolerance the end statement ties P to T: the exceptional fraction may stay of order one.
