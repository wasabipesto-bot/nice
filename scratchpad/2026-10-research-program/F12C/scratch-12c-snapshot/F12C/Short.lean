import F12C.Scale
import F12C.Binary
import F12C.Decomp

/-!
# F12C.Short: the short case, `w·16·Λ^36 ≤ m` (BLUEPRINT-F12C §6.2)

Reused unchanged from `F12B.Short`: `sh_len`, `sh_mem`, `sh_gcd_neg`, `sh_not_dvd`, `sh_gcd_two`,
`gcd_cube_le`, `sh_end_gcd`, `long_end_gcd`.  The four statements below are those of F12B with the new
ledger: `A = 7744Λ²`, relation height `7744⁴Λ⁶`, `BinP` with `W = 1024Λ² + 3`, `G = 242`,
`K = 7744⁴Λ⁶`, `Θ = Λ^36`.
-/

namespace F12C

open Finset WeylTop F12B

theorem sh_rel_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (x ℓ ε₂ ε₃ : ℕ)
    (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : Int.gcd (X2 u v a c ε₂) ((b - 1 : ℕ) : ℤ) ≤ 11)
    (hX3 : X3 u v a c ε₃ = (x : ℤ) ^ 3) (hg : Int.gcd ((x : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121)
    (hℓ : b ≤ 10 * ℓ)
    (h2 : ℓ ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card + 4)
    (h3 : ℓ ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card + 6) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (x : ℤ) ^ 3 - τ := by
  sorry

/-- the relation of the longer digit (it does not use the hypothesis on `w`) -/
theorem short_relation_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - τ) ∧
    (u ≤ v → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - τ) := by
  sorry

theorem sh_bin_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (x w ℓ e₁ e₂ e₃ ε₂ : ℕ)
    (hw : w * (16 * LL (b - 1) ^ 36) ≤ b - 1) (hℓ : b ≤ 10 * ℓ)
    (he₁ : e₁ ∈ jvals (je3 u v)) (he₂ : e₂ ∈ jvals (je3 u v)) (he₃ : e₃ ∈ jvals (je3 u v))
    (h12 : e₁ ≠ e₂) (h13 : e₁ ≠ e₃) (h23 : e₂ ≠ e₃) (hε₂ : ε₂ ∈ jvals (je2 u v))
    (hX₁ : X3 u v a c e₁ = (x : ℤ) ^ 3) (hX₂ : X3 u v a c e₂ = -(2 * (x : ℤ) ^ 3))
    (hX₃ : X3 u v a c e₃ = (x : ℤ) ^ 3)
    (hcov : 3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₁).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₂).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₃).card + 6 * w + 14)
    (h3 : ℓ ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) e₃).card + 6)
    (h2 : ℓ ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card + 4)
    (hg : Int.gcd ((x : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121)
    (hrel : ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧ τ ≠ 0 ∧
        2 * |τ| ≤ 7744 ^ 4 * LL (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (x : ℤ) ^ 3 - τ) : False := by
  sorry

/-- **the short case** -/
theorem short_case_c {b n u v a c : ℕ} (hB : Large b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : min u v * (16 * LL (b - 1) ^ 36) ≤ b - 1) : False := by
  sorry

end F12C
