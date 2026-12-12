import Conj10

/-!
# Ladder.Even: L1: `conj10` for every even base (E1)

Skeleton S0 (BLUEPRINT-L §2.2, §6). Statements as in the blueprint; `sorry` where not yet proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

/-- the edge size for a general base: the core's stabilisation index for `K₁ = 506` -/
def DE (b : ℕ) : ℕ := 506 * (Nat.log 2 b + 1)

theorem two_pow_le_bE {b n : ℕ} (hB : 2 ^ 80000 ≤ b) (hn : n ≤ 80000) : 2 ^ n ≤ b :=
  (Nat.pow_le_pow_right (by norm_num) hn).trans hB

theorem b_geE {b : ℕ} (hB : 2 ^ 80000 ≤ b) : 67108864 ≤ b := sorry

theorem log_geE {b : ℕ} (hB : 2 ^ 80000 ≤ b) : 80000 ≤ Nat.log 2 b :=
  Nat.le_log_of_pow_le (by norm_num) hB

theorem b_lt_two_pow (b : ℕ) : b < 2 ^ (Nat.log 2 b + 1) :=
  Nat.lt_pow_succ_log_self (by norm_num) b

theorem G10_pow_leE {b : ℕ} (hB : 2 ^ 80000 ≤ b) : G10 b ^ 1600 ≤ (b : ℝ) := sorry

theorem hsmall_termE {b : ℕ} (hB : 2 ^ 80000 ≤ b) (j : ℕ) :
    8 * G10 b ^ (2 * (pT b 257 84 1 (T10 b (j + 1)) + sT b (707 + 2) 232 2 (T10 b (j + 1))))
        / (T10 b j : ℝ)
      ≤ 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * (1 / 2 : ℝ) ^ j := sorry

theorem hQ10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : QT b 257 84 1 (b ^ 6) ≤ b ^ 506 := sorry

theorem hV10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : VT b (707 + 2) 232 2 (b ^ 6) ≤ b ^ 1395 := sorry

theorem hp10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : pT b 257 84 1 (b ^ 6) ≤ 1500 := sorry

theorem hs10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : sT b (707 + 2) 232 2 (b ^ 6) ≤ 1500 := sorry

/-- the three size facts about `DE b` -/
theorem DE_facts {b : ℕ} (hB : 2 ^ 80000 ≤ b) :
    1500 ≤ DE b ∧ 6 * DE b ≤ b ∧
      3 * (508 * (136 * (Nat.log 2 b + 1) + 1) + 2 * DE b) ≤ b ∧
      2 * (2 * (2 * DE b) ^ 2 + 2 * DE b) ≤ b := sorry

theorem hyp10E {b w₂ w₃ : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    Hyp10 b w₂ w₃ (DE b) 257 84 707 232 506 1395 (b ^ 6) (G10 b) (T10 b)
      (32 * G10 b ^ 14 / (b : ℝ) ^ 3) := sorry

theorem eta_term1E {B N : ℝ} {D : ℕ} (hB : 4 ≤ B) (hN0 : 0 ≤ N) (hN : N ≤ B) (hD : 1500 ≤ D) :
    Real.pi * N * B ^ 1395 / B ^ D ≤ 1 / B ^ 8 := sorry

theorem eta10_leE {b w : ℕ} (hB : 2 ^ 80000 ≤ b) (hw : w ≤ b) (hw3 : b ≤ 3 * w) :
    eta10 b w (DE b) 506 1395 ≤ 3 / (b : ℝ) ^ 8 := sorry

theorem eadd10E {b w₂ w₃ : ℕ} (hB : 2 ^ 80000 ≤ b) (hw : w₂ + w₃ = b) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    32 * G10 b ^ 14 / (b : ℝ) ^ 3
        + Ebig10 b w₂ w₃ (DE b) 257 84 707 232 506 1395 (b ^ 6) (G10 b)
      ≤ 1 / (b : ℝ) ^ 2 := sorry

theorem qmod_lowerE {b w₂ w₃ N₁ M : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (4 * Real.sqrt b)
      ≤ qmod10 b w₂ w₃ (DE b) N₁ M (b / 2) := sorry

/-- **L1 in convenient terms** -/
theorem main10_even {b w₂ w₃ N₁ M : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b)
    (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt b)
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = b / 2)).card : ℝ) := by
  have hb' := b_geE hB
  have hbR : (256 : ℝ) ≤ b := by
    have : (256 : ℕ) ≤ b := by omega
    exact_mod_cast this
  have H := hyp10E hB he S.hw2 S.hw3
  have hE := eadd10E hB S.hw S.hw2 S.hw3
  have h4D : 4 * DE b ≤ b := by have := H.hw2; have := H.hw3; have := S.hw; omega
  have hcmp : ∀ θ : ℝ, ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ (DE b) N₁ M θ‖
      ≤ M * (1 / (b : ℝ) ^ 2) :=
    fun θ => (chi_compare invTwo H S θ).trans (mul_le_mul_of_nonneg_left hE (Nat.cast_nonneg _))
  have hinv := inversion10 S.hw h4D _ hcmp (b / 2) (Nat.div_le_self _ _)
  have hq := qmod_lowerE (w₂ := w₂) (w₃ := w₃) (N₁ := N₁) (M := M) hB he
  have hA := card_cong_lower (by omega : 64 ≤ b) S
  exact final_arith hbR (Nat.cast_nonneg _) hinv hq hA

/-- **L1 through his definitions**: `conj10` with `powTwoFamily` replaced by the even bases with
`b mod 5 ≠ 1` -/
theorem conj10_even : ∃ c : ℝ, 0 < c ∧ ∃ B : ℕ, ∀ b : ℕ, 2 ∣ b → b % 5 ≠ 1 → B ≤ b →
    c * (Niceness.A b).card / Real.sqrt b
      ≤ ((Niceness.A b).filter (fun n => Niceness.lowHalfCount b n = b / 2)).card := by
  refine ⟨1 / 8, by norm_num, 2 ^ 80000, ?_⟩
  intro b he h5 hB
  have hb' := b_geE hB
  have hb64 : 64 ≤ b := by omega
  have hb2 : 2 ≤ b := by omega
  obtain ⟨N₁, M, S, hI, hlen⟩ := I_structure hb64 h5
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
  have hmain := main10_even hB he S
  have hsq : 0 < Real.sqrt (b : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast (by omega : 0 < b))
  calc 1 / 8 * (((range M).filter (Cong b N₁)).card : ℝ) / Real.sqrt (b : ℝ)
      = (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt (b : ℝ)) := by
        field_simp
    _ ≤ _ := hmain

end Ladder
