import R13Defs
import R13M5Cert

/-!
# Round 13, check file of leg M5 (`R13CheckM5`)

The frozen type of M5 `seg_cert13`, copied from `sketch/round13/R13Layer.lean`, closed by the leg's theorem.
Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12.
-/

namespace F12S.R13.CheckM5

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {m x E : ℕ} {ε A : ℤ} {F : ℤ → ℝ} {lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hε : ε = 1 ∨ ε = -1) (hS : Seg m x E ε A F lo hi) {T : ℕ} (hT : 1 ≤ T) (hTE : 2 * T + 5 ≤ E) {k₀ : ℤ}
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) :
    ∃ w : ℕ → ℝ, (∀ h, 0 ≤ w h ∧ w h ≤ 1) ∧
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤ 2 * ((m : ℝ) + 1) / T ∧
      (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m F T k₀ h‖ * w h + 8 / ((m : ℝ) + 1) ^ 3 ∧
      ∀ n k : ℕ, n * k = m → gN m x ∣ k →
        ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => n ∣ h),
            2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤
          2 * (cg (gN m x) : ℝ) * ((gN m x : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) :=
  F12S.R13.seg_cert13 hm hx1 hxm hε hS hT hTE hlo hhi

end F12S.R13.CheckM5

#print axioms F12S.R13.seg_cert13
