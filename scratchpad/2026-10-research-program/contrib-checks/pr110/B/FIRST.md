# PR 110, referee B: before reading the proof

Written 2026-12-20 02:24 UTC (date -u), from the Statement section of PROOF.md, `PUSH24/III/NOTES.md` §1 and
`DAN12/README.md` only.

## The statement in my words

For every prime power b ≥ b0 (b0 unspecified, ineffective) with b mod 5 ≠ 1, with L = ⌊(b+3)/5⌋, m = L − 1,
T = ⌈b/√log b⌉, s = m − T, Q = b − 1: there EXISTS a set M ⊂ {0..b−1}, |M| = L (depending on b only), such that
FOR EVERY r mod Q:

  #{n ∈ I_b : n ≡ r (Q), cube digits at L ≤ i < 2L all in M, every other digit of n² and n³ (ordinary, unpadded
  words) outside M, the 2s digits (n² positions < s, n³ positions < s) pairwise distinct, ≥ 0.5573b distinct
  exterior labels, ≥ 0.6838b distinct labels overall} ≥ exp(−0.624 b)·#{n ∈ I_b : n ≡ r (Q)}.

Conjecture 3 (Lean, NOTES §1): for b = 2^k, 4 ∤ k, large: #{n ∈ A_b : exterior Nodup ∧ middle ∩ exterior = ∅}
≥ e^(−0.85b)|A_b|. "Separation requirement" = the second conjunct alone. The theorem gives the second conjunct
(middle ⊂ M, exterior ∩ M = ∅ ⇒ disjoint) at count e^(−0.624b) per class; A_b is a union of classes mod b − 1
(n² + n³ mod b − 1 depends on n mod b − 1 only) — check this, and check that A_b's length condition is the same
as I_b's. Not conjecture 3: the conjunction with Nodup is not claimed.

## Model exponent (my own arithmetic, to be confirmed exactly)

Independent uniform digits: middle in M: (1/5)^L → −0.2 ln 5 = −0.32189 b; exterior outside M: (4/5)^(b−L) →
−0.8 ln(5/4) = −0.17851 b; 2s ≈ 0.4b low letters distinct inside 0.8b labels: 0.8b·(−(1−c)ln(1−c) − c), c = 1/2
→ −0.12274 b. Sum −0.62314 b. So 0.624 leaves only 0.00086 b of slack: the whole error must be e^(o(b)) RELATIVE.
Any multiplicative loss c^(εb) with fixed ε (e.g. boundary positions numbering ≫ b/log b each costing a constant
factor, or a Fourier ℓ¹ norm (log b)^(#positions)) kills it.

## What would refute it

- A residue class (or a family of classes) where the boundary digits are forced: e.g. n ≡ 0 mod b-power
  structure is NOT a class mod Q, but n ≡ r mod (b − 1) fixes the digit sums of n², n³ mod b − 1. Harmless
  (factor b^O(1)) unless combined with an exponentially small event in a correlated way.
- The low digits: (n² mod b^s, n³ mod b^s) is the image of n mod b^s, a set of size ≈ b^s in b^(2s): its
  distribution on product digit-sets need not be the product law. For b = 2^k the units digit of n² is a square
  mod 2^k (density ~ 2^(−?)); with n even the low digits of n², n³ vanish → "pairwise distinct" fails. A fixed M
  that contains many squares mod b would cost a constant factor per low square digit? No: only the units digit
  sees "squares mod b"; higher low digits are uniform given the lower ones (Hensel) when b is a prime power and
  gcd(n, b) = 1. This is where I expect the prime-power hypothesis.
- The top digits: leading digits of n², n³ are Benford-like and tied by a common real n/b^(L−1): the joint
  law of the top ~T digits of n² and n³ is a 1-parameter curve, NOT a product law. Probability that the top
  t digits of both avoid M: governed by the measure of {x : top digits of x², x³ avoid M} — for t ≲ T this is a
  union of intervals and its measure is the product to within (1 + O(t·b^(−1)))... per digit it is a ratio
  of lengths; deviation compounds over T ≈ b/√log b positions: needs a per-position error o(1/√log b) on
  average. Most likely weak spot: positions between "tree-controlled" and "equidistributed" ranges (the 4T + 5
  of C6E.2).

## Small exact tests planned (M4)

- b = 7, 8, 9, 13, 17, 19, 27 (all of I_b), 32 (sampled or all): for each L-set M (or the proof's M), the
  separation event (1)+(2) frequency per class vs the product model and vs exp(−0.5004b); the joint law of the
  low/top boundary digits vs model; any lemma with exact instances.
- Not testable: (3)+(4) jointly at small b (expected count < 1), and anything "for b large".

## Where a proof of this shape is weakest

(a) relative vs absolute error against exp(−0.62b); (b) the number of rational frequencies d coprime to b with
their Fourier mass multiplied over ~b positions; (c) d sharing a factor with b − 1 (n mod d fixed in the class);
(d) the inverse theorem cited at degree 2/3 with constants depending on the number of positions; (e) carries
from the low part into the middle/top, and the top words' joint law; (f) the low-part count for b = 2^k (n even).
