# PR 148, referee A: the statement before the proof

(Written after reading the statement section of NOTES.md and the Lean statements; NOTES.md carries a short proof
guide in the same file, which I had in view. What follows is my own reading.)

## Statement, every quantifier

For every integer b ≥ 64 with 5 ∤ b, put L = ⌊(b+3)/5⌋ (Dan's `rootLen`). For all x, y ∈ I_b (Dan's `I b`:
0 ≤ x < b^L and ℓ(x²) + ℓ(x³) = b, ℓ = length of `Nat.digits`): if for every position i ≥ L − 2,
⌊dig_i(x²)/2⌋ = ⌊dig_i(y²)/2⌋, and for every i ≥ 2L − 3, ⌊dig_i(x³)/2⌋ = ⌊dig_i(y³)/2⌋ (dig_i = ⌊·/b^i⌋ mod b,
zero above the top), then x = y (`rigid`). Generalisation (`diameter`): for every r ≥ 0, equality of the half-digits
from L − 2 + r (square) and 2L − 3 + r (cube) up implies |x − y| < b^r. `family`: the same as `rigid` for
x, y ∈ A_b, b ∈ ℬ = {2^k : k ≥ 3, 4 ∤ k}, b ≥ 64.

⌊d/2⌋ is exactly the index of Dan's label pair {2i, 2i+1} holding d (`PairBalanced`, `evenDoubled`).

## What would refute it

Two distinct roots in I_b (some b ≥ 64, 5 ∤ b) whose squares agree in pair index at every position ≥ L − 2 and whose
cubes agree at every position ≥ 2L − 3. For `diameter`: two such roots (with raised cutoffs) at distance ≥ b^r.

## Small exact tests

- The size lemma b^(L−1) ≤ x < b^L/4 on I_b: exact interval endpoints of I_b by bisection, every b in 64…300 with 5 ∤ b
  (and where it fails below 64).
- Rigidity: sampled x and neighbours x + Δ (Δ = 1, small, near b^r) at many bases; raising the cutoffs past the
  claimed ones to locate where rigidity first fails (sharpness).
- The digit-gap lemma ("same half-digits from c up and Y − X > 2b^c ⇒ (7/8)b^j ≤ Y − X ≤ (9/8)b^j"): exact
  extremal cases at small b.

## Where a proof of this shape is weakest

- Halving the digits: two numbers with equal half-digits from c up can differ by up to about Σ b^i ≈ Y/(b−1),
  not by < b^c; so "leading digits determine the number" is false as such, and the argument has to use that the
  top differing digit changes by exactly 1 (a near power of b). The window then rests on the ratio
  (y³ − x³)/(y² − x²) avoiding [b^j·7/9, b^j·9/7] for all j: tight constants near b = 64.
- Ordinary lengths: the split of the word between n² and n³ and padding positions; whether the records quantify
  over the same positions for both roots.
- Edge of I_b: x near b^L/4, the b ≥ 64 threshold in x³ ≥ b^(3L−1).
