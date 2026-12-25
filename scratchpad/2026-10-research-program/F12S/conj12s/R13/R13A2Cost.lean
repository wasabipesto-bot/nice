import R13Defs

/-!
# Round 13, leg A2: `cost13` (NB §2, the three costs) (`R13A2Cost`)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof
of conjecture 12. The statement is the frozen one of `sketch/round13/R13Layer.lean`, verbatim.

Proof: every term decreases in `m` and in `T`, so each atom is bounded at the worst case `m₀ = 9·2^21`,
`T = .04439·m`: `(m+1)/m ≤ 1 + 1/m₀`, `(m+1)/(m·T) ≤ (1 + 1/m₀)/(.04439·m₀)`, `(m+1)/T ≤ (1 + 1/m₀)/.04439`,
`8/(m+1)³ ≤ 8/m₀³`; the coefficients `u_k − u_{k+1}` are `≥ 0` (`a2_uk_mono`). What is left is one exact rational
evaluation per row (`a2_num`): `.488275`, `.486394`, `.458925` against `1/2` (`design13-work/chain13.py`).
Helpers carry the prefix `a2_`; `a2_uk_mono` and `a2_uk_nonneg` are also used by A4.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

lemma a2_q9 : ukq 9 = 442 / 10000 := by rfl
lemma a2_q10 : ukq 10 = 31251 / 1000000 := by rfl
lemma a2_q11 : ukq 11 = 221 / 10000 := by rfl
lemma a2_q12 : ukq 12 = 15626 / 1000000 := by rfl
lemma a2_q13 : ukq 13 = 11049 / 1000000 := by rfl
lemma a2_q14 : ukq 14 = 7814 / 1000000 := by rfl
lemma a2_q15 : ukq 15 = 5527 / 1000000 := by rfl
lemma a2_q16 : ukq 16 = 3913 / 1000000 := by rfl
lemma a2_q17 : ukq 17 = 2780 / 1000000 := by rfl
lemma a2_q18 : ukq 18 = 2001 / 1000000 := by rfl

lemma a2_u9 : uk 9 = 442 / 10000 := by rw [uk, a2_q9]; push_cast; ring
lemma a2_u10 : uk 10 = 31251 / 1000000 := by rw [uk, a2_q10]; push_cast; ring
lemma a2_u11 : uk 11 = 221 / 10000 := by rw [uk, a2_q11]; push_cast; ring
lemma a2_u12 : uk 12 = 15626 / 1000000 := by rw [uk, a2_q12]; push_cast; ring
lemma a2_u13 : uk 13 = 11049 / 1000000 := by rw [uk, a2_q13]; push_cast; ring
lemma a2_u14 : uk 14 = 7814 / 1000000 := by rw [uk, a2_q14]; push_cast; ring
lemma a2_u15 : uk 15 = 5527 / 1000000 := by rw [uk, a2_q15]; push_cast; ring
lemma a2_u16 : uk 16 = 3913 / 1000000 := by rw [uk, a2_q16]; push_cast; ring
lemma a2_u17 : uk 17 = 2780 / 1000000 := by rw [uk, a2_q17]; push_cast; ring
lemma a2_u18 : uk 18 = 2001 / 1000000 := by rw [uk, a2_q18]; push_cast; ring

/-- the table decreases on `9 ≤ k ≤ 18` -/
lemma a2_uk_mono : ∀ k, 9 ≤ k → k ≤ 17 → uk (k + 1) ≤ uk k := by
  intro k h1 h2
  interval_cases k <;>
    norm_num [a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17, a2_u18]

/-- the table is positive on `9 ≤ k ≤ 18` -/
lemma a2_uk_nonneg : ∀ k, 9 ≤ k → k ≤ 18 → 0 ≤ uk k := by
  intro k h1 h2
  interval_cases k <;>
    norm_num [a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17, a2_u18]

/-- the exact evaluation at the worst case, one row at a time -/
lemma a2_num {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) :
    ∑ k ∈ Finset.Icc (kfst d) (klst d),
        (uk k - uk (k + 1)) *
          (2 * (cg (gd d) : ℝ) * ((gd d : ℝ) * (1 + 1 / 18874368) +
            (Kgrid d : ℝ) * 2 ^ k * ((1 + 1 / 18874368) / (4439 / 100000 * 18874368)))) +
      uk (klst d + 1) * (2 * ((1 + 1 / 18874368) * (100000 / 4439))) + 8 / (18874368 : ℝ) ^ 3 < 1 / 2 := by
  rcases hd with rfl | rfl | rfl
  · rw [show kfst 1 = 9 by rfl, show klst 1 = 14 by rfl,
      show Finset.Icc 9 14 = ({9, 10, 11, 12, 13, 14} : Finset ℕ) by rfl]
    norm_num [Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton, Finset.sum_singleton,
      show gd 1 = 1 by rfl, show cg 1 = 3 by rfl, show Kgrid 1 = 9 by rfl,
      a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15]
  · rw [show kfst 8 = 9 by rfl, show klst 8 = 17 by rfl,
      show Finset.Icc 9 17 = ({9, 10, 11, 12, 13, 14, 15, 16, 17} : Finset ℕ) by rfl]
    norm_num [Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton, Finset.sum_singleton,
      show gd 8 = 4 by rfl, show cg 4 = 1 by rfl, show Kgrid 8 = 72 by rfl,
      a2_u9, a2_u10, a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17, a2_u18]
  · rw [show kfst 9 = 11 by rfl, show klst 9 = 17 by rfl,
      show Finset.Icc 11 17 = ({11, 12, 13, 14, 15, 16, 17} : Finset ℕ) by rfl]
    norm_num [Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton, Finset.sum_singleton,
      show gd 9 = 9 by rfl, show cg 9 = 1 by rfl, show Kgrid 9 = 9 by rfl,
      a2_u11, a2_u12, a2_u13, a2_u14, a2_u15, a2_u16, a2_u17, a2_u18]

lemma a2_kfst {d : ℕ} : 9 ≤ kfst d := by unfold kfst; split_ifs <;> omega
lemma a2_klst {d : ℕ} : klst d ≤ 17 := by unfold klst; split_ifs <;> omega

/-- A2 `cost13` (NB §2, the three costs; exact rationals in `F12S/design13-work/chain13.py`): without the two
terms `−1/2` of the text the costs are `.4883`, `.4864`, `.4590`. Sign conditions: `m ≥ 9·2^21 > 0`,
`T ≥ .04439·m > 0` -/
theorem cost13 {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) {m T : ℝ} (hm : 9 * 2 ^ 21 ≤ m)
    (hT : 4439 / 100000 * m ≤ T) :
    ∑ k ∈ Finset.Icc (kfst d) (klst d),
        (uk k - uk (k + 1)) *
          (2 * (cg (gd d) : ℝ) * ((gd d : ℝ) + (Kgrid d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) +
      uk (klst d + 1) * (2 * (m + 1) / T) + 8 / (m + 1) ^ 3 < 1 / 2 := by
  have hm' : (18874368 : ℝ) ≤ m := by norm_num at hm; exact hm
  have hm0 : (0 : ℝ) < m := by linarith
  have hT0 : (0 : ℝ) < T := by linarith
  have ha : (m + 1) / m ≤ 1 + 1 / 18874368 := by
    rw [div_le_iff₀ hm0]; linarith
  have hb : (m + 1) / m / T ≤ (1 + 1 / 18874368) / (4439 / 100000 * 18874368) := by
    rw [div_div, div_le_div_iff₀ (by positivity) (by norm_num)]
    have h1 : m * (4439 / 100000 * m) ≤ m * T := mul_le_mul_of_nonneg_left hT hm0.le
    have h2 : 18874368 * m ≤ m * m := mul_le_mul_of_nonneg_right hm' hm0.le
    nlinarith
  have hc : (m + 1) / T ≤ (1 + 1 / 18874368) * (100000 / 4439) := by
    rw [div_le_iff₀ hT0]; nlinarith
  have he : 8 / (m + 1) ^ 3 ≤ 8 / (18874368 : ℝ) ^ 3 := by
    apply div_le_div_of_nonneg_left (by norm_num) (by positivity)
    exact pow_le_pow_left₀ (by norm_num) (by linarith) 3
  have hsum : ∑ k ∈ Finset.Icc (kfst d) (klst d),
        (uk k - uk (k + 1)) *
          (2 * (cg (gd d) : ℝ) * ((gd d : ℝ) + (Kgrid d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) ≤
      ∑ k ∈ Finset.Icc (kfst d) (klst d),
        (uk k - uk (k + 1)) *
          (2 * (cg (gd d) : ℝ) * ((gd d : ℝ) * (1 + 1 / 18874368) +
            (Kgrid d : ℝ) * 2 ^ k * ((1 + 1 / 18874368) / (4439 / 100000 * 18874368)))) := by
    apply Finset.sum_le_sum
    intro k hk
    rw [Finset.mem_Icc] at hk
    have hk1 : 9 ≤ k := le_trans a2_kfst hk.1
    have hk2 : k ≤ 17 := le_trans hk.2 a2_klst
    apply mul_le_mul_of_nonneg_left _ (by linarith [a2_uk_mono k hk1 hk2])
    have e : 2 * (cg (gd d) : ℝ) * ((gd d : ℝ) + (Kgrid d : ℝ) * 2 ^ k / T) * ((m + 1) / m) =
        2 * (cg (gd d) : ℝ) * ((gd d : ℝ) * ((m + 1) / m) + (Kgrid d : ℝ) * 2 ^ k * ((m + 1) / m / T)) := by
      ring
    rw [e]
    have hc0 : 0 ≤ (cg (gd d) : ℝ) := by positivity
    have hg0 : 0 ≤ (gd d : ℝ) := by positivity
    have hK0 : 0 ≤ (Kgrid d : ℝ) * 2 ^ k := by positivity
    have := mul_le_mul_of_nonneg_left ha hg0
    have := mul_le_mul_of_nonneg_left hb hK0
    have h2c : 0 ≤ 2 * (cg (gd d) : ℝ) := by positivity
    apply mul_le_mul_of_nonneg_left _ h2c
    linarith
  have hL : 0 ≤ uk (klst d + 1) := a2_uk_nonneg _ (by unfold klst; split_ifs <;> omega)
    (by have := @a2_klst d; omega)
  have hlast : uk (klst d + 1) * (2 * (m + 1) / T) ≤
      uk (klst d + 1) * (2 * ((1 + 1 / 18874368) * (100000 / 4439))) := by
    apply mul_le_mul_of_nonneg_left _ hL
    rw [mul_div_assoc]; linarith
  have hn := a2_num hd
  linarith

end F12S.R13
