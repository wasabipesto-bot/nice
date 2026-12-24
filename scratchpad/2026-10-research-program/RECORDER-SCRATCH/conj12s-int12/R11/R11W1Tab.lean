import R11Defs

/-!
# Round 11, leg L2: W1 `wtab_bound` (EB §1, the table of the weights `w_j`)

`2W(jP/b) ≤ w_j` for `j = 1, …, 15`, `b = 8P + 1`, `P ≥ 2·10⁶`, with `W = Fmin` of round 10.
Route: `t = jP/b ∈ [j/8 − 10⁻⁶, j/8]`, so `W(t) = (2 − t + sin(πt)/π)/4`, and `|sin(πt) − sin(πj/8)| ≤ π(j/8 − t)`
gives `2W(t) ≤ (2 − j/8 + 2·10⁻⁶ + sin(πj/8)/π)/2`. The sixteen values `sin(πj/8)` are `0`, `±1`, `±√2/2`,
`±sin(π/8)`, `±cos(π/8)` (Mathlib's closed forms), bounded in exact rationals; `3.141592 < π < 3.141593`.
The smallest margin is at `j = 12`: `.0908461 ≤ .091`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

lemma l2_sqrt2 : (1414213 / 1000000 : ℝ) ≤ √2 ∧ √2 ≤ 1414214 / 1000000 := by
  have h0 : 0 ≤ √2 := Real.sqrt_nonneg 2
  have h2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  constructor <;> nlinarith

lemma l2_s8 : (382683 / 1000000 : ℝ) ≤ Real.sin (π / 8) ∧ Real.sin (π / 8) ≤ 382684 / 1000000 := by
  obtain ⟨a, b⟩ := l2_sqrt2
  have h2 : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hpos : 0 ≤ 2 - √2 := by linarith
  have hs : Real.sin (π / 8) ^ 2 = (2 - √2) / 4 := by
    rw [Real.sin_pi_div_eight, div_pow, Real.sq_sqrt hpos]; norm_num
  have h0 : 0 ≤ Real.sin (π / 8) := by
    rw [Real.sin_pi_div_eight]; positivity
  constructor <;> nlinarith

lemma l2_c8 : (923879 / 1000000 : ℝ) ≤ Real.cos (π / 8) ∧ Real.cos (π / 8) ≤ 923880 / 1000000 := by
  obtain ⟨a, b⟩ := l2_sqrt2
  have hpos : 0 ≤ 2 + √2 := by linarith
  have hs : Real.cos (π / 8) ^ 2 = (2 + √2) / 4 := by
    rw [Real.cos_pi_div_eight, div_pow, Real.sq_sqrt hpos]; norm_num
  have h0 : 0 ≤ Real.cos (π / 8) := by
    rw [Real.cos_pi_div_eight]; positivity
  constructor <;> nlinarith

lemma l2_r2 : (7071065 / 10000000 : ℝ) ≤ √2 / 2 ∧ √2 / 2 ≤ 707107 / 1000000 := by
  obtain ⟨a, b⟩ := l2_sqrt2
  constructor <;> linarith

/-- the Lipschitz step: `2W(jP/b) ≤ (2 − j/8 + 2·10⁻⁶ + sin(πj/8)/π)/2` -/
lemma l2_core {P : ℕ} (hP2 : 2000000 ≤ P) {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 15) :
    2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) ≤
      (2 - (j : ℝ) / 8 + 2 / 10 ^ 6 + Real.sin (π * ((j : ℝ) / 8)) / π) / 2 := by
  have hP : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hj1' : (1 : ℝ) ≤ j := by exact_mod_cast hj1
  have hj' : (j : ℝ) ≤ 15 := by exact_mod_cast hj
  have hb : (0 : ℝ) < 8 * (P : ℝ) + 1 := by linarith
  set t : ℝ := (j : ℝ) * P / (8 * (P : ℝ) + 1) with ht
  have ht0 : 0 ≤ t := by rw [ht]; positivity
  -- `j/8 − t = j/(8b)`
  have hd : (j : ℝ) / 8 - t = (j : ℝ) / (8 * (8 * (P : ℝ) + 1)) := by
    rw [ht]; field_simp; ring
  have hd0 : 0 ≤ (j : ℝ) / 8 - t := by rw [hd]; positivity
  have hd1 : (j : ℝ) / 8 - t ≤ 1 / 10 ^ 6 := by
    rw [hd, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have ht2 : t ≤ 2 := by linarith
  have hF : Fmin t = (2 - t + Real.sin (π * t) / π) / 4 := by
    unfold Fmin; rw [abs_of_nonneg ht0, if_pos ht2]
  have hsin : Real.sin (π * t) ≤ Real.sin (π * ((j : ℝ) / 8)) + π * ((j : ℝ) / 8 - t) := by
    have h := Real.abs_sin_sub_sin_le (π * t) (π * ((j : ℝ) / 8))
    have e : |π * t - π * ((j : ℝ) / 8)| = π * ((j : ℝ) / 8 - t) := by
      rw [show π * t - π * ((j : ℝ) / 8) = -(π * ((j : ℝ) / 8 - t)) by ring, abs_neg,
        abs_of_nonneg (mul_nonneg Real.pi_pos.le hd0)]
    rw [e] at h
    linarith [le_abs_self (Real.sin (π * t) - Real.sin (π * ((j : ℝ) / 8)))]
  have hdiv : Real.sin (π * t) / π ≤ Real.sin (π * ((j : ℝ) / 8)) / π + ((j : ℝ) / 8 - t) := by
    have hπ := Real.pi_pos
    rw [div_le_iff₀ hπ, add_mul, div_mul_cancel₀ _ hπ.ne']
    linarith
  rw [hF]
  linarith

lemma l2_fin {P : ℕ} (hP2 : 2000000 ≤ P) {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 15) (σ w : ℝ)
    (hσ : Real.sin (π * ((j : ℝ) / 8)) / π ≤ σ)
    (hw : (2 - (j : ℝ) / 8 + 2 / 10 ^ 6 + σ) / 2 ≤ w) :
    2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) ≤ w := by
  have := l2_core hP2 hj1 hj
  linarith

lemma l2_divp {x σ : ℝ} (h0 : 0 ≤ σ) (hx : x ≤ σ) : x / π ≤ σ / (3141592 / 1000000) := by
  have hπ := Real.pi_gt_d6
  have hπ0 : (0 : ℝ) < π := Real.pi_pos
  calc x / π ≤ σ / π := div_le_div_of_nonneg_right hx hπ0.le
    _ ≤ σ / (3141592 / 1000000) := div_le_div_of_nonneg_left h0 (by norm_num) (by linarith)

lemma l2_divn {x σ : ℝ} (h0 : σ ≤ 0) (hx : x ≤ σ) : x / π ≤ σ / (3141593 / 1000000) := by
  have hπ := Real.pi_lt_d6
  have hπ0 : (0 : ℝ) < π := Real.pi_pos
  have h1 : x / π ≤ σ / π := div_le_div_of_nonneg_right hx hπ0.le
  have h2 : σ / π ≤ σ / (3141593 / 1000000) := by
    rw [div_le_div_iff₀ hπ0 (by norm_num)]
    nlinarith
  linarith

/-! The sixteen angles `πj/8`. -/

theorem wtab_bound {P : ℕ} (hP2 : 2000000 ≤ P) {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 15) :
    2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) ≤ ((wtab j : ℚ) : ℝ) := by
  obtain ⟨s1, s2⟩ := l2_s8
  obtain ⟨c1, c2⟩ := l2_c8
  obtain ⟨r1, r2⟩ := l2_r2
  have hs1 : Real.sin (π / 4) = √2 / 2 := Real.sin_pi_div_four
  interval_cases j
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divp (σ := 382684 / 1000000) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((1 : ℕ) : ℝ) / 8) = π / 8 by push_cast; ring]; exact s2
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divp (σ := 707107 / 1000000) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((2 : ℕ) : ℝ) / 8) = π / 4 by push_cast; ring, hs1]; exact r2
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divp (σ := 923880 / 1000000) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((3 : ℕ) : ℝ) / 8) = π / 2 - π / 8 by push_cast; ring, Real.sin_pi_div_two_sub]; exact c2
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divp (σ := 1) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((4 : ℕ) : ℝ) / 8) = π / 2 by push_cast; ring, Real.sin_pi_div_two]
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divp (σ := 923880 / 1000000) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((5 : ℕ) : ℝ) / 8) = π / 8 + π / 2 by push_cast; ring, Real.sin_add_pi_div_two]; exact c2
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divp (σ := 707107 / 1000000) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((6 : ℕ) : ℝ) / 8) = π - π / 4 by push_cast; ring, Real.sin_pi_sub, hs1]; exact r2
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divp (σ := 382684 / 1000000) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((7 : ℕ) : ℝ) / 8) = π - π / 8 by push_cast; ring, Real.sin_pi_sub]; exact s2
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divp (σ := 0) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((8 : ℕ) : ℝ) / 8) = π by push_cast; ring, Real.sin_pi]
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divn (σ := -(382683 / 1000000)) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((9 : ℕ) : ℝ) / 8) = π / 8 + π by push_cast; ring, Real.sin_add_pi]; linarith
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divn (σ := -(7071065 / 10000000)) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((10 : ℕ) : ℝ) / 8) = π / 4 + π by push_cast; ring, Real.sin_add_pi, hs1]; linarith
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divn (σ := -(923879 / 1000000)) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((11 : ℕ) : ℝ) / 8) = (π / 2 - π / 8) + π by push_cast; ring, Real.sin_add_pi,
      Real.sin_pi_div_two_sub]; linarith
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divn (σ := -1) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((12 : ℕ) : ℝ) / 8) = π / 2 + π by push_cast; ring, Real.sin_add_pi, Real.sin_pi_div_two]
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divn (σ := -(923879 / 1000000)) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((13 : ℕ) : ℝ) / 8) = (π / 8 + π / 2) + π by push_cast; ring, Real.sin_add_pi,
      Real.sin_add_pi_div_two]; linarith
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divn (σ := -(7071065 / 10000000)) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((14 : ℕ) : ℝ) / 8) = (π - π / 4) + π by push_cast; ring, Real.sin_add_pi, Real.sin_pi_sub,
      hs1]; linarith
  · refine l2_fin hP2 (by norm_num) (by norm_num) _ _ (l2_divn (σ := -(382683 / 1000000)) (by norm_num) ?_)
      (by norm_num [wtab])
    rw [show π * (((15 : ℕ) : ℝ) / 8) = (π - π / 8) + π by push_cast; ring, Real.sin_add_pi,
      Real.sin_pi_sub]; linarith

end F12S.R11
