import DigitSumCrude.Unimodal

/-!
# Moments of `U_N` and the lower bound near the centre (BLUEPRINT §3.15, D6.4, D6.5)

The moments are real sums: `z(x) = 2x − N(b − 1)` is written `2 * (x : ℝ) - N * ((b : ℝ) - 1)`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- a sum against `U_N` over any superset of the support -/
theorem sum_U_supp {b N : ℕ} {T : Finset ℤ} (hT : Icc 0 (N * ((b : ℤ) - 1)) ⊆ T) (F : ℤ → ℝ) :
    ∑ x ∈ T, U b N x * F x = ∑ x ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N x * F x := by
  refine (Finset.sum_subset hT fun x _ hx => ?_).symm
  have : U b N x = 0 := by
    by_contra h; exact hx (mem_Icc.2 (U_support h))
  rw [this, zero_mul]

/-- (R) of D6: one more digit -/
theorem sum_succ_mul {b : ℕ} (hb : 0 < b) (N : ℕ) (F : ℤ → ℝ) :
    ∑ x ∈ Icc 0 (((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1)), U b (N + 1) x * F x
      = (b : ℝ)⁻¹ * ∑ a ∈ range b, ∑ y ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N y * F (y + a) := by
  simp_rw [U_succ b N hb, mul_assoc, ← mul_sum, sum_mul]
  congr 1
  rw [sum_comm]
  refine sum_congr rfl fun a ha => ?_
  have ha' : (a : ℤ) ≤ b - 1 := by have := mem_range.1 ha; omega
  have hshift : ∑ x ∈ Icc 0 (((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1)), U b N (x - a) * F x
      = ∑ y ∈ Icc (-(a : ℤ)) (((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1) - a), U b N y * F (y + a) := by
    refine Finset.sum_nbij' (fun x => x - a) (fun y => y + a) ?_ ?_ ?_ ?_ ?_
    · intro x hx; simp only [mem_Icc] at hx ⊢; omega
    · intro y hy; simp only [mem_Icc] at hy ⊢; omega
    · intro x _; simp
    · intro y _; simp
    · intro x _; simp
  rw [hshift]
  apply sum_U_supp
  intro y hy
  simp only [mem_Icc] at hy ⊢
  have hN : (0 : ℤ) ≤ b - 1 := by omega
  constructor
  · omega
  · have : ((N + 1 : ℕ) : ℤ) * ((b : ℤ) - 1) = N * ((b : ℤ) - 1) + (b - 1) := by push_cast; ring
    omega

/-- power sums of `2a − c` -/
theorem psum1 (n : ℕ) (c : ℝ) : ∑ a ∈ range n, (2 * (a : ℝ) - c) = n * (n - 1) - c * n := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; push_cast; ring

theorem psum2 (n : ℕ) (c : ℝ) : ∑ a ∈ range n, (2 * (a : ℝ) - c) ^ 2
    = 2 * (n - 1) * n * (2 * n - 1) / 3 - 2 * c * n * (n - 1) + c ^ 2 * n := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; push_cast; ring

theorem psum3 (n : ℕ) (c : ℝ) : ∑ a ∈ range n, (2 * (a : ℝ) - c) ^ 3
    = 8 * (n * (n - 1) / 2) ^ 2 - 2 * c * (n - 1) * n * (2 * n - 1) + 3 * c ^ 2 * n * (n - 1)
      - c ^ 3 * n := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; push_cast; ring

theorem xi1 (b : ℕ) : ∑ a ∈ range b, (2 * (a : ℝ) - ((b : ℝ) - 1)) = 0 := by
  rw [psum1]; ring

theorem xi2 (b : ℕ) :
    ∑ a ∈ range b, (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 2 = b * ((b : ℝ) ^ 2 - 1) / 3 := by
  rw [psum2]; ring

theorem xi3 (b : ℕ) : ∑ a ∈ range b, (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 3 = 0 := by
  rw [psum3]; ring

theorem xi4 (b : ℕ) :
    ∑ a ∈ range b, (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 4
      ≤ ((b : ℝ) - 1) ^ 2 * (b * ((b : ℝ) ^ 2 - 1) / 3) := by
  rw [← xi2, mul_sum]
  refine sum_le_sum fun a ha => ?_
  have ha' : (a : ℝ) + 1 ≤ b := by exact_mod_cast mem_range.1 ha
  have h0 : (0 : ℝ) ≤ a := Nat.cast_nonneg a
  have hsq : (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 2 ≤ ((b : ℝ) - 1) ^ 2 := by
    nlinarith [mul_nonneg h0 (by linarith : (0 : ℝ) ≤ b - 1 - a)]
  calc (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 4
      = (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 2 * (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 2 := by ring
    _ ≤ ((b : ℝ) - 1) ^ 2 * (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 2 :=
        mul_le_mul_of_nonneg_right hsq (sq_nonneg _)

theorem pow2_sum (b : ℕ) (z : ℝ) :
    ∑ a ∈ range b, (z + (2 * (a : ℝ) - ((b : ℝ) - 1))) ^ 2
      = b * z ^ 2 + b * ((b : ℝ) ^ 2 - 1) / 3 := by
  have : ∀ a ∈ range b, (z + (2 * (a : ℝ) - ((b : ℝ) - 1))) ^ 2
      = z ^ 2 + 2 * z * (2 * (a : ℝ) - ((b : ℝ) - 1)) + (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 2 :=
    fun a _ => by ring
  rw [sum_congr rfl this, sum_add_distrib, sum_add_distrib, ← mul_sum, xi1, xi2, sum_const,
    card_range, nsmul_eq_mul]
  ring

theorem pow4_sum (b : ℕ) (z : ℝ) :
    ∑ a ∈ range b, (z + (2 * (a : ℝ) - ((b : ℝ) - 1))) ^ 4
      ≤ b * z ^ 4 + 6 * z ^ 2 * (b * ((b : ℝ) ^ 2 - 1) / 3)
        + ((b : ℝ) - 1) ^ 2 * (b * ((b : ℝ) ^ 2 - 1) / 3) := by
  have : ∀ a ∈ range b, (z + (2 * (a : ℝ) - ((b : ℝ) - 1))) ^ 4
      = z ^ 4 + 4 * z ^ 3 * (2 * (a : ℝ) - ((b : ℝ) - 1))
        + 6 * z ^ 2 * (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 2
        + 4 * z * (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 3 + (2 * (a : ℝ) - ((b : ℝ) - 1)) ^ 4 :=
    fun a _ => by ring
  rw [sum_congr rfl this, sum_add_distrib, sum_add_distrib, sum_add_distrib, sum_add_distrib,
    ← mul_sum, ← mul_sum, ← mul_sum, xi1, xi2, xi3, sum_const, card_range, nsmul_eq_mul]
  have := xi4 b
  linarith

/-- the shift of `z` when a digit is added -/
theorem z_succ (b N : ℕ) (y : ℤ) (a : ℕ) :
    2 * (((y + (a : ℤ) : ℤ)) : ℝ) - ((N + 1 : ℕ) : ℝ) * ((b : ℝ) - 1)
      = (2 * (y : ℝ) - N * ((b : ℝ) - 1)) + (2 * (a : ℝ) - ((b : ℝ) - 1)) := by
  push_cast; ring

/-- D6.4, second moment -/
theorem U_var {b : ℕ} (hb : 0 < b) (N : ℕ) :
    ∑ x ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N x * (2 * (x : ℝ) - N * ((b : ℝ) - 1)) ^ 2
      = N * ((b : ℝ) ^ 2 - 1) / 3 := by
  induction N with
  | zero => simp [U_zero]
  | succ N ih =>
    rw [sum_succ_mul hb N (fun x => (2 * (x : ℝ) - ((N + 1 : ℕ) : ℝ) * ((b : ℝ) - 1)) ^ 2)]
    simp only [z_succ]
    rw [sum_comm]
    simp_rw [← mul_sum, pow2_sum]
    have hb' : (b : ℝ) ≠ 0 := by positivity
    have e : ∀ y ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N y * ((b : ℝ) * (2 * (y : ℝ) - N * ((b : ℝ) - 1)) ^ 2
        + b * ((b : ℝ) ^ 2 - 1) / 3)
        = b * (U b N y * (2 * (y : ℝ) - N * ((b : ℝ) - 1)) ^ 2) + b * ((b : ℝ) ^ 2 - 1) / 3 * U b N y :=
      fun y _ => by ring
    rw [sum_congr rfl e, sum_add_distrib, ← mul_sum, ← mul_sum, ih, sum_U hb]
    field_simp
    push_cast
    ring

/-- D6.4, fourth moment -/
theorem U_fourth {b : ℕ} (hb : 2 ≤ b) (N : ℕ) :
    ∑ x ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N x * (2 * (x : ℝ) - N * ((b : ℝ) - 1)) ^ 4
      ≤ (N : ℝ) ^ 2 * ((b : ℝ) ^ 2 - 1) ^ 2 / 3 := by
  have hb0 : 0 < b := by omega
  induction N with
  | zero => simp [U_zero]
  | succ N ih =>
    rw [sum_succ_mul hb0 N (fun x => (2 * (x : ℝ) - ((N + 1 : ℕ) : ℝ) * ((b : ℝ) - 1)) ^ 4)]
    simp only [z_succ]
    rw [sum_comm]
    simp_rw [← mul_sum]
    have hbpos : (0 : ℝ) < b := by positivity
    have h2 : (2 : ℝ) ≤ b := by exact_mod_cast hb
    set v : ℝ := (b : ℝ) * ((b : ℝ) ^ 2 - 1) / 3 with hv
    have step : ∑ y ∈ Icc 0 (N * ((b : ℤ) - 1)),
        U b N y * ∑ a ∈ range b, ((2 * (y : ℝ) - N * ((b : ℝ) - 1)) + (2 * (a : ℝ) - ((b : ℝ) - 1))) ^ 4
        ≤ ∑ y ∈ Icc 0 (N * ((b : ℤ) - 1)),
          (b * (U b N y * (2 * (y : ℝ) - N * ((b : ℝ) - 1)) ^ 4)
            + 6 * v * (U b N y * (2 * (y : ℝ) - N * ((b : ℝ) - 1)) ^ 2)
            + ((b : ℝ) - 1) ^ 2 * v * U b N y) := by
      refine sum_le_sum fun y _ => ?_
      have := mul_le_mul_of_nonneg_left (pow4_sum b (2 * (y : ℝ) - N * ((b : ℝ) - 1)))
        (U_nonneg b N y)
      rw [← hv] at this
      linarith
    rw [sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum, ← mul_sum, U_var hb0, sum_U hb0]
      at step
    have hw : ((b : ℝ) - 1) ^ 2 ≤ (b : ℝ) ^ 2 - 1 := by nlinarith
    have hw0 : 0 ≤ (b : ℝ) ^ 2 - 1 := by nlinarith
    rw [inv_mul_le_iff₀ hbpos]
    calc _ ≤ _ := step
      _ ≤ (b : ℝ) * (((N + 1 : ℕ) : ℝ) ^ 2 * ((b : ℝ) ^ 2 - 1) ^ 2 / 3) := by
        rw [hv]; push_cast
        have := mul_le_mul_of_nonneg_left ih hbpos.le
        have h3 := mul_le_mul_of_nonneg_right hw (by positivity : (0 : ℝ) ≤ b * ((b : ℝ) ^ 2 - 1) / 3)
        nlinarith

/-- step (1) of D6.5 for any probability weights: the mass of `{z² > V/4}` is at least `3/16` -/
theorem mass_far (I : Finset ℤ) (u z : ℤ → ℝ) (hu : ∀ y, 0 ≤ u y) (hsum : ∑ y ∈ I, u y = 1)
    (V : ℝ) (hV : 0 < V) (h2 : ∑ y ∈ I, u y * z y ^ 2 = V) (h4 : ∑ y ∈ I, u y * z y ^ 4 ≤ 3 * V ^ 2) :
    3 / 16 ≤ ∑ y ∈ I.filter (fun y => V / 4 < z y ^ 2), u y := by
  have hA1 : 3 * V / 4 ≤ ∑ y ∈ I.filter (fun y => V / 4 < z y ^ 2), u y * z y ^ 2 := by
    have hsplit := sum_filter_add_sum_filter_not I (fun y => V / 4 < z y ^ 2)
      (fun y => u y * z y ^ 2)
    have hsub : ∑ y ∈ I.filter (fun y => ¬ V / 4 < z y ^ 2), u y ≤ 1 := by
      rw [← hsum]
      exact sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun y _ _ => hu y
    have hnot : ∑ y ∈ I.filter (fun y => ¬ V / 4 < z y ^ 2), u y * z y ^ 2 ≤ V / 4 := by
      calc _ ≤ ∑ y ∈ I.filter (fun y => ¬ V / 4 < z y ^ 2), u y * (V / 4) :=
            sum_le_sum fun y hy => mul_le_mul_of_nonneg_left (not_lt.1 (mem_filter.1 hy).2) (hu y)
        _ = (V / 4) * ∑ y ∈ I.filter (fun y => ¬ V / 4 < z y ^ 2), u y := by
            rw [mul_sum]; exact sum_congr rfl fun _ _ => mul_comm _ _
        _ ≤ (V / 4) * 1 := mul_le_mul_of_nonneg_left hsub (by positivity)
        _ = V / 4 := mul_one _
    linarith
  set A := I.filter (fun y => V / 4 < z y ^ 2) with hA
  have hCS : (∑ y ∈ A, u y * z y ^ 2) ^ 2 ≤ (∑ y ∈ A, u y * z y ^ 4) * ∑ y ∈ A, u y := by
    have hcs := Finset.sum_mul_sq_le_sq_mul_sq A (fun y => Real.sqrt (u y) * z y ^ 2)
      (fun y => Real.sqrt (u y))
    have e : ∀ y, Real.sqrt (u y) * Real.sqrt (u y) = u y := fun y => Real.mul_self_sqrt (hu y)
    have e1 : ∀ y ∈ A, Real.sqrt (u y) * z y ^ 2 * Real.sqrt (u y) = u y * z y ^ 2 :=
      fun y _ => by linear_combination (z y ^ 2) * e y
    have e2 : ∀ y ∈ A, (Real.sqrt (u y) * z y ^ 2) ^ 2 = u y * z y ^ 4 :=
      fun y _ => by linear_combination (z y ^ 4) * e y
    have e3 : ∀ y ∈ A, Real.sqrt (u y) ^ 2 = u y := fun y _ => by linear_combination e y
    rwa [sum_congr rfl e1, sum_congr rfl e2, sum_congr rfl e3] at hcs
  have hA4 : ∑ y ∈ A, u y * z y ^ 4 ≤ 3 * V ^ 2 :=
    le_trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
      fun y _ _ => mul_nonneg (hu y) (by positivity)) h4
  have hpi0 : 0 ≤ ∑ y ∈ A, u y := sum_nonneg fun y _ => hu y
  have h1 : (3 * V / 4) ^ 2 ≤ (∑ y ∈ A, u y * z y ^ 2) ^ 2 :=
    pow_le_pow_left₀ (by positivity) hA1 2
  have h2' : (∑ y ∈ A, u y * z y ^ 4) * ∑ y ∈ A, u y ≤ 3 * V ^ 2 * ∑ y ∈ A, u y :=
    mul_le_mul_of_nonneg_right hA4 hpi0
  have hV2 : 0 < V ^ 2 := by positivity
  nlinarith

/-- Chebyshev -/
theorem mass_cheb (I : Finset ℤ) (u z : ℤ → ℝ) (hu : ∀ y, 0 ≤ u y) (V t : ℝ) (ht : 0 < t)
    (h2 : ∑ y ∈ I, u y * z y ^ 2 = V) :
    ∑ y ∈ I.filter (fun y => t ^ 2 ≤ z y ^ 2), u y ≤ V / t ^ 2 := by
  have ht2 : 0 < t ^ 2 := pow_pos ht 2
  rw [le_div_iff₀ ht2, sum_mul]
  calc _ ≤ ∑ y ∈ I.filter (fun y => t ^ 2 ≤ z y ^ 2), u y * z y ^ 2 :=
        sum_le_sum fun y hy => mul_le_mul_of_nonneg_left (mem_filter.1 hy).2 (hu y)
    _ ≤ ∑ y ∈ I, u y * z y ^ 2 :=
        sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
          fun y _ _ => mul_nonneg (hu y) (sq_nonneg _)
    _ = V := h2

/-- integers with `|2y − c| < t` -/
theorem card_window (B : Finset ℤ) (c t : ℝ) (ht : 0 < t)
    (h : ∀ y ∈ B, (2 * (y : ℝ) - c) ^ 2 < t ^ 2) : (B.card : ℝ) ≤ t + 1 := by
  have hc := card_int_le B (c / 2) (t / 2) (by linarith) (by
    intro y hy
    have h1 : |2 * (y : ℝ) - c| < t := abs_lt_of_sq_lt_sq (h y hy) ht.le
    have h2 : (y : ℝ) - c / 2 = (2 * (y : ℝ) - c) / 2 := by ring
    rw [h2, abs_div, abs_two]
    linarith)
  linarith

/-- the mass split of step (3) -/
theorem mass_split (I : Finset ℤ) (u z : ℤ → ℝ) (hu : ∀ y, 0 ≤ u y) (V t : ℝ) :
    ∑ y ∈ I.filter (fun y => V / 4 < z y ^ 2), u y
      ≤ ∑ y ∈ (I.filter (fun y => V / 4 < z y ^ 2)).filter (fun y => z y ^ 2 < t ^ 2), u y
        + ∑ y ∈ I.filter (fun y => t ^ 2 ≤ z y ^ 2), u y := by
  rw [← sum_filter_add_sum_filter_not (I.filter (fun y => V / 4 < z y ^ 2))
    (fun y => z y ^ 2 < t ^ 2)]
  have : ∑ y ∈ (I.filter (fun y => V / 4 < z y ^ 2)).filter (fun y => ¬ z y ^ 2 < t ^ 2), u y
      ≤ ∑ y ∈ I.filter (fun y => t ^ 2 ≤ z y ^ 2), u y := by
    apply sum_le_sum_of_subset_of_nonneg
    · intro y hy
      simp only [mem_filter] at hy ⊢
      exact ⟨hy.1.1, not_lt.1 hy.2⟩
    · intro y _ _; exact hu y
  linarith

/-- D6.5: `U_N ≥ 1/(48bR)` within `bR/4` of the centre, `R = ⌊√N⌋` -/
theorem U_lower {b N : ℕ} (hb : 2 ≤ b) (hR : 1 ≤ N.sqrt) (x : ℤ)
    (hx : 4 * |2 * x - N * ((b : ℤ) - 1)| ≤ (b : ℤ) * N.sqrt) :
    1 / (48 * (b : ℝ) * N.sqrt) ≤ U b N x := by
  have hb0 : 0 < b := by omega
  have hRN : N.sqrt ^ 2 ≤ N := Nat.sqrt_le' N
  have hNR : N < (N.sqrt + 1) ^ 2 := Nat.lt_succ_sqrt' N
  have hbr : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hRr : (1 : ℝ) ≤ N.sqrt := by exact_mod_cast hR
  have hRNr : ((N.sqrt : ℕ) : ℝ) ^ 2 ≤ N := by exact_mod_cast hRN
  have hNRr : (N : ℝ) + 1 ≤ ((N.sqrt : ℝ) + 1) ^ 2 := by exact_mod_cast hNR
  have hVlow : (b : ℝ) ^ 2 * (N.sqrt : ℝ) ^ 2 / 4 ≤ N * ((b : ℝ) ^ 2 - 1) / 3 := by
    nlinarith [mul_le_mul_of_nonneg_right hRNr (by nlinarith : (0 : ℝ) ≤ (b : ℝ) ^ 2 - 1),
      mul_nonneg (sq_nonneg (N.sqrt : ℝ)) (by nlinarith : (0 : ℝ) ≤ (b : ℝ) ^ 2 - 4)]
  have hVpos : 0 < N * ((b : ℝ) ^ 2 - 1) / 3 := lt_of_lt_of_le (by positivity) hVlow
  have hF := U_fourth hb N
  have hpi := mass_far (Icc 0 (N * ((b : ℤ) - 1))) (U b N)
    (fun y => 2 * (y : ℝ) - N * ((b : ℝ) - 1)) (U_nonneg b N) (sum_U hb0 N) _ hVpos (U_var hb0 N)
    (le_trans hF (le_of_eq (by ring)))
  have htpos : (0 : ℝ) < 5 * b * N.sqrt := by positivity
  have hcheb := mass_cheb (Icc 0 (N * ((b : ℤ) - 1))) (U b N)
    (fun y => 2 * (y : ℝ) - N * ((b : ℝ) - 1)) (U_nonneg b N) _ _ htpos (U_var hb0 N)
  have hN4 : (N : ℝ) ≤ 4 * (N.sqrt : ℝ) ^ 2 := by nlinarith
  have hV4 : N * ((b : ℝ) ^ 2 - 1) / 3 / (5 * b * N.sqrt) ^ 2 ≤ 4 / 75 := by
    rw [div_le_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_right hN4 (sq_nonneg (b : ℝ)), sq_nonneg (N.sqrt : ℝ)]
  have hsplit := mass_split (Icc 0 (N * ((b : ℤ) - 1))) (U b N)
    (fun y => 2 * (y : ℝ) - N * ((b : ℝ) - 1)) (U_nonneg b N) (N * ((b : ℝ) ^ 2 - 1) / 3)
    (5 * b * N.sqrt)
  set B := ((Icc (0 : ℤ) (N * ((b : ℤ) - 1))).filter (fun y : ℤ => N * ((b : ℝ) ^ 2 - 1) / 3 / 4
      < (2 * (y : ℝ) - N * ((b : ℝ) - 1)) ^ 2)).filter
      (fun y : ℤ => (2 * (y : ℝ) - N * ((b : ℝ) - 1)) ^ 2 < (5 * b * N.sqrt) ^ 2) with hB
  have hzx : (2 * (x : ℝ) - N * ((b : ℝ) - 1)) ^ 2 ≤ N * ((b : ℝ) ^ 2 - 1) / 3 / 4 := by
    have hxr : 4 * |2 * (x : ℝ) - N * ((b : ℝ) - 1)| ≤ (b : ℝ) * N.sqrt := by
      have : ((4 * |2 * x - N * ((b : ℤ) - 1)| : ℤ) : ℝ) ≤ (((b : ℤ) * N.sqrt : ℤ) : ℝ) := by
        exact_mod_cast hx
      push_cast at this
      exact this
    have : (2 * (x : ℝ) - N * ((b : ℝ) - 1)) ^ 2 = |2 * (x : ℝ) - N * ((b : ℝ) - 1)| ^ 2 :=
      (sq_abs _).symm
    nlinarith [abs_nonneg (2 * (x : ℝ) - N * ((b : ℝ) - 1))]
  have hBle : ∀ y ∈ B, U b N y ≤ U b N x := by
    intro y hy
    simp only [hB, mem_filter] at hy
    apply U_unimodal hb0 N
    have hr : |2 * (x : ℝ) - N * ((b : ℝ) - 1)| ≤ |2 * (y : ℝ) - N * ((b : ℝ) - 1)| :=
      sq_le_sq.1 (by linarith [hy.1.2])
    have : ((|2 * x - N * ((b : ℤ) - 1)| : ℤ) : ℝ) ≤ ((|2 * y - N * ((b : ℤ) - 1)| : ℤ) : ℝ) := by
      push_cast; exact hr
    exact_mod_cast this
  have hcard : (B.card : ℝ) ≤ 5 * b * N.sqrt + 1 :=
    card_window B _ _ htpos fun y hy => (mem_filter.1 hy).2
  have hsumB : ∑ y ∈ B, U b N y ≤ B.card * U b N x := by
    calc _ ≤ ∑ y ∈ B, U b N x := sum_le_sum hBle
      _ = _ := by rw [sum_const, nsmul_eq_mul]
  have h1 : (1 : ℝ) ≤ b * N.sqrt := by nlinarith
  have hfin : (B.card : ℝ) * U b N x ≤ 6 * b * N.sqrt * U b N x :=
    mul_le_mul_of_nonneg_right (by linarith) (U_nonneg b N x)
  rw [div_le_iff₀ (by positivity)]
  linarith

end DigitSum
