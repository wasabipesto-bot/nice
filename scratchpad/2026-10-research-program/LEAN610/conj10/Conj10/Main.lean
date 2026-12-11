import Conj10.Bridge
import Conj10.Weyl2
import Conj10.Params
import Conj10.Invert
import Conj10.Binom

/-!
# `Conj10.Main`: T₁₀ and `Niceness.conj10` (BLUEPRINT-10 §6.11, §1.2–1.3)

Milestone T6 (`card_cong_lower`, `qmod_lower`). Proved: `final_arith`, `main10`, `conj10_holds`
(S0, from the scratch package's `Compose.lean` and `Final.lean`). `conj10_holds` is stated against
his imported `Niceness.conj10`, never restated.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

theorem card_cong_lower {b w₂ w₃ N₁ M : ℕ} (hb : 64 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    (M : ℝ) ≤ 2 * b * (((range M).filter (Cong b N₁)).card : ℝ) := by
  sorry

theorem qmod_lower {b k w₂ w₃ N₁ M : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (4 * Real.sqrt b)
      ≤ qmod10 b w₂ w₃ 1500 N₁ M (b / 2) := by
  sorry

/-- the last step in real numbers: `C ≥ q − M/b²`, `M ≤ 2bA`, `q ≥ A/(4√b)`, `b ≥ 256` -/
theorem final_arith {A C q M b : ℝ} (hb : 256 ≤ b) (hA0 : 0 ≤ A)
    (hinv : |C - q| ≤ M * (1 / b ^ 2)) (hq : A / (4 * Real.sqrt b) ≤ q) (hA : M ≤ 2 * b * A) :
    A / (8 * Real.sqrt b) ≤ C := by
  have hbpos : (0 : ℝ) < b := by linarith
  have hsq : 0 < Real.sqrt b := Real.sqrt_pos.2 hbpos
  have hss : Real.sqrt b * Real.sqrt b = b := Real.mul_self_sqrt hbpos.le
  have hsq16 : 16 ≤ Real.sqrt b := by
    by_contra hlt
    push Not at hlt
    nlinarith
  have h1 : q - M * (1 / b ^ 2) ≤ C := by
    have := (abs_le.1 hinv).1; linarith
  have h2 : M * (1 / b ^ 2) ≤ 2 * A / b := by
    rw [mul_one_div, div_le_div_iff₀ (by positivity) hbpos]
    nlinarith
  have h3 : A / (8 * Real.sqrt b) ≤ A / (4 * Real.sqrt b) - 2 * A / b := by
    have e : A / (4 * Real.sqrt b) - 2 * A / b - A / (8 * Real.sqrt b)
        = A * (Real.sqrt b - 16) / (8 * b) := by
      field_simp
      nlinarith [hss]
    have : 0 ≤ A * (Real.sqrt b - 16) / (8 * b) :=
      div_nonneg (mul_nonneg hA0 (by linarith)) (by positivity)
    linarith
  linarith

/-- **T₁₀**, from `hyp10`, `eadd10`, `chi_compare`, `inversion10`, `qmod_lower`, `card_cong_lower`,
`invTwo` -/
theorem main10 {b k w₂ w₃ N₁ M : ℕ} (hk : 80000 ≤ k) (hb : b = 2 ^ k)
    (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt b)
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = b / 2)).card : ℝ) := by
  have hb14 : 2 ^ 14 ≤ b := by
    rw [hb]; exact Nat.pow_le_pow_right (by norm_num) (by omega)
  have hb' : 16384 ≤ b := by
    have : (2 : ℕ) ^ 14 = 16384 := by norm_num
    omega
  have hbR : (256 : ℝ) ≤ b := by
    have : (256 : ℕ) ≤ b := by omega
    exact_mod_cast this
  have H := hyp10 hk hb S.hw2 S.hw3
  have hE := eadd10 hk hb S.hw S.hw2 S.hw3
  have hcmp : ∀ θ : ℝ, ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ 1500 N₁ M θ‖
      ≤ M * (1 / (b : ℝ) ^ 2) :=
    fun θ => (chi_compare invTwo H S θ).trans (mul_le_mul_of_nonneg_left hE (Nat.cast_nonneg _))
  have hinv := inversion10 S.hw (by omega : 4 * 1500 ≤ b) _ hcmp (b / 2) (Nat.div_le_self _ _)
  have hq := qmod_lower (w₂ := w₂) (w₃ := w₃) (N₁ := N₁) (M := M) hk hb
  have hA := card_cong_lower (by omega : 64 ≤ b) S
  exact final_arith hbR (Nat.cast_nonneg _) hinv hq hA


/-- **Conjecture 10** (his statement, imported unchanged): c = 1/8, B = 2^80000 -/
theorem conj10_holds : Niceness.conj10 := by
  refine ⟨1 / 8, by norm_num, 2 ^ 80000, ?_⟩
  rintro b ⟨k, hk3, hk4, hbk⟩ hB
  have hk : 80000 ≤ k := by
    rw [hbk] at hB
    exact (Nat.pow_le_pow_iff_right (by norm_num)).1 hB
  have hb64 : 64 ≤ b := by
    rw [hbk]
    calc 64 = 2 ^ 6 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hb2 : 2 ≤ b := by omega
  have he : 2 ∣ b := by rw [hbk]; exact dvd_pow_self 2 (by omega)
  have h5 : b % 5 ≠ 1 := by rw [hbk]; exact two_pow_mod_five hk4
  obtain ⟨N₁, M, S, hI, hlen⟩ := I_structure hb64 h5
  -- `A b` as a filter of an interval
  have hIeq : Niceness.I b = Ico N₁ (N₁ + M) := by
    ext n; rw [hI, Finset.mem_Ico]
  have hA : Niceness.A b = (Ico N₁ (N₁ + M)).filter (fun n => (b - 1) ∣ n ^ 2 + n ^ 3) := by
    show (Niceness.I b).filter (Niceness.DigitSumOK b 2 3) = _
    rw [hIeq]
    exact Finset.filter_congr fun n _ => digitSumOK_iff hb2 he
  have hcardA : (Niceness.A b).card = ((range M).filter (Cong b N₁)).card := by
    rw [hA, card_filter_shift]; rfl
  have hcardG : ((Niceness.A b).filter (fun n => Niceness.lowHalfCount b n = b / 2)).card
      = ((range M).filter (fun t => Cong b N₁ t ∧
          Scnt b ((2 * b + 3) / 5) (b - (2 * b + 3) / 5) N₁ t = b / 2)).card := by
    rw [hA, Finset.filter_filter, card_filter_shift]
    congr 1
    refine Finset.filter_congr fun t ht => ?_
    obtain ⟨h2, h3⟩ := hlen t (Finset.mem_range.1 ht)
    rw [lowHalfCount_eq hb2 h2 h3]
    rfl
  rw [hcardA, hcardG]
  have hmain := main10 hk hbk S
  have hsq : 0 < Real.sqrt (b : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast (by omega : 0 < b))
  calc 1 / 8 * (((range M).filter (Cong b N₁)).card : ℝ) / Real.sqrt (b : ℝ)
      = (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt (b : ℝ)) := by
        field_simp
    _ ≤ _ := hmain


end Conj10
