import F12.Defs

/-!
# The minorant polynomial (BLUEPRINT-F12 §3.1, departure D-2)

`Ψ(θ) = c₀ + 2 Σ_{h=1}^{2b-2} c_h cos(2πhθ)` with `c_h = ((2b - h) + sin(πh/b)/sin(π/b))/(4b²) ≥ 0`
satisfies `4b² Ψ(θ) (1 - cos 2πθ)(cos 2πθ - cos(π/b)) = (1 - cos 4πbθ)(1 - cos(π/b))`, hence
`Ψ(θ) ≤ 0` when `cos 2πθ < cos(π/b)`, i.e. when `‖θ‖ > 1/(2b)`.  It replaces the periodised
`sinc²(2z)/(1 - 4z²)` of XII5 Lemma 3 and needs no Poisson summation.
-/

namespace F12

open Finset Real

/-- a sum over `Icc 1 n` as a sum over `range n` -/
theorem sum_Icc_one_eq_range (n : ℕ) (f : ℕ → ℝ) :
    ∑ h ∈ Icc 1 n, f h = ∑ k ∈ range n, f (k + 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_Icc_succ_top (by omega), ih, Finset.sum_range_succ]

/-- `cos(u - x) + cos(u + x) = 2 cos u cos x` -/
theorem cos_sub_add_cos_add (u x : ℝ) : cos (u - x) + cos (u + x) = 2 * cos u * cos x := by
  rw [cos_sub, cos_add]; ring

/-- the inner telescoping of (F): `(1 + 2 Σ_{k<n} cos((k+1)x)) (1 - cos x) = cos(nx) - cos((n+1)x)` -/
theorem delta_tel (n : ℕ) (x : ℝ) :
    (1 + 2 * ∑ k ∈ range n, cos (((k : ℝ) + 1) * x)) * (1 - cos x)
      = cos (n * x) - cos (((n : ℝ) + 1) * x) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ]
    have h := cos_sub_add_cos_add (((n : ℝ) + 1) * x) x
    rw [show ((n : ℝ) + 1) * x - x = n * x by ring,
      show ((n : ℝ) + 1) * x + x = ((n : ℝ) + 1 + 1) * x by ring] at h
    push_cast
    linear_combination ih + h

/-- (F) in the form of a sum over `range n`, `N = n + 1` -/
theorem fejer_tel_range (n : ℕ) (x : ℝ) :
    ((n : ℝ) + 1 + 2 * ∑ k ∈ range n, ((n : ℝ) - k) * cos (((k : ℝ) + 1) * x)) * (1 - cos x)
      = 1 - cos (((n : ℝ) + 1) * x) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hs : ∑ k ∈ range (n + 1), (((n + 1 : ℕ) : ℝ) - k) * cos (((k : ℝ) + 1) * x)
        = ∑ k ∈ range n, ((n : ℝ) - k) * cos (((k : ℝ) + 1) * x)
          + ∑ k ∈ range n, cos (((k : ℝ) + 1) * x) + cos (((n : ℝ) + 1) * x) := by
      rw [Finset.sum_range_succ, ← Finset.sum_add_distrib]
      push_cast
      congr 1
      · exact Finset.sum_congr rfl (fun k _ => by ring)
      · ring
    rw [hs]
    have hd := delta_tel n x
    have h := cos_sub_add_cos_add (((n : ℝ) + 1) * x) x
    rw [show ((n : ℝ) + 1) * x - x = n * x by ring,
      show ((n : ℝ) + 1) * x + x = ((n : ℝ) + 1 + 1) * x by ring] at h
    push_cast
    linear_combination ih + hd + h

/-- Fejér telescoping: `(N + 2 Σ_{h=1}^{N-1} (N - h) cos(hx)) (1 - cos x) = 1 - cos(Nx)`. -/
theorem fejer_tel (N : ℕ) (x : ℝ) :
    ((N : ℝ) + 2 * ∑ h ∈ Icc 1 (N - 1), ((N : ℝ) - h) * cos (h * x)) * (1 - cos x)
      = 1 - cos (N * x) := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · simp
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  rw [Nat.add_sub_cancel, sum_Icc_one_eq_range]
  have := fejer_tel_range n x
  push_cast
  rw [← this]
  congr 3
  exact Finset.sum_congr rfl (fun k _ => by ring)

/-- (S) in the form of a sum over `range n`, `N = n + 1` -/
theorem conj_tel_range (n : ℕ) (x y : ℝ) :
    (2 * ∑ k ∈ range n, sin (((k : ℝ) + 1) * y) * cos (((k : ℝ) + 1) * x)) * (cos x - cos y)
      = sin (n * y) * cos (((n : ℝ) + 1) * x) - sin (((n : ℝ) + 1) * y) * cos (n * x)
        + sin y := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, mul_add, add_mul, ih]
    push_cast
    set u := ((n : ℝ) + 1) * x
    set v := ((n : ℝ) + 1) * y
    rw [show (n : ℝ) * x = u - x by simp only [u]; ring, show (n : ℝ) * y = v - y by simp only [v]; ring,
      show ((n : ℝ) + 1 + 1) * x = u + x by simp only [u]; ring,
      show ((n : ℝ) + 1 + 1) * y = v + y by simp only [v]; ring]
    simp only [cos_add, cos_sub, sin_add, sin_sub]
    ring

/-- Conjugate telescoping:
`2 Σ_{h=1}^{N-1} sin(hy) cos(hx) (cos x - cos y) = sin((N-1)y) cos(Nx) - sin(Ny) cos((N-1)x) + sin y`. -/
theorem conj_tel (N : ℕ) (hN : 1 ≤ N) (x y : ℝ) :
    (2 * ∑ h ∈ Icc 1 (N - 1), sin (h * y) * cos (h * x)) * (cos x - cos y)
      = sin (((N : ℝ) - 1) * y) * cos (N * x) - sin (N * y) * cos (((N : ℝ) - 1) * x) + sin y := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  rw [Nat.add_sub_cancel, sum_Icc_one_eq_range]
  have := conj_tel_range n x y
  push_cast at this ⊢
  rw [show (n : ℝ) + 1 - 1 = n by ring]
  exact this

/-- `|sin(t α)| ≤ t sin α` for a natural `t` and `0 ≤ α ≤ π`. -/
theorem abs_sin_nat_mul_le (t : ℕ) {α : ℝ} (h0 : 0 ≤ α) (h1 : α ≤ π) :
    |sin (t * α)| ≤ t * sin α := by
  have hs : 0 ≤ sin α := sin_nonneg_of_nonneg_of_le_pi h0 h1
  induction t with
  | zero => simp
  | succ t ih =>
    push_cast
    rw [add_mul, one_mul, sin_add]
    calc |sin (t * α) * cos α + cos (t * α) * sin α|
        ≤ |sin (t * α) * cos α| + |cos (t * α) * sin α| := abs_add_le _ _
      _ ≤ |sin (t * α)| + sin α := by
          rw [abs_mul, abs_mul, abs_of_nonneg hs]
          gcongr
          · exact mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one _)
          · exact mul_le_of_le_one_left hs (abs_cos_le_one _)
      _ ≤ t * sin α + sin α := by linarith
      _ = (t + 1) * sin α := by ring

/-- basic facts on `y = π/b` -/
theorem pi_div_facts {b : ℕ} (hb : 2 ≤ b) :
    0 < π / b ∧ π / b < π ∧ 0 < sin (π / b) := by
  have hb' : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hbpos : (0 : ℝ) < b := by linarith
  have h0 : 0 < π / b := div_pos pi_pos hbpos
  have h1 : π / b < π := by
    rw [div_lt_iff₀ hbpos]; nlinarith [pi_pos]
  exact ⟨h0, h1, sin_pos_of_pos_of_lt_pi h0 h1⟩

/-- `4 b² c_h = (2b - h) + sin(h π/b)/sin(π/b)` -/
theorem ct_mul {b : ℕ} (hb : 2 ≤ b) (h : ℕ) :
    4 * (b : ℝ) ^ 2 * ct b h = ((2 * b : ℝ) - h) + sin (h * (π / b)) / sin (π / b) := by
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  unfold ct
  rw [show π * (h : ℝ) / b = h * (π / b) by ring]
  field_simp

/-- `4 b² c_h = t - sin(tπ/b)/sin(π/b)` with `t = 2b - h` -/
theorem ct_mul_refl {b h : ℕ} (hb : 2 ≤ b) (hh : h ≤ 2 * b) :
    4 * (b : ℝ) ^ 2 * ct b h
      = ((2 * b - h : ℕ) : ℝ) - sin (((2 * b - h : ℕ) : ℝ) * (π / b)) / sin (π / b) := by
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  rw [ct_mul hb h]
  have hc : ((2 * b - h : ℕ) : ℝ) = 2 * b - h := by
    rw [Nat.cast_sub hh]; push_cast; ring
  rw [hc, show (h : ℝ) * (π / b) = 2 * π - (2 * b - h) * (π / b) by field_simp; ring,
    sin_two_pi_sub]
  ring

theorem ct_nonneg {b h : ℕ} (hb : 2 ≤ b) (hh : h ≤ 2 * b) : 0 ≤ ct b h := by
  obtain ⟨hy0, hyπ, hsy⟩ := pi_div_facts hb
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  have h4 : 0 < 4 * (b : ℝ) ^ 2 := by positivity
  have key : 0 ≤ 4 * (b : ℝ) ^ 2 * ct b h := by
    rw [ct_mul_refl hb hh]
    have hab := abs_sin_nat_mul_le (2 * b - h) hy0.le hyπ.le
    have : sin (((2 * b - h : ℕ) : ℝ) * (π / b)) / sin (π / b) ≤ ((2 * b - h : ℕ) : ℝ) := by
      rw [div_le_iff₀ hsy]
      linarith [le_abs_self (sin (((2 * b - h : ℕ) : ℝ) * (π / b)))]
    linarith
  nlinarith

theorem ct_zero {b : ℕ} (hb : 2 ≤ b) : ct b 0 = 1 / (2 * (b : ℝ)) := by
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  unfold ct
  simp
  field_simp
  ring

/-- the resonant coefficient is exactly `(b + 2)/(4b²)` -/
theorem ct_res {b : ℕ} (hb : 2 ≤ b) : ct b (b - 1) = ((b : ℝ) + 2) / (4 * (b : ℝ) ^ 2) := by
  obtain ⟨_, _, hsy⟩ := pi_div_facts hb
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  have hc : ((b - 1 : ℕ) : ℝ) = b - 1 := by
    rw [Nat.cast_sub (by omega)]; simp
  unfold ct
  rw [hc, show π * ((b : ℝ) - 1) / b = π - π / b by field_simp, sin_pi_sub, div_self hsy.ne']
  ring

theorem ct_top {b : ℕ} (hb : 2 ≤ b) : ct b (2 * b - 2) ≤ 3 / (b : ℝ) ^ 4 := by
  obtain ⟨hy0, hyπ, hsy⟩ := pi_div_facts hb
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  have h4 : 0 < 4 * (b : ℝ) ^ 2 := by positivity
  have key := ct_mul_refl hb (show 2 * b - 2 ≤ 2 * b by omega)
  rw [show 2 * b - (2 * b - 2) = 2 by omega] at key
  push_cast at key
  rw [sin_two_mul, show 2 * sin (π / b) * cos (π / b) / sin (π / b) = 2 * cos (π / b) by
    field_simp] at key
  have hcos := one_sub_sq_div_two_le_cos (x := π / b)
  have hpi : π ^ 2 < 12 := by nlinarith [pi_lt_d2, pi_pos]
  have hsq : (π / b) ^ 2 = π ^ 2 / (b : ℝ) ^ 2 := div_pow _ _ _
  have hle : 4 * (b : ℝ) ^ 2 * ct b (2 * b - 2) ≤ 12 / (b : ℝ) ^ 2 := by
    rw [key]
    have : π ^ 2 / (b : ℝ) ^ 2 ≤ 12 / (b : ℝ) ^ 2 :=
      div_le_div_of_nonneg_right hpi.le (by positivity)
    linarith
  rw [show 3 / (b : ℝ) ^ 4 = (12 / (b : ℝ) ^ 2) / (4 * (b : ℝ) ^ 2) by field_simp; ring,
    le_div_iff₀ h4, mul_comm]
  exact hle

/-- the top coefficient `c_{2b-1}` vanishes -/
theorem ct_top1 {b : ℕ} (hb : 2 ≤ b) : ct b (2 * b - 1) = 0 := by
  obtain ⟨_, _, hsy⟩ := pi_div_facts hb
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  have hc : ((2 * b - 1 : ℕ) : ℝ) = 2 * b - 1 := by
    rw [Nat.cast_sub (by omega)]; simp
  unfold ct
  rw [hc, show π * (2 * (b : ℝ) - 1) / b = 2 * π - π / b by field_simp, sin_two_pi_sub,
    neg_div, div_self hsy.ne']
  ring

/-- `4b² Ψ(θ)` as the two brackets of (F) and (S) with `N = 2b` -/
theorem Psi_brackets {b : ℕ} (hb : 2 ≤ b) (θ : ℝ) :
    4 * (b : ℝ) ^ 2 * Psi b θ
      = (((2 * b : ℕ) : ℝ) + 2 * ∑ h ∈ Icc 1 (2 * b - 1),
            (((2 * b : ℕ) : ℝ) - h) * cos (h * (2 * π * θ)))
        + (2 * ∑ h ∈ Icc 1 (2 * b - 1), sin (h * (π / b)) * cos (h * (2 * π * θ)))
          / sin (π / b) := by
  have hsum : ∑ h ∈ Icc 1 (2 * b - 2), ct b h * cos (2 * π * h * θ)
      = ∑ h ∈ Icc 1 (2 * b - 1), ct b h * cos (2 * π * h * θ) := by
    have := Finset.sum_Icc_succ_top (a := 1) (b := 2 * b - 2) (by omega)
      (fun h => ct b h * cos (2 * π * h * θ))
    rw [show 2 * b - 2 + 1 = 2 * b - 1 by omega] at this
    rw [this, ct_top1 hb]
    simp
  have h0 := ct_mul hb 0
  simp only [Nat.cast_zero, zero_mul, sin_zero, zero_div, sub_zero, add_zero] at h0
  unfold Psi
  rw [hsum]
  simp only [mul_add, Finset.mul_sum, Finset.sum_div]
  rw [add_assoc, ← Finset.sum_add_distrib, h0]
  push_cast
  congr 1
  refine Finset.sum_congr rfl (fun h _ => ?_)
  have := ct_mul hb h
  rw [show 2 * π * (h : ℝ) * θ = h * (2 * π * θ) by ring]
  linear_combination 2 * cos (h * (2 * π * θ)) * this

/-- the closed form of `Ψ`, multiplied out -/
theorem Psi_closed {b : ℕ} (hb : 2 ≤ b) (θ : ℝ) :
    4 * (b : ℝ) ^ 2 * Psi b θ * (1 - cos (2 * π * θ)) * (cos (2 * π * θ) - cos (π / b))
      = (1 - cos (4 * π * b * θ)) * (1 - cos (π / b)) := by
  obtain ⟨_, _, hsy⟩ := pi_div_facts hb
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  rw [Psi_brackets hb θ]
  have hF := fejer_tel (2 * b) (2 * π * θ)
  have hS := conj_tel (2 * b) (by omega) (2 * π * θ) (π / b)
  have e1 : sin ((((2 * b : ℕ) : ℝ) - 1) * (π / b)) = - sin (π / b) := by
    push_cast
    rw [show (2 * (b : ℝ) - 1) * (π / b) = 2 * π - π / b by field_simp, sin_two_pi_sub]
  have e2 : sin (((2 * b : ℕ) : ℝ) * (π / b)) = 0 := by
    push_cast
    rw [show 2 * (b : ℝ) * (π / b) = (2 : ℕ) * π by field_simp; push_cast; ring, sin_nat_mul_pi]
  have e3 : cos (((2 * b : ℕ) : ℝ) * (2 * π * θ)) = cos (4 * π * b * θ) := by
    push_cast; ring_nf
  rw [e1, e2, e3] at hS
  rw [e3] at hF
  generalize (2 * ∑ h ∈ Icc 1 (2 * b - 1), sin (h * (π / b)) * cos (h * (2 * π * θ)))  = Bs at hS ⊢
  generalize (((2 * b : ℕ) : ℝ) + 2 * ∑ h ∈ Icc 1 (2 * b - 1),
            (((2 * b : ℕ) : ℝ) - h) * cos (h * (2 * π * θ))) = A at hF ⊢
  have hS' : Bs * (cos (2 * π * θ) - cos (π / b)) / sin (π / b) = 1 - cos (4 * π * b * θ) := by
    rw [hS]; field_simp; ring
  linear_combination (cos (2 * π * θ) - cos (π / b)) * hF + (1 - cos (2 * π * θ)) * hS'

/-- `Σ_{h=1}^{N-1} (N - h) = N(N-1)/2` -/
theorem sum_Icc_weights (N : ℕ) (hN : 1 ≤ N) :
    ∑ h ∈ Icc 1 (N - 1), ((N : ℝ) - h) = N * (N - 1) / 2 := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
  rw [Nat.add_sub_cancel, sum_Icc_one_eq_range]
  push_cast
  have : ∀ n : ℕ, ∑ k ∈ range n, ((n : ℝ) + 1 - ((k : ℝ) + 1)) = n * (n + 1) / 2 := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ]
      have : ∑ k ∈ range n, (((n + 1 : ℕ) : ℝ) + 1 - ((k : ℝ) + 1))
          = ∑ k ∈ range n, (((n : ℝ) + 1 - ((k : ℝ) + 1)) + 1) :=
        Finset.sum_congr rfl (fun k _ => by push_cast; ring)
      rw [this, Finset.sum_add_distrib, ih]
      simp
      ring
  rw [this n]
  ring

theorem Psi_zero {b : ℕ} (hb : 2 ≤ b) : Psi b 0 = 1 := by
  obtain ⟨hy0, hyπ, hsy⟩ := pi_div_facts hb
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  have hP := Psi_brackets hb 0
  have hS := conj_tel (2 * b) (by omega) 0 (π / b)
  simp only [mul_zero, cos_zero, mul_one] at hP hS
  have e1 : sin ((((2 * b : ℕ) : ℝ) - 1) * (π / b)) = - sin (π / b) := by
    push_cast
    rw [show (2 * (b : ℝ) - 1) * (π / b) = 2 * π - π / b by field_simp, sin_two_pi_sub]
  have e2 : sin (((2 * b : ℕ) : ℝ) * (π / b)) = 0 := by
    push_cast
    rw [show 2 * (b : ℝ) * (π / b) = (2 : ℕ) * π by field_simp; push_cast; ring, sin_nat_mul_pi]
  rw [e1, e2] at hS
  have hcy : cos (π / b) < 1 := by
    rw [← cos_zero]; exact cos_lt_cos_of_nonneg_of_le_pi le_rfl hyπ.le hy0
  have hsum0 : 2 * ∑ h ∈ Icc 1 (2 * b - 1), sin (h * (π / b)) = 0 := by
    have : (2 * ∑ h ∈ Icc 1 (2 * b - 1), sin (h * (π / b))) * (1 - cos (π / b)) = 0 := by
      rw [hS]; ring
    rcases mul_eq_zero.mp this with h | h
    · exact h
    · exact absurd h (by linarith)
  rw [hsum0, zero_div, add_zero] at hP
  have hw := sum_Icc_weights (2 * b) (by omega)
  rw [hw] at hP
  have h4 : 0 < 4 * (b : ℝ) ^ 2 := by positivity
  push_cast at hP
  have : 4 * (b : ℝ) ^ 2 * Psi b 0 = 4 * (b : ℝ) ^ 2 * 1 := by rw [hP]; ring
  exact mul_left_cancel₀ h4.ne' this

/-- **the minorant property** -/
theorem Psi_nonpos {b : ℕ} (hb : 2 ≤ b) {θ : ℝ} (h : cos (2 * π * θ) < cos (π / b)) :
    Psi b θ ≤ 0 := by
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  have hc := Psi_closed hb θ
  have h1 : 0 < 1 - cos (2 * π * θ) := by linarith [cos_le_one (π / b)]
  have h2 : 0 ≤ (1 - cos (4 * π * b * θ)) * (1 - cos (π / b)) :=
    mul_nonneg (by linarith [cos_le_one (4 * π * b * θ)]) (by linarith [cos_le_one (π / b)])
  have hK : 0 < 4 * (b : ℝ) ^ 2 * (1 - cos (2 * π * θ)) * (cos (π / b) - cos (2 * π * θ)) := by
    have : 0 < cos (π / b) - cos (2 * π * θ) := by linarith
    positivity
  by_contra hP
  have hP : 0 < Psi b θ := lt_of_not_ge hP
  nlinarith [mul_pos hP hK]

/-- `cos t < cos(π/b)` for `π/b < t < 2π - π/b` -/
theorem cos_lt_of_mem {b : ℕ} (hb : 2 ≤ b) {t : ℝ} (h1 : π / b < t) (h2 : t < 2 * π - π / b) :
    cos t < cos (π / b) := by
  obtain ⟨hy0, hyπ, _⟩ := pi_div_facts hb
  rcases le_or_gt t π with ht | ht
  · exact cos_lt_cos_of_nonneg_of_le_pi hy0.le ht h1
  · rw [← cos_two_pi_sub t]
    exact cos_lt_cos_of_nonneg_of_le_pi hy0.le (by linarith) (by linarith)

/-- `cos(2πz/b) < cos(π/b)` for `1/2 < |z| < b - 1/2` -/
theorem cos_lt_of_abs {b : ℕ} (hb : 2 ≤ b) {z : ℝ} (h1 : 1 / 2 < |z|) (h2 : |z| < b - 1 / 2) :
    cos (2 * π * z / b) < cos (π / b) := by
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  rw [← cos_abs, show |2 * π * z / b| = 2 * π * |z| / b by
    rw [abs_div, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * π), abs_of_pos hbpos]]
  apply cos_lt_of_mem hb
  · exact (div_lt_div_iff_of_pos_right hbpos).mpr (by nlinarith [pi_pos])
  · rw [show 2 * π - π / b = (2 * π * b - π) / b by field_simp]
    exact (div_lt_div_iff_of_pos_right hbpos).mpr (by nlinarith [pi_pos])

/-- an integer not divisible by `b` gives a point where `Ψ ≤ 0` -/
theorem cos_lt_of_not_dvd {b : ℕ} (hb : 2 ≤ b) {d : ℤ} (hd : ¬ (b : ℤ) ∣ d) :
    cos (2 * π * ((d : ℝ) / b)) < cos (π / b) := by
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  have hr0 : 0 ≤ d % (b : ℤ) := Int.emod_nonneg _ (by omega)
  have hrb : d % (b : ℤ) < b := Int.emod_lt_of_pos _ (by omega)
  have hrne : d % (b : ℤ) ≠ 0 := fun h => hd (Int.dvd_of_emod_eq_zero h)
  have hdq : d = d % (b : ℤ) + b * (d / b) := (Int.emod_add_mul_ediv d b).symm
  have hdR : (d : ℝ) = ((d % (b : ℤ) : ℤ) : ℝ) + b * ((d / b : ℤ) : ℝ) := by
    exact_mod_cast hdq
  have hr1 : (1 : ℝ) ≤ ((d % (b : ℤ) : ℤ) : ℝ) := by
    exact_mod_cast (show (1 : ℤ) ≤ d % (b : ℤ) by omega)
  have hrb' : ((d % (b : ℤ) : ℤ) : ℝ) ≤ b - 1 := by
    have : d % (b : ℤ) ≤ (b : ℤ) - 1 := by omega
    exact_mod_cast this
  calc cos (2 * π * ((d : ℝ) / b))
      = cos (2 * π * ((d % (b : ℤ) : ℤ) : ℝ) / b + ((d / b : ℤ) : ℝ) * (2 * π)) := by
        congr 1; rw [hdR]; field_simp
    _ = cos (2 * π * ((d % (b : ℤ) : ℤ) : ℝ) / b) := cos_add_int_mul_two_pi _ _
    _ < cos (π / b) := by
        apply cos_lt_of_abs hb
        · rw [abs_of_pos (by linarith)]; linarith
        · rw [abs_of_pos (by linarith)]; linarith

/-- a phase whose digit is not `y` gives a point where `Ψ ≤ 0` -/
theorem cos_lt_of_digit_ne {b y : ℕ} {φ : ℝ} (hb : 2 ≤ b) (hy : y < b)
    (hint : ∀ z : ℤ, (b : ℝ) * φ ≠ z) (hne : ⌊(b : ℝ) * Int.fract φ⌋₊ ≠ y) :
    cos (2 * π * (φ - ((y : ℝ) + 1 / 2) / b)) < cos (π / b) := by
  have hbpos : (0 : ℝ) < b := by have : (2 : ℝ) ≤ b := by exact_mod_cast hb
                                 linarith
  set t := (b : ℝ) * Int.fract φ with ht
  have ht0 : 0 ≤ t := mul_nonneg hbpos.le (Int.fract_nonneg φ)
  have htb : t < b := by
    have := Int.fract_lt_one φ
    nlinarith
  have hφ : φ = (⌊φ⌋ : ℝ) + Int.fract φ := (Int.floor_add_fract φ).symm
  have hnint : ∀ z : ℤ, t ≠ z := by
    intro z hz
    apply hint (z + b * ⌊φ⌋)
    push_cast
    rw [← hz, ht]
    linear_combination (-(b : ℝ)) * Int.floor_add_fract φ
  have hyR : (y : ℝ) ≤ b - 1 := by
    have : y ≤ b - 1 := by omega
    have : (y : ℝ) ≤ ((b - 1 : ℕ) : ℝ) := by exact_mod_cast this
    rw [Nat.cast_sub (by omega)] at this; simpa using this
  -- `1/2 < |t - y - 1/2| < b - 1/2`
  have hz : 1 / 2 < |t - y - 1 / 2| ∧ |t - y - 1 / 2| < b - 1 / 2 := by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : t < y := by
        have := Nat.lt_floor_add_one t
        have : ((⌊t⌋₊ : ℕ) : ℝ) + 1 ≤ y := by exact_mod_cast hlt
        linarith
      have h2 : 0 < t := lt_of_le_of_ne ht0 (fun h => hnint 0 (by rw [← h]; simp))
      rw [abs_of_neg (by linarith)]
      constructor <;> linarith
    · have h1 : (y : ℝ) + 1 ≤ t := by
        have := Nat.floor_le ht0
        have : (y : ℝ) + 1 ≤ ((⌊t⌋₊ : ℕ) : ℝ) := by exact_mod_cast hgt
        linarith
      have h2 : (y : ℝ) + 1 < t := lt_of_le_of_ne h1 (fun h => hnint (y + 1) (by rw [← h]; push_cast; ring))
      rw [abs_of_pos (by linarith)]
      constructor <;> linarith
  calc cos (2 * π * (φ - ((y : ℝ) + 1 / 2) / b))
      = cos (2 * π * (t - y - 1 / 2) / b + ((⌊φ⌋ : ℤ) : ℝ) * (2 * π)) := by
        have ht' : t / b = Int.fract φ := by rw [ht]; field_simp
        congr 1
        linear_combination (-2 * π) * ht' + (-2 * π) * Int.floor_add_fract φ
    _ = cos (2 * π * (t - y - 1 / 2) / b) := cos_add_int_mul_two_pi _ _
    _ < cos (π / b) := cos_lt_of_abs hb hz.1 hz.2

end F12
