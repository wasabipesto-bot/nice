import Mathlib

/-!
# Basic notions: `‖x‖` (distance to the nearest integer), `e(x)`, Dirichlet, counting integers

PROOF.md §0.1 and Lemma 1.1.
-/

open Finset

namespace WeylTop

/-- distance of a real number to the nearest integer, `‖x‖` of PROOF.md -/
noncomputable def distInt (x : ℝ) : ℝ := |x - round x|

/-- `e(x) = exp(2πix)` -/
noncomputable def ee (x : ℝ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * (x : ℂ))

/-! ## `distInt` -/

theorem distInt_nonneg (x : ℝ) : 0 ≤ distInt x := abs_nonneg _

theorem distInt_le_half (x : ℝ) : distInt x ≤ 1 / 2 := abs_sub_round x

theorem distInt_le (x : ℝ) (z : ℤ) : distInt x ≤ |x - z| := round_le x z

theorem distInt_add_int (x : ℝ) (z : ℤ) : distInt (x + z) = distInt x := by
  unfold distInt
  rw [round_add_intCast]
  push_cast
  ring_nf

theorem distInt_intCast (z : ℤ) : distInt z = 0 := by
  have h := distInt_le (z : ℝ) z
  simp only [sub_self, abs_zero] at h
  exact le_antisymm h (distInt_nonneg _)

/-! ## `e(x)` -/

theorem ee_eq (x : ℝ) : ee x = Complex.exp (Complex.I * ((2 * Real.pi * x : ℝ) : ℂ)) := by
  unfold ee; congr 1; push_cast; ring

theorem norm_ee (x : ℝ) : ‖ee x‖ = 1 := by
  rw [ee_eq, mul_comm]
  exact Complex.norm_exp_ofReal_mul_I _

theorem ee_mul_conj (x y : ℝ) : ee x * (starRingEnd ℂ) (ee y) = ee (x - y) := by
  unfold ee
  rw [← Complex.exp_conj, ← Complex.exp_add]
  congr 1
  simp only [map_mul, Complex.conj_I, Complex.conj_ofReal, map_ofNat]
  push_cast
  ring

theorem ee_add (x y : ℝ) : ee (x + y) = ee x * ee y := by
  unfold ee; rw [← Complex.exp_add]; congr 1; push_cast; ring

theorem ee_intCast (z : ℤ) : ee (z : ℝ) = 1 := by
  unfold ee
  rw [show 2 * (Real.pi : ℂ) * Complex.I * (((z : ℤ) : ℝ) : ℂ) = (z : ℂ) * (2 * Real.pi * Complex.I) by
    push_cast; ring]
  exact Complex.exp_int_mul_two_pi_mul_I _

/-- `4‖x‖ ≤ |e(x) − 1|` (the chord bound; `|e(x) − 1| = 2|sin πx|` and Jordan's inequality) -/
theorem four_distInt_le_norm_ee_sub_one (x : ℝ) : 4 * distInt x ≤ ‖ee x - 1‖ := by
  set t := x - round x with ht
  have hx : x = t + ((round x : ℤ) : ℝ) := by rw [ht]; ring
  have hee : ee x = ee t := by
    conv_lhs => rw [hx]
    rw [ee_add, ee_intCast, mul_one]
  have hd : distInt x = |t| := rfl
  have hthalf : |t| ≤ 1 / 2 := abs_sub_round x
  rw [hee, hd, ee_eq, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs]
  have h2 : 2 * Real.pi * t / 2 = Real.pi * t := by ring
  rw [h2, abs_mul, abs_two]
  have key : 2 * |t| ≤ |Real.sin (Real.pi * t)| := by
    rcases le_total 0 t with h | h
    · rw [abs_of_nonneg h] at hthalf ⊢
      have := Real.mul_le_sin (x := Real.pi * t) (by positivity) (by nlinarith [Real.pi_pos])
      have hs : 2 / Real.pi * (Real.pi * t) = 2 * t := by field_simp
      rw [hs] at this
      rw [abs_of_nonneg (by linarith)]
      exact this
    · rw [abs_of_nonpos h] at hthalf ⊢
      have := Real.mul_le_sin (x := Real.pi * (-t)) (by nlinarith [Real.pi_pos])
        (by nlinarith [Real.pi_pos])
      have hs : 2 / Real.pi * (Real.pi * -t) = 2 * -t := by field_simp
      rw [hs, show Real.pi * -t = -(Real.pi * t) by ring, Real.sin_neg] at this
      rw [abs_of_nonpos (by linarith)]
      exact this
  linarith

/-! ## Lemma 1.1 (Dirichlet), from Mathlib -/

/-- Lemma 1.1: for real `γ` and `N ≥ 1` some integer `1 ≤ Q ≤ N` has `‖Qγ‖ ≤ 1/(N+1)`. -/
theorem dirichlet (γ : ℝ) (N : ℕ) (hN : 1 ≤ N) :
    ∃ Q : ℕ, 1 ≤ Q ∧ Q ≤ N ∧ distInt (Q * γ) ≤ 1 / (N + 1) := by
  obtain ⟨j, k, hk0, hkN, hk⟩ := Real.exists_int_int_abs_mul_sub_le γ (n := N) (by omega)
  refine ⟨k.toNat, by omega, by omega, ?_⟩
  have hk' : ((k.toNat : ℕ) : ℝ) = (k : ℝ) := by
    have := Int.toNat_of_nonneg hk0.le
    exact_mod_cast this
  rw [hk']
  exact (distInt_le _ j).trans hk

/-! ## Counting integers in an interval -/

/-- A finite set of integers within distance `r` of a real `c` has at most `2r + 1` elements. -/
theorem card_int_le (s : Finset ℤ) (c r : ℝ) (hr : 0 ≤ r) (h : ∀ z ∈ s, |(z : ℝ) - c| ≤ r) :
    (s.card : ℝ) ≤ 2 * r + 1 := by
  have hsub : s ⊆ Finset.Icc ⌈c - r⌉ ⌊c + r⌋ := by
    intro z hz
    have := h z hz
    rw [abs_le] at this
    rw [Finset.mem_Icc]
    exact ⟨Int.ceil_le.2 (by linarith), Int.le_floor.2 (by linarith)⟩
  have h1 := Finset.card_le_card hsub
  rw [Int.card_Icc] at h1
  have h2 : ((s.card : ℤ) : ℝ) ≤ (((⌊c + r⌋ + 1 - ⌈c - r⌉).toNat : ℤ) : ℝ) := by
    exact_mod_cast h1
  rw [Int.toNat_eq_max] at h2
  push_cast at h2
  have h3 : (⌊c + r⌋ : ℝ) ≤ c + r := Int.floor_le _
  have h4 : c - r ≤ (⌈c - r⌉ : ℝ) := Int.le_ceil _
  exact h2.trans (max_le (by linarith) (by linarith))

/-- The same for natural numbers. -/
theorem card_nat_le (s : Finset ℕ) (c r : ℝ) (hr : 0 ≤ r) (h : ∀ u ∈ s, |(u : ℝ) - c| ≤ r) :
    (s.card : ℝ) ≤ 2 * r + 1 := by
  have := card_int_le (s.image (fun u : ℕ => (u : ℤ))) c r hr (by
    intro z hz
    obtain ⟨u, hu, rfl⟩ := Finset.mem_image.1 hz
    push_cast
    exact h u hu)
  rwa [Finset.card_image_of_injective _ Nat.cast_injective] at this

/-- An arithmetic progression `x₀ + uν`, `0 ≤ u ≤ n`, `ν ≠ 0`, comes within `ε` of an integer for at
most `(|ν|n + 2ε + 1)(2ε/|ν| + 1)` values of `u` (the counting step of Lemma 1.2). -/
theorem card_ap_near_int (x₀ ν ε : ℝ) (hν : ν ≠ 0) (hε : 0 ≤ ε) (n : ℕ) :
    (((range (n + 1)).filter (fun u : ℕ => distInt (x₀ + u * ν) ≤ ε)).card : ℝ) ≤
      (|ν| * n + 2 * ε + 1) * (2 * ε / |ν| + 1) := by
  classical
  set s := (range (n + 1)).filter (fun u : ℕ => distInt (x₀ + u * ν) ≤ ε) with hs
  set f : ℕ → ℤ := fun u => round (x₀ + u * ν) with hf
  have hνpos : 0 < |ν| := abs_pos.2 hν
  have hfib : ∀ w ∈ s.image f, ((s.filter (fun u => f u = w)).card : ℝ) ≤ 2 * ε / |ν| + 1 := by
    intro w _
    have := card_nat_le (s.filter (fun u => f u = w)) ((w - x₀) / ν) (ε / |ν|) (by positivity) ?_
    · calc _ ≤ 2 * (ε / |ν|) + 1 := this
        _ = 2 * ε / |ν| + 1 := by ring
    intro u hu
    rw [Finset.mem_filter] at hu
    obtain ⟨hu1, hu2⟩ := hu
    rw [hs, Finset.mem_filter] at hu1
    have hd : |x₀ + u * ν - w| ≤ ε := by
      have h' := hu1.2
      unfold distInt at h'
      rw [← hu2]
      exact h'
    have : (u : ℝ) - (w - x₀) / ν = (x₀ + u * ν - w) / ν := by field_simp; ring
    rw [this, abs_div]
    exact div_le_div_of_nonneg_right hd hνpos.le
  have himg : ((s.image f).card : ℝ) ≤ |ν| * n + 2 * ε + 1 := by
    have := card_int_le (s.image f) (x₀ + n * ν / 2) (ε + |ν| * n / 2) (by positivity) ?_
    · linarith
    intro w hw
    obtain ⟨u, hu, rfl⟩ := Finset.mem_image.1 hw
    rw [hs, Finset.mem_filter, Finset.mem_range] at hu
    have h1 : |x₀ + u * ν - f u| ≤ ε := hu.2
    have hun : (u : ℝ) ≤ n := by exact_mod_cast Nat.lt_succ_iff.1 hu.1
    have hu0 : (0 : ℝ) ≤ u := Nat.cast_nonneg u
    have h2 : |(u : ℝ) - n / 2| ≤ n / 2 := by
      rw [abs_le]; constructor <;> linarith
    calc |(f u : ℝ) - (x₀ + n * ν / 2)| = |-(x₀ + u * ν - f u) + (u - n / 2) * ν| := by
          congr 1; ring
      _ ≤ |-(x₀ + u * ν - f u)| + |(u - n / 2) * ν| := abs_add_le _ _
      _ = |x₀ + u * ν - f u| + |(u : ℝ) - n / 2| * |ν| := by rw [abs_neg, abs_mul]
      _ ≤ ε + n / 2 * |ν| := by gcongr
      _ = ε + |ν| * n / 2 := by ring
  rw [Finset.card_eq_sum_card_image f s]
  push_cast
  calc ∑ w ∈ s.image f, ((s.filter (fun u => f u = w)).card : ℝ)
      ≤ ∑ w ∈ s.image f, (2 * ε / |ν| + 1) := Finset.sum_le_sum hfib
    _ = (s.image f).card * (2 * ε / |ν| + 1) := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right himg (by positivity)

end WeylTop
