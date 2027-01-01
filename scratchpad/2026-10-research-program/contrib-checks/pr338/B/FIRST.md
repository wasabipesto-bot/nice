# FIRST.md (referee B, pull request 338), written before reading the contributed notes, Lean proofs or script

Sources read for this file: `cube-lifts/NOTES.md` §1 to §3 and §5 (lines 265 to 326); `Product.lean` (`row`,
`prefixCount`, `from_counts` as stated); `Join.lean` (`leftWord`, `low`); `LiftsGrid.lean` (`word`, `start`, `win`);
`Pick.lean` (`admissible`); `UTEvent.lean` (`event`), `UTLetters.lean` (`written`), `EPCarry.lean` (`letter`),
`NVGrid.lean` (`sample`); the entries C4.41 and C4.97; claim 337; the assignment's account of the declarations.

## The target, with every quantifier (`prefixCount p Q b s L S`, as Product.lean states it)

For every h < p^s and every η ∈ S there are r ∈ ℕ and a finite X ⊆ ℕ with r + Q^s·η ≡ 0 (mod b−1), L ≤ #X, and for
every x ∈ X: x = p^s·h + p^(2s)·t for some t ∈ ℕ; b^s ≤ 2x; x < b^s; x ≡ r (mod b−1); `leftWord b x s` (the first s
entries of the reversed base-b digits of (x·b^s)², then the same for (x·b^s)³) has no repeat; and its set is disjoint
from E = set of `low b (Q^s·η) s` (the s low digits of y², then of y³, y = Q^s·η, zeros kept) and from W = set of
`win b Q s η h` (the s low digits of ⌊y³/b^(2s)⌋ + Q^s·3η²·h). No hypothesis on S, η, h beyond h < p^s.
`b − 1` is natural subtraction; at b = 0 the congruences are modulo 0 (equality). Neither E ∩ W = ∅ nor admissibility
is needed for `prefixCount` itself (they enter only `from_counts`).

## What must be true, and my own derivation

Let b = pQ = 10s, s > 0, B = b^s, M = p^(2s), D = (b−1)·M, N = B/D (a real number, in general not whole), fix h, η.

1. **Residue.** r := (−Q^s·η) mod (b−1) (least nonnegative); then r + Q^s·η ≡ 0. Needs only b − 1 ≥ 1 (b ≥ 10).
2. **Coprimality.** Every prime factor of p divides b, hence not b − 1; so gcd(M, b−1) = 1. This needs p | b, which
   b = pQ gives; p = 0 is excluded by b = 10s > 0. (p = 1 is allowed by these hypotheses: M = 1, h = 0 only.)
3. **CRT.** There is a unique x₀ ∈ [0, D) with x₀ ≡ p^s·h (mod M) and x₀ ≡ r (mod b−1). Every x ∈ ℤ with both
   congruences is x₀ + D·j, j ∈ ℤ. Put ξ = x₀/D ∈ [0, 1).
4. **Exact sample identity.** (j + ξ)/N = (D·j + x₀)/B. So the grid point is exactly x/B with x = x₀ + D·j, no rounding.
5. **Sign.** If (j+ξ)/N ≥ 1/2 with N > 0 and ξ < 1 then j + ξ > 0, so j ≥ 0 and x ≥ 0 is a natural number. Hence a
   `toNat` in the lift loses nothing on `wide`. And x ≡ p^s·h (mod M) with x ≥ 0 and p^s·h < M gives x = p^s·h + M·t
   with t ≥ 0 (t ≤ −1 would give x < 0): the ∃ t ∈ ℕ of `row`.
6. **Band.** t ∈ [1/2, 199/200) gives B ≤ 2x and 200x < 199B, hence x < B: `row` asks less than the wide window.
   For an integer j: (j+ξ)/N ≥ 1/2 ⟺ j ≥ ⌈N/2 − ξ⌉ and (j+ξ)/N < 199/200 ⟺ j < ⌈199N/200 − ξ⌉ (the strict upper end
   is a ceiling, not a floor + 1). The window is Ico ⌈N/2 − ξ⌉ ⌈199N/200 − ξ⌉.
7. **Digits.** `letter b k u` = ⌊b^(k+1)u⌋ − b⌊b^k u⌋ is the (k+1)-th fractional digit of u. For u = x²/b^(2s) it is
   the digit of x² at position 2s−1−k; so the first s fractional digits of t² are the digits of x² at positions
   2s−1, …, s (zeros kept). `leftWord` takes the top s of x²·b^(2s), i.e. the top s of x²; they coincide exactly when
   x² has exactly 2s digits: b^(2s−1) ≤ x² < b^(2s), which follows from x ≥ B/2 when b ≥ 4 (x² ≥ b^(2s)/4). For cubes
   b^(3s−1) ≤ x³ needs b ≥ 8. b = 10s ≥ 10 gives both. So the list `written b s t` (in some order, square letters at
   even, cube letters at odd places) is a permutation of `leftWord b x s`: injectivity ⟺ Nodup; same set.
8. **Alphabet.** Z := {0, …, b−1} \ (E ∪ W). #E ≤ 2s, #W ≤ s since a list's finset has at most its length: #Z ≥ 7s,
   and Z ⊆ [0, b). No disjointness of E and W is needed. A letter is a digit < b, so letter ∈ Z ⟺ letter ∉ E ∪ W.
   So `event b s Z (x/B)` ⟺ Nodup(leftWord) ∧ disjoint from E ∧ disjoint from W.
9. **Count.** j ↦ x₀ + D·j is injective (D > 0), so the image X of the good j has #X = #good ≥ L. Every h < p^s is
   treated the same way (h enters only x₀ and W), so nothing is special to h = 0.

So `lowerCount b s L N` (for every Z with ≥ 7s digits and every ξ ∈ [0, 1), at least L good j) with N = B/D gives
`prefixCount p Q b s L S` for EVERY finite S, at b = pQ = 10s, s > 0 (and, I expect, with no other hypothesis).
`from_counts` then needs besides 0 < p, p coprime to Q, S nonempty and admissible, and 0 < L.

## Where a formal statement of this shape is most likely to be weak (to check first)

- **Vacuity through the alphabet quantifier.** If `lowerCount` quantifies over all Z : Finset ℕ with #Z ≥ 7s and
  NOT Z ⊆ range b, then Z = {b, …, b+7s−1} makes every `event` false and `lowerCount` with L ≥ 1 false for all sizes:
  the theorem would be true and worth nothing. Look at exactly how "7s digits" is written.
- **The real ξ and real N.** `lowerCount` asks for all real ξ ∈ [0, 1), far more than the ξ = x₀/D used; that is
  what C4.41 §5 (1), (2) claim to deliver (uniform in ξ) but it must be checked that no ξ ∉ [0,1) is needed, and that
  N as a real with natural subtraction cast is B/((b−1)p^(2s)) and not a truncated quotient.
- **Can the hypothesis hold at all within reach?** Lower bound needed for every alphabet of 7s digits: the adversary
  removes 3s digits; a point is killed if its 2s-digit set meets them. If the window holds ≤ 3s points for some ξ,
  one digit per point kills all: L ≥ 1 fails. N = (Q/p)^s/(b−1): p = 2: b = 20: 1.32, 30: 14.5, 40: 256.4,
  50: 6228, 60: ≈1.9·10^5. p = 3, b = 60: ≈1488; p = 5, b = 100: ≈1.06·10^4. I expect failure at every p ≥ 2 size
  within reach (a hitting set of 3s digits found by search is an exact certificate); a proof of holding needs all
  C(b, 3s) alphabets and all ξ, so beyond b = 30 only upper bounds on the largest L are within reach.
- The digit count (b ≥ 8), the order of digits (`Nat.digits` least significant first; reversed), the strict right
  endpoint, the `toNat` of negative j, a residue class other than the opposite one, a lost row through a non-injective
  lift, and whether `rectangle` changes `from_counts`' conclusion.
