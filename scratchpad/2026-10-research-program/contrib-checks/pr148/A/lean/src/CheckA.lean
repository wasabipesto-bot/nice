import Rigid

/- Referee A, PR 148: the statements unfolded to Dan's definitions, and the axioms. -/
open Niceness Lumen.Leading

-- `Same` is: equal label-pair index ⌊digit/2⌋ at every position ≥ cut (Dan's `dig`, zero-padded).
example (b c x y : ℕ) :
    Same b c x y ↔ ∀ i, c ≤ i → (x / b ^ i % b) / 2 = (y / b ^ i % b) / 2 := Iff.rfl

-- membership in I_b is Dan's: x < b^((b-2)/5+1) and ℓ(x²)+ℓ(x³) = b.
example (b x : ℕ) : x ∈ I b ↔
    x < b ^ ((b - 2) / (2 + 3) + 1) ∧ (Nat.digits b (x ^ 2)).length + (Nat.digits b (x ^ 3)).length = b := by
  unfold I lengthRoots rootBound len
  rw [Finset.mem_filter, Finset.mem_range]

-- A_b is the filter of I_b by the digit-sum sieve.
example (b x : ℕ) : x ∈ A b ↔ x ∈ I b ∧ DigitSumOK b 2 3 x := by
  simp [A, sieveRoots, I]

-- rigid restated with everything explicit.
theorem rigid_explicit (b : ℕ) (hb : 64 ≤ b) (h5 : ¬ 5 ∣ b) (x y : ℕ) (hx : x ∈ I b) (hy : y ∈ I b)
    (s : ∀ i, (b + 3) / 5 - 2 ≤ i → dig b (x ^ 2) i / 2 = dig b (y ^ 2) i / 2)
    (t : ∀ i, 2 * ((b + 3) / 5) - 3 ≤ i → dig b (x ^ 3) i / 2 = dig b (y ^ 3) i / 2) : x = y :=
  rigid hb h5 hx hy s t

-- the written consequence: two roots of A_b, b ∈ ℬ, b ≥ 64, with the same pair index at EVERY position of
-- both powers are equal (so no level-one root shares its ordered pair pattern with a level-zero root).
theorem same_pairs_everywhere (b : ℕ) (hb : 64 ≤ b) (hf : b ∈ powTwoFamily) (x y : ℕ)
    (hx : x ∈ A b) (hy : y ∈ A b)
    (s : ∀ i, dig b (x ^ 2) i / 2 = dig b (y ^ 2) i / 2)
    (t : ∀ i, dig b (x ^ 3) i / 2 = dig b (y ^ 3) i / 2) : x = y :=
  family hb hf hx hy (fun i _ => s i) (fun i _ => t i)

#check @diameter
#check @rigid
#check @family
#print axioms diameter
#print axioms rigid
#print axioms family
#print axioms rigid_explicit
#print axioms same_pairs_everywhere
