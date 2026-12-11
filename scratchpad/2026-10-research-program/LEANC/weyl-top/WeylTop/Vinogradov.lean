import WeylTop.Basic

/-!
# Lemma 1.2 (the Vinogradov-type lemma)
-/

open Finset

namespace WeylTop

/-- The counting bound of Lemma 1.2: if `qβ = z + ν` with `z ∈ ℤ`, `ν ≠ 0`, then at most
`(|ν|H + 2q)(2ε/|ν| + 1)` integers `h ∈ [1, H]` have `‖hβ‖ ≤ ε` (split `[1, H]` into the classes
`h ≡ r + 1 (mod q)`). -/
theorem count_good_le (β ν ε : ℝ) (q H : ℕ) (hq : 1 ≤ q) (z : ℤ) (hqβ : (q : ℝ) * β = z + ν)
    (hν : ν ≠ 0) (hε0 : 0 ≤ ε) (hε : ε ≤ 1 / 2) :
    (((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ) ≤
      (abs ν * H + 2 * q) * (2 * ε / abs ν + 1) := by
  sorry

/-- Lemma 1.2. Let `0 < η ≤ 1`, `0 ≤ ε ≤ η/16`, `H ≥ 64/η²`. If at least `ηH` integers `h ∈ [1, H]`
have `‖hβ‖ ≤ ε`, then some integer `1 ≤ q ≤ 8/η` has `‖qβ‖ ≤ 64ε/(η²H)`. -/
theorem vinogradov (β : ℝ) (H : ℕ) (η ε : ℝ) (hη : 0 < η) (hη1 : η ≤ 1) (hε0 : 0 ≤ ε)
    (hε : ε ≤ η / 16) (hH : 64 / η ^ 2 ≤ H)
    (hgood : η * H ≤ (((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ)) :
    ∃ q : ℕ, 1 ≤ q ∧ (q : ℝ) ≤ 8 / η ∧ distInt (q * β) ≤ 64 * ε / (η ^ 2 * H) := by
  sorry

end WeylTop
