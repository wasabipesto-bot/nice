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

lemma o2_c1 : cSin2 1 = -1 / 4 := by
  have h := o2_c_int 1; norm_num at h; exact h

lemma o2_cm1 : cSin2 (-1) = -1 / 4 := by
  have h := o2_c_int (-1); norm_num at h; exact h

/-! ## 2. Pointwise bounds -/

lemma o2_c_norm (u : ℝ) (h0 : u ≠ 0) (h1 : u ≠ 1) (h2 : u ≠ -1) :
    ‖cSin2 u‖ = |Real.sin (π * u)| / (2 * π * |u| * |1 - u ^ 2|) := by
  have h := congrArg (‖·‖) (x4_cSin2_closed u)
  simp only [norm_mul, Complex.norm_real, Complex.norm_I, mul_one, Real.norm_eq_abs] at h
  have hs : ‖1 - eX (-u)‖ = 2 * |Real.sin (π * u)| := by
    rw [norm_sub_rev, x4_eX, F12.norm_ee_sub_one, mul_neg, Real.sin_neg, abs_neg]
  rw [hs] at h
  have hA : |4 * π * u * (1 - u ^ 2)| = 4 * π * |u| * |1 - u ^ 2| := by
    rw [abs_mul, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 4 * π)]
  have hu : 0 < |u| := abs_pos.mpr h0
  have hv : 0 < |1 - u ^ 2| := by
    apply abs_pos.mpr
    intro h'
    have : (u - 1) * (u + 1) = 0 := by linear_combination -h'
    rcases mul_eq_zero.mp this with h'' | h''
    · exact h1 (by linarith)
    · exact h2 (by linarith)
  rw [hA] at h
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
  have key : |u| ^ 3 ≤ 18 / 100 * (2 * π * |u| * (|u| ^ 2 - 1)) := by nlinarith
  calc |Real.sin (π * u)| * |u| ^ 3 ≤ 1 * |u| ^ 3 := by gcongr
    _ ≤ _ := by linarith

lemma o2_c_lip (u v : ℝ) : ‖cSin2 u - cSin2 v‖ ≤ 2 * π * |u - v| := by
  have hii : ∀ w : ℝ, IntervalIntegrable (fun t : ℝ => (Real.sin (π * t) ^ 2 : ℂ) * eX (-w * t))
      MeasureTheory.volume 0 1 := by
    intro w; apply Continuous.intervalIntegrable; unfold eX; fun_prop
  unfold cSin2
  rw [← intervalIntegral.integral_sub (hii u) (hii v)]
  refine (intervalIntegral.norm_integral_le_of_norm_le_const (fun t ht => ?_)).trans (le_of_eq (by simp))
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
      have := abs_nonneg (u - v)
      nlinarith [Real.pi_pos]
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
          simp only at this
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
    have hl3 : (99 / 100 : ℝ) ≤ lam ^ 3 := by nlinarith
    rw [div_le_iff₀ (by positivity), mul_one_div, mul_div_assoc', le_div_iff₀ (by nlinarith)]
    have : (w - 1) * w * (w + 1) ≤ w ^ 3 := by nlinarith
    have h3 : 0 < w ^ 3 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hl3 h3.le]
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
    rw [← o2_c_neg]; congr 1; push_cast; ring
  rw [e]
  refine o2_tail lam (-t) hl0 hl1 (-u₁) W hW (by push_cast; linarith) _ (fun j hj => ?_)
  rw [Finset.mem_image] at hj
  obtain ⟨u, hu, rfl⟩ := hj
  have := hs u hu
  omega
