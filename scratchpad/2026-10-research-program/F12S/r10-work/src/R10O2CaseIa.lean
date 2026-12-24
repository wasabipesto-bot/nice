import R10X4Sq

/-!
# Round 10, leg L13, part a: analytic bounds on `c = cSin2` for O2 (`R10O2CaseIa`)

Text: four-bridge (FB) §3.1–3.2, §4. With `c(u) = ∫₀¹ sin²(πt)e(−ut)dt`:
* values at integers: `c(0) = 1/2`, `c(±1) = −1/4`, `c(n) = 0` otherwise;
* `|c(u)| = |sin πu|/(2π|u||1 − u²|)` off `{0, ±1}`; `|c(u)| ≤ .18/|u|³` for `|u| ≥ 7/2`; `c` is `2π`-Lipschitz;
* the unscaled mass `Σ_{i∈s} |c(i − t)| ≤ 1.13` for every finite `s` and real `t` (FB §3.1 gives 1.16; here the
  exact partial-fraction tails, `sin(πt) ≤ πt` on `(0, .15]` and 35 rational pieces on `[.15, .5]`);
* the dilated mass (FB §3.2): `Σ_u |c((m/b)(u − t))| ≤ 1.14` for `m ≥ 16·10⁶` (summable), i.e. `L = 1.14`.
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address WeylTop

/-! ## 1. Values at integers -/

noncomputable def o2_J (α : ℂ) : ℂ := ∫ t in (0 : ℝ)..1, Complex.exp (α * t)

lemma o2_J_int (k : ℤ) : o2_J (2 * π * Complex.I * k) = if k = 0 then 1 else 0 := by
  split_ifs with hk
  · subst hk; simp [o2_J]
  · have hk' : (k : ℂ) ≠ 0 := by exact_mod_cast hk
    have hα : (2 * π * Complex.I * k : ℂ) ≠ 0 :=
      mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero (by exact_mod_cast Real.pi_ne_zero))
        Complex.I_ne_zero) hk'
    have h := x4_int_exp _ hα
    have hE : Complex.exp (2 * π * Complex.I * k) = 1 := by
      rw [show (2 * π * Complex.I * k : ℂ) = k * (2 * π * Complex.I) by ring]
      exact Complex.exp_int_mul_two_pi_mul_I k
    rw [hE, sub_self] at h
    unfold o2_J
    exact (mul_eq_zero.mp h).resolve_right hα

lemma o2_cSin2_J (u : ℝ) : cSin2 u = 1 / 2 * o2_J (2 * π * Complex.I * ((-u : ℝ) : ℂ)) -
    1 / 4 * o2_J (2 * π * Complex.I * ((1 - u : ℝ) : ℂ)) -
    1 / 4 * o2_J (2 * π * Complex.I * ((-1 - u : ℝ) : ℂ)) := by
  have hpt : ∀ t : ℝ, (Real.sin (π * t) ^ 2 : ℂ) * eX (-u * t) =
      1 / 2 * Complex.exp (2 * π * Complex.I * ((-u : ℝ) : ℂ) * t) -
      1 / 4 * Complex.exp (2 * π * Complex.I * ((1 - u : ℝ) : ℂ) * t) -
      1 / 4 * Complex.exp (2 * π * Complex.I * ((-1 - u : ℝ) : ℂ) * t) := by
    intro t
    have e₀ : Complex.exp (2 * π * Complex.I * ((-u : ℝ) : ℂ) * t) =
        Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) := by
      congr 1; push_cast; ring
    have ep : Complex.exp (2 * π * Complex.I * ((1 - u : ℝ) : ℂ) * t) =
        Complex.exp (((π * t : ℝ) : ℂ) * Complex.I) ^ 2 *
          Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) := by
      rw [sq, ← Complex.exp_add, ← Complex.exp_add]; congr 1; push_cast; ring
    have em : Complex.exp (2 * π * Complex.I * ((-1 - u : ℝ) : ℂ) * t) =
        Complex.exp (-((π * t : ℝ) : ℂ) * Complex.I) ^ 2 *
          Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) := by
      rw [sq, ← Complex.exp_add, ← Complex.exp_add]; congr 1; push_cast; ring
    have h12 : Complex.exp (((π * t : ℝ) : ℂ) * Complex.I) *
        Complex.exp (-((π * t : ℝ) : ℂ) * Complex.I) = 1 := by
      rw [← Complex.exp_add, show ((π * t : ℝ) : ℂ) * Complex.I + -((π * t : ℝ) : ℂ) * Complex.I = 0 by ring,
        Complex.exp_zero]
    rw [e₀, ep, em, Complex.ofReal_sin, Complex.sin]
    unfold eX
    linear_combination ((Complex.exp (-((π * t : ℝ) : ℂ) * Complex.I) -
        Complex.exp (((π * t : ℝ) : ℂ) * Complex.I)) ^ 2 *
        Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) / 4) * Complex.I_sq +
      (Complex.exp (2 * π * Complex.I * ((-u * t : ℝ) : ℂ)) / 2) * h12
  unfold cSin2 o2_J
  rw [intervalIntegral.integral_congr (fun t _ => hpt t),
    intervalIntegral.integral_sub (((x4_ii _).const_mul _).sub ((x4_ii _).const_mul _))
      ((x4_ii _).const_mul _),
    intervalIntegral.integral_sub ((x4_ii _).const_mul _) ((x4_ii _).const_mul _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const_mul]

lemma o2_c_int (n : ℤ) :
    cSin2 n = if n = 0 then 1 / 2 else if n = 1 ∨ n = -1 then -1 / 4 else 0 := by
  rw [o2_cSin2_J]
  have e1 : ((-(n : ℝ) : ℝ) : ℂ) = ((-n : ℤ) : ℂ) := by push_cast; ring
  have e2 : ((1 - (n : ℝ) : ℝ) : ℂ) = ((1 - n : ℤ) : ℂ) := by push_cast; ring
  have e3 : ((-1 - (n : ℝ) : ℝ) : ℂ) = ((-1 - n : ℤ) : ℂ) := by push_cast; ring
  rw [e1, e2, e3, o2_J_int, o2_J_int, o2_J_int]
  split_ifs <;> first | omega | norm_num

lemma o2_c0 : cSin2 0 = 1 / 2 := by
  have h := o2_c_int 0; norm_num at h; exact h

lemma o2_c1 : cSin2 1 = -(1 / 4) := by
  have h := o2_c_int 1; norm_num at h; exact h

lemma o2_cm1 : cSin2 (-1) = -(1 / 4) := by
  have h := o2_c_int (-1); norm_num at h; exact h

/-! ## 2. Pointwise bounds -/

lemma o2_c_norm (u : ℝ) (h0 : u ≠ 0) (h1 : u ≠ 1) (h2 : u ≠ -1) :
    ‖cSin2 u‖ = |Real.sin (π * u)| / (2 * π * |u| * |1 - u ^ 2|) := by
  have h := congrArg (‖·‖) (x4_cSin2_closed u)
  simp only [norm_mul, Complex.norm_real, Complex.norm_I, mul_one, Real.norm_eq_abs] at h
  have hs : ‖1 - eX (-u)‖ = 2 * |Real.sin (π * u)| := by
    rw [norm_sub_rev, x4_eX, F12.norm_ee_sub_one, mul_neg, Real.sin_neg, abs_neg]
  rw [hs] at h
  have hu : 0 < |u| := abs_pos.mpr h0
  have hv : 0 < |1 - u ^ 2| := by
    apply abs_pos.mpr
    intro h'
    have : (u - 1) * (u + 1) = 0 := by linear_combination -h'
    rcases mul_eq_zero.mp this with h'' | h''
    · exact h1 (by linarith)
    · exact h2 (by linarith)
  rw [abs_of_pos (by norm_num : (0 : ℝ) < 4), abs_of_pos Real.pi_pos] at h
  rw [eq_div_iff (mul_pos (mul_pos (mul_pos two_pos Real.pi_pos) hu) hv).ne']
  linear_combination h / 2

lemma o2_c_neg (u : ℝ) : ‖cSin2 (-u)‖ = ‖cSin2 u‖ := by
  by_cases h : u = 0 ∨ u = 1 ∨ u = -1
  · rcases h with rfl | rfl | rfl
    · simp
    · rw [o2_cm1, o2_c1]
    · rw [neg_neg, o2_cm1, o2_c1]
  · push_neg at h
    obtain ⟨h0, h1, h2⟩ := h
    rw [o2_c_norm (-u) (neg_ne_zero.mpr h0) (by intro e; apply h2; linarith)
      (by intro e; apply h1; linarith), o2_c_norm u h0 h1 h2, mul_neg, Real.sin_neg, abs_neg, abs_neg,
      neg_sq]

lemma o2_sin_shift (n : ℤ) (t : ℝ) : |Real.sin (π * ((n : ℝ) - t))| = |Real.sin (π * t)| := by
  have h1 := F12.norm_ee_sub_one ((n : ℝ) - t)
  have h2 := F12.norm_ee_sub_one (-t)
  have he : ee ((n : ℝ) - t) = ee (-t) := by rw [sub_eq_add_neg, ee_add, ee_intCast, one_mul]
  rw [he, h2, mul_neg, Real.sin_neg, abs_neg] at h1
  linarith

lemma o2_c_cube (u : ℝ) (hu : 7 / 2 ≤ |u|) : ‖cSin2 u‖ ≤ 18 / 100 / |u| ^ 3 := by
  have h0 : u ≠ 0 := by intro e; rw [e, abs_zero] at hu; norm_num at hu
  have hsq : u ^ 2 = |u| ^ 2 := (sq_abs u).symm
  have h1 : u ≠ 1 := by intro e; rw [e, abs_one] at hu; norm_num at hu
  have h2 : u ≠ -1 := by intro e; rw [e, abs_neg, abs_one] at hu; norm_num at hu
  rw [o2_c_norm u h0 h1 h2]
  have ha : 0 < |u| := by linarith
  have hv : |1 - u ^ 2| = |u| ^ 2 - 1 := by
    rw [abs_of_neg (by nlinarith), hsq]; ring
  rw [hv, div_le_div_iff₀ (by have : 0 < |u| ^ 2 - 1 := by nlinarith
                              positivity) (by positivity)]
  have hs : |Real.sin (π * u)| ≤ 1 := Real.abs_sin_le_one _
  have hp := Real.pi_gt_d2
  have hp' := Real.pi_lt_d2
  have ha2 : 49 / 4 ≤ |u| ^ 2 := by nlinarith
  have hpi : 1304 / 10000 ≤ 36 / 100 * π - 1 := by linarith
  have hm := mul_le_mul hpi ha2 (by norm_num) (by linarith)
  have h1 : 36 / 100 * π ≤ (36 / 100 * π - 1) * |u| ^ 2 := by linarith
  have key : |u| ^ 3 ≤ 18 / 100 * (2 * π * |u| * (|u| ^ 2 - 1)) := by
    nlinarith [mul_nonneg ha.le (sub_nonneg.mpr h1)]
  calc |Real.sin (π * u)| * |u| ^ 3 ≤ 1 * |u| ^ 3 := by gcongr
    _ ≤ _ := by linarith

lemma o2_c_lip (u v : ℝ) : ‖cSin2 u - cSin2 v‖ ≤ 2 * π * |u - v| := by
  have hii : ∀ w : ℝ, IntervalIntegrable (fun t : ℝ => (Real.sin (π * t) ^ 2 : ℂ) * eX (-w * t))
      MeasureTheory.volume 0 1 := by
    intro w; apply Continuous.intervalIntegrable; unfold eX; fun_prop
  unfold cSin2
  rw [← intervalIntegral.integral_sub (hii u) (hii v)]
  refine (intervalIntegral.norm_integral_le_of_norm_le_const (C := 2 * π * |u - v|) (fun t ht => ?_)).trans
    (le_of_eq (by simp))
  rw [Set.uIoc_of_le zero_le_one, Set.mem_Ioc] at ht
  rw [← mul_sub, norm_mul]
  have hs : ‖(Real.sin (π * t) ^ 2 : ℂ)‖ ≤ 1 := by
    rw [show (Real.sin (π * t) ^ 2 : ℂ) = ((Real.sin (π * t) ^ 2 : ℝ) : ℂ) by push_cast; ring,
      Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    nlinarith [Real.sin_sq_le_one (π * t)]
  have he : eX (-u * t) - eX (-v * t) = ee (-v * t) * (ee ((v - u) * t) - 1) := by
    rw [x4_eX, x4_eX, mul_sub, ← ee_add, mul_one]; congr 2; ring
  have hd : ‖eX (-u * t) - eX (-v * t)‖ ≤ 2 * π * |u - v| := by
    rw [he, norm_mul, norm_ee, one_mul, F12.norm_ee_sub_one]
    have h1 := Real.abs_sin_le_abs (x := Real.pi * ((v - u) * t))
    have h2 : |Real.pi * ((v - u) * t)| ≤ π * |u - v| := by
      rw [abs_mul, abs_mul, abs_of_pos Real.pi_pos, abs_sub_comm, abs_of_pos ht.1]
      calc π * (|u - v| * t) ≤ π * (|u - v| * 1) := by gcongr; exact ht.2
        _ = π * |u - v| := by ring
    linarith
  calc ‖(Real.sin (π * t) ^ 2 : ℂ)‖ * ‖eX (-u * t) - eX (-v * t)‖ ≤ 1 * (2 * π * |u - v|) :=
        mul_le_mul hs hd (norm_nonneg _) zero_le_one
    _ = 2 * π * |u - v| := one_mul _

/-! ## 3. Telescoping and covering -/

lemma o2_tele (w₀ : ℝ) (hw : 1 < w₀) (M : ℕ) :
    ∑ n ∈ range M, 1 / ((w₀ + n - 1) * (w₀ + n) * (w₀ + n + 1)) ≤ 1 / (2 * (w₀ - 1) * w₀) := by
  have key : ∀ M : ℕ, ∑ n ∈ range M, 1 / ((w₀ + n - 1) * (w₀ + n) * (w₀ + n + 1)) =
      1 / (2 * (w₀ - 1) * w₀) - 1 / (2 * (w₀ + M - 1) * (w₀ + M)) := by
    intro M
    induction M with
    | zero => simp
    | succ k ih =>
      rw [sum_range_succ, ih]
      push_cast
      have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
      have a1 : w₀ + k - 1 ≠ 0 := by linarith
      have a2 : w₀ + k ≠ 0 := by linarith
      have a3 : w₀ + k + 1 ≠ 0 := by linarith
      have a4 : w₀ + (k + 1) - 1 ≠ 0 := by linarith
      have a5 : w₀ + (k + 1) ≠ 0 := by linarith
      have a6 : w₀ - 1 ≠ 0 := by linarith
      have a7 : w₀ ≠ 0 := by linarith
      field_simp
      ring
  rw [key]
  have hM : (0 : ℝ) ≤ M := Nat.cast_nonneg M
  have : 0 ≤ 1 / (2 * (w₀ + M - 1) * (w₀ + M)) := by
    apply div_nonneg zero_le_one
    have : 0 < w₀ + M - 1 := by linarith
    positivity
  linarith

lemma o2_cover (f : ℤ → ℝ) (hf : ∀ u, 0 ≤ f u) (s : Finset ℤ) (u₀ : ℤ) (hs : ∀ u ∈ s, u₀ ≤ u) :
    ∃ M : ℕ, ∑ u ∈ s, f u ≤ ∑ n ∈ range M, f (u₀ + n) := by
  refine ⟨s.sup (fun u => (u - u₀).toNat) + 1, ?_⟩
  have hinj : Set.InjOn (fun u : ℤ => (u - u₀).toNat) s := by
    intro u hu u' hu' h
    have := hs u hu
    have := hs u' hu'
    simp only at h
    omega
  calc ∑ u ∈ s, f u = ∑ n ∈ s.image (fun u => (u - u₀).toNat), f (u₀ + n) := by
        rw [Finset.sum_image hinj]
        refine sum_congr rfl (fun u hu => ?_)
        congr 1
        have := hs u hu
        omega
    _ ≤ _ := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro n hn
          rw [Finset.mem_image] at hn
          obtain ⟨u, hu, rfl⟩ := hn
          rw [Finset.mem_range]
          have := Finset.le_sup (f := fun u => (u - u₀).toNat) hu
          omega
        · intros; exact hf _

/-- the tail: `Σ_{u ≥ u₀} |c(λ(u − t))| ≤ .19/(2(W − 1)W)` when `u₀ − t ≥ W ≥ 4` -/
lemma o2_tail (lam t : ℝ) (hl0 : 999 / 1000 ≤ lam) (hl1 : lam ≤ 1) (u₀ : ℤ) (W : ℝ) (hW : 4 ≤ W)
    (hw : W ≤ u₀ - t) (s : Finset ℤ) (hs : ∀ u ∈ s, u₀ ≤ u) :
    ∑ u ∈ s, ‖cSin2 (lam * ((u : ℝ) - t))‖ ≤ 19 / 100 / (2 * (W - 1) * W) := by
  obtain ⟨M, hM⟩ := o2_cover (fun u : ℤ => ‖cSin2 (lam * ((u : ℝ) - t))‖) (fun _ => norm_nonneg _) s u₀ hs
  refine hM.trans ?_
  set w₀ : ℝ := u₀ - t with hw₀
  have hterm : ∀ n : ℕ, ‖cSin2 (lam * (((u₀ + n : ℤ) : ℝ) - t))‖ ≤
      19 / 100 * (1 / ((w₀ + n - 1) * (w₀ + n) * (w₀ + n + 1))) := by
    intro n
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have hw4 : 4 ≤ w₀ + n := by linarith
    have he : lam * (((u₀ + n : ℤ) : ℝ) - t) = lam * (w₀ + n) := by rw [hw₀]; push_cast; ring
    rw [he]
    have hpos : 0 < lam * (w₀ + n) := by positivity
    have habs : |lam * (w₀ + n)| = lam * (w₀ + n) := abs_of_pos hpos
    have hc := o2_c_cube (lam * (w₀ + n)) (by rw [habs]; nlinarith)
    rw [habs] at hc
    refine hc.trans ?_
    set w := w₀ + n
    have hl3 : (99 / 100 : ℝ) ≤ lam ^ 3 := by
      have := pow_le_pow_left₀ (by norm_num) hl0 3
      norm_num at this; linarith
    have hD : 0 < (w - 1) * w * (w + 1) := by
      have : 0 < w - 1 := by linarith
      positivity
    have hDw : (w - 1) * w * (w + 1) ≤ w ^ 3 := by nlinarith
    have h3 : 0 < w ^ 3 := by positivity
    calc 18 / 100 / (lam * w) ^ 3 = 18 / 100 / (lam ^ 3 * w ^ 3) := by ring
      _ ≤ 18 / 100 / (99 / 100 * w ^ 3) :=
          div_le_div_of_nonneg_left (by norm_num) (by positivity) (mul_le_mul_of_nonneg_right hl3 h3.le)
      _ ≤ 19 / 100 / w ^ 3 := by
          rw [div_le_div_iff₀ (by positivity) h3]; nlinarith
      _ ≤ 19 / 100 * (1 / ((w - 1) * w * (w + 1))) := by
          rw [mul_one_div]; exact div_le_div_of_nonneg_left (by norm_num) hD hDw
  calc ∑ n ∈ range M, ‖cSin2 (lam * (((u₀ + n : ℤ) : ℝ) - t))‖
      ≤ ∑ n ∈ range M, 19 / 100 * (1 / ((w₀ + n - 1) * (w₀ + n) * (w₀ + n + 1))) :=
        sum_le_sum (fun n _ => hterm n)
    _ = 19 / 100 * ∑ n ∈ range M, 1 / ((w₀ + n - 1) * (w₀ + n) * (w₀ + n + 1)) := by rw [mul_sum]
    _ ≤ 19 / 100 * (1 / (2 * (w₀ - 1) * w₀)) := by
        gcongr; exact o2_tele w₀ (by linarith) M
    _ ≤ 19 / 100 / (2 * (W - 1) * W) := by
        rw [mul_one_div]
        apply div_le_div_of_nonneg_left (by norm_num) (by nlinarith)
        nlinarith

/-- the mirrored tail (`u ≤ u₁`, `t − u₁ ≥ W`) -/
lemma o2_tail_neg (lam t : ℝ) (hl0 : 999 / 1000 ≤ lam) (hl1 : lam ≤ 1) (u₁ : ℤ) (W : ℝ) (hW : 4 ≤ W)
    (hw : W ≤ t - u₁) (s : Finset ℤ) (hs : ∀ u ∈ s, u ≤ u₁) :
    ∑ u ∈ s, ‖cSin2 (lam * ((u : ℝ) - t))‖ ≤ 19 / 100 / (2 * (W - 1) * W) := by
  have e : ∑ u ∈ s, ‖cSin2 (lam * ((u : ℝ) - t))‖ =
      ∑ j ∈ s.image (fun u => -u), ‖cSin2 (lam * ((j : ℝ) - (-t)))‖ := by
    rw [Finset.sum_image (fun a _ b _ h => neg_injective h)]
    refine sum_congr rfl (fun u _ => ?_)
    rw [show lam * (((-u : ℤ) : ℝ) - -t) = -(lam * ((u : ℝ) - t)) by push_cast; ring, o2_c_neg]
  rw [e]
  refine o2_tail lam (-t) hl0 hl1 (-u₁) W hW (by push_cast; linarith) _ (fun j hj => ?_)
  rw [Finset.mem_image] at hj
  obtain ⟨u, hu, rfl⟩ := hj
  have := hs u hu
  omega

/-! ## 4. The unscaled mass -/

/-- the five terms of FB §3.1's formula: `i = 0, 1, −1` exactly, `i ≥ 2` and `i ≤ −2` by telescoping -/
noncomputable def o2_E (t : ℝ) : ℝ :=
  1 / (t * (1 - t ^ 2)) + 1 / ((1 - t) * t * (2 - t)) + 1 / ((1 + t) * t * (2 + t)) +
    1 / (2 * (1 - t) * (2 - t)) + 1 / (2 * (1 + t) * (2 + t))

lemma o2_not_int (t : ℝ) (h0 : 0 < t) (h1 : t < 1) (k : ℤ) : t ≠ k := by
  intro h
  have a : (0 : ℝ) < k := h ▸ h0
  have b : (k : ℝ) < 1 := h ▸ h1
  have a' : 0 < k := by exact_mod_cast a
  have b' : k < 1 := by exact_mod_cast b
  omega

lemma o2_term (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 1 / 2) (i : ℤ) :
    ‖cSin2 ((i : ℝ) - t)‖ = Real.sin (π * t) / (2 * π) * (1 / (|(i : ℝ) - t| * |1 - ((i : ℝ) - t) ^ 2|)) := by
  have hn := o2_not_int t ht0 (by linarith)
  rw [o2_c_norm _ (by intro e; exact hn i (by linarith)) (by intro e; exact hn (i - 1) (by push_cast; linarith))
    (by intro e; exact hn (i + 1) (by push_cast; linarith)), o2_sin_shift,
    abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos]))]
  ring

lemma o2_unscaled_pos (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 1 / 2) (s : Finset ℤ) :
    ∑ i ∈ s, ‖cSin2 ((i : ℝ) - t)‖ ≤ Real.sin (π * t) / (2 * π) * o2_E t := by
  have hσ0 : 0 ≤ Real.sin (π * t) / (2 * π) :=
    div_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos])) (by positivity)
  set G : ℤ → ℝ := fun i => 1 / (|(i : ℝ) - t| * |1 - ((i : ℝ) - t) ^ 2|) with hG
  have hG0 : ∀ i, 0 ≤ G i := fun i => by simp only [hG]; positivity
  rw [sum_congr rfl (fun i _ => o2_term t ht0 ht1 i), ← mul_sum]
  apply mul_le_mul_of_nonneg_left _ hσ0
  have e1 : ∑ i ∈ s.filter (fun i => 2 ≤ i), G i + ∑ i ∈ s.filter (fun i => ¬ 2 ≤ i), G i = ∑ i ∈ s, G i :=
    sum_filter_add_sum_filter_not _ _ _
  have e2 : ∑ i ∈ (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => i ≤ -2), G i +
      ∑ i ∈ (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => ¬ i ≤ -2), G i =
      ∑ i ∈ s.filter (fun i => ¬ 2 ≤ i), G i := sum_filter_add_sum_filter_not _ _ _
  have hR : ∑ i ∈ s.filter (fun i => 2 ≤ i), G i ≤ 1 / (2 * (1 - t) * (2 - t)) := by
    obtain ⟨M, hM⟩ := o2_cover G hG0 _ 2 (fun u hu => (mem_filter.mp hu).2)
    refine hM.trans ?_
    calc ∑ n ∈ range M, G (2 + n)
        = ∑ n ∈ range M, 1 / (((2 - t) + n - 1) * ((2 - t) + n) * ((2 - t) + n + 1)) := by
          refine sum_congr rfl (fun n _ => ?_)
          have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
          simp only [hG]
          push_cast
          rw [abs_of_pos (by linarith), abs_of_neg (by nlinarith)]
          congr 1; ring
      _ ≤ 1 / (2 * ((2 - t) - 1) * (2 - t)) := o2_tele (2 - t) (by linarith) M
      _ = 1 / (2 * (1 - t) * (2 - t)) := by ring_nf
  have hL : ∑ i ∈ (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => i ≤ -2), G i ≤
      1 / (2 * (1 + t) * (2 + t)) := by
    set s₂ := (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => i ≤ -2) with hs₂
    have ee : ∑ i ∈ s₂, G i = ∑ j ∈ s₂.image (fun i => -i), G (-j) := by
      rw [Finset.sum_image (fun a _ b _ h => neg_injective h)]
      simp only [neg_neg]
    rw [ee]
    have hcov : ∀ j ∈ s₂.image (fun i => -i), (2 : ℤ) ≤ j := by
      intro j hj
      rw [Finset.mem_image] at hj
      obtain ⟨i, hi, rfl⟩ := hj
      rw [hs₂, mem_filter] at hi
      omega
    obtain ⟨M, hM⟩ := o2_cover (fun j => G (-j)) (fun j => hG0 _) _ 2 hcov
    refine hM.trans ?_
    calc ∑ n ∈ range M, G (-(2 + n))
        = ∑ n ∈ range M, 1 / (((2 + t) + n - 1) * ((2 + t) + n) * ((2 + t) + n + 1)) := by
          refine sum_congr rfl (fun n _ => ?_)
          have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
          simp only [hG]
          push_cast
          rw [abs_of_neg (by linarith), abs_of_neg (by nlinarith)]
          congr 1; ring
      _ ≤ 1 / (2 * ((2 + t) - 1) * (2 + t)) := o2_tele (2 + t) (by linarith) M
      _ = 1 / (2 * (1 + t) * (2 + t)) := by ring_nf
  have hMid : ∑ i ∈ (s.filter (fun i => ¬ 2 ≤ i)).filter (fun i => ¬ i ≤ -2), G i ≤
      1 / (t * (1 - t ^ 2)) + 1 / ((1 - t) * t * (2 - t)) + 1 / ((1 + t) * t * (2 + t)) := by
    calc _ ≤ ∑ i ∈ ({-1, 0, 1} : Finset ℤ), G i := by
          apply Finset.sum_le_sum_of_subset_of_nonneg
          · intro i hi
            simp only [mem_filter] at hi
            simp only [Finset.mem_insert, Finset.mem_singleton]
            omega
          · intros; exact hG0 _
      _ = G (-1) + G 0 + G 1 := by
          rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]; ring
      _ = _ := by
          have g0 : G 0 = 1 / (t * (1 - t ^ 2)) := by
            simp only [hG, Int.cast_zero, zero_sub, abs_neg, neg_sq]
            rw [abs_of_pos ht0, abs_of_pos (by nlinarith : (0 : ℝ) < 1 - t ^ 2)]
          have g1 : G 1 = 1 / ((1 - t) * t * (2 - t)) := by
            simp only [hG, Int.cast_one]
            rw [abs_of_pos (by linarith : (0 : ℝ) < 1 - t), abs_of_pos (by nlinarith : (0 : ℝ) < 1 - (1 - t) ^ 2)]
            congr 1; ring
          have gm : G (-1) = 1 / ((1 + t) * t * (2 + t)) := by
            simp only [hG, Int.cast_neg, Int.cast_one]
            rw [abs_of_neg (by linarith : (-1 : ℝ) - t < 0), abs_of_neg (by nlinarith : 1 - ((-1 : ℝ) - t) ^ 2 < 0)]
            congr 1; ring
          rw [g0, g1, gm]; ring
  unfold o2_E
  linarith

lemma o2_E_pos (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 1 / 2) : 0 < o2_E t := by
  unfold o2_E
  have a1 : (0 : ℝ) < 1 - t := by linarith
  have a2 : (0 : ℝ) < 2 - t := by linarith
  have a6 : (0 : ℝ) < 1 - t ^ 2 := by nlinarith
  positivity

noncomputable def o2_sUB (b : ℝ) : ℝ :=
  1 - 2 * ((3141592 / 1000000) * (1 - 2 * b) / 4 - ((3141592 / 1000000) * (1 - 2 * b) / 4) ^ 3 / 6) ^ 2

noncomputable def o2_Eub (a b : ℝ) : ℝ :=
  1 / (a * (1 - b ^ 2)) + 1 / ((1 - b) * a * (2 - b)) + 1 / ((1 + a) * a * (2 + a)) +
    1 / (2 * (1 - b) * (2 - b)) + 1 / (2 * (1 + a) * (2 + a))

lemma o2_sin_ub (b : ℝ) (hb0 : 0 ≤ b) (hb : b ≤ 1 / 2) : Real.sin (π * b) ≤ o2_sUB b := by
  set θ : ℝ := π * (1 - 2 * b) / 4 with hθ
  set y : ℝ := (3141592 / 1000000) * (1 - 2 * b) / 4 with hy
  have hs : Real.sin (π * b) = 1 - 2 * Real.sin θ ^ 2 := by
    rw [show π * b = π / 2 - 2 * θ by rw [hθ]; ring, Real.sin_pi_div_two_sub, Real.cos_two_mul]
    have := Real.sin_sq_add_cos_sq θ
    linarith
  have hp1 := Real.pi_gt_d6
  have hp2 := Real.pi_le_four
  have h12 : 0 ≤ 1 - 2 * b := by linarith
  have hyθ : y ≤ θ := by rw [hy, hθ]; nlinarith
  have hy0 : 0 ≤ y := by rw [hy]; positivity
  have hθ1 : θ ≤ 1 := by rw [hθ]; nlinarith
  have hy1 : y ≤ 1 := hyθ.trans hθ1
  have hz0 : 0 ≤ y - y ^ 3 / 6 := by nlinarith [mul_nonneg hy0 (show 0 ≤ 1 - y ^ 2 by nlinarith)]
  have hz : y - y ^ 3 / 6 ≤ θ - θ ^ 3 / 6 := by
    have := mul_nonneg (sub_nonneg.mpr hyθ) (show 0 ≤ 1 - (θ ^ 2 + θ * y + y ^ 2) / 6 by nlinarith)
    nlinarith
  have hsin := Real.sin_ge_sub_cube (show 0 ≤ θ by linarith)
  have hsq : (y - y ^ 3 / 6) ^ 2 ≤ Real.sin θ ^ 2 := pow_le_pow_left₀ hz0 (hz.trans hsin) 2
  rw [hs]
  unfold o2_sUB
  rw [← hy]
  linarith

lemma o2_piece (a b t : ℝ) (ha : 0 < a) (hat : a ≤ t) (htb : t ≤ b) (hb : b ≤ 1 / 2)
    (hnum : o2_sUB b * o2_Eub a b ≤ 113 / 100 * (2 * (3141592 / 1000000))) :
    Real.sin (π * t) / (2 * π) * o2_E t ≤ 113 / 100 := by
  have ht0 : 0 < t := by linarith
  have hp := Real.pi_gt_d6
  have hs0 : 0 ≤ Real.sin (π * t) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith [Real.pi_pos])
  have hsb : Real.sin (π * t) ≤ Real.sin (π * b) :=
    Real.sin_le_sin_of_le_of_le_pi_div_two (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
      (by nlinarith [Real.pi_pos])
  have hsU := o2_sin_ub b (by linarith) hb
  have hE : o2_E t ≤ o2_Eub a b := by
    unfold o2_E o2_Eub
    have b1 : (0 : ℝ) < 1 - b := by linarith
    have b2 : (0 : ℝ) < 2 - b := by linarith
    have b3 : (0 : ℝ) < 1 - b ^ 2 := by nlinarith
    have t3 : 1 - b ^ 2 ≤ 1 - t ^ 2 := by nlinarith
    have k1 : 1 / (t * (1 - t ^ 2)) ≤ 1 / (a * (1 - b ^ 2)) :=
      one_div_le_one_div_of_le (by positivity) (mul_le_mul hat t3 b3.le ht0.le)
    have k2 : 1 / ((1 - t) * t * (2 - t)) ≤ 1 / ((1 - b) * a * (2 - b)) :=
      one_div_le_one_div_of_le (by positivity)
        (mul_le_mul (mul_le_mul (by linarith) hat ha.le (by linarith)) (by linarith) b2.le (by nlinarith))
    have k3 : 1 / ((1 + t) * t * (2 + t)) ≤ 1 / ((1 + a) * a * (2 + a)) :=
      one_div_le_one_div_of_le (by positivity)
        (mul_le_mul (mul_le_mul (by linarith) hat ha.le (by linarith)) (by linarith) (by linarith)
          (by positivity))
    have k4 : 1 / (2 * (1 - t) * (2 - t)) ≤ 1 / (2 * (1 - b) * (2 - b)) :=
      one_div_le_one_div_of_le (by positivity)
        (mul_le_mul (by linarith) (by linarith) b2.le (by linarith))
    have k5 : 1 / (2 * (1 + t) * (2 + t)) ≤ 1 / (2 * (1 + a) * (2 + a)) :=
      one_div_le_one_div_of_le (by positivity)
        (mul_le_mul (by linarith) (by linarith) (by linarith) (by positivity))
    linarith
  have hE0 := o2_E_pos t ht0 (by linarith)
  have hU0 : 0 ≤ o2_sUB b := (Real.sin_nonneg_of_nonneg_of_le_pi (by nlinarith [Real.pi_pos])
    (by nlinarith [Real.pi_pos])).trans hsU
  have hprod : Real.sin (π * t) * o2_E t ≤ o2_sUB b * o2_Eub a b :=
    mul_le_mul (hsb.trans hsU) hE hE0.le hU0
  rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
  nlinarith

lemma o2_E_small (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 3 / 20) :
    Real.sin (π * t) / (2 * π) * o2_E t ≤ 113 / 100 := by
  have hE0 := o2_E_pos t ht0 (by linarith)
  have hs : Real.sin (π * t) ≤ π * t := Real.sin_le (by positivity)
  have h1 : Real.sin (π * t) / (2 * π) * o2_E t ≤ t / 2 * o2_E t := by
    apply mul_le_mul_of_nonneg_right _ hE0.le
    rw [div_le_iff₀ (by positivity)]
    nlinarith [Real.pi_pos]
  refine h1.trans ?_
  have a1 : (0 : ℝ) < 1 - t := by linarith
  have a2 : (0 : ℝ) < 2 - t := by linarith
  have a6 : (0 : ℝ) < 1 - t ^ 2 := by nlinarith
  have hexp : t / 2 * o2_E t = (1 / (1 - t ^ 2) + 1 / ((1 - t) * (2 - t)) + 1 / ((1 + t) * (2 + t)) +
      t / (2 * (1 - t) * (2 - t)) + t / (2 * (1 + t) * (2 + t))) / 2 := by
    unfold o2_E
    field_simp
  rw [hexp]
  have k1 : 1 / (1 - t ^ 2) ≤ 400 / 391 := by
    rw [div_le_div_iff₀ a6 (by norm_num)]; nlinarith
  have k2 : 1 / ((1 - t) * (2 - t)) ≤ 400 / 629 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have k3 : 1 / ((1 + t) * (2 + t)) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have k4 : t / (2 * (1 - t) * (2 - t)) ≤ 3 / 20 / (2 * 629 / 400) := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have k5 : t / (2 * (1 + t) * (2 + t)) ≤ 3 / 20 / 4 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  linarith

lemma o2_E_num (t : ℝ) (ht0 : 0 < t) (ht1 : t ≤ 1 / 2) :
    Real.sin (π * t) / (2 * π) * o2_E t ≤ 113 / 100 := by
  rcases le_or_gt t (3 / 20) with hsm | ht
  · exact o2_E_small t ht0 hsm
  rcases le_or_gt t (16 / 100 : ℝ) with h0 | h0
  · exact o2_piece (15 / 100 : ℝ) (16 / 100 : ℝ) t (by norm_num) (by linarith) h0 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (17 / 100 : ℝ) with h1 | h1
  · exact o2_piece (16 / 100 : ℝ) (17 / 100 : ℝ) t (by norm_num) (by linarith) h1 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (18 / 100 : ℝ) with h2 | h2
  · exact o2_piece (17 / 100 : ℝ) (18 / 100 : ℝ) t (by norm_num) (by linarith) h2 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (19 / 100 : ℝ) with h3 | h3
  · exact o2_piece (18 / 100 : ℝ) (19 / 100 : ℝ) t (by norm_num) (by linarith) h3 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (20 / 100 : ℝ) with h4 | h4
  · exact o2_piece (19 / 100 : ℝ) (20 / 100 : ℝ) t (by norm_num) (by linarith) h4 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (21 / 100 : ℝ) with h5 | h5
  · exact o2_piece (20 / 100 : ℝ) (21 / 100 : ℝ) t (by norm_num) (by linarith) h5 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (22 / 100 : ℝ) with h6 | h6
  · exact o2_piece (21 / 100 : ℝ) (22 / 100 : ℝ) t (by norm_num) (by linarith) h6 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (23 / 100 : ℝ) with h7 | h7
  · exact o2_piece (22 / 100 : ℝ) (23 / 100 : ℝ) t (by norm_num) (by linarith) h7 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (24 / 100 : ℝ) with h8 | h8
  · exact o2_piece (23 / 100 : ℝ) (24 / 100 : ℝ) t (by norm_num) (by linarith) h8 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (25 / 100 : ℝ) with h9 | h9
  · exact o2_piece (24 / 100 : ℝ) (25 / 100 : ℝ) t (by norm_num) (by linarith) h9 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (26 / 100 : ℝ) with h10 | h10
  · exact o2_piece (25 / 100 : ℝ) (26 / 100 : ℝ) t (by norm_num) (by linarith) h10 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (27 / 100 : ℝ) with h11 | h11
  · exact o2_piece (26 / 100 : ℝ) (27 / 100 : ℝ) t (by norm_num) (by linarith) h11 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (28 / 100 : ℝ) with h12 | h12
  · exact o2_piece (27 / 100 : ℝ) (28 / 100 : ℝ) t (by norm_num) (by linarith) h12 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (29 / 100 : ℝ) with h13 | h13
  · exact o2_piece (28 / 100 : ℝ) (29 / 100 : ℝ) t (by norm_num) (by linarith) h13 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (30 / 100 : ℝ) with h14 | h14
  · exact o2_piece (29 / 100 : ℝ) (30 / 100 : ℝ) t (by norm_num) (by linarith) h14 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (31 / 100 : ℝ) with h15 | h15
  · exact o2_piece (30 / 100 : ℝ) (31 / 100 : ℝ) t (by norm_num) (by linarith) h15 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (32 / 100 : ℝ) with h16 | h16
  · exact o2_piece (31 / 100 : ℝ) (32 / 100 : ℝ) t (by norm_num) (by linarith) h16 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (33 / 100 : ℝ) with h17 | h17
  · exact o2_piece (32 / 100 : ℝ) (33 / 100 : ℝ) t (by norm_num) (by linarith) h17 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (34 / 100 : ℝ) with h18 | h18
  · exact o2_piece (33 / 100 : ℝ) (34 / 100 : ℝ) t (by norm_num) (by linarith) h18 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (35 / 100 : ℝ) with h19 | h19
  · exact o2_piece (34 / 100 : ℝ) (35 / 100 : ℝ) t (by norm_num) (by linarith) h19 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (36 / 100 : ℝ) with h20 | h20
  · exact o2_piece (35 / 100 : ℝ) (36 / 100 : ℝ) t (by norm_num) (by linarith) h20 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (37 / 100 : ℝ) with h21 | h21
  · exact o2_piece (36 / 100 : ℝ) (37 / 100 : ℝ) t (by norm_num) (by linarith) h21 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (38 / 100 : ℝ) with h22 | h22
  · exact o2_piece (37 / 100 : ℝ) (38 / 100 : ℝ) t (by norm_num) (by linarith) h22 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (39 / 100 : ℝ) with h23 | h23
  · exact o2_piece (38 / 100 : ℝ) (39 / 100 : ℝ) t (by norm_num) (by linarith) h23 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (40 / 100 : ℝ) with h24 | h24
  · exact o2_piece (39 / 100 : ℝ) (40 / 100 : ℝ) t (by norm_num) (by linarith) h24 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (41 / 100 : ℝ) with h25 | h25
  · exact o2_piece (40 / 100 : ℝ) (41 / 100 : ℝ) t (by norm_num) (by linarith) h25 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (42 / 100 : ℝ) with h26 | h26
  · exact o2_piece (41 / 100 : ℝ) (42 / 100 : ℝ) t (by norm_num) (by linarith) h26 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (43 / 100 : ℝ) with h27 | h27
  · exact o2_piece (42 / 100 : ℝ) (43 / 100 : ℝ) t (by norm_num) (by linarith) h27 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (44 / 100 : ℝ) with h28 | h28
  · exact o2_piece (43 / 100 : ℝ) (44 / 100 : ℝ) t (by norm_num) (by linarith) h28 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (45 / 100 : ℝ) with h29 | h29
  · exact o2_piece (44 / 100 : ℝ) (45 / 100 : ℝ) t (by norm_num) (by linarith) h29 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (46 / 100 : ℝ) with h30 | h30
  · exact o2_piece (45 / 100 : ℝ) (46 / 100 : ℝ) t (by norm_num) (by linarith) h30 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (47 / 100 : ℝ) with h31 | h31
  · exact o2_piece (46 / 100 : ℝ) (47 / 100 : ℝ) t (by norm_num) (by linarith) h31 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (48 / 100 : ℝ) with h32 | h32
  · exact o2_piece (47 / 100 : ℝ) (48 / 100 : ℝ) t (by norm_num) (by linarith) h32 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  rcases le_or_gt t (49 / 100 : ℝ) with h33 | h33
  · exact o2_piece (48 / 100 : ℝ) (49 / 100 : ℝ) t (by norm_num) (by linarith) h33 (by norm_num) (by norm_num [o2_sUB, o2_Eub])
  exact o2_piece (49 / 100 : ℝ) (50 / 100 : ℝ) t (by norm_num) (by linarith) (by linarith) (by norm_num) (by norm_num [o2_sUB, o2_Eub])

lemma o2_unscaled (t : ℝ) (s : Finset ℤ) : ∑ i ∈ s, ‖cSin2 ((i : ℝ) - t)‖ ≤ 113 / 100 := by
  set k : ℤ := round t with hk
  set t₁ : ℝ := t - k with ht₁
  have habs : |t₁| ≤ 1 / 2 := abs_sub_round t
  have e : ∑ i ∈ s, ‖cSin2 ((i : ℝ) - t)‖ = ∑ j ∈ s.image (fun i => i - k), ‖cSin2 ((j : ℝ) - t₁)‖ := by
    rw [Finset.sum_image (fun a _ b _ h => sub_left_injective h)]
    refine sum_congr rfl (fun i _ => ?_)
    congr 2; rw [ht₁]; push_cast; ring
  rw [e]
  set s' := s.image (fun i => i - k)
  rcases lt_trichotomy t₁ 0 with hneg | hzero | hpos
  · have e2 : ∑ j ∈ s', ‖cSin2 ((j : ℝ) - t₁)‖ = ∑ j ∈ s'.image (fun j => -j), ‖cSin2 ((j : ℝ) - (-t₁))‖ := by
      rw [Finset.sum_image (fun a _ b _ h => neg_injective h)]
      refine sum_congr rfl (fun j _ => ?_)
      rw [show (((-j : ℤ) : ℝ) - -t₁) = -((j : ℝ) - t₁) by push_cast; ring, o2_c_neg]
    rw [e2]
    have h1 : -t₁ ≤ 1 / 2 := by have := neg_abs_le t₁; linarith [abs_neg t₁]
    exact (o2_unscaled_pos (-t₁) (by linarith) (by rw [abs_of_neg hneg] at habs; linarith) _).trans
      (o2_E_num (-t₁) (by linarith) (by rw [abs_of_neg hneg] at habs; linarith))
  · rw [hzero]
    simp only [sub_zero]
    have hz : ∀ j ∈ s', ‖cSin2 (j : ℝ)‖ ≠ 0 → j ∈ ({-1, 0, 1} : Finset ℤ) := by
      intro j _ hj
      by_contra hn
      apply hj
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hn
      rw [o2_c_int, if_neg hn.2.1, if_neg (by omega), norm_zero]
    calc ∑ j ∈ s', ‖cSin2 (j : ℝ)‖ = ∑ j ∈ s'.filter (fun j => j ∈ ({-1, 0, 1} : Finset ℤ)), ‖cSin2 (j : ℝ)‖ :=
          (Finset.sum_filter_of_ne hz).symm
      _ ≤ ∑ j ∈ ({-1, 0, 1} : Finset ℤ), ‖cSin2 (j : ℝ)‖ :=
          Finset.sum_le_sum_of_subset_of_nonneg (fun j hj => (mem_filter.mp hj).2) (fun _ _ _ => norm_nonneg _)
      _ = 1 / 4 + 1 / 2 + 1 / 4 := by
          rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]
          push_cast
          rw [o2_cm1, o2_c0, o2_c1]
          norm_num
      _ ≤ 113 / 100 := by norm_num
  · exact (o2_unscaled_pos t₁ hpos (by rw [abs_of_pos hpos] at habs; exact habs) _).trans
      (o2_E_num t₁ hpos (by rw [abs_of_pos hpos] at habs; exact habs))

lemma o2_unscaled_tsum (t : ℝ) : Summable (fun i : ℤ => ‖cSin2 ((i : ℝ) - t)‖) ∧
    ∑' i : ℤ, ‖cSin2 ((i : ℝ) - t)‖ ≤ 113 / 100 :=
  ⟨summable_of_sum_le (fun _ => norm_nonneg _) (o2_unscaled t),
    tsum_le_of_sum_le' (by norm_num) (o2_unscaled t)⟩

/-! ## 5. The dilated mass (FB §3.2), `L = 1.14` -/

lemma o2_scaled (m : ℕ) (hm : 16000000 ≤ m) (t : ℝ) (s : Finset ℤ) :
    ∑ u ∈ s, ‖cSin2 ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ 114 / 100 := by
  set lam : ℝ := (m : ℝ) / ((m : ℝ) + 1) with hlam
  have hm' : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hb : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hl0 : 999 / 1000 ≤ lam := by rw [hlam, le_div_iff₀ hb]; linarith
  have hl1 : lam ≤ 1 := by rw [hlam, div_le_iff₀ hb]; linarith
  have h1l : 1 - lam = 1 / ((m : ℝ) + 1) := by rw [hlam]; field_simp; ring
  set f : ℤ → ℝ := fun u => ‖cSin2 (lam * ((u : ℝ) - t))‖ with hf
  have e1 : ∑ u ∈ s.filter (fun u => ⌈t⌉ + 20 ≤ u), f u + ∑ u ∈ s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u), f u =
      ∑ u ∈ s, f u := sum_filter_add_sum_filter_not _ _ _
  have e2 : ∑ u ∈ (s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u)).filter (fun u => u ≤ ⌊t⌋ - 20), f u +
      ∑ u ∈ (s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u)).filter (fun u => ¬ u ≤ ⌊t⌋ - 20), f u =
      ∑ u ∈ s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u), f u := sum_filter_add_sum_filter_not _ _ _
  have hR : ∑ u ∈ s.filter (fun u => ⌈t⌉ + 20 ≤ u), f u ≤ 1 / 4000 := by
    have h := o2_tail lam t hl0 hl1 (⌈t⌉ + 20) 20 (by norm_num) (by push_cast; linarith [Int.le_ceil t])
      (s.filter (fun u => ⌈t⌉ + 20 ≤ u)) (fun u hu => (mem_filter.mp hu).2)
    rw [show (19 / 100 : ℝ) / (2 * (20 - 1) * 20) = 1 / 4000 by norm_num] at h
    exact h
  have hL : ∑ u ∈ (s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u)).filter (fun u => u ≤ ⌊t⌋ - 20), f u ≤ 1 / 4000 := by
    have h := o2_tail_neg lam t hl0 hl1 (⌊t⌋ - 20) 20 (by norm_num) (by push_cast; linarith [Int.floor_le t])
      ((s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u)).filter (fun u => u ≤ ⌊t⌋ - 20)) (fun u hu => (mem_filter.mp hu).2)
    rw [show (19 / 100 : ℝ) / (2 * (20 - 1) * 20) = 1 / 4000 by norm_num] at h
    exact h
  set sM := (s.filter (fun u => ¬ ⌈t⌉ + 20 ≤ u)).filter (fun u => ¬ u ≤ ⌊t⌋ - 20) with hsM
  have hcard : (sM.card : ℝ) ≤ 40 := by
    have hsub : sM ⊆ Finset.Icc (⌊t⌋ - 19) (⌈t⌉ + 19) := by
      intro u hu
      simp only [hsM, mem_filter] at hu
      rw [Finset.mem_Icc]; omega
    have h1 := Finset.card_le_card hsub
    rw [Int.card_Icc] at h1
    have h2 := Int.ceil_le_floor_add_one t
    have h3 : sM.card ≤ 40 := by omega
    exact_mod_cast h3
  have hterm : ∀ u ∈ sM, f u ≤ ‖cSin2 ((u : ℝ) - t)‖ + 2 * π * (20 / ((m : ℝ) + 1)) := by
    intro u hu
    simp only [hsM, mem_filter] at hu
    have hu1 : (u : ℝ) ≤ t + 20 := by
      have : u ≤ ⌈t⌉ + 19 := by omega
      have h' : (u : ℝ) ≤ ((⌈t⌉ + 19 : ℤ) : ℝ) := by exact_mod_cast this
      push_cast at h'
      linarith [Int.ceil_lt_add_one t]
    have hu2 : t - 20 ≤ (u : ℝ) := by
      have : ⌊t⌋ - 19 ≤ u := by omega
      have h' : ((⌊t⌋ - 19 : ℤ) : ℝ) ≤ (u : ℝ) := by exact_mod_cast this
      push_cast at h'
      linarith [Int.sub_one_lt_floor t]
    have hw : |(u : ℝ) - t| ≤ 20 := abs_le.mpr ⟨by linarith, by linarith⟩
    have hd := o2_c_lip (lam * ((u : ℝ) - t)) ((u : ℝ) - t)
    have hn := norm_sub_norm_le (cSin2 (lam * ((u : ℝ) - t))) (cSin2 ((u : ℝ) - t))
    have hx : |lam * ((u : ℝ) - t) - ((u : ℝ) - t)| ≤ 20 / ((m : ℝ) + 1) := by
      rw [show lam * ((u : ℝ) - t) - ((u : ℝ) - t) = -((1 - lam) * ((u : ℝ) - t)) by ring, abs_neg, abs_mul,
        abs_of_nonneg (by linarith), h1l, one_div_mul_eq_div]
      exact div_le_div_of_nonneg_right hw hb.le
    have : 2 * π * |lam * ((u : ℝ) - t) - ((u : ℝ) - t)| ≤ 2 * π * (20 / ((m : ℝ) + 1)) := by gcongr
    simp only [hf]
    linarith
  have hM : ∑ u ∈ sM, f u ≤ 113 / 100 + 40 * (2 * π * (20 / ((m : ℝ) + 1))) := by
    calc ∑ u ∈ sM, f u ≤ ∑ u ∈ sM, (‖cSin2 ((u : ℝ) - t)‖ + 2 * π * (20 / ((m : ℝ) + 1))) := sum_le_sum hterm
      _ = ∑ u ∈ sM, ‖cSin2 ((u : ℝ) - t)‖ + sM.card * (2 * π * (20 / ((m : ℝ) + 1))) := by
          rw [sum_add_distrib, sum_const, nsmul_eq_mul]
      _ ≤ 113 / 100 + 40 * (2 * π * (20 / ((m : ℝ) + 1))) := by
          gcongr
          exact o2_unscaled t sM
  have hsmall : 40 * (2 * π * (20 / ((m : ℝ) + 1))) ≤ 1 / 2000 := by
    have hp := Real.pi_le_four
    rw [show 40 * (2 * π * (20 / ((m : ℝ) + 1))) = 1600 * π / ((m : ℝ) + 1) by ring, div_le_div_iff₀ hb (by norm_num)]
    nlinarith
  have : ∑ u ∈ s, f u ≤ 114 / 100 := by
    linarith
  exact this

lemma o2_hL (m : ℕ) (hm : 16000000 ≤ m) : ∀ t : ℝ,
    Summable (fun u : ℤ => ‖cSin2 ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖) ∧
      ∑' u : ℤ, ‖cSin2 ((m : ℝ) / ((m : ℝ) + 1) * ((u : ℝ) - t))‖ ≤ 114 / 100 :=
  fun t => ⟨summable_of_sum_le (fun _ => norm_nonneg _) (o2_scaled m hm t),
    tsum_le_of_sum_le' (by norm_num) (o2_scaled m hm t)⟩

end F12S.R10
