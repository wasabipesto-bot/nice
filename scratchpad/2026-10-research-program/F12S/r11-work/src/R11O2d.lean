import R11O2c

/-!
# Round 11, leg L14, part d (`R11O2d`): EB §1.2's table in exact rationals

`C(q, t) = Σ_j w_j·β_j(q, t)` with EB's per-frequency bound `β` (`l14_β`); decreasing in `t`. The sums at the left
end of each row and at the thresholds, and the row data: `(q, t, J, V₁ + 1)` =
`(1, ≤ 69, 6, 100)`, `(1, 71–175, 4, 35)`, `(3, ≤ 107, 4, 53)`, `(3, 109–173, 4, 22)`, `(5, ≤ 147, 4, 30)`,
`(7, ≤ 157, 4, 21)`; above the rows and for `q ≥ 9`, `C < .142` (the median bound suffices). Each row closes:
`.4866·.357 + (1.13·72.34/B² + tails(J))·C + 2·10⁻⁶ < (1 − .007234)/4`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness WeylTop

lemma l14_wtab_nonneg (k : ℕ) : 0 ≤ ((wtab k : ℚ) : ℝ) := by
  have h : ∀ i, (0 : ℚ) ≤ ([999 / 1000, 988 / 1000, 960 / 1000, 910 / 1000, 835 / 1000, 738 / 1000, 624 / 1000,
      501 / 1000, 377 / 1000, 263 / 1000, 166 / 1000, 91 / 1000, 41 / 1000, 13 / 1000, 2 / 1000] : List ℚ).getD i 0 := by
    intro i
    rcases Nat.lt_or_ge i 15 with hi | hi
    · interval_cases i <;> norm_num
    · rw [List.getD_eq_default _ _ (by simpa using hi)]
  exact_mod_cast h (k - 1)

/-- `C(q, t) ≤ C(q, t₀)` for `t ≥ t₀` -/
lemma l14_Cmono (q : ℕ) {t t0 : ℝ} (ht0 : 0 < t0) (ht : t0 ≤ t) :
    ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β q t (n + 1) ≤
      ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β q t0 (n + 1) :=
  sum_le_sum (fun n _ => mul_le_mul_of_nonneg_left (l14_β_mono q ht0 ht (n + 1) (by omega)) (l14_wtab_nonneg _))

macro "l14_num" : tactic =>
  `(tactic| (simp only [Finset.sum_range_succ, Finset.sum_range_zero]; norm_num [l14_β, l14_act, l14_cr, wtab, min_def]))

lemma l14_C1a : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 1 1 (n + 1) ≤ 313 / 100 := by l14_num
lemma l14_C1b : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 1 71 (n + 1) ≤ 54 / 100 := by l14_num
lemma l14_C1c : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 1 177 (n + 1) ≤ 142 / 1000 := by l14_num
lemma l14_C3a : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 3 1 (n + 1) ≤ 91 / 100 := by l14_num
lemma l14_C3b : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 3 109 (n + 1) ≤ 177 / 1000 := by l14_num
lemma l14_C3c : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 3 175 (n + 1) ≤ 142 / 1000 := by l14_num
lemma l14_C5a : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 5 1 (n + 1) ≤ 429 / 1000 := by l14_num
lemma l14_C5c : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 5 149 (n + 1) ≤ 142 / 1000 := by l14_num
lemma l14_C7a : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 7 1 (n + 1) ≤ 228 / 1000 := by l14_num
lemma l14_C7c : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 7 159 (n + 1) ≤ 142 / 1000 := by l14_num
lemma l14_C9 : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 9 1 (n + 1) ≤ 142 / 1000 := by l14_num
lemma l14_C11 : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 11 1 (n + 1) ≤ 142 / 1000 := by l14_num
lemma l14_C13 : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 13 1 (n + 1) ≤ 142 / 1000 := by l14_num
lemma l14_C15 : ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β 15 1 (n + 1) ≤ 142 / 1000 := by l14_num

/-- the row closure -/
def l14_RowOK (q tN : ℕ) (C : ℝ) (J tm B : ℕ) : Prop :=
  4 ≤ J ∧ J ≤ 6 ∧ tN ≤ tm ∧ 1 ≤ B ∧ B ≤ 100 ∧
    (q : ℤ) ^ 2 * ((B : ℤ) - 1) ^ 3 + (J : ℤ) ^ 3 * (tm : ℤ) ^ 2 < 2000000 ∧ 0 ≤ C ∧
    4866 / 10000 * (357 / 1000) + (113 / 100 * (7234 / 100 / (B : ℝ) ^ 2) + l14_tl J) * C + 2 / 1000000 <
      2481915 / 10000000

/-- EB §1.2's table: either the median bound suffices, or `(q, t)` lies in a row that closes -/
lemma l14_rows {q tN : ℕ} (hq : Odd q) (hq15 : q ≤ 15) (ht1 : 1 ≤ tN) (hto : tN % 2 = 1) :
    (∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β q tN (n + 1) ≤ 142 / 1000) ∨
    ∃ (J tm B : ℕ) (C : ℝ), l14_RowOK q tN C J tm B ∧
      ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β q tN (n + 1) ≤ C := by
  have hS : ∀ t0 : ℕ, 1 ≤ t0 → t0 ≤ tN →
      ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β q tN (n + 1) ≤
        ∑ n ∈ range 15, ((wtab (n + 1) : ℚ) : ℝ) * l14_β q t0 (n + 1) := by
    intro t0 h1 h2
    exact l14_Cmono q (by exact_mod_cast (show 0 < t0 by omega)) (by exact_mod_cast h2)
  have hqv : q = 1 ∨ q = 3 ∨ q = 5 ∨ q = 7 ∨ q = 9 ∨ q = 11 ∨ q = 13 ∨ q = 15 := by
    obtain ⟨k, hk⟩ := hq; omega
  rcases hqv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · rcases (by omega : tN ≤ 69 ∨ (71 ≤ tN ∧ tN ≤ 175) ∨ 177 ≤ tN) with h | h | h
    · right
      refine ⟨6, 69, 100, 313 / 100, ⟨by norm_num, by norm_num, h, by norm_num, by norm_num, by norm_num,
        by norm_num, by norm_num [l14_tl]⟩, ?_⟩
      have := hS 1 le_rfl ht1; push_cast at this; exact this.trans l14_C1a
    · right
      refine ⟨4, 175, 35, 54 / 100, ⟨by norm_num, by norm_num, h.2, by norm_num, by norm_num, by norm_num,
        by norm_num, by norm_num [l14_tl]⟩, ?_⟩
      have := hS 71 (by norm_num) h.1; push_cast at this; exact this.trans l14_C1b
    · left
      have := hS 177 (by norm_num) h; push_cast at this; exact this.trans l14_C1c
  · rcases (by omega : tN ≤ 107 ∨ (109 ≤ tN ∧ tN ≤ 173) ∨ 175 ≤ tN) with h | h | h
    · right
      refine ⟨4, 107, 53, 91 / 100, ⟨by norm_num, by norm_num, h, by norm_num, by norm_num, by norm_num,
        by norm_num, by norm_num [l14_tl]⟩, ?_⟩
      have := hS 1 le_rfl ht1; push_cast at this; exact this.trans l14_C3a
    · right
      refine ⟨4, 173, 22, 177 / 1000, ⟨by norm_num, by norm_num, h.2, by norm_num, by norm_num, by norm_num,
        by norm_num, by norm_num [l14_tl]⟩, ?_⟩
      have := hS 109 (by norm_num) h.1; push_cast at this; exact this.trans l14_C3b
    · left
      have := hS 175 (by norm_num) h; push_cast at this; exact this.trans l14_C3c
  · rcases (by omega : tN ≤ 147 ∨ 149 ≤ tN) with h | h
    · right
      refine ⟨4, 147, 30, 429 / 1000, ⟨by norm_num, by norm_num, h, by norm_num, by norm_num, by norm_num,
        by norm_num, by norm_num [l14_tl]⟩, ?_⟩
      have := hS 1 le_rfl ht1; push_cast at this; exact this.trans l14_C5a
    · left
      have := hS 149 (by norm_num) h; push_cast at this; exact this.trans l14_C5c
  · rcases (by omega : tN ≤ 157 ∨ 159 ≤ tN) with h | h
    · right
      refine ⟨4, 157, 21, 228 / 1000, ⟨by norm_num, by norm_num, h, by norm_num, by norm_num, by norm_num,
        by norm_num, by norm_num [l14_tl]⟩, ?_⟩
      have := hS 1 le_rfl ht1; push_cast at this; exact this.trans l14_C7a
    · left
      have := hS 159 (by norm_num) h; push_cast at this; exact this.trans l14_C7c
  · left; have := hS 1 le_rfl ht1; push_cast at this; exact this.trans l14_C9
  · left; have := hS 1 le_rfl ht1; push_cast at this; exact this.trans l14_C11
  · left; have := hS 1 le_rfl ht1; push_cast at this; exact this.trans l14_C13
  · left; have := hS 1 le_rfl ht1; push_cast at this; exact this.trans l14_C15

end F12S.R11
