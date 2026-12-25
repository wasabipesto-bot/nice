import R14Defs

/-!
# Round 14, leg A2 (`R14A2Cost`): TD §4.1: the three costs

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

lemma a2_q8 : ukq14 8 = 626 / 10000 := by rfl
lemma a2_q9 : ukq14 9 = 442 / 10000 := by rfl
lemma a2_q10 : ukq14 10 = 31251 / 1000000 := by rfl
lemma a2_q11 : ukq14 11 = 221 / 10000 := by rfl
lemma a2_q12 : ukq14 12 = 15626 / 1000000 := by rfl
lemma a2_q13 : ukq14 13 = 11049 / 1000000 := by rfl
lemma a2_q14 : ukq14 14 = 7813 / 1000000 := by rfl
lemma a2_q15 : ukq14 15 = 5526 / 1000000 := by rfl
lemma a2_q16 : ukq14 16 = 3911 / 1000000 := by rfl
lemma a2_q17 : ukq14 17 = 2773 / 1000000 := by rfl

lemma a2_u8 : uk14 8 = 626 / 10000 := by rw [uk14, a2_q8]; push_cast; ring
lemma a2_u9 : uk14 9 = 442 / 10000 := by rw [uk14, a2_q9]; push_cast; ring
lemma a2_u10 : uk14 10 = 31251 / 1000000 := by rw [uk14, a2_q10]; push_cast; ring
lemma a2_u11 : uk14 11 = 221 / 10000 := by rw [uk14, a2_q11]; push_cast; ring
lemma a2_u12 : uk14 12 = 15626 / 1000000 := by rw [uk14, a2_q12]; push_cast; ring
lemma a2_u13 : uk14 13 = 11049 / 1000000 := by rw [uk14, a2_q13]; push_cast; ring
lemma a2_u14 : uk14 14 = 7813 / 1000000 := by rw [uk14, a2_q14]; push_cast; ring
lemma a2_u15 : uk14 15 = 5526 / 1000000 := by rw [uk14, a2_q15]; push_cast; ring
lemma a2_u16 : uk14 16 = 3911 / 1000000 := by rw [uk14, a2_q16]; push_cast; ring
lemma a2_u17 : uk14 17 = 2773 / 1000000 := by rw [uk14, a2_q17]; push_cast; ring

/-- the table decreases on `8 ≤ k ≤ 17` -/
lemma a2_uk_mono : ∀ k, 8 ≤ k → k ≤ 16 → uk14 (k + 1) ≤ uk14 k := by
  intro k h1 h2
  interval_cases k <;>
    norm_num [a2_u8, a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17]

/-- the table is positive on `8 ≤ k ≤ 17` -/
lemma a2_uk_nonneg : ∀ k, 8 ≤ k → k ≤ 17 → 0 ≤ uk14 k := by
  intro k h1 h2
  interval_cases k <;>
    norm_num [a2_u8, a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17]

/-- the exact evaluation at the worst case, one row at a time -/
lemma a2_num {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 3) :
    ∑ k ∈ Finset.Icc (kfst14 d) (klst14 d),
        (uk14 k - uk14 (k + 1)) *
          (2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) * (1 + 1 / 25165824) +
            (Kg14 d : ℝ) * 2 ^ k * ((1 + 1 / 25165824) / (4199 / 100000 * 25165824)))) +
      uk14 (klst14 d + 1) * (2 * ((1 + 1 / 25165824) * (100000 / 4199))) + 8 / (25165824 : ℝ) ^ 3 < 1 / 2 := by
  rcases hd with rfl | rfl | rfl
  · rw [show kfst14 1 = 9 by rfl, show klst14 1 = 14 by rfl,
      show Finset.Icc 9 14 = ({9, 10, 11, 12, 13, 14} : Finset ℕ) by rfl]
    norm_num [Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton, Finset.sum_singleton,
      show gd14 1 = 1 by rfl, show cg 1 = 3 by rfl, show Kg14 1 = 3 by rfl,
      a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15]
  · rw [show kfst14 8 = 9 by rfl, show klst14 8 = 16 by rfl,
      show Finset.Icc 9 16 = ({9, 10, 11, 12, 13, 14, 15, 16} : Finset ℕ) by rfl]
    norm_num [Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton, Finset.sum_singleton,
      show gd14 8 = 4 by rfl, show cg 4 = 1 by rfl, show Kg14 8 = 24 by rfl,
      a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17]
  · rw [show kfst14 3 = 8 by rfl, show klst14 3 = 16 by rfl,
      show Finset.Icc 8 16 = ({8, 9, 10, 11, 12, 13, 14, 15, 16} : Finset ℕ) by rfl]
    norm_num [Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton, Finset.sum_singleton,
      show gd14 3 = 3 by rfl, show cg 3 = 1 by rfl, show Kg14 3 = 3 by rfl,
      a2_u8, a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17]

lemma a2_kfst {d : ℕ} : 8 ≤ kfst14 d := by unfold kfst14; split_ifs <;> omega
lemma a2_klst {d : ℕ} : klst14 d ≤ 16 := by unfold klst14; split_ifs <;> omega

/-- A2 `cost14` (TD §4.1, "the three costs"; exact rationals in `F12S/design14-work/chain14.py`, A): without
the two terms `−1/2` of the text the costs are `.49716`, `.47438`, `.49243` (the text, with them: `.476`, `.453`,
`.462`). The margin of the row `d = 1` is `.0028`: no slack may be given away. Sign conditions:
`m ≥ 3·2^23 > 0`, `T ≥ .04199·m > 0` -/
theorem cost14 {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 3) {m T : ℝ} (hm : 3 * 2 ^ 23 ≤ m)
    (hT : 4199 / 100000 * m ≤ T) :
    ∑ k ∈ Finset.Icc (kfst14 d) (klst14 d),
        (uk14 k - uk14 (k + 1)) *
          (2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) + (Kg14 d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) +
      uk14 (klst14 d + 1) * (2 * (m + 1) / T) + 8 / (m + 1) ^ 3 < 1 / 2 := by
  have hm' : (25165824 : ℝ) ≤ m := by norm_num at hm; exact hm
  have hm0 : (0 : ℝ) < m := by linarith
  have hT0 : (0 : ℝ) < T := by linarith
  have ha : (m + 1) / m ≤ 1 + 1 / 25165824 := by
    rw [div_le_iff₀ hm0]; linarith
  have hb : (m + 1) / m / T ≤ (1 + 1 / 25165824) / (4199 / 100000 * 25165824) := by
    rw [div_div, div_le_div_iff₀ (by positivity) (by norm_num)]
    have h1 : m * (4199 / 100000 * m) ≤ m * T := mul_le_mul_of_nonneg_left hT hm0.le
    have h2 : 25165824 * m ≤ m * m := mul_le_mul_of_nonneg_right hm' hm0.le
    nlinarith
  have hc : (m + 1) / T ≤ (1 + 1 / 25165824) * (100000 / 4199) := by
    rw [div_le_iff₀ hT0]; nlinarith
  have he : 8 / (m + 1) ^ 3 ≤ 8 / (25165824 : ℝ) ^ 3 := by
    apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
    exact pow_le_pow_left₀ (by norm_num) (by linarith) 3
  have hsum : ∑ k ∈ Finset.Icc (kfst14 d) (klst14 d),
        (uk14 k - uk14 (k + 1)) *
          (2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) + (Kg14 d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) ≤
      ∑ k ∈ Finset.Icc (kfst14 d) (klst14 d),
        (uk14 k - uk14 (k + 1)) *
          (2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) * (1 + 1 / 25165824) +
            (Kg14 d : ℝ) * 2 ^ k * ((1 + 1 / 25165824) / (4199 / 100000 * 25165824)))) := by
    apply Finset.sum_le_sum
    intro k hk
    rw [Finset.mem_Icc] at hk
    have hk1 : 8 ≤ k := le_trans a2_kfst hk.1
    have hk2 : k ≤ 16 := le_trans hk.2 a2_klst
    apply mul_le_mul_of_nonneg_left _ (by linarith [a2_uk_mono k hk1 hk2])
    have e : 2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) + (Kg14 d : ℝ) * 2 ^ k / T) * ((m + 1) / m) =
        2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) * ((m + 1) / m) + (Kg14 d : ℝ) * 2 ^ k * ((m + 1) / m / T)) := by
      ring
    rw [e]
    have hc0 : 0 ≤ (cg (gd14 d) : ℝ) := by positivity
    have hg0 : 0 ≤ (gd14 d : ℝ) := by positivity
    have hK0 : 0 ≤ (Kg14 d : ℝ) * 2 ^ k := by positivity
    have := mul_le_mul_of_nonneg_left ha hg0
    have := mul_le_mul_of_nonneg_left hb hK0
    have h2c : 0 ≤ 2 * (cg (gd14 d) : ℝ) := by positivity
    apply mul_le_mul_of_nonneg_left _ h2c
    linarith
  have hL : 0 ≤ uk14 (klst14 d + 1) := a2_uk_nonneg _ (by unfold klst14; split_ifs <;> omega)
    (by have := @a2_klst d; omega)
  have hlast : uk14 (klst14 d + 1) * (2 * (m + 1) / T) ≤
      uk14 (klst14 d + 1) * (2 * ((1 + 1 / 25165824) * (100000 / 4199))) := by
    apply mul_le_mul_of_nonneg_left _ hL
    rw [mul_div_assoc]; linarith
  have hn := a2_num hd
  linarith

end F12S.R14
