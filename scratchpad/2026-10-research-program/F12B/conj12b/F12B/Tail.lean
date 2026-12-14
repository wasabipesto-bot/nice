import F12B.Scale

/-!
# F12B.Tail: sums over spaced sets, and the spacing of the bins of small order
(PROOF §3.1 "the residues of j modulo n_* lie in at most A⁶ classes", "There can be at most one
remaining j"; CHECK-C §2 "Tail (ii)", "Uniqueness (iii)")
-/

namespace F12B

open Finset

/-- a set of naturals above `J` with gaps at least `D`: `Σ 1/j ≤ 1/J + Λ(M)/D` -/
theorem spaced_sum {S : Finset ℕ} {D J M : ℕ} (hD : 1 ≤ D) (hJ : 1 ≤ J)
    (hS : ∀ j ∈ S, J < j ∧ j ≤ M) (hsp : ∀ j ∈ S, ∀ j' ∈ S, j < j' → j + D ≤ j') :
    ∑ j ∈ S, (1 : ℝ) / j ≤ 1 / J + (LL M : ℝ) / D := by
  sorry

/-- two bins of the same small order `d` are far apart -/
theorem bad_spacing_same {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {d : ℕ} {h j j' : ℤ}
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d * (h + j' * (m + 1)) * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * (d * (j - j')) := by
  sorry

/-- two bins of small orders `d`, `d'` -/
theorem bad_spacing {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {d d' : ℕ} {h j j' : ℤ}
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d' * (h + j' * (m + 1)) * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * (d * d' * (j - j')) := by
  sorry

/-- a bin of small order has a lifted frequency with a small denominator -/
theorem bad_den {m : ℕ} (hm : 2 ≤ m) {X ν : ℤ} {d : ℕ} (h1 : (m : ℤ) ∣ d * ν * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * d * ν := by
  sorry

/-- a multiple of `X` that vanishes modulo `m` has a large multiplier -/
theorem dvd_mul_gcd {m : ℕ} (hm : 2 ≤ m) {X q : ℤ} (h1 : (m : ℤ) ∣ q * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * q := by
  sorry

end F12B
