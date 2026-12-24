import R11W1Tab
import R10X4Sq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# Round 11, leg L17: E2 `rel_of_ineq` (EB §2 from (7) to the three bullets; §2.2's exclusions of `|t| = 16`, `Q = 8`)

(7) at `T = T8 P` (`.29968P ≤ T ≤ .3P`), with `2W(jP/b) ≤ w_j` (W1), error `≤ .127` and `P ∤ Z`:
- some `D_T(jZ/(8P)) ≥ .049`, since `.127 + 7.508·.049 < .5`; then `‖jZ/(8P)‖² ≤ (1000/49)/(3.14T)²` (`l17_near`),
  so `jZ = 8Pn + t₀`, `t₀² < 39²`; dividing out `gcd(n, j)` gives `QZ = 8Ph + t`, `1 ≤ Q ≤ 15`, `gcd(h, Q) = 1`,
  `0 < |t| ≤ 38` (`l17_rel`);
- every `D_j` is then bounded by `β_j` (`l17_beta`): `≤ 10⁻⁸` at `Q ∤ j` (`l17_D_tiny`: distance `≥ .06`),
  `≤ min(1, 72.3/(i²t²))` at `j = iQ` (`l17_D_mult`), and at `j = Q`, `|t| = 8` or `16`, `D_T(±1/P) ≤ .741`,
  `D_T(±2/P) ≤ .265` (`l17_D_first`, from `sin(.3π) = cos(π/5) < .80902` and `sin(πx) ≤ .96` on `[.59936, .6]`);
- the five rational sums `Σ_j w_j β_j` (`l17_numA` … `l17_numE`, by `decide +kernel`) then exclude `|t| ≥ 18`,
  `Q ≥ 10`, `Q = 8`, `|t| = 16` at even `Q`, and `Q = 9` at error `≤ .095`.
W1 (`wtab_bound`, leg L2) enters as the explicit hypothesis `l17_W1` (its frozen type) in `l17_main`, and is
discharged by the imported `wtab_bound` (L2 DONE) in `rel_of_ineq`.
Helpers carry the prefix `l17_`.
-/

namespace F12S.R11

open Real Finset F12S F12S.R10

set_option maxRecDepth 100000

/-- the frozen type of W1 `wtab_bound` (leg L2, builder 1) -/
abbrev l17_W1 : Prop := ∀ {P : ℕ}, 2000000 ≤ P → ∀ {j : ℕ}, 1 ≤ j → j ≤ 15 →
    2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) ≤ ((wtab j : ℚ) : ℝ)

/-! ## The rational bounds -/

/-- the bound `β_j` of `D_T(jZ/(8P))` for a relation `QZ = 8Ph + t`, `t² ≥ τ`, first active term `≤ d1` -/
def l17_beta (Q : ℕ) (τ d1 : ℚ) (j : ℕ) : ℚ :=
  if j % Q = 0 then (if j = Q then d1 else min 1 (723 / (10 * ((j / Q : ℕ) : ℚ) ^ 2 * τ))) else 1 / 10 ^ 8

/-- `Σ_j w_j β_j` -/
def l17_S (Q : ℕ) (τ d1 : ℚ) : ℚ := ∑ j ∈ Finset.Icc 1 15, wtab j * l17_beta Q τ d1 j

theorem l17_wsum : ∑ j ∈ Finset.Icc (1 : ℕ) 15, wtab j = 7508 / 1000 := by decide +kernel

/-- `|t| ≥ 18` -/
theorem l17_numA : ∀ Q ∈ Finset.Icc 1 15, l17_S Q 324 (min 1 (723 / (10 * 324))) < 373 / 1000 := by
  decide +kernel

/-- `Q ≥ 10` -/
theorem l17_numB : ∀ Q ∈ Finset.Icc 10 15, l17_S Q 1 1 < 373 / 1000 := by decide +kernel

/-- `Q = 9` at error `.095` -/
theorem l17_numC : l17_S 9 1 1 < 405 / 1000 := by decide +kernel

/-- `Q = 8`, `|t| = 8` or `16` -/
theorem l17_numD : l17_S 8 64 (741 / 1000) < 373 / 1000 ∧ l17_S 8 256 (265 / 1000) < 373 / 1000 := by
  decide +kernel

/-- `Q ∈ {2, 4, 6}`, `|t| = 16` -/
theorem l17_numE : l17_S 2 256 (265 / 1000) < 373 / 1000 ∧ l17_S 4 256 (265 / 1000) < 373 / 1000 ∧
    l17_S 6 256 (265 / 1000) < 373 / 1000 := by
  decide +kernel

/-! ## Scalar facts -/

theorem l17_Fmin_nonneg (t : ℝ) : 0 ≤ Fmin t := by
  unfold Fmin
  split_ifs with h
  · have hπ := Real.pi_pos
    have ht0 := abs_nonneg t
    have h1 : Real.sin (π * |t|) = - Real.sin (π * (2 - |t|)) := by
      rw [show π * (2 - |t|) = 2 * π - π * |t| by ring, Real.sin_two_pi_sub]
      ring
    have h2 : Real.sin (π * (2 - |t|)) ≤ π * (2 - |t|) := Real.sin_le (by nlinarith)
    have h3 : -(2 - |t|) ≤ Real.sin (π * |t|) / π := by
      rw [le_div_iff₀ hπ]
      nlinarith
    apply div_nonneg _ (by norm_num)
    linarith
  · exact le_refl _

theorem l17_DT_le {T : ℕ} (z : ℝ) (hs : Real.sin (π * z) ≠ 0) :
    DT T z ≤ 1 / ((T : ℝ) ^ 2 * Real.sin (π * z) ^ 2) := by
  unfold DT
  rw [if_neg hs, div_pow, mul_pow]
  gcongr
  exact Real.sin_sq_le_one _

theorem l17_sin_sq_shift (u : ℝ) (N : ℤ) : Real.sin (π * (u + N)) ^ 2 = Real.sin (π * u) ^ 2 := by
  have hc := Real.sin_sq_add_cos_sq ((N : ℝ) * π)
  rw [Real.sin_int_mul_pi] at hc
  rw [show π * (u + N) = π * u + (N : ℝ) * π by ring, Real.sin_add, Real.sin_int_mul_pi]
  linear_combination (Real.sin (π * u)) ^ 2 * hc

/-- `sin(πδ) ≥ 3.14δ` for `0 < δ ≤ 1/1000` -/
theorem l17_sin_small {δ : ℝ} (h0 : 0 < δ) (h1 : δ ≤ 1 / 1000) : 3.14 * δ ≤ Real.sin (π * δ) := by
  have hπ1 := Real.pi_gt_d4
  have hπ2 := Real.pi_lt_d2
  have hy0 : 0 < π * δ := by positivity
  have hcube := Real.sin_gt_sub_cube hy0
  have hyb : π * δ ≤ 0.00315 := by nlinarith
  have hy2 : 3.1415 * δ ≤ π * δ := by nlinarith
  have hsq : (π * δ) ^ 2 ≤ 0.00315 ^ 2 := pow_le_pow_left₀ hy0.le hyb 2
  have h3 : (π * δ) ^ 3 ≤ (π * δ) * 0.00315 ^ 2 := by
    have := mul_le_mul_of_nonneg_left hsq hy0.le
    have e : (π * δ) ^ 3 = (π * δ) * (π * δ) ^ 2 := by ring
    linarith
  norm_num at h3 hy2 ⊢
  nlinarith

/-- `sin(πw) ≥ .12` on `[.06, .94]` -/
theorem l17_sin_mid {w : ℝ} (h0 : 0.06 ≤ w) (h1 : w ≤ 0.94) : 0.12 ≤ Real.sin (π * w) := by
  have hπ := Real.pi_pos
  have hπ0 : π ≠ 0 := Real.pi_ne_zero
  rcases le_total w (1 / 2) with h | h
  · have hl := Real.mul_le_sin (x := π * w) (by positivity) (by nlinarith)
    have e : 2 / π * (π * w) = 2 * w := by field_simp
    linarith
  · have hs : Real.sin (π * w) = Real.sin (π * (1 - w)) := by
      rw [show π * (1 - w) = π - π * w by ring, Real.sin_pi_sub]
    have hl := Real.mul_le_sin (x := π * (1 - w)) (by nlinarith) (by nlinarith)
    have e : 2 / π * (π * (1 - w)) = 2 * (1 - w) := by field_simp
    linarith

/-- `sin(πx) ≤ .80902` on `[0, .3]` (`sin(.3π) = cos(π/5) = (1 + √5)/4`) -/
theorem l17_sin_03 {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 3 / 10) : Real.sin (π * x) ≤ 80902 / 100000 := by
  have hπ := Real.pi_pos
  have hmono : Real.sin (π * x) ≤ Real.sin (π / 2 - π / 5) :=
    Real.sin_le_sin_of_le_of_le_pi_div_two (by nlinarith) (by linarith) (by nlinarith)
  rw [Real.sin_pi_div_two_sub, Real.cos_pi_div_five] at hmono
  have h5 := Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num)
  have h5' := Real.sqrt_nonneg 5
  have : √5 ≤ 2.23608 := by nlinarith
  linarith

/-- `sin(πx) ≤ .96` on `[.59936, .6]` (`cos d ≤ 1 − d²/2 + 5d⁴/96`, `d = π(x − 1/2) ∈ [.3121, .3142]`) -/
theorem l17_sin_06 {x : ℝ} (h0 : 59936 / 100000 ≤ x) (h1 : x ≤ 6 / 10) : Real.sin (π * x) ≤ 96 / 100 := by
  have hπ1 := Real.pi_gt_d4
  have hπ2 := Real.pi_lt_d4
  set d := π * x - π / 2 with hd
  have hcs : Real.cos d = Real.sin (π * x) := by rw [hd, Real.cos_sub_pi_div_two]
  have hde : d = π * (x - 1 / 2) := by rw [hd]; ring
  have hx0 : (0 : ℝ) ≤ x - 1 / 2 := by linarith
  have hd0 : 0.3121 ≤ d := by
    rw [hde]
    have := mul_le_mul_of_nonneg_right hπ1.le hx0
    nlinarith
  have hd1 : d ≤ 0.3142 := by
    rw [hde]
    have := mul_le_mul_of_nonneg_right hπ2.le hx0
    nlinarith
  have hb := Real.cos_bound (x := d) (by rw [abs_of_nonneg (by linarith)]; linarith)
  rw [abs_of_nonneg (by linarith : (0 : ℝ) ≤ d)] at hb
  have hb' := (abs_le.mp hb).2
  have hd2 : (0.3121 : ℝ) ^ 2 ≤ d ^ 2 := pow_le_pow_left₀ (by norm_num) hd0 2
  have hd4 : d ^ 4 ≤ (0.3142 : ℝ) ^ 4 := pow_le_pow_left₀ (by linarith) hd1 4
  rw [← hcs]
  norm_num at hd2 hd4 hb' ⊢
  linarith

/-- `D_T(z) ≥ .049` forces `‖z‖² ≤ (1000/49)/(3.14 T)²` (round 10's `e1_near` at `T ≥ 500000`, threshold `.049`) -/
theorem l17_near {T : ℕ} (hT : 500000 ≤ T) (z : ℝ) (hs : Real.sin (π * z) ≠ 0) (hD : 49 / 1000 ≤ DT T z) :
    (z - round z) ^ 2 ≤ 1000 / 49 / (3.14 ^ 2 * (T : ℝ) ^ 2) := by
  have hT' : (500000 : ℝ) ≤ T := by exact_mod_cast hT
  have hTpos : (0 : ℝ) < T := by linarith
  have hπ := Real.pi_pos
  have hπ1 := Real.pi_gt_d4
  have hπ2 := Real.pi_lt_d2
  obtain ⟨θ, hθ⟩ : ∃ θ, θ = |z - round z| := ⟨_, rfl⟩
  have hθ0 : 0 ≤ θ := hθ ▸ abs_nonneg _
  have hθ1 : θ ≤ 1 / 2 := hθ ▸ abs_sub_round z
  have ha : Real.sin (π * θ) ^ 2 = Real.sin (π * (z - round z)) ^ 2 := by
    rw [hθ]
    rcases abs_choice (z - round z) with h | h
    · rw [h]
    · rw [h, mul_neg, Real.sin_neg, neg_sq]
  have hsq : Real.sin (π * z) ^ 2 = Real.sin (π * θ) ^ 2 := by
    have hc := Real.sin_sq_add_cos_sq ((round z : ℝ) * π)
    rw [Real.sin_int_mul_pi] at hc
    rw [ha, show π * z = π * (z - round z) + (round z : ℝ) * π by ring, Real.sin_add, Real.sin_int_mul_pi]
    linear_combination (Real.sin (π * (z - round z))) ^ 2 * hc
  have hspos : 0 < Real.sin (π * z) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hs))
  have hDT : DT T z ≤ 1 / ((T : ℝ) ^ 2 * Real.sin (π * z) ^ 2) := l17_DT_le z hs
  have h20 : (T : ℝ) ^ 2 * Real.sin (π * z) ^ 2 ≤ 1000 / 49 := by
    have h := hD.trans hDT
    rw [div_le_div_iff₀ (by norm_num) (by positivity)] at h
    linarith
  rw [hsq] at h20 hspos
  have hπθ : π * θ ≤ π / 2 := by
    have := mul_le_mul_of_nonneg_left hθ1 hπ.le
    linarith
  have hJ : 2 / π * (π * θ) ≤ Real.sin (π * θ) := Real.mul_le_sin (by positivity) hπθ
  have hJ' : 2 * θ ≤ Real.sin (π * θ) := by
    have he : 2 / π * (π * θ) = 2 * θ := by field_simp
    linarith
  have hT2 : (500000 : ℝ) ^ 2 ≤ (T : ℝ) ^ 2 := pow_le_pow_left₀ (by norm_num) hT' 2
  have hθs : (T : ℝ) ^ 2 * (2 * θ) ^ 2 ≤ 1000 / 49 := by
    have h1 : (2 * θ) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ (by positivity) hJ' 2
    have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg (T : ℝ))
    linarith
  have hθsmall : θ < 1 / 1000 := by
    by_contra hc
    push Not at hc
    have h1 : (2 * (1 / 1000) : ℝ) ^ 2 ≤ (2 * θ) ^ 2 := pow_le_pow_left₀ (by norm_num) (by linarith) 2
    have h2 := mul_le_mul hT2 h1 (by norm_num) (sq_nonneg _)
    norm_num at h2
    linarith
  have hθpos : 0 < θ := by
    rcases hθ0.lt_or_eq with h | h
    · exact h
    · exfalso
      rw [← h, mul_zero, Real.sin_zero] at hspos
      norm_num at hspos
  set y := π * θ with hy
  have hy0 : 0 < y := by positivity
  have hy1 : y < 0.00315 := by
    have h1 := mul_lt_mul_of_pos_right hπ2 hθpos
    have h2 : (3.15 : ℝ) * θ < 3.15 * (1 / 1000) := mul_lt_mul_of_pos_left hθsmall (by norm_num)
    rw [hy]
    norm_num at h2 ⊢
    linarith
  have hy2 : 3.1415 * θ ≤ y := mul_le_mul_of_nonneg_right hπ1.le hθ0
  have hcube := Real.sin_gt_sub_cube hy0
  have hyy : y ^ 2 ≤ 0.00315 ^ 2 := pow_le_pow_left₀ hy0.le hy1.le 2
  have hy3 : y ^ 3 ≤ y * 0.00315 ^ 2 := by
    have := mul_le_mul_of_nonneg_left hyy hy0.le
    have e : y ^ 3 = y * y ^ 2 := by ring
    linarith
  have hs314 : 3.14 * θ ≤ Real.sin y := by
    norm_num at hy3 hy2 ⊢
    linarith
  have hfin : (T : ℝ) ^ 2 * (3.14 * θ) ^ 2 ≤ 1000 / 49 := by
    have h1 : (3.14 * θ) ^ 2 ≤ Real.sin y ^ 2 := pow_le_pow_left₀ (by positivity) hs314 2
    have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg (T : ℝ))
    linarith
  rw [show (z - round z) ^ 2 = θ ^ 2 by rw [hθ, sq_abs], le_div_iff₀ (by positivity)]
  have e : θ ^ 2 * (3.14 ^ 2 * (T : ℝ) ^ 2) = (T : ℝ) ^ 2 * (3.14 * θ) ^ 2 := by ring
  linarith

/-! ## `D_T` at the frequencies `jP` for a relation `QZ = 8Ph + t` -/

/-- `Q ∤ j`: `‖jZ/(8P)‖ ≥ .06`, so `D_T ≤ 10⁻⁸` -/
theorem l17_D_tiny {P T Q j : ℕ} {Z h t : ℤ} (hP2 : 2000000 ≤ P) (hT : 500000 ≤ T) (hQ1 : 1 ≤ Q)
    (hQ15 : Q ≤ 15) (hj : j ≤ 15) (hQj : ¬ Q ∣ j) (hco : Int.gcd h Q = 1) (ht : |t| ≤ 38)
    (hrel : (Q : ℤ) * Z = 8 * P * h + t) :
    DT T ((j : ℝ) * Z / (8 * (P : ℝ))) ≤ 1 / 10 ^ 8 := by
  have hqz : (0 : ℤ) < Q := by exact_mod_cast (show 0 < Q by omega)
  obtain ⟨N0, hN0⟩ : ∃ N0 : ℤ, N0 = ((j : ℤ) * h) / Q := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r : ℤ, r = ((j : ℤ) * h) % Q := ⟨_, rfl⟩
  have hr0 : 0 ≤ r := hr ▸ Int.emod_nonneg _ (ne_of_gt hqz)
  have hrq : r < Q := hr ▸ Int.emod_lt_of_pos _ hqz
  have hdec : (j : ℤ) * h = Q * N0 + r := by rw [hr, hN0, Int.emod_def]; ring
  have hr1 : r ≠ 0 := by
    intro h0
    apply hQj
    have hd : (Q : ℤ) ∣ (j : ℤ) * h := ⟨N0, by rw [hdec, h0]; ring⟩
    have hcop : IsCoprime (Q : ℤ) h := (Int.isCoprime_iff_gcd_eq_one.mpr hco).symm
    exact Int.natCast_dvd_natCast.mp (hcop.dvd_of_dvd_mul_right hd)
  have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hPpos : (0 : ℝ) < P := by linarith
  have hqr : (0 : ℝ) < Q := by exact_mod_cast (show 0 < Q by omega)
  have hrelR : (Q : ℝ) * (Z : ℝ) = 8 * P * h + t := by exact_mod_cast hrel
  have hdecR : (j : ℝ) * h = Q * N0 + r := by exact_mod_cast hdec
  have htR : |(t : ℝ)| ≤ 38 := by exact_mod_cast ht
  have hjR : (j : ℝ) ≤ 15 := by exact_mod_cast hj
  have hjt : |(j : ℝ) * t| ≤ 570 := by
    rw [abs_mul, Nat.abs_cast]
    nlinarith [abs_nonneg (t : ℝ)]
  obtain ⟨e, he⟩ : ∃ e : ℝ, e = (j : ℝ) * t / (8 * P) := ⟨_, rfl⟩
  have he1 : |e| ≤ 0.0001 := by
    rw [he, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 8 * P), div_le_iff₀ (by positivity)]
    nlinarith
  have hz : (j : ℝ) * Z / (8 * P) = (r + e) / Q + N0 := by
    have hZ : (Z : ℝ) = (8 * P * h + t) / Q := by
      rw [eq_div_iff hqr.ne']
      linarith
    have hN : (N0 : ℝ) = ((j : ℝ) * h - r) / Q := by
      rw [eq_div_iff hqr.ne']
      linarith
    rw [hZ, hN, he]
    field_simp
    ring
  obtain ⟨w, hw⟩ : ∃ w : ℝ, w = (r + e) / Q := ⟨_, rfl⟩
  have hr1' : (1 : ℝ) ≤ r := by exact_mod_cast (show 1 ≤ r by omega)
  have hrq' : (r : ℝ) ≤ Q - 1 := by exact_mod_cast (show r ≤ (Q : ℤ) - 1 by omega)
  have hq15' : (Q : ℝ) ≤ 15 := by exact_mod_cast hQ15
  have he2 := abs_le.mp he1
  have hw0 : 0.06 ≤ w := by
    rw [hw, le_div_iff₀ hqr]
    linarith
  have hw1 : w ≤ 0.94 := by
    rw [hw, div_le_iff₀ hqr]
    linarith
  have hs := l17_sin_mid hw0 hw1
  have hsq : Real.sin (π * ((j : ℝ) * Z / (8 * P))) ^ 2 = Real.sin (π * w) ^ 2 := by
    rw [hz, ← hw]
    exact l17_sin_sq_shift w N0
  have hs2 : (0.12 : ℝ) ^ 2 ≤ Real.sin (π * w) ^ 2 := pow_le_pow_left₀ (by norm_num) hs 2
  have hsne : Real.sin (π * ((j : ℝ) * Z / (8 * P))) ≠ 0 := by
    intro h0
    rw [h0] at hsq
    nlinarith
  have hT' : (500000 : ℝ) ≤ T := by exact_mod_cast hT
  have hT2 : (500000 : ℝ) ^ 2 ≤ (T : ℝ) ^ 2 := pow_le_pow_left₀ (by norm_num) hT' 2
  refine (l17_DT_le _ hsne).trans ?_
  rw [hsq]
  apply one_div_le_one_div_of_le (by norm_num)
  have := mul_le_mul hT2 hs2 (by norm_num) (by positivity)
  nlinarith

/-- `j = iQ`: `D_T(jZ/(8P)) ≤ 72.3/(it)²` -/
theorem l17_D_mult {P T Q i : ℕ} {Z h t : ℤ} (hP2 : 2000000 ≤ P) (hTP : 29968 * P ≤ 100000 * T) (hi : 1 ≤ i)
    (hQ : 1 ≤ Q) (ht0 : t ≠ 0) (hit : (i : ℤ) * |t| ≤ 570) (hrel : (Q : ℤ) * Z = 8 * P * h + t) :
    DT T (((i * Q : ℕ) : ℝ) * Z / (8 * (P : ℝ))) ≤ 723 / 10 / ((i : ℝ) ^ 2 * (t : ℝ) ^ 2) := by
  have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hPpos : (0 : ℝ) < P := by linarith
  have hqr : (0 : ℝ) < Q := by exact_mod_cast (show 0 < Q by omega)
  have hlr : (1 : ℝ) ≤ i := by exact_mod_cast hi
  have hrelR : (Q : ℝ) * (Z : ℝ) = 8 * P * h + t := by exact_mod_cast hrel
  have htr : (t : ℝ) ≠ 0 := by exact_mod_cast ht0
  obtain ⟨δ, hδ⟩ : ∃ δ : ℝ, δ = (i : ℝ) * t / (8 * P) := ⟨_, rfl⟩
  have hz : ((i * Q : ℕ) : ℝ) * Z / (8 * P) = δ + ((i * h : ℤ) : ℝ) := by
    have hZ : (Z : ℝ) = (8 * P * h + t) / Q := by
      rw [eq_div_iff hqr.ne']
      linarith
    rw [hZ, hδ]
    push_cast
    field_simp
    ring
  have hδabs : |δ| = (i : ℝ) * |(t : ℝ)| / (8 * P) := by
    rw [hδ, abs_div, abs_mul, Nat.abs_cast, abs_of_pos (by positivity : (0 : ℝ) < 8 * P)]
  have htpos : 0 < |(t : ℝ)| := abs_pos.mpr htr
  have hδ0 : 0 < |δ| := by rw [hδabs]; positivity
  have hltR : (i : ℝ) * |(t : ℝ)| ≤ 570 := by exact_mod_cast hit
  have hδ1 : |δ| ≤ 1 / 1000 := by
    rw [hδabs, div_le_iff₀ (by positivity)]
    nlinarith
  have hs := l17_sin_small hδ0 hδ1
  have hsq : Real.sin (π * (((i * Q : ℕ) : ℝ) * Z / (8 * P))) ^ 2 = Real.sin (π * |δ|) ^ 2 := by
    rw [hz, l17_sin_sq_shift]
    rcases abs_choice δ with hh | hh
    · rw [hh]
    · rw [hh, mul_neg, Real.sin_neg, neg_sq]
  have hs2 : (3.14 * |δ|) ^ 2 ≤ Real.sin (π * |δ|) ^ 2 := pow_le_pow_left₀ (by positivity) hs 2
  have hsne : Real.sin (π * (((i * Q : ℕ) : ℝ) * Z / (8 * P))) ≠ 0 := by
    intro h0
    rw [h0] at hsq
    have : 0 < (3.14 * |δ|) ^ 2 := by positivity
    nlinarith
  have hkey : |δ| ^ 2 * (64 * (P : ℝ) ^ 2) = (i : ℝ) ^ 2 * (t : ℝ) ^ 2 := by
    rw [hδabs, div_pow, mul_pow, sq_abs]
    field_simp
    ring
  have hTPR : (29968 : ℝ) * P ≤ 100000 * T := by exact_mod_cast hTP
  have hPT : 898081024 * (P : ℝ) ^ 2 ≤ 10000000000 * (T : ℝ) ^ 2 := by
    have h2 := pow_le_pow_left₀ (by positivity) hTPR 2
    nlinarith [h2]
  have hT0 : (0 : ℝ) < T := by linarith
  refine (l17_DT_le _ hsne).trans ?_
  have hsp : 0 < Real.sin (π * |δ|) ^ 2 := lt_of_lt_of_le (by positivity) hs2
  have ht2p : (0 : ℝ) < (t : ℝ) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 htr))
  rw [hsq, div_le_div_iff₀ (mul_pos (pow_pos hT0 2) hsp) (mul_pos (by positivity) ht2p)]
  have h3 : (T : ℝ) ^ 2 * (3.14 * |δ|) ^ 2 ≤ (T : ℝ) ^ 2 * Real.sin (π * |δ|) ^ 2 :=
    mul_le_mul_of_nonneg_left hs2 (sq_nonneg _)
  have h4 : 898081024 * (P : ℝ) ^ 2 * |δ| ^ 2 ≤ 10000000000 * (T : ℝ) ^ 2 * |δ| ^ 2 :=
    mul_le_mul_of_nonneg_right hPT (sq_nonneg _)
  nlinarith

/-- `j = Q`, `|t| = 8k` (`k = 1, 2`): `D_T(QZ/(8P)) = D_T(±k/P) ≤ c²/(k·3.14·.29968)²` when `sin(πkT/P) ≤ c` -/
theorem l17_D_first {P T Q k : ℕ} {Z h t : ℤ} (hk1 : 1 ≤ k) (hk2 : k ≤ 2) (hP2 : 2000000 ≤ P)
    (hTP : 29968 * P ≤ 100000 * T) (hT3 : 10 * T ≤ 3 * P) (hQ : 1 ≤ Q) (ht : |t| = 8 * k)
    (hrel : (Q : ℤ) * Z = 8 * P * h + t) {c : ℝ}
    (hc : Real.sin (π * ((k : ℝ) * T / P)) ≤ c) :
    DT T ((Q : ℝ) * Z / (8 * (P : ℝ))) ≤ c ^ 2 / ((k : ℝ) * (3.14 * 0.29968)) ^ 2 := by
  have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hPpos : (0 : ℝ) < P := by linarith
  have hqr : (0 : ℝ) < Q := by exact_mod_cast (show 0 < Q by omega)
  have hrelR : (Q : ℝ) * (Z : ℝ) = 8 * P * h + t := by exact_mod_cast hrel
  have hTPR : (29968 : ℝ) * P ≤ 100000 * T := by exact_mod_cast hTP
  have hT3R : 10 * (T : ℝ) ≤ 3 * P := by exact_mod_cast hT3
  have hT0 : (0 : ℝ) < T := by linarith
  have hkR1 : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hkR2 : (k : ℝ) ≤ 2 := by exact_mod_cast hk2
  obtain ⟨ε, hε, hte⟩ : ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ t = 8 * k * ε := by
    rcases (abs_eq (by positivity : (0 : ℤ) ≤ 8 * k)).mp ht with h' | h'
    · exact ⟨1, Or.inl rfl, by rw [h']; ring⟩
    · exact ⟨-1, Or.inr rfl, by rw [h']; ring⟩
  have hεsq : ∀ u : ℝ, Real.sin (u * ε) ^ 2 = Real.sin u ^ 2 := by
    intro u
    rcases hε with h' | h' <;> rw [h'] <;> push_cast <;> simp [Real.sin_neg]
  obtain ⟨z, hz⟩ : ∃ z : ℝ, z = (Q : ℝ) * Z / (8 * P) := ⟨_, rfl⟩
  have hzz : z = k / P * ε + h := by
    rw [hz, hrelR, hte]
    push_cast
    field_simp
    ring
  have hTz : (T : ℝ) * z = k * T / P * ε + ((T * h : ℤ) : ℝ) := by
    rw [hzz]
    push_cast
    ring
  have hs1 : Real.sin (π * T * z) ^ 2 = Real.sin (π * (k * T / P)) ^ 2 := by
    rw [show π * T * z = π * (T * z) by ring, hTz, l17_sin_sq_shift, ← mul_assoc, hεsq]
  have hs2 : Real.sin (π * z) ^ 2 = Real.sin (π * (k / P)) ^ 2 := by
    rw [hzz, l17_sin_sq_shift, ← mul_assoc, hεsq]
  have hd0 : (0 : ℝ) < k / P := by positivity
  have hd1 : (k : ℝ) / P ≤ 1 / 1000 := by
    rw [div_le_div_iff₀ hPpos (by norm_num)]
    linarith
  have hsm := l17_sin_small hd0 hd1
  have hu1 : (k : ℝ) * T / P ≤ 1 := by
    rw [div_le_iff₀ hPpos]
    nlinarith
  have hb0 : 0 ≤ Real.sin (π * (k * T / P)) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos])
  have hsz : Real.sin (π * z) ≠ 0 := by
    intro h0
    rw [h0] at hs2
    have : 0 < 3.14 * ((k : ℝ) / P) := by positivity
    nlinarith
  rw [← hz]
  unfold DT
  have hsp : 0 < Real.sin (π * (k / P)) ^ 2 := pow_pos (lt_of_lt_of_le (by positivity) hsm) 2
  rw [if_neg hsz, div_pow, mul_pow, hs1, hs2]
  have hTs : (k : ℝ) * (3.14 * 0.29968) ≤ T * Real.sin (π * (k / P)) := by
    have hTP' : 0.29968 ≤ (T : ℝ) / P := by
      rw [le_div_iff₀ hPpos]
      linarith
    have h1 : (k : ℝ) * (3.14 * 0.29968) ≤ (T : ℝ) * (3.14 * ((k : ℝ) / P)) := by
      rw [show (T : ℝ) * (3.14 * ((k : ℝ) / P)) = 3.14 * k * ((T : ℝ) / P) by field_simp]
      nlinarith
    exact h1.trans (mul_le_mul_of_nonneg_left hsm hT0.le)
  have hsq1 : Real.sin (π * (k * T / P)) ^ 2 ≤ c ^ 2 := pow_le_pow_left₀ hb0 hc 2
  have hsq2 : ((k : ℝ) * (3.14 * 0.29968)) ^ 2 ≤ ((T : ℝ) * Real.sin (π * (k / P))) ^ 2 :=
    pow_le_pow_left₀ (by positivity) hTs 2
  rw [div_le_div_iff₀ (mul_pos (pow_pos hT0 2) hsp) (by positivity)]
  have e : (T : ℝ) ^ 2 * Real.sin (π * (k / P)) ^ 2 = ((T : ℝ) * Real.sin (π * (k / P))) ^ 2 := by ring
  rw [e]
  exact mul_le_mul hsq1 hsq2 (by positivity) (by positivity)

/-- the first active term, generic: `D_T(QZ/(8P)) ≤ min(1, 72.3/τ)` for `τ ≤ t²` -/
theorem l17_first_gen {P T Q : ℕ} {Z h t : ℤ} (hP2 : 2000000 ≤ P) (hTP : 29968 * P ≤ 100000 * T)
    (hT1 : 1 ≤ T) (hQ1 : 1 ≤ Q) (ht0 : t ≠ 0) (ht : |t| ≤ 38) (hrel : (Q : ℤ) * Z = 8 * P * h + t) {τ : ℚ}
    (hτ0 : 0 < τ) (hτ : (τ : ℝ) ≤ (t : ℝ) ^ 2) :
    DT T ((Q : ℝ) * Z / (8 * (P : ℝ))) ≤ ((min 1 (723 / (10 * τ)) : ℚ) : ℝ) := by
  have hm := l17_D_mult (i := 1) hP2 hTP le_rfl hQ1 ht0 (by push_cast; linarith) hrel
  simp only [one_mul, Nat.cast_one, one_pow] at hm
  have hτr : (0 : ℝ) < τ := by exact_mod_cast hτ0
  push_cast
  refine le_min (x4_DT_le_one T hT1 _) (hm.trans ?_)
  rw [div_le_div_iff₀ (by nlinarith) (by positivity)]
  nlinarith

/-- every `D_j` is at most `β_j` -/
theorem l17_beta_bound {P T Q : ℕ} {Z h t : ℤ} (hP2 : 2000000 ≤ P) (hT5 : 500000 ≤ T)
    (hTP : 29968 * P ≤ 100000 * T) (hQ1 : 1 ≤ Q) (hQ15 : Q ≤ 15) (hco : Int.gcd h Q = 1) (ht0 : t ≠ 0)
    (ht : |t| ≤ 38) (hrel : (Q : ℤ) * Z = 8 * P * h + t) {τ d1 : ℚ} (hτ0 : 0 < τ)
    (hτ : (τ : ℝ) ≤ (t : ℝ) ^ 2) (hd1 : DT T ((Q : ℝ) * Z / (8 * (P : ℝ))) ≤ (d1 : ℝ)) (j : ℕ)
    (hj : j ∈ Finset.Icc 1 15) :
    DT T ((j : ℝ) * Z / (8 * (P : ℝ))) ≤ ((l17_beta Q τ d1 j : ℚ) : ℝ) := by
  rw [Finset.mem_Icc] at hj
  unfold l17_beta
  by_cases hm : j % Q = 0
  · rw [if_pos hm]
    by_cases hjQ : j = Q
    · rw [if_pos hjQ, hjQ]
      exact hd1
    · rw [if_neg hjQ]
      have hdv : Q ∣ j := Nat.dvd_of_mod_eq_zero hm
      obtain ⟨i, hi⟩ : ∃ i, i = j / Q := ⟨_, rfl⟩
      rw [← hi]
      have hji : j = i * Q := by rw [hi]; exact (Nat.div_mul_cancel hdv).symm
      have hi1 : 1 ≤ i := by
        rcases Nat.eq_zero_or_pos i with h0 | h0
        · rw [h0, zero_mul] at hji; omega
        · exact h0
      have hi15 : i ≤ 15 := by
        have : i ≤ i * Q := Nat.le_mul_of_pos_right _ (by omega)
        omega
      have hit : (i : ℤ) * |t| ≤ 570 := by
        have : (i : ℤ) ≤ 15 := by exact_mod_cast hi15
        nlinarith [abs_nonneg t]
      have hm1 := l17_D_mult hP2 hTP hi1 hQ1 ht0 hit hrel
      rw [← hji] at hm1
      have hle1 := x4_DT_le_one T (by omega) ((j : ℝ) * Z / (8 * (P : ℝ)))
      have hτr : (0 : ℝ) < τ := by exact_mod_cast hτ0
      have hiR : (1 : ℝ) ≤ i := by exact_mod_cast hi1
      push_cast
      refine le_min hle1 (hm1.trans ?_)
      rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
      have h1 := mul_le_mul_of_nonneg_left hτ (show (0 : ℝ) ≤ (i : ℝ) ^ 2 by positivity)
      nlinarith
  · rw [if_neg hm]
    have hQj : ¬ Q ∣ j := fun hd => hm (Nat.mod_eq_zero_of_dvd hd)
    have := l17_D_tiny hP2 hT5 hQ1 hQ15 hj.2 hQj hco ht hrel
    push_cast
    exact this

/-! ## The relation -/

/-- some `D_j ≥ .049` gives `QZ = 8Ph + t`, `1 ≤ Q ≤ 15`, `gcd(h, Q) = 1`, `0 < |t| ≤ 38` -/
theorem l17_rel {P T j : ℕ} {Z : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hT5 : 500000 ≤ T)
    (hTP : 29968 * P ≤ 100000 * T) (hZ : ¬ (P : ℤ) ∣ Z) (hj1 : 1 ≤ j) (hj : j ≤ 15)
    (hD : 49 / 1000 ≤ DT T ((j : ℝ) * Z / (8 * (P : ℝ)))) :
    ∃ (Q : ℕ) (h t : ℤ), 1 ≤ Q ∧ Q ≤ 15 ∧ Int.gcd h Q = 1 ∧ t ≠ 0 ∧ |t| ≤ 38 ∧
      (Q : ℤ) * Z = 8 * P * h + t := by
  set z : ℝ := (j : ℝ) * Z / (8 * (P : ℝ)) with hzdef
  have hPpos : (0 : ℝ) < P := by exact_mod_cast hP.pos
  have hJP : ¬ (P : ℤ) ∣ (j : ℤ) * Z := by
    have hPi : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
    intro h
    rcases hPi.dvd_or_dvd h with h | h
    · have := Int.le_of_dvd (by omega) h
      omega
    · exact hZ h
  have hs : Real.sin (π * z) ≠ 0 := by
    intro h0
    obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp h0
    have hzn : z = n := by
      have h1 : π * (z - n) = 0 := by rw [mul_sub]; linarith
      rcases mul_eq_zero.mp h1 with h | h
      · exact absurd h Real.pi_ne_zero
      · linarith
    rw [hzdef, div_eq_iff (by positivity)] at hzn
    apply hJP
    refine ⟨8 * n, ?_⟩
    exact_mod_cast (show ((j : ℝ) * (Z : ℝ)) = (P : ℝ) * (8 * n) by linarith)
  have hnear := l17_near hT5 z hs hD
  set n : ℤ := round z with hn
  set t₀ : ℤ := (j : ℤ) * Z - 8 * P * n with ht₀
  have h8z : 8 * (P : ℝ) * z = (j : ℝ) * Z := by
    rw [hzdef]
    field_simp
  have ht₀r : (t₀ : ℝ) = 8 * P * (z - n) := by
    rw [ht₀]
    push_cast
    linear_combination (-1 : ℝ) * h8z
  have ht₀0 : t₀ ≠ 0 := by
    intro h0
    apply hs
    have : z = n := by
      have h1 : (t₀ : ℝ) = 0 := by exact_mod_cast h0
      rw [ht₀r] at h1
      have : (8 * P : ℝ) ≠ 0 := by positivity
      have := (mul_eq_zero.mp h1).resolve_left this
      linarith
    rw [this, mul_comm]
    exact Real.sin_int_mul_pi n
  have ht₀sq : (t₀ : ℝ) ^ 2 < 1521 := by
    have hT0 : (0 : ℝ) < T := by exact_mod_cast (show 0 < T by omega)
    have hTPR : (29968 : ℝ) * P ≤ 100000 * T := by exact_mod_cast hTP
    have hPT : 898081024 * (P : ℝ) ^ 2 ≤ 10000000000 * (T : ℝ) ^ 2 := by
      have h2 := pow_le_pow_left₀ (by positivity) hTPR 2
      nlinarith [h2]
    have e : (t₀ : ℝ) ^ 2 = 64 * ((P : ℝ) ^ 2 * (z - n) ^ 2) := by rw [ht₀r]; ring
    have h1 : (z - n) ^ 2 * (3.14 ^ 2 * (T : ℝ) ^ 2) ≤ 1000 / 49 := by
      rw [le_div_iff₀ (by positivity)] at hnear
      exact hnear
    have h2 := mul_le_mul_of_nonneg_right hPT (sq_nonneg (z - n))
    have e2 : (z - n) ^ 2 * (3.14 ^ 2 * (T : ℝ) ^ 2) = 9.8596 * ((T : ℝ) ^ 2 * (z - n) ^ 2) := by ring
    have e3 : 10000000000 * (T : ℝ) ^ 2 * (z - n) ^ 2 = 10000000000 * ((T : ℝ) ^ 2 * (z - n) ^ 2) := by ring
    have e4 : 898081024 * (P : ℝ) ^ 2 * (z - n) ^ 2 = 898081024 * ((P : ℝ) ^ 2 * (z - n) ^ 2) := by ring
    rw [e]
    nlinarith
  have ht₀38 : |t₀| ≤ 38 := by
    have h1 : t₀ ^ 2 < 1521 := by exact_mod_cast ht₀sq
    by_contra hc
    push Not at hc
    have : (39 : ℤ) ^ 2 ≤ |t₀| ^ 2 := pow_le_pow_left₀ (by norm_num) (show (39 : ℤ) ≤ |t₀| by omega) 2
    rw [sq_abs] at this
    omega
  -- divide out `gcd(n, j)`
  set J : ℤ := (j : ℤ) with hJ
  have hJ0 : J ≠ 0 := by omega
  set g : ℕ := Int.gcd n J with hg
  have hg0 : 0 < g := Int.gcd_pos_of_ne_zero_right n hJ0
  have hgN : (g : ℤ) ∣ n := by first | exact Int.gcd_dvd_left | exact Int.gcd_dvd_left _ _
  have hgJ : (g : ℤ) ∣ J := by first | exact Int.gcd_dvd_right | exact Int.gcd_dvd_right _ _
  obtain ⟨a, ha⟩ := hgN
  obtain ⟨Q, hQ⟩ := hgJ
  have hg0' : (g : ℤ) ≠ 0 := by exact_mod_cast hg0.ne'
  have hgpos : (0 : ℤ) < g := by exact_mod_cast hg0
  have haN : a = n / g := by rw [ha, Int.mul_ediv_cancel_left _ hg0']
  have hQJ : Q = J / g := by rw [hQ, Int.mul_ediv_cancel_left _ hg0']
  have hcop : Int.gcd a Q = 1 := by
    rw [haN, hQJ]
    exact Int.gcd_div_gcd_div_gcd hg0
  have hQpos : 0 < Q := by
    have : (0 : ℤ) < (g : ℤ) * Q := by rw [← hQ]; omega
    exact pos_of_mul_pos_right this hgpos.le
  have hQ15 : Q ≤ 15 := by
    have : Q ≤ (g : ℤ) * Q := le_mul_of_one_le_left hQpos.le (by omega)
    omega
  set t : ℤ := Q * Z - 8 * P * a with ht
  have ht₀g : t₀ = (g : ℤ) * t := by
    rw [ht₀, ht, hQ, ha]
    ring
  have ht0 : t ≠ 0 := by
    intro h
    rw [h, mul_zero] at ht₀g
    exact ht₀0 ht₀g
  have ht38 : |t| ≤ 38 := by
    have : |t₀| = (g : ℤ) * |t| := by rw [ht₀g, abs_mul, abs_of_pos hgpos]
    have h1 : |t| ≤ (g : ℤ) * |t| := le_mul_of_one_le_left (abs_nonneg _) (by omega)
    omega
  refine ⟨Q.toNat, a, t, by omega, by omega, ?_, ht0, ht38, ?_⟩
  · rw [Int.toNat_of_nonneg hQpos.le]
    exact hcop
  · rw [Int.toNat_of_nonneg hQpos.le, ht]
    ring

/-! ## E2 -/

/-- E2 against the frozen type of W1 -/
theorem l17_main (hW1 : l17_W1) {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {Z : ℤ} (hZ : ¬ (P : ℤ) ∣ Z)
    {err : ℝ} (herr : err ≤ 127 / 1000) (h7 : Ineq7 P err Z) :
    ∃ (Q : ℕ) (h t : ℤ), 1 ≤ Q ∧ Q ≤ 9 ∧ Q ≠ 8 ∧ (err ≤ 95 / 1000 → Q ≤ 7) ∧ Int.gcd h Q = 1 ∧ t ≠ 0 ∧
      |t| ≤ 17 ∧ (Even Q → |t| ≠ 16) ∧ (Q : ℤ) * Z = 8 * P * h + t := by
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  have hTdef : T8 P = (E8 P - 5) / 2 := rfl
  have hT5 : 500000 ≤ T8 P := by omega
  have hTP : 29968 * P ≤ 100000 * T8 P := by omega
  have hT3 : 10 * T8 P ≤ 3 * P := by omega
  unfold Ineq7 at h7
  set T := T8 P with hT
  have hT1 : 1 ≤ T := by omega
  have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  -- the general bound
  have hgen : ∀ β : ℕ → ℝ, (∀ j ∈ Finset.Icc (1 : ℕ) 15, DT T ((j : ℝ) * Z / (8 * (P : ℝ))) ≤ β j) →
      1 / 2 ≤ err + ∑ j ∈ Finset.Icc (1 : ℕ) 15, ((wtab j : ℚ) : ℝ) * β j := by
    intro β hβ
    have hle : ∑ j ∈ Finset.Icc (1 : ℕ) 15,
        2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) * DT T ((j : ℝ) * Z / (8 * (P : ℝ))) ≤
          ∑ j ∈ Finset.Icc (1 : ℕ) 15, ((wtab j : ℚ) : ℝ) * β j := by
      apply Finset.sum_le_sum
      intro j hj
      have hj' := Finset.mem_Icc.mp hj
      have hw := hW1 hP2 hj'.1 hj'.2
      have hF0 : 0 ≤ 2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) := by
        have := l17_Fmin_nonneg ((j : ℝ) * P / (8 * (P : ℝ) + 1))
        linarith
      exact mul_le_mul hw (hβ j hj) (x4_DT_nonneg _ _) (hF0.trans hw)
    linarith
  -- some `D_j ≥ .049`
  obtain ⟨j0, hj0, hD0⟩ : ∃ j ∈ Finset.Icc (1 : ℕ) 15, (49 / 1000 : ℝ) ≤ DT T ((j : ℝ) * Z / (8 * (P : ℝ))) := by
    by_contra hc
    push Not at hc
    have h1 := hgen (fun _ => 49 / 1000) (fun j hj => (hc j hj).le)
    rw [← Finset.sum_mul] at h1
    have hw : ((∑ j ∈ Finset.Icc (1 : ℕ) 15, wtab j : ℚ) : ℝ) = ((7508 / 1000 : ℚ) : ℝ) := by
      rw [l17_wsum]
    push_cast at hw
    rw [hw] at h1
    linarith
  obtain ⟨Q, h, t, hQ1, hQ15, hco, ht0, ht38, hrel⟩ :=
    l17_rel hP hP2 hT5 hTP hZ (Finset.mem_Icc.mp hj0).1 (Finset.mem_Icc.mp hj0).2 hD0
  -- every bound `β`
  have hbd : ∀ τ d1 : ℚ, 0 < τ → (τ : ℝ) ≤ (t : ℝ) ^ 2 → DT T ((Q : ℝ) * Z / (8 * (P : ℝ))) ≤ (d1 : ℝ) →
      1 / 2 ≤ err + ((l17_S Q τ d1 : ℚ) : ℝ) := by
    intro τ d1 hτ0 hτ hd1
    have h1 := hgen (fun j => ((l17_beta Q τ d1 j : ℚ) : ℝ))
      (l17_beta_bound hP2 hT5 hTP hQ1 hQ15 hco ht0 ht38 hrel hτ0 hτ hd1)
    unfold l17_S
    simp only [Rat.cast_sum, Rat.cast_mul]
    exact h1
  have ht1 : (1 : ℝ) ≤ (t : ℝ) ^ 2 := by
    have h1 : 1 ≤ |t| := Int.one_le_abs ht0
    have h2 : (1 : ℤ) ≤ t ^ 2 := by nlinarith [sq_abs t, abs_nonneg t]
    exact_mod_cast h2
  have hd1one : DT T ((Q : ℝ) * Z / (8 * (P : ℝ))) ≤ ((1 : ℚ) : ℝ) := by
    rw [Rat.cast_one]
    exact x4_DT_le_one T hT1 _
  -- `|t| ≤ 17`
  have ht17 : |t| ≤ 17 := by
    by_contra hc
    push Not at hc
    have h18 : ((324 : ℚ) : ℝ) ≤ (t : ℝ) ^ 2 := by
      have h0 : (18 : ℤ) ≤ |t| := by omega
      have h2 : (324 : ℤ) ≤ t ^ 2 := by nlinarith [sq_abs t, abs_nonneg t]
      have h3 := (Int.cast_le (R := ℝ)).mpr h2
      push_cast at h3 ⊢
      linarith
    have h1 := hbd 324 (min 1 (723 / (10 * 324))) (by norm_num) h18
      (l17_first_gen hP2 hTP hT1 hQ1 ht0 ht38 hrel (by norm_num) h18)
    have hA : ((l17_S Q 324 (min 1 (723 / (10 * 324))) : ℚ) : ℝ) < ((373 / 1000 : ℚ) : ℝ) := by
      exact_mod_cast l17_numA Q (Finset.mem_Icc.mpr ⟨hQ1, hQ15⟩)
    push_cast at hA
    linarith
  -- `Q ≤ 9`
  have hQ9 : Q ≤ 9 := by
    by_contra hc
    push Not at hc
    have h1 := hbd 1 1 (by norm_num) (by rw [Rat.cast_one]; exact ht1) hd1one
    have hB : ((l17_S Q 1 1 : ℚ) : ℝ) < ((373 / 1000 : ℚ) : ℝ) := by
      exact_mod_cast l17_numB Q (Finset.mem_Icc.mpr ⟨by omega, hQ15⟩)
    push_cast at hB
    linarith
  have ht17' := abs_le.mp ht17
  -- `Q ≠ 8`
  have hQ8 : Q ≠ 8 := by
    intro hQ8
    subst hQ8
    have h8t : (8 : ℤ) ∣ t := ⟨Z - P * h, by push_cast at hrel; linarith⟩
    obtain ⟨c, hc⟩ := h8t
    have hcases : t = 8 ∨ t = -8 ∨ t = 16 ∨ t = -16 := by omega
    have hP8 : |t| = 8 * 1 ∨ |t| = 8 * 2 := by
      rcases hcases with h' | h' | h' | h' <;> rw [h'] <;> first | norm_num | decide
    rcases hP8 with h' | h'
    · have hc1 := l17_sin_03 (x := (1 : ℕ) * (T : ℝ) / P) (by positivity) (by
        rw [Nat.cast_one, one_mul, div_le_iff₀ (by linarith)]
        have : (10 : ℝ) * T ≤ 3 * P := by exact_mod_cast hT3
        linarith)
      have hd := l17_D_first (k := 1) le_rfl (by norm_num) hP2 hTP hT3 hQ1 h' hrel hc1
      have hd' : DT T (((8 : ℕ) : ℝ) * Z / (8 * (P : ℝ))) ≤ ((741 / 1000 : ℚ) : ℝ) := by
        refine hd.trans ?_
        norm_num
      have h64 : ((64 : ℚ) : ℝ) ≤ (t : ℝ) ^ 2 := by
        have : (t : ℝ) ^ 2 = |(t : ℝ)| ^ 2 := (sq_abs _).symm
        rw [this, ← Int.cast_abs, h']
        norm_num
      have h1 := hbd 64 (741 / 1000) (by norm_num) h64 hd'
      have hD : ((l17_S 8 64 (741 / 1000) : ℚ) : ℝ) < ((373 / 1000 : ℚ) : ℝ) := by
        exact_mod_cast l17_numD.1
      push_cast at hD
      linarith
    · have hc1 := l17_sin_06 (x := (2 : ℕ) * (T : ℝ) / P) (by
        rw [le_div_iff₀ (by linarith)]
        have : (29968 : ℝ) * P ≤ 100000 * T := by exact_mod_cast hTP
        push_cast
        linarith) (by
        rw [div_le_iff₀ (by linarith)]
        have : (10 : ℝ) * T ≤ 3 * P := by exact_mod_cast hT3
        push_cast
        linarith)
      have hd := l17_D_first (k := 2) (by norm_num) le_rfl hP2 hTP hT3 hQ1 h' hrel hc1
      have hd' : DT T (((8 : ℕ) : ℝ) * Z / (8 * (P : ℝ))) ≤ ((265 / 1000 : ℚ) : ℝ) := by
        refine hd.trans ?_
        norm_num
      have h256 : ((256 : ℚ) : ℝ) ≤ (t : ℝ) ^ 2 := by
        have : (t : ℝ) ^ 2 = |(t : ℝ)| ^ 2 := (sq_abs _).symm
        rw [this, ← Int.cast_abs, h']
        norm_num
      have h1 := hbd 256 (265 / 1000) (by norm_num) h256 hd'
      have hD : ((l17_S 8 256 (265 / 1000) : ℚ) : ℝ) < ((373 / 1000 : ℚ) : ℝ) := by
        exact_mod_cast l17_numD.2
      push_cast at hD
      linarith
  -- `Q ≤ 7` at error `.095`
  have hQ7 : err ≤ 95 / 1000 → Q ≤ 7 := by
    intro he
    by_contra hc
    push Not at hc
    have hQ9' : Q = 9 := by omega
    subst hQ9'
    have h1 := hbd 1 1 (by norm_num) (by rw [Rat.cast_one]; exact ht1) hd1one
    have hC : ((l17_S 9 1 1 : ℚ) : ℝ) < ((405 / 1000 : ℚ) : ℝ) := by
      exact_mod_cast l17_numC
    push_cast at hC
    linarith
  -- `|t| ≠ 16` at even `Q`
  have h16 : Even Q → |t| ≠ 16 := by
    intro hQe ht16
    have h' : |t| = 8 * 2 := by rw [ht16]; norm_num
    have hc1 := l17_sin_06 (x := (2 : ℕ) * (T : ℝ) / P) (by
      rw [le_div_iff₀ (by linarith)]
      have : (29968 : ℝ) * P ≤ 100000 * T := by exact_mod_cast hTP
      push_cast
      linarith) (by
      rw [div_le_iff₀ (by linarith)]
      have : (10 : ℝ) * T ≤ 3 * P := by exact_mod_cast hT3
      push_cast
      linarith)
    have hd := l17_D_first (k := 2) (by norm_num) le_rfl hP2 hTP hT3 hQ1 h' hrel hc1
    have hd' : DT T ((Q : ℝ) * Z / (8 * (P : ℝ))) ≤ ((265 / 1000 : ℚ) : ℝ) := by
      refine hd.trans ?_
      norm_num
    have h256 : ((256 : ℚ) : ℝ) ≤ (t : ℝ) ^ 2 := by
      have : (t : ℝ) ^ 2 = |(t : ℝ)| ^ 2 := (sq_abs _).symm
      rw [this, ← Int.cast_abs, ht16]
      norm_num
    have h1 := hbd 256 (265 / 1000) (by norm_num) h256 hd'
    have hQ246 : Q = 2 ∨ Q = 4 ∨ Q = 6 := by
      obtain ⟨r, hr⟩ := hQe
      omega
    rcases hQ246 with hq | hq | hq
    · subst hq
      have hE : ((l17_S 2 256 (265 / 1000) : ℚ) : ℝ) < ((373 / 1000 : ℚ) : ℝ) := by
        exact_mod_cast l17_numE.1
      push_cast at hE
      linarith
    · subst hq
      have hE : ((l17_S 4 256 (265 / 1000) : ℚ) : ℝ) < ((373 / 1000 : ℚ) : ℝ) := by
        exact_mod_cast l17_numE.2.1
      push_cast at hE
      linarith
    · subst hq
      have hE : ((l17_S 6 256 (265 / 1000) : ℚ) : ℝ) < ((373 / 1000 : ℚ) : ℝ) := by
        exact_mod_cast l17_numE.2.2
      push_cast at hE
      linarith
  exact ⟨Q, h, t, hQ1, hQ9, hQ8, hQ7, hco, ht0, ht17, h16, hrel⟩

/-- **E2** `rel_of_ineq` (EB §2 from (7) to the three bullets, and §2.2's exclusions of `|t| = 16` and `Q = 8`, which
use only (7) at `T = T8 P`): (7) with error `≤ .127` and `P ∤ Z` forces `Q·Z = 8Ph + t` with `Q ≤ 9`, `Q ≠ 8`,
`gcd(h, Q) = 1`, `0 < |t| ≤ 17`, `|t| ≠ 16` for even `Q`; and `Q ≤ 7` when the error is `≤ .095` -/
theorem rel_of_ineq {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {Z : ℤ} (hZ : ¬ (P : ℤ) ∣ Z) {err : ℝ}
    (herr : err ≤ 127 / 1000) (h7 : Ineq7 P err Z) :
    ∃ (Q : ℕ) (h t : ℤ), 1 ≤ Q ∧ Q ≤ 9 ∧ Q ≠ 8 ∧ (err ≤ 95 / 1000 → Q ≤ 7) ∧ Int.gcd h Q = 1 ∧ t ≠ 0 ∧
      |t| ≤ 17 ∧ (Even Q → |t| ≠ 16) ∧ (Q : ℤ) * Z = 8 * P * h + t :=
  l17_main wtab_bound hP hP2 hZ herr h7

end F12S.R11
