# PR 155 referee A: the statement before the proof

Written after reading only NOTES.md §"Result and limits" and Dan's definitions (Statements.lean at 2c578d2,
statements identical to the pin 7eb2feab), before reading §§1–5.

## The statement in my words

For every base b ≥ 2 (implicitly; no lower bound on b stated), with L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, e = L − 2s,
B = b^s, U = b^(s+e): for every pair of lists X, Y satisfying `JoinInput b X Y` (X distinct x with
b^(L−s−1) ≤ x < b^(L−s) = U, Y distinct y < B), every offset/width o, w with 0 ≤ o, o + w ≤ s, and in each row
(o = 0, w ≤ s/2) or (any o, w ≤ s/3), IF M = max(|X|, |Y|) ≥ B^(19/20), then a single deterministic program
(uniform in b, o, w, X, Y) outputs exactly the pairs (x, y) ∈ X × Y with
  n = xB + y ∈ A_b (length test and digit-sum sieve),
  forcedDigits b x y Nodup (unchanged: low s digits of n², n³ and capped common tops),
  every forced digit absent from the w cube digits at positions L+o, …, L+o+w−1,
at cost ≤ C·b^k·(1 + M^(2−δ) + Z), δ = 1/16 (row 1), 1/40 (row 2), Z = number of such pairs.

Distance from conjecture 4: conj 4 is o = 0, w = s, no density hypothesis. So this is conj 4 with the window cut
to at most half (or a third) and restricted to dense lists.

## What would refute it

- An instance family (dense lists) where the true number of passing pairs is small but the algorithm must
  touch ≈ M² pairs; i.e. the claimed exponent does not follow from the recurrence.
- A missed or spurious pair (a correctness failure, e.g. carries into the window not accounted for).
- The exponent arithmetic: δ recomputed from the proof's own cost recurrence differs from 1/16, 1/40.
- Hidden dependence on b not polynomial (e.g. cost b^w or b^(w/2) factors, which are NOT poly(b) since
  w ~ b/10: any b^(Θ(w)) factor must be absorbed by the density hypothesis M ≥ B^(19/20), which is where
  I expect it to be absorbed — B^(1/20) = b^(s/20) is itself superpolynomial in b).

## Small exact cases

- The affine identity of §1 ((xB+y)³ mod m linear in h) is checkable at small b, s.
- Bases 10–20: L = 2..4, s = 1..2: the windows are 0–1 digits. Degenerate; w ≤ s/3 forces w = 0 below s = 3
  (b ≥ 27). Test w = 0 (only the forced-digit Nodup and sieve test remain).

## Where I expect it to be weakest

- The density hypothesis doing all the work: M ≥ B^(19/20) means M² ≥ B^(1.9); the full product is |X|·|Y| ≤
  U·B. A saving of M^δ may come from the fact that the window is only Q = b^w ≤ B^(1/2) possible values, so
  that pairs can be grouped by window value; poly(b) vs b^w accounting is where I would look.
- Real lists at base 64 are sparse relative to B (the search's lists are prefix-tree survivors), so the
  hypothesis probably excludes the practical case; check with numbers from the record.
- Z of the shortened test can be far larger than the original Z (the notes say so).
