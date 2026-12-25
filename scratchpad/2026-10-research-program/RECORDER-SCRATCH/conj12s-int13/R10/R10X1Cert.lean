import R10X1Ft

/-!
# Round 10, leg L2, part 2 (`R10X1Cert`): X1 `cert1` (XII5 Lemmas 3 (iii), 6; F (1))

Every square label of the window misses every cube label (`Window.disjoint`), so the periodised minorant
`Ψ_y(φ)` is `≤ 0` at every (square address, cube position) pair (`x1_kernel_nonpos`, from `R10X1Ft`).
Averaging over the square weights `v` and the Fejér weights `w_T` gives
`0 ≥ Re Σ_{|h|<2b} F(h/b) e(−h/2b) V(h) U(h)`; the term `h = 0` is `V(0)/2`, and the frequencies
`2m ≤ |h| < 2b` cost at most `2F(2 − 2/b) + 2F(2 − 1/b) < 8/b³` (XII5 Lemma 3 (iii)).
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

lemma x1_digit_bounds (m : ℕ) (u : ℝ) : 0 ≤ digit m u ∧ digit m u ≤ m := by
  unfold digit
  have h0 := Int.fract_nonneg u
  have h1 := Int.fract_lt_one u
  constructor
  · exact Int.floor_nonneg.mpr (by positivity)
  · have : ⌊((m : ℝ) + 1) * Int.fract u⌋ < (m : ℤ) + 1 := by
      apply Int.floor_lt.mpr
      push_cast
      have : (0:ℝ) < (m : ℝ) + 1 := by positivity
      nlinarith
    omega

lemma x1_theta {m : ℕ} {φ : ℝ} {y : ℤ} (hy0 : 0 ≤ y) (hym : y ≤ m) (hne : digit m φ ≠ y) (n : ℤ) :
    1 / 2 ≤ |((m : ℝ) + 1) * ((n : ℝ) - (φ - ((y : ℝ) + 1 / 2) / ((m : ℝ) + 1)))| := by
  obtain ⟨hD0, hDm⟩ := x1_digit_bounds m φ
  set D := digit m φ with hD
  have hDdef : D = ⌊((m : ℝ) + 1) * Int.fract φ⌋ := rfl
  have hfl : (D : ℝ) ≤ ((m : ℝ) + 1) * Int.fract φ := by rw [hDdef]; exact Int.floor_le _
  have hfl2 : ((m : ℝ) + 1) * Int.fract φ < (D : ℝ) + 1 := by rw [hDdef]; exact Int.lt_floor_add_one _
  set j : ℤ := n - ⌊φ⌋ with hj
  set K : ℤ := ((m : ℤ) + 1) * j + y - D with hK
  have hK0 : K ≠ 0 := by
    intro h0
    rcases lt_trichotomy j 0 with hj0 | hj0 | hj0
    · have : ((m : ℤ) + 1) * j ≤ -((m : ℤ) + 1) := by nlinarith
      omega
    · rw [hj0] at hK; apply hne; omega
    · have : (m : ℤ) + 1 ≤ ((m : ℤ) + 1) * j := by nlinarith
      omega
  have heq : ((m : ℝ) + 1) * ((n : ℝ) - (φ - ((y : ℝ) + 1 / 2) / ((m : ℝ) + 1))) =
      (K : ℝ) + 1 / 2 - (((m : ℝ) + 1) * Int.fract φ - D) := by
    have hB : (m : ℝ) + 1 ≠ 0 := by positivity
    rw [hK, hj, Int.fract]
    push_cast
    field_simp
    ring
  rw [heq]
  rcases lt_or_gt_of_ne hK0 with h | h
  · have : (K : ℝ) ≤ -1 := by exact_mod_cast (show K ≤ -1 by omega)
    rw [le_abs']; left; linarith
  · have : (1 : ℝ) ≤ K := by exact_mod_cast (show 1 ≤ K by omega)
    rw [le_abs']; right; linarith

lemma x1_isum (T : ℕ) : ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, ((T : ℤ) - |κ|) = (T : ℤ) ^ 2 := by
  induction T with
  | zero => simp
  | succ T ih =>
    have hs : Finset.Ioo (-((T + 1 : ℕ) : ℤ)) ((T + 1 : ℕ) : ℤ) = Finset.Icc (-(T : ℤ)) T := by
      ext κ; simp only [Finset.mem_Ioo, Finset.mem_Icc]; push_cast; omega
    rw [hs]
    have h1 : ∑ κ ∈ Finset.Icc (-(T : ℤ)) T, (((T + 1 : ℕ) : ℤ) - |κ|) =
        ∑ κ ∈ Finset.Icc (-(T : ℤ)) T, (((T : ℤ) - |κ|) + 1) := by
      refine Finset.sum_congr rfl (fun κ _ => ?_); push_cast; ring
    have h2 : ∑ κ ∈ Finset.Icc (-(T : ℤ)) T, ((T : ℤ) - |κ|) =
        ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, ((T : ℤ) - |κ|) := by
      refine (Finset.sum_subset Finset.Ioo_subset_Icc_self (fun κ h1 h2 => ?_)).symm
      simp only [Finset.mem_Icc, Finset.mem_Ioo, not_and_or, not_lt] at h1 h2
      rcases abs_cases κ with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> omega
    rw [h1, Finset.sum_add_distrib, h2, ih, Finset.sum_const, Int.card_Icc]
    have : (T : ℤ) + 1 - -(T : ℤ) = ((2 * T + 1 : ℕ) : ℤ) := by push_cast; ring
    rw [this, Int.toNat_natCast]
    push_cast; ring

lemma x1_wsum {T : ℕ} (hT : 1 ≤ T) : ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, wT T κ = 1 := by
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  have hc : ∀ κ ∈ Finset.Ioo (-(T : ℤ)) T, wT T κ = ((((T : ℤ) - |κ| : ℤ) : ℝ)) / (T : ℝ) ^ 2 := by
    intro κ hκ
    simp only [Finset.mem_Ioo] at hκ
    have hk : |κ| < (T : ℤ) := abs_lt.mpr hκ
    have hk' : |(κ : ℝ)| < (T : ℝ) := by
      rw [← Int.cast_abs]; exact_mod_cast hk
    unfold wT
    rw [max_eq_right (by linarith)]
    push_cast [Int.cast_abs]
    ring
  rw [Finset.sum_congr rfl hc, ← Finset.sum_div, ← Int.cast_sum, x1_isum]
  push_cast
  field_simp

lemma x1_Fmin_zero : Fmin 0 = 1 / 2 := by
  unfold Fmin; simp; norm_num

lemma x1_Fmin_nonneg (t : ℝ) : 0 ≤ Fmin t := by
  unfold Fmin
  split_ifs with h
  · have hs : Real.sin (π * |t|) = -Real.sin (π * (2 - |t|)) := by
      rw [show π * |t| = 2 * π - π * (2 - |t|) by ring, Real.sin_two_pi_sub]
    have hu : 0 ≤ π * (2 - |t|) := mul_nonneg Real.pi_pos.le (by linarith)
    have hle := Real.sin_le hu
    have : Real.sin (π * (2 - |t|)) / π ≤ 2 - |t| := by
      rw [div_le_iff₀ Real.pi_pos]; linarith
    rw [hs, neg_div]
    linarith
  · exact le_refl 0

lemma x1_Fmin_tail {a : ℝ} (ha0 : 0 < a) (ha2 : a ≤ 2) : Fmin (2 - a) ≤ π ^ 2 * a ^ 3 / 24 := by
  rw [x1_Fmin_of_le (by linarith) (by linarith)]
  have hs : Real.sin (π * (2 - a)) = -Real.sin (π * a) := by
    rw [show π * (2 - a) = 2 * π - π * a by ring, Real.sin_two_pi_sub]
  have hpi := Real.pi_pos
  have hc := Real.sin_gt_sub_cube (mul_pos hpi ha0)
  have : a - π ^ 2 * a ^ 3 / 6 ≤ Real.sin (π * a) / π := by
    rw [le_div_iff₀ hpi]; nlinarith
  rw [hs, neg_div]
  linarith

lemma x1_eX_zero : eX 0 = 1 := by simp [eX]

lemma x1_norm_eX (t : ℝ) : ‖eX t‖ = 1 := by
  unfold eX
  rw [show (2 * (π : ℂ) * Complex.I * (t : ℂ)) = ((2 * π * t : ℝ) : ℂ) * Complex.I by push_cast; ring]
  exact Complex.norm_exp_ofReal_mul_I _

lemma x1_norm_U {m x T : ℕ} (hT : 1 ≤ T) (k₀ h : ℤ) : ‖Ucube m x T k₀ h‖ ≤ 1 := by
  unfold Ucube
  refine (norm_sum_le _ _).trans ?_
  rw [← x1_wsum hT]
  refine Finset.sum_le_sum (fun κ _ => ?_)
  rw [norm_mul, x1_norm_eX, mul_one, Complex.norm_real, Real.norm_eq_abs]
  apply le_of_eq; apply abs_of_nonneg
  unfold wT; positivity

lemma x1_norm_V {m x : ℕ} (ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a) (h : ℤ) :
    ‖Vsq m x ε S v h‖ ≤ ∑ a ∈ S, v a := by
  unfold Vsq
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum (fun a _ => ?_))
  rw [norm_mul, x1_norm_eX, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hv a)]

/-- X1 `cert1` (XII5 Lemmas 3 and 6, F (1)) -/
theorem cert1 {m x E : ℕ} {ε A lo hi : ℤ} (hm : 2 ≤ m) (hW : Window m x E ε A lo hi) {T : ℕ} (hT : 1 ≤ T)
    {k₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi)
    (S : Finset ℤ) (hS : ∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a)
    (hV1 : ∑ a ∈ S, v a ≤ 1) :
    (∑ a ∈ S, v a) / 2 ≤
      (∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖) + 8 / ((m : ℝ) + 1) ^ 3 := by
  set B : ℝ := (m : ℝ) + 1 with hBdef
  have hB0 : 0 < B := by positivity
  have hBne : B ≠ 0 := hB0.ne'
  set H : Finset ℤ := Finset.Ioo (-(2 * ((m : ℤ) + 1))) (2 * ((m : ℤ) + 1)) with hH
  set y : ℤ → ℤ := fun a => square m x ε a with hy
  set φ : ℤ → ℝ := fun k => phase m x k / m with hφ
  set θ : ℤ → ℤ → ℝ := fun a κ => φ (k₀ + κ) - ((y a : ℝ) + 1 / 2) / B with hθ
  set K : ℝ → ℂ := fun t => ∑ h ∈ H, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * t) with hKdef
  set I : Finset ℤ := Finset.Ioo (-(T : ℤ)) T with hI
  -- every pair has a non-positive kernel
  have hK : ∀ a ∈ S, ∀ κ ∈ I, (K (θ a κ)).re ≤ 0 := by
    intro a ha κ hκ
    simp only [hI, Finset.mem_Ioo] at hκ
    obtain ⟨hy0, hym⟩ := x1_digit_bounds m ((x : ℝ) ^ 2 * (ε + (m : ℝ) * a) / (m : ℝ) ^ 2)
    have hne := hW.disjoint a (k₀ + κ) (hS a ha).1 (hS a ha).2 (by omega) (by omega)
    exact x1_kernel_nonpos m (θ a κ) (x1_theta hy0 hym hne)
  -- the averaged identity
  have hterm : ∀ a κ h, ((v a * wT T κ : ℝ) : ℂ) * ((Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * θ a κ)) =
      (Fmin ((h : ℝ) / B) : ℂ) * eX (-(h : ℝ) / (2 * B)) *
        (((v a : ℂ) * eX (-(h : ℝ) * (square m x ε a : ℝ) / ((m : ℝ) + 1))) *
          ((wT T κ : ℂ) * eX ((h : ℝ) * (phase m x (k₀ + κ) / m)))) := by
    intro a κ h
    have he : eX ((h : ℝ) * θ a κ) = eX (-(h : ℝ) / (2 * B)) *
        eX (-(h : ℝ) * (square m x ε a : ℝ) / ((m : ℝ) + 1)) * eX ((h : ℝ) * (phase m x (k₀ + κ) / m)) := by
      rw [x1_eX_mul, x1_eX_mul]
      congr 1
      simp only [hθ, hφ, hy]
      rw [← hBdef]
      field_simp
      ring
    rw [he]; push_cast; ring
  have hid : ∑ a ∈ S, ∑ κ ∈ I, ((v a * wT T κ : ℝ) : ℂ) * K (θ a κ) =
      ∑ h ∈ H, (Fmin ((h : ℝ) / B) : ℂ) * eX (-(h : ℝ) / (2 * B)) *
        (Vsq m x ε S v h * Ucube m x T k₀ h) := by
    simp only [hKdef, Finset.mul_sum]
    rw [Finset.sum_congr rfl (fun a _ => Finset.sum_comm), Finset.sum_comm]
    refine Finset.sum_congr rfl (fun h _ => ?_)
    unfold Vsq Ucube
    rw [Finset.sum_mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun a _ => ?_)
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun κ _ => ?_)
    exact hterm a κ h
  have hre : (∑ h ∈ H, (Fmin ((h : ℝ) / B) : ℂ) * eX (-(h : ℝ) / (2 * B)) *
      (Vsq m x ε S v h * Ucube m x T k₀ h)).re ≤ 0 := by
    rw [← hid, Complex.re_sum]
    refine Finset.sum_nonpos (fun a ha => ?_)
    rw [Complex.re_sum]
    refine Finset.sum_nonpos (fun κ hκ => ?_)
    rw [Complex.re_ofReal_mul]
    have hw : 0 ≤ wT T κ := by unfold wT; positivity
    have := hK a ha κ hκ
    have := mul_nonneg (hv a) hw
    nlinarith
  -- the term h = 0
  set f : ℤ → ℂ := fun h => (Fmin ((h : ℝ) / B) : ℂ) * eX (-(h : ℝ) / (2 * B)) *
        (Vsq m x ε S v h * Ucube m x T k₀ h) with hf
  have h0H : (0 : ℤ) ∈ H := by simp only [hH, Finset.mem_Ioo]; omega
  have hf0 : f 0 = (((∑ a ∈ S, v a) / 2 : ℝ) : ℂ) := by
    have hV0 : Vsq m x ε S v 0 = ((∑ a ∈ S, v a : ℝ) : ℂ) := by
      unfold Vsq; push_cast
      refine Finset.sum_congr rfl (fun a _ => ?_)
      simp only [neg_zero, zero_mul, zero_div, x1_eX_zero, mul_one]
    have hU0 : Ucube m x T k₀ 0 = 1 := by
      unfold Ucube
      have : ∀ κ ∈ I, (wT T κ : ℂ) * eX (((0 : ℤ) : ℝ) * (phase m x (k₀ + κ) / m)) = (wT T κ : ℂ) := by
        intro κ _; simp only [Int.cast_zero, zero_mul, x1_eX_zero, mul_one]
      rw [Finset.sum_congr rfl this, ← Complex.ofReal_sum, x1_wsum hT, Complex.ofReal_one]
    simp only [hf, hV0, hU0, Int.cast_zero, zero_div, neg_zero, x1_eX_zero, x1_Fmin_zero]
    push_cast; ring
  have hsplit := Finset.add_sum_erase H f h0H
  rw [← hsplit, Complex.add_re, hf0, Complex.ofReal_re] at hre
  have hnorm : -(∑ h ∈ H.erase 0, f h).re ≤
      ∑ h ∈ H.erase 0, Fmin ((h : ℝ) / B) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ := by
    refine (neg_le_abs _).trans ((Complex.abs_re_le_norm _).trans ((norm_sum_le _ _).trans
      (le_of_eq (Finset.sum_congr rfl (fun h _ => ?_)))))
    simp only [hf]
    rw [norm_mul, norm_mul, norm_mul, x1_norm_eX, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (x1_Fmin_nonneg _)]
    ring
  have hmain : (∑ a ∈ S, v a) / 2 ≤
      ∑ h ∈ H.erase 0, Fmin ((h : ℝ) / B) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ := by linarith
  -- the frequencies 2m ≤ |h| ≤ 2m + 1
  set g : ℤ → ℝ := fun h => Fmin ((h : ℝ) / B) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ with hg
  have hset : H.erase 0 = insert (-2 * (m : ℤ) - 1) (insert (-2 * (m : ℤ)) (insert (2 * (m : ℤ))
      (insert (2 * (m : ℤ) + 1) ((Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0))))) := by
    ext h; simp only [hH, Finset.mem_erase, Finset.mem_Ioo, Finset.mem_insert, Finset.mem_filter]; omega
  have hsum : ∑ h ∈ H.erase 0, g h = g (-2 * (m : ℤ) - 1) + g (-2 * (m : ℤ)) + g (2 * (m : ℤ)) +
      g (2 * (m : ℤ) + 1) + ∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0), g h := by
    rw [hset, Finset.sum_insert, Finset.sum_insert, Finset.sum_insert, Finset.sum_insert]
    · ring
    all_goals simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_Ioo]; omega
  have hgle : ∀ h, g h ≤ Fmin ((h : ℝ) / B) := by
    intro h
    simp only [hg]
    have h1 := x1_norm_U (m := m) (x := x) hT k₀ h
    have h2 := (x1_norm_V ε S v hv h (m := m) (x := x)).trans hV1
    have h3 := x1_Fmin_nonneg ((h : ℝ) / B)
    have h4 := norm_nonneg (Ucube m x T k₀ h)
    have h5 := norm_nonneg (Vsq m x ε S v h)
    calc Fmin ((h : ℝ) / B) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖
        ≤ Fmin ((h : ℝ) / B) * 1 * 1 := by gcongr
      _ = Fmin ((h : ℝ) / B) := by ring
  have hF1 : Fmin (((-2 * (m : ℤ) - 1 : ℤ) : ℝ) / B) = Fmin (2 - 1 / B) := by
    rw [show (((-2 * (m : ℤ) - 1 : ℤ) : ℝ) / B) = -(2 - 1 / B) by
      push_cast; rw [hBdef]; field_simp; ring, x1_Fmin_neg]
  have hF2 : Fmin (((-2 * (m : ℤ) : ℤ) : ℝ) / B) = Fmin (2 - 2 / B) := by
    rw [show (((-2 * (m : ℤ) : ℤ) : ℝ) / B) = -(2 - 2 / B) by
      push_cast; rw [hBdef]; field_simp; ring, x1_Fmin_neg]
  have hF3 : Fmin (((2 * (m : ℤ) : ℤ) : ℝ) / B) = Fmin (2 - 2 / B) := by
    rw [show (((2 * (m : ℤ) : ℤ) : ℝ) / B) = 2 - 2 / B by
      push_cast; rw [hBdef]; field_simp; ring]
  have hF4 : Fmin (((2 * (m : ℤ) + 1 : ℤ) : ℝ) / B) = Fmin (2 - 1 / B) := by
    rw [show (((2 * (m : ℤ) + 1 : ℤ) : ℝ) / B) = 2 - 1 / B by
      push_cast; rw [hBdef]; field_simp; ring]
  have hB3 : (3 : ℝ) ≤ B := by
    have : (2 : ℝ) ≤ m := by exact_mod_cast hm
    linarith
  have ht1 := x1_Fmin_tail (a := 1 / B) (by positivity) (by rw [div_le_iff₀ hB0]; linarith)
  have ht2 := x1_Fmin_tail (a := 2 / B) (by positivity) (by rw [div_le_iff₀ hB0]; linarith)
  have htail : g (-2 * (m : ℤ) - 1) + g (-2 * (m : ℤ)) + g (2 * (m : ℤ)) + g (2 * (m : ℤ) + 1) ≤
      8 / B ^ 3 := by
    have e1 := hgle (-2 * (m : ℤ) - 1)
    have e2 := hgle (-2 * (m : ℤ))
    have e3 := hgle (2 * (m : ℤ))
    have e4 := hgle (2 * (m : ℤ) + 1)
    rw [hF1] at e1; rw [hF2] at e2; rw [hF3] at e3; rw [hF4] at e4
    have hpi := Real.pi_lt_d2
    have hpi0 := Real.pi_pos
    have hsc : π ^ 2 * (1 / B) ^ 3 / 24 + π ^ 2 * (2 / B) ^ 3 / 24 ≤ 4 / B ^ 3 := by
      rw [div_pow, div_pow, one_pow]
      have : π ^ 2 * (1 / B ^ 3) / 24 + π ^ 2 * (2 ^ 3 / B ^ 3) / 24 = (3 * π ^ 2 / 8) / B ^ 3 := by
        field_simp; ring
      rw [this]
      apply div_le_div_of_nonneg_right _ (by positivity)
      nlinarith
    have h8 : 8 / B ^ 3 = 2 * (4 / B ^ 3) := by ring
    rw [h8]
    linarith
  have hfin : ∑ h ∈ H.erase 0, g h = ∑ h ∈ H.erase 0,
      Fmin ((h : ℝ) / B) * ‖Ucube m x T k₀ h‖ * ‖Vsq m x ε S v h‖ := rfl
  rw [← hfin, hsum] at hmain
  show (∑ a ∈ S, v a) / 2 ≤ (∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0), g h) +
    8 / B ^ 3
  linarith

end F12S.R10
