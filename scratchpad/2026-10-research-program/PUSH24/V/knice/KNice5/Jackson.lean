import KNice5.Kernel

/-!
# KNice5.Jackson: the finite kernel of Theorem V (BLUEPRINT-V §5.9, departure V-D8)

Replaces PROOF §6 (a kernel with Fourier support in a cube, integrals over ℝ^I, Parseval on the
circle) by a trigonometric polynomial on `(ℤ/m)^I`: the square of a triangle-coefficient sum
(a Jackson-type kernel), with `x²` replaced by `τ(x)² = (m/π)² sin²(πx/m)`.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- the triangle `p_h = min(h + 1, 2H − 1 − h)` (zero from `h = 2H − 1` on) -/
def tri (H h : ℕ) : ℕ := min (h + 1) (2 * H - 1 - h)

/-- `P(x) = Σ_{h<2H} p_h e(hx/m)` -/
noncomputable def Ptri (m H : ℕ) (x : ℤ) : ℂ :=
  ∑ h ∈ range (2 * H), (tri H h : ℂ) * ee ((h : ℝ) * (x : ℝ) / m)

/-- `κ₁(x) = |P(x)|²` -/
noncomputable def kap1 (m H : ℕ) (x : ℤ) : ℝ := ‖Ptri m H x‖ ^ 2

/-- `τ(x)² = (m²/2π²)(1 − cos(2πx/m))` -/
noncomputable def tau2 (m : ℕ) (x : ℤ) : ℝ :=
  (m : ℝ) ^ 2 / (2 * Real.pi ^ 2) * (1 - Real.cos (2 * Real.pi * (x : ℝ) / m))

/-- `E = Σ p_h²` and `E₁ = Σ p_h p_{h+1}` -/
noncomputable def Etri (H : ℕ) : ℝ := ∑ h ∈ range (2 * H), ((tri H h : ℕ) : ℝ) ^ 2
noncomputable def E1tri (H : ℕ) : ℝ := ∑ h ∈ range (2 * H), ((tri H h : ℕ) : ℝ) * (tri H (h + 1) : ℕ)

/-- the `m`-divisibility indicator -/
noncomputable def dm (m : ℕ) (x : ℤ) : ℝ := if (m : ℤ) ∣ x then 1 else 0

section
variable {b : ℕ}

noncomputable def kapI (m H : ℕ) (I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ := ∏ c ∈ I, kap1 m H (u c)

noncomputable def QI (m : ℕ) (I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ :=
  ∑ c ∈ I, tau2 m (u c) + tau2 m (∑ c ∈ I, u c)

/-- `Ψ = (Δ² − Q)·κ` on the coordinates `I` -/
noncomputable def PsiI (m H : ℕ) (Δ2 : ℝ) (I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ :=
  (Δ2 - QI m I u) * kapI m H I u

/-- `Ψ_J = Π_{c∈J} 1[m | u_c] · Ψ` -/
noncomputable def PsiJ (m H : ℕ) (Δ2 : ℝ) (J I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ :=
  (∏ c ∈ J, dm m (u c)) * PsiI m H Δ2 I u

/-- one period of `(ℤ/m)^I`, the other coordinates `0` -/
def gridI (m : ℕ) (I : Finset (Fin b)) : Finset (Fin b → ℕ) :=
  Fintype.piFinset (fun c => if c ∈ I then range m else {0})

/-- a box of frequencies -/
def Box (ρ : Fin b → ℝ) (θ : Fin b → ℝ) : Prop := ∀ c, |θ c| ≤ ρ c

/-- the radii of Theorem V: `2H/m` on `I`, `1` on `J`, `0` elsewhere -/
noncomputable def rhoV (m H : ℕ) (J I : Finset (Fin b)) (c : Fin b) : ℝ :=
  if c ∈ I then 2 * (H : ℝ) / m else if c ∈ J then 1 else 0

end

theorem tri_le (H h : ℕ) : tri H h ≤ H := by unfold tri; omega

/-- `E − E₁ = H` (the differences of the triangle are `±1`, `2H − 1` of them) -/
theorem Etri_sub_E1 (H : ℕ) (hH : 1 ≤ H) : Etri H - E1tri H = H := by
  have hshift : ∑ h ∈ range (2 * H), ((tri H (h + 1) : ℕ) : ℝ) ^ 2 = Etri H - 1 := by
    have e1 := Finset.sum_range_succ' (fun h => ((tri H h : ℕ) : ℝ) ^ 2) (2 * H)
    have e2 := Finset.sum_range_succ (fun h => ((tri H h : ℕ) : ℝ) ^ 2) (2 * H)
    have t0 : tri H 0 = 1 := by unfold tri; omega
    have t2 : tri H (2 * H) = 0 := by unfold tri; omega
    simp only [t0, t2] at e1 e2
    unfold Etri; push_cast at e1 e2 ⊢; linarith
  have hd : ∑ h ∈ range (2 * H), (((tri H (h + 1) : ℕ) : ℝ) - (tri H h : ℕ)) ^ 2
      = 2 * (H : ℝ) - 1 := by
    obtain ⟨n, hn⟩ : ∃ n, 2 * H = n + 1 := ⟨2 * H - 1, by omega⟩
    rw [hn, Finset.sum_range_succ]
    have hl1 : tri H (n + 1) = 0 := by unfold tri; omega
    have hl2 : tri H n = 0 := by unfold tri; omega
    have hone : ∀ h ∈ range n, (((tri H (h + 1) : ℕ) : ℝ) - (tri H h : ℕ)) ^ 2 = 1 := by
      intro h hh
      have hh' := Finset.mem_range.1 hh
      rcases (show (tri H (h + 1) : ℤ) - tri H h = 1 ∨ (tri H (h + 1) : ℤ) - tri H h = -1 by
        unfold tri; omega) with e | e
      · have : ((tri H (h + 1) : ℕ) : ℝ) - (tri H h : ℕ) = 1 := by exact_mod_cast e
        rw [this]; norm_num
      · have : ((tri H (h + 1) : ℕ) : ℝ) - (tri H h : ℕ) = -1 := by exact_mod_cast e
        rw [this]; norm_num
    rw [Finset.sum_congr rfl hone, hl1, hl2]
    have : (n : ℝ) = 2 * H - 1 := by
      have : ((n + 1 : ℕ) : ℝ) = ((2 * H : ℕ) : ℝ) := by rw [hn]
      push_cast at this; linarith
    simp [this]
  have hexp : ∑ h ∈ range (2 * H), (((tri H (h + 1) : ℕ) : ℝ) - (tri H h : ℕ)) ^ 2
      = ∑ h ∈ range (2 * H), ((tri H (h + 1) : ℕ) : ℝ) ^ 2 - 2 * E1tri H + Etri H := by
    unfold E1tri Etri
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun h _ => by ring
  linarith

theorem sum_sq_succ (n : ℕ) :
    ∑ h ∈ range n, ((h : ℝ) + 1) ^ 2 = (n : ℝ) * (n + 1) * (2 * n + 1) / 6 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; push_cast; ring

theorem Etri_ge {H : ℕ} (hH : 1 ≤ H) : (H : ℝ) ^ 3 / 3 ≤ Etri H := by
  have h1 : ∑ h ∈ range H, ((tri H h : ℕ) : ℝ) ^ 2 ≤ Etri H :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
      (fun _ _ _ => by positivity)
  have h2 : ∑ h ∈ range H, ((tri H h : ℕ) : ℝ) ^ 2 = ∑ h ∈ range H, ((h : ℝ) + 1) ^ 2 := by
    refine Finset.sum_congr rfl fun h hh => ?_
    have : tri H h = h + 1 := by have := Finset.mem_range.1 hh; unfold tri; omega
    rw [this]; push_cast; ring
  rw [h2, sum_sq_succ] at h1
  have hH' : (1 : ℝ) ≤ H := by exact_mod_cast hH
  nlinarith [sq_nonneg (H : ℝ)]

theorem E1tri_nonneg (H : ℕ) : 0 ≤ E1tri H := by
  unfold E1tri; positivity

/-- `κ₁` as a double sum of characters -/
theorem kap1_expand (m H : ℕ) (x : ℤ) :
    (kap1 m H x : ℂ) = ∑ h ∈ range (2 * H), ∑ h' ∈ range (2 * H),
      ((tri H h : ℂ) * (tri H h' : ℂ)) * ee (((h : ℝ) - h') * (x : ℝ) / m) := by
  unfold kap1
  rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj]
  unfold Ptri
  rw [map_sum, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun h _ => Finset.sum_congr rfl fun h' _ => ?_
  rw [map_mul, Complex.conj_natCast]
  rw [show (tri H h : ℂ) * ee ((h : ℝ) * (x : ℝ) / m) * ((tri H h' : ℂ) *
      (starRingEnd ℂ) (ee ((h' : ℝ) * (x : ℝ) / m)))
      = (tri H h : ℂ) * (tri H h' : ℂ) * (ee ((h : ℝ) * (x : ℝ) / m) *
      (starRingEnd ℂ) (ee ((h' : ℝ) * (x : ℝ) / m))) by ring, ee_mul_conj]
  congr 2; ring

/-- the generalised shifted Parseval: `Σ_x e(ax/m) κ₁(x) = m Σ_h p_h p_{h+a}` -/
theorem sum_ee_kap1_gen {m H : ℕ} (a : ℕ) (hm : 2 * H + a ≤ m) (hm0 : 0 < m) :
    ∑ x ∈ range m, ee ((a : ℝ) * (x : ℝ) / m) * (kap1 m H x : ℂ)
      = (m : ℂ) * ∑ h ∈ range (2 * H), ((tri H h : ℕ) : ℂ) * (tri H (h + a) : ℕ) := by
  have step1 : ∀ x : ℕ, ee ((a : ℝ) * (x : ℝ) / m) * (kap1 m H x : ℂ)
      = ∑ h ∈ range (2 * H), ∑ h' ∈ range (2 * H), ((tri H h : ℂ) * (tri H h' : ℂ))
          * ee ((x : ℝ) * (((h : ℤ) + a - h' : ℤ) : ℝ) / m) := by
    intro x
    rw [kap1_expand, Finset.mul_sum]
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun h' _ => ?_
    rw [mul_left_comm, ← ee_add]
    congr 2; push_cast; ring
  rw [Finset.sum_congr rfl (fun x _ => step1 x), Finset.sum_comm, Finset.mul_sum]
  refine Finset.sum_congr rfl fun h hh => ?_
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum]
  simp_rw [sum_ee_div m hm0]
  have hh' := Finset.mem_range.1 hh
  rw [Finset.sum_eq_single (h + a)]
  · have : ((m : ℤ) ∣ ((h : ℤ) + a - ((h + a : ℕ) : ℤ))) := by push_cast; simp
    rw [if_pos this]; ring
  · intro h' hh2 hne
    have hh2' := Finset.mem_range.1 hh2
    rw [if_neg, mul_zero]
    intro hd
    have h0 := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> omega)
    omega
  · intro hn
    have : tri H (h + a) = 0 := by
      have : ¬ (h + a < 2 * H) := fun h' => hn (Finset.mem_range.2 h')
      unfold tri; omega
    simp [this]

/-- finite Parseval for `P` -/
theorem sum_kap1 {m H : ℕ} (hm : 2 * H ≤ m) :
    ∑ x ∈ range m, kap1 m H x = m * Etri H := by
  rcases Nat.eq_zero_or_pos m with rfl | hm0
  · have : H = 0 := by omega
    subst this; simp [Etri]
  have h := sum_ee_kap1_gen (m := m) (H := H) 0 (by omega) hm0
  simp only [Nat.cast_zero, zero_mul, zero_div, add_zero] at h
  have e0 : ee 0 = 1 := by simpa using ee_intCast 0
  simp only [e0, one_mul] at h
  apply Complex.ofReal_injective
  push_cast
  rw [h]; unfold Etri; push_cast
  congr 1; exact Finset.sum_congr rfl fun h _ => by ring

/-- the shifted Parseval -/
theorem sum_ee_kap1 {m H : ℕ} (hm : 2 * H < m) :
    ∑ x ∈ range m, ee ((x : ℝ) / m) * (kap1 m H x : ℂ) = (m : ℂ) * (E1tri H : ℂ) := by
  have h := sum_ee_kap1_gen (m := m) (H := H) 1 (by omega) (by omega)
  simp only [Nat.cast_one, one_mul] at h
  rw [h]; unfold E1tri; push_cast; rfl

theorem sum_tau2_kap1 {m H : ℕ} (hH : 1 ≤ H) (hm : 2 * H < m) :
    ∑ x ∈ range m, tau2 m x * kap1 m H x = (m : ℝ) ^ 3 * H / (2 * Real.pi ^ 2) := by
  have hc : ∑ x ∈ range m, Real.cos (2 * Real.pi * (x : ℝ) / m) * kap1 m H x = m * E1tri H := by
    have h := congrArg Complex.re (sum_ee_kap1 hm)
    rw [Complex.re_sum] at h
    have e : ∀ x : ℕ, (ee ((x : ℝ) / m) * (kap1 m H x : ℂ)).re
        = Real.cos (2 * Real.pi * (x : ℝ) / m) * kap1 m H x := by
      intro x
      rw [Complex.re_mul_ofReal, ee_eq, mul_comm Complex.I, Complex.exp_ofReal_mul_I_re,
        mul_div_assoc]
    simp_rw [e] at h
    rw [h]; norm_cast
  have h0 := sum_kap1 (m := m) (H := H) (by omega)
  have h1 := Etri_sub_E1 H hH
  unfold tau2
  have : ∑ x ∈ range m, (m : ℝ) ^ 2 / (2 * Real.pi ^ 2) * (1 - Real.cos (2 * Real.pi * ((x : ℤ) : ℝ) / m))
      * kap1 m H x = (m : ℝ) ^ 2 / (2 * Real.pi ^ 2) * (∑ x ∈ range m, kap1 m H x
        - ∑ x ∈ range m, Real.cos (2 * Real.pi * (x : ℝ) / m) * kap1 m H x) := by
    rw [← Finset.sum_sub_distrib, Finset.mul_sum]
    exact Finset.sum_congr rfl fun x _ => by push_cast; ring
  rw [this, hc, h0]
  have e2 : (m : ℝ) * Etri H - m * E1tri H = m * H := by rw [← mul_sub, h1]
  rw [e2]; ring

theorem kap1_nonneg (m H : ℕ) (x : ℤ) : 0 ≤ kap1 m H x := by unfold kap1; positivity

theorem Ptri_periodic (m H : ℕ) (x z : ℤ) : Ptri m H (x + m * z) = Ptri m H x := by
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp
  · unfold Ptri
    have hm' : (m : ℝ) ≠ 0 := by positivity
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [show (h : ℝ) * ((x + m * z : ℤ) : ℝ) / m = (h : ℝ) * (x : ℝ) / m + ((h * z : ℤ) : ℝ) by
      push_cast; field_simp, ee_add, ee_intCast, mul_one]

theorem kap1_periodic (m H : ℕ) (x z : ℤ) : kap1 m H (x + m * z) = kap1 m H x := by
  unfold kap1; rw [Ptri_periodic]

theorem tau2_periodic (m : ℕ) (x z : ℤ) : tau2 m (x + m * z) = tau2 m x := by
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp
  · unfold tau2
    have hm' : (m : ℝ) ≠ 0 := by positivity
    rw [show 2 * Real.pi * ((x + m * z : ℤ) : ℝ) / m
        = 2 * Real.pi * (x : ℝ) / m + (z : ℝ) * (2 * Real.pi) by push_cast; field_simp,
      Real.cos_add_int_mul_two_pi]

theorem tau2_nonneg (m : ℕ) (x : ℤ) : 0 ≤ tau2 m x := by
  unfold tau2
  exact mul_nonneg (by positivity) (sub_nonneg.2 (Real.cos_le_one _))

/-- `τ(x)² = (m/π)² sin²(πx/m)` -/
theorem tau2_eq_sin (m : ℕ) (x : ℤ) :
    tau2 m x = ((m : ℝ) / Real.pi) ^ 2 * Real.sin (Real.pi * x / m) ^ 2 := by
  unfold tau2
  rw [show 2 * Real.pi * (x : ℝ) / m = 2 * (Real.pi * x / m) by ring, Real.cos_two_mul]
  have h := Real.sin_sq_add_cos_sq (Real.pi * x / m)
  have e : 1 - (2 * Real.cos (Real.pi * x / m) ^ 2 - 1) = 2 * Real.sin (Real.pi * x / m) ^ 2 := by
    linarith
  rw [e, div_pow]
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp

theorem sin_sq_abs (t : ℝ) : Real.sin t ^ 2 = Real.sin |t| ^ 2 := by
  rcases abs_cases t with ⟨h, _⟩ | ⟨h, _⟩
  · rw [h]
  · rw [h, Real.sin_neg, neg_sq]

theorem tau2_eq_sin_abs {m : ℕ} (hm : 0 < m) (x : ℤ) :
    tau2 m x = ((m : ℝ) / Real.pi) ^ 2 * Real.sin (Real.pi * |(x : ℝ)| / m) ^ 2 := by
  rw [tau2_eq_sin, sin_sq_abs]
  congr 3
  have : (0 : ℝ) < m := by exact_mod_cast hm
  rw [abs_div, abs_mul, abs_of_pos Real.pi_pos, abs_of_pos this]

/-- Jordan: `τ(x)² ≥ 4x²/π²` on a period -/
theorem tau2_ge_jordan {m : ℕ} {x : ℤ} (hm : 0 < m) (hx : 2 * |x| ≤ m) :
    4 * (x : ℝ) ^ 2 / Real.pi ^ 2 ≤ tau2 m x := by
  rw [tau2_eq_sin_abs hm]
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  set X := |(x : ℝ)| with hX
  have hX0 : 0 ≤ X := abs_nonneg _
  have hXm : 2 * X ≤ m := by
    have : ((2 * |x| : ℤ) : ℝ) ≤ ((m : ℤ) : ℝ) := by exact_mod_cast hx
    push_cast at this; rw [hX]; exact this
  have hy0 : 0 ≤ Real.pi * X / m := by positivity
  have hy1 : Real.pi * X / m ≤ Real.pi / 2 := by
    rw [div_le_div_iff₀ hm' (by norm_num)]; nlinarith [Real.pi_pos]
  have hs := Real.mul_le_sin hy0 hy1
  have e : 2 / Real.pi * (Real.pi * X / m) = 2 * X / m := by
    field_simp
  rw [e] at hs
  have h0 : 0 ≤ 2 * X / m := by positivity
  have hs2 : (2 * X / m) ^ 2 ≤ Real.sin (Real.pi * X / m) ^ 2 := pow_le_pow_left₀ h0 hs 2
  have hx2 : (x : ℝ) ^ 2 = X ^ 2 := by rw [hX, sq_abs]
  calc 4 * (x : ℝ) ^ 2 / Real.pi ^ 2 = ((m : ℝ) / Real.pi) ^ 2 * (2 * X / m) ^ 2 := by
        rw [hx2]; field_simp; ring
    _ ≤ ((m : ℝ) / Real.pi) ^ 2 * Real.sin (Real.pi * X / m) ^ 2 :=
        mul_le_mul_of_nonneg_left hs2 (by positivity)

/-- near `0`: `τ(x)² ≥ x²(1 − π²x²/(3m²))` -/
theorem tau2_ge_fine {m : ℕ} {x : ℤ} (hm : 0 < m) (hx : Real.pi * |(x : ℝ)| ≤ m) :
    (x : ℝ) ^ 2 * (1 - Real.pi ^ 2 * (x : ℝ) ^ 2 / (3 * (m : ℝ) ^ 2)) ≤ tau2 m x := by
  rw [tau2_eq_sin_abs hm]
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  set y := Real.pi * |(x : ℝ)| / m with hy
  have hy0 : 0 ≤ y := by positivity
  have hy1 : y ≤ 1 := by rw [hy, div_le_one hm']; exact hx
  have h1 := Real.sin_ge_sub_cube hy0
  have h2 : 0 ≤ y - y ^ 3 / 6 := by nlinarith [pow_le_one₀ hy0 hy1 (n := 2)]
  have hsq : (y - y ^ 3 / 6) ^ 2 ≤ Real.sin y ^ 2 := pow_le_pow_left₀ h2 h1 2
  have hy2 : y ^ 2 = Real.pi ^ 2 * (x : ℝ) ^ 2 / (m : ℝ) ^ 2 := by
    rw [hy, div_pow, mul_pow, sq_abs]
  have key : ((m : ℝ) / Real.pi) ^ 2 * (y ^ 2 * (1 - y ^ 2 / 3))
      = (x : ℝ) ^ 2 * (1 - Real.pi ^ 2 * (x : ℝ) ^ 2 / (3 * (m : ℝ) ^ 2)) := by
    rw [hy2]; field_simp
  have hmid : y ^ 2 * (1 - y ^ 2 / 3) ≤ (y - y ^ 3 / 6) ^ 2 := by
    have : (y - y ^ 3 / 6) ^ 2 - y ^ 2 * (1 - y ^ 2 / 3) = y ^ 6 / 36 := by ring
    have : 0 ≤ y ^ 6 / 36 := by positivity
    linarith
  rw [← key]
  exact mul_le_mul_of_nonneg_left (hmid.trans hsq) (by positivity)

/-- a product over `I` summed over the grid factorises -/
theorem grid_prod_sum {R : Type*} [CommSemiring R] {b : ℕ} (m : ℕ) (I : Finset (Fin b))
    (g : Fin b → ℕ → R) :
    ∑ v ∈ gridI m I, ∏ c ∈ I, g c (v c) = ∏ c ∈ I, ∑ y ∈ range m, g c y := by
  have e1 : ∀ v : Fin b → ℕ, ∏ c ∈ I, g c (v c) = ∏ c, (if c ∈ I then g c (v c) else 1) := by
    intro v; rw [Finset.prod_ite_mem, Finset.univ_inter]
  simp_rw [e1]
  unfold gridI
  rw [← Finset.prod_univ_sum (fun c => if c ∈ I then range m else {0})
    (fun c y => if c ∈ I then g c y else 1)]
  conv_rhs => rw [← Finset.univ_inter I, ← Finset.prod_ite_mem]
  refine Finset.prod_congr rfl fun c _ => ?_
  by_cases hc : c ∈ I <;> simp [hc]

theorem sum_kapI {b m H : ℕ} (hm : 2 * H ≤ m) (I : Finset (Fin b)) :
    ∑ v ∈ gridI m I, kapI m H I (fun c => (v c : ℤ)) = ((m : ℝ) * Etri H) ^ I.card := by
  rw [show (∑ v ∈ gridI m I, kapI m H I (fun c => (v c : ℤ)))
      = ∑ v ∈ gridI m I, ∏ c ∈ I, kap1 m H (v c : ℤ) from rfl]
  rw [grid_prod_sum m I (fun c y => kap1 m H (y : ℤ))]
  rw [Finset.prod_congr rfl fun c _ => sum_kap1 hm, Finset.prod_const]

theorem pow_sub_pow_le' {X Y : ℝ} (hY : 0 ≤ Y) (hXY : Y ≤ X) (q : ℕ) :
    X ^ q - Y ^ q ≤ q * (X - Y) * X ^ (q - 1) := by
  induction q with
  | zero => simp
  | succ n ih =>
    rcases n with _ | n
    · simp
    · have hX : 0 ≤ X := hY.trans hXY
      have h1 : Y ^ (n + 1) ≤ X ^ (n + 1) := pow_le_pow_left₀ hY hXY _
      simp only [Nat.add_sub_cancel] at ih ⊢
      push_cast at ih ⊢
      have e : X ^ (n + 1 + 1) - Y ^ (n + 1 + 1)
          = X * (X ^ (n + 1) - Y ^ (n + 1)) + (X - Y) * Y ^ (n + 1) := by ring
      rw [e]
      have h2 : X * (X ^ (n + 1) - Y ^ (n + 1)) ≤ X * (((n : ℝ) + 1) * (X - Y) * X ^ n) :=
        mul_le_mul_of_nonneg_left ih hX
      have h3 : (X - Y) * Y ^ (n + 1) ≤ (X - Y) * X ^ (n + 1) :=
        mul_le_mul_of_nonneg_left h1 (by linarith)
      have e2 : X * (((n : ℝ) + 1) * (X - Y) * X ^ n) + (X - Y) * X ^ (n + 1)
          = ((n : ℝ) + 1 + 1) * (X - Y) * X ^ (n + 1) := by ring
      linarith

theorem sum_tau2c_kapI {b m H : ℕ} (hH : 1 ≤ H) (hm : 2 * H < m) (I : Finset (Fin b)) {c : Fin b}
    (hc : c ∈ I) :
    ∑ v ∈ gridI m I, tau2 m (v c : ℤ) * kapI m H I (fun c => (v c : ℤ))
      = (m : ℝ) ^ 3 * H / (2 * Real.pi ^ 2) * ((m : ℝ) * Etri H) ^ (I.card - 1) := by
  have e : ∀ v : Fin b → ℕ, tau2 m (v c : ℤ) * kapI m H I (fun c => (v c : ℤ))
      = ∏ c' ∈ I, (if c' = c then tau2 m (v c' : ℤ) else 1) * kap1 m H (v c' : ℤ) := by
    intro v
    rw [Finset.prod_mul_distrib, Finset.prod_ite_eq' I c, if_pos hc]; rfl
  simp_rw [e]
  rw [grid_prod_sum m I (fun c' y => (if c' = c then tau2 m (y : ℤ) else 1) * kap1 m H (y : ℤ))]
  rw [← Finset.mul_prod_erase I _ hc]
  simp only [if_pos]
  rw [sum_tau2_kap1 hH hm, ← Finset.card_erase_of_mem hc, ← Finset.prod_const]
  congr 1
  refine Finset.prod_congr rfl fun c' hc' => ?_
  simp only [if_neg (Finset.ne_of_mem_erase hc'), one_mul]
  exact sum_kap1 (by omega)

theorem sum_tau2S_kapI {b m H : ℕ} (hm : 2 * H < m) (I : Finset (Fin b)) :
    ∑ v ∈ gridI m I, tau2 m (∑ c ∈ I, (v c : ℤ)) * kapI m H I (fun c => (v c : ℤ))
      = (m : ℝ) ^ 2 / (2 * Real.pi ^ 2)
          * (((m : ℝ) * Etri H) ^ I.card - ((m : ℝ) * E1tri H) ^ I.card) := by
  have hcos : ∑ v ∈ gridI m I, Real.cos (2 * Real.pi * (((∑ c ∈ I, (v c : ℤ)) : ℤ) : ℝ) / m)
      * kapI m H I (fun c => (v c : ℤ)) = ((m : ℝ) * E1tri H) ^ I.card := by
    have hC : ∑ v ∈ gridI m I, ∏ c ∈ I, ee ((v c : ℝ) / m) * (kap1 m H (v c : ℤ) : ℂ)
        = ((m : ℂ) * (E1tri H : ℂ)) ^ I.card := by
      rw [grid_prod_sum m I (fun c y => ee ((y : ℝ) / m) * (kap1 m H (y : ℤ) : ℂ))]
      rw [Finset.prod_congr rfl fun c _ => sum_ee_kap1 hm, Finset.prod_const]
    have h := congrArg Complex.re hC
    rw [Complex.re_sum] at h
    have e : ∀ v : Fin b → ℕ, (∏ c ∈ I, ee ((v c : ℝ) / m) * (kap1 m H (v c : ℤ) : ℂ)).re
        = Real.cos (2 * Real.pi * (((∑ c ∈ I, (v c : ℤ)) : ℤ) : ℝ) / m)
          * kapI m H I (fun c => (v c : ℤ)) := by
      intro v
      rw [Finset.prod_mul_distrib, ← ee_sum, ← Complex.ofReal_prod, Complex.re_mul_ofReal, ee_eq,
        mul_comm Complex.I, Complex.exp_ofReal_mul_I_re]
      unfold kapI
      congr 2
      push_cast
      rw [← Finset.sum_div]; ring
    simp_rw [e] at h
    rw [h]
    rw [show ((m : ℂ) * (E1tri H : ℂ)) = (((m : ℝ) * E1tri H : ℝ) : ℂ) by push_cast; rfl,
      ← Complex.ofReal_pow, Complex.ofReal_re]
  have h0 := sum_kapI (b := b) (m := m) (H := H) (by omega) I
  unfold tau2
  have : ∑ v ∈ gridI m I, (m : ℝ) ^ 2 / (2 * Real.pi ^ 2)
        * (1 - Real.cos (2 * Real.pi * (((∑ c ∈ I, (v c : ℤ)) : ℤ) : ℝ) / m))
        * kapI m H I (fun c => (v c : ℤ))
      = (m : ℝ) ^ 2 / (2 * Real.pi ^ 2) * (∑ v ∈ gridI m I, kapI m H I (fun c => (v c : ℤ))
        - ∑ v ∈ gridI m I, Real.cos (2 * Real.pi * (((∑ c ∈ I, (v c : ℤ)) : ℤ) : ℝ) / m)
          * kapI m H I (fun c => (v c : ℤ))) := by
    rw [← Finset.sum_sub_distrib, Finset.mul_sum]
    exact Finset.sum_congr rfl fun v _ => by ring
  rw [this, h0, hcos]

/-- the second moment (PROOF Lemma 6.2 (c), as an inequality) -/
theorem sum_QI_kapI_le {b m H : ℕ} (hH : 1 ≤ H) (hm : 2 * H < m) (I : Finset (Fin b)) :
    ∑ v ∈ gridI m I, QI m I (fun c => (v c : ℤ)) * kapI m H I (fun c => (v c : ℤ))
      ≤ 3 * I.card * (m : ℝ) ^ 2 / (Real.pi ^ 2 * (H : ℝ) ^ 2) * ((m : ℝ) * Etri H) ^ I.card := by
  have hsplit : ∑ v ∈ gridI m I, QI m I (fun c => (v c : ℤ)) * kapI m H I (fun c => (v c : ℤ))
      = ∑ c ∈ I, ∑ v ∈ gridI m I, tau2 m (v c : ℤ) * kapI m H I (fun c => (v c : ℤ))
        + ∑ v ∈ gridI m I, tau2 m (∑ c ∈ I, (v c : ℤ)) * kapI m H I (fun c => (v c : ℤ)) := by
    rw [Finset.sum_comm, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun v _ => ?_
    unfold QI; rw [add_mul, Finset.sum_mul]
  rw [hsplit, Finset.sum_congr rfl (fun c hc => sum_tau2c_kapI hH hm I hc), Finset.sum_const,
    nsmul_eq_mul, sum_tau2S_kapI hm I]
  set q := I.card with hq
  set X := (m : ℝ) * Etri H with hX
  set Y := (m : ℝ) * E1tri H with hY
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
  have hH0 : (1 : ℝ) ≤ H := by exact_mod_cast hH
  have hXY : X - Y = m * H := by rw [hX, hY, ← mul_sub, Etri_sub_E1 H hH]
  have hY0 : 0 ≤ Y := mul_nonneg hm0.le (E1tri_nonneg H)
  have hYX : Y ≤ X := by nlinarith
  have hp := pow_sub_pow_le' hY0 hYX q
  rcases Nat.eq_zero_or_pos q with h0 | hq1
  · rw [h0]; simp
  set Z := X ^ (q - 1) with hZ
  have hZ0 : 0 ≤ Z := pow_nonneg (hY0.trans hYX) _
  have hXq : X ^ q = X * Z := by rw [hZ, ← pow_succ']; congr 1; omega
  have hE := Etri_ge hH
  have key : (m : ℝ) ^ 3 * H / Real.pi ^ 2 ≤ 3 * (m : ℝ) ^ 2 / (Real.pi ^ 2 * H ^ 2) * X := by
    have e : 3 * (m : ℝ) ^ 2 / (Real.pi ^ 2 * H ^ 2) * X - (m : ℝ) ^ 3 * H / Real.pi ^ 2
        = (m : ℝ) ^ 3 / (Real.pi ^ 2 * H ^ 2) * (3 * Etri H - H ^ 3) := by
      rw [hX]; field_simp
    have : 0 ≤ (m : ℝ) ^ 3 / (Real.pi ^ 2 * H ^ 2) * (3 * Etri H - H ^ 3) :=
      mul_nonneg (by positivity) (by linarith)
    linarith
  calc (q : ℝ) * ((m : ℝ) ^ 3 * H / (2 * Real.pi ^ 2) * Z)
        + (m : ℝ) ^ 2 / (2 * Real.pi ^ 2) * (X ^ q - Y ^ q)
      ≤ (q : ℝ) * ((m : ℝ) ^ 3 * H / (2 * Real.pi ^ 2) * Z)
        + (m : ℝ) ^ 2 / (2 * Real.pi ^ 2) * (q * (X - Y) * Z) := by gcongr
    _ = (q : ℝ) * Z * ((m : ℝ) ^ 3 * H / Real.pi ^ 2) := by rw [hXY]; ring
    _ ≤ (q : ℝ) * Z * (3 * (m : ℝ) ^ 2 / (Real.pi ^ 2 * H ^ 2) * X) := by gcongr
    _ = 3 * q * (m : ℝ) ^ 2 / (Real.pi ^ 2 * (H : ℝ) ^ 2) * X ^ q := by rw [hXq]; ring

theorem Box.add {b : ℕ} {ρ ρ' θ θ' : Fin b → ℝ} (h : Box ρ θ) (h' : Box ρ' θ') :
    Box (ρ + ρ') (θ + θ') := fun c => by
  simp only [Pi.add_apply]
  exact (abs_add_le _ _).trans (add_le_add (h c) (h' c))

theorem Box.mono {b : ℕ} {ρ ρ' θ : Fin b → ℝ} (h : Box ρ θ) (hρ : ∀ c, ρ c ≤ ρ' c) : Box ρ' θ :=
  fun c => (h c).trans (hρ c)

/-- a `TrigRep` from a sum over a finset -/
theorem TrigRep.ofFinset {b : ℕ} {P : (Fin b → ℝ) → Prop} {C : ℝ} {Φ : (Fin b → ℤ) → ℂ}
    {κ : Type} (s : Finset κ) (θ : κ → Fin b → ℝ) (W : κ → ℂ) (hP : ∀ i ∈ s, P (θ i))
    (hC : ∑ i ∈ s, ‖W i‖ ≤ C) (h : ∀ u, Φ u = ∑ i ∈ s, W i * ee (∑ c, θ i c * (u c : ℝ))) :
    TrigRep b P C Φ := by
  refine ⟨s, inferInstance, fun i => θ i, fun i => W i, fun i => hP _ i.2, ?_, fun u => ?_⟩
  · rw [Finset.sum_coe_sort s (fun i => ‖W i‖)]; exact hC
  · rw [h u]; exact (Finset.sum_coe_sort s (fun i => W i * ee (∑ c, θ i c * (u c : ℝ)))).symm

theorem TrigRep.zero {b : ℕ} (P : (Fin b → ℝ) → Prop) : TrigRep b P 0 (fun _ => 0) :=
  ⟨Empty, inferInstance, fun e => e.elim, fun e => e.elim, fun e => e.elim, by simp, fun u => by simp⟩

theorem TrigRep.sum {b : ℕ} {ι : Type} [DecidableEq ι] (s : Finset ι) {P : (Fin b → ℝ) → Prop}
    {C : ι → ℝ} {Φ : ι → (Fin b → ℤ) → ℂ} (h : ∀ i ∈ s, TrigRep b P (C i) (Φ i)) :
    TrigRep b P (∑ i ∈ s, C i) (fun u => ∑ i ∈ s, Φ i u) := by
  induction s using Finset.induction_on with
  | empty => simpa using TrigRep.zero P
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    have hs := ih fun i hi => h i (Finset.mem_insert_of_mem hi)
    exact (TrigRep.add (h a (Finset.mem_insert_self a s)) hs (fun _ h => h) (fun _ h => h)).congr
      fun u => by rw [Finset.sum_insert ha]

/-- products over a finset of coordinates: the boxes add -/
theorem TrigRep.prod_box {b : ℕ} (s : Finset (Fin b)) {ρ : Fin b → Fin b → ℝ} {C : Fin b → ℝ}
    {Φ : Fin b → (Fin b → ℤ) → ℂ} (h : ∀ c ∈ s, TrigRep b (Box (ρ c)) (C c) (Φ c)) :
    TrigRep b (Box (∑ c ∈ s, ρ c)) (∏ c ∈ s, C c) (fun u => ∏ c ∈ s, Φ c u) := by
  induction s using Finset.induction_on with
  | empty =>
    refine (TrigRep.char (0 : Fin b → ℝ)).mono (fun θ hθ => ?_) (by simp) |>.congr ?_
    · subst hθ; intro c; simp
    · intro u; simpa using ee_intCast 0
  | insert a s ha ih =>
    rw [Finset.prod_insert ha, Finset.sum_insert ha]
    have hs := ih fun i hi => h i (Finset.mem_insert_of_mem hi)
    exact (TrigRep.mul (h a (Finset.mem_insert_self a s)) hs
      (fun θ θ' h1 h2 => Box.add h1 h2)).congr fun u => by rw [Finset.prod_insert ha]

theorem trig_kap1 {b m H : ℕ} (hm : 0 < m) (c : Fin b) :
    TrigRep b (Box (fun c' => if c' = c then (2 * (H : ℝ) - 1) / m else 0)) (4 * (H : ℝ) ^ 4)
      (fun u => (kap1 m H (u c) : ℂ)) := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  refine TrigRep.ofFinset (range (2 * H) ×ˢ range (2 * H))
    (fun p c' => if c' = c then ((p.1 : ℝ) - p.2) / m else 0)
    (fun p => (tri H p.1 : ℂ) * (tri H p.2 : ℂ)) ?_ ?_ ?_
  · intro p hp c'
    obtain ⟨h1, h2⟩ := Finset.mem_product.1 hp
    have h1' : (p.1 : ℝ) + 1 ≤ 2 * H := by exact_mod_cast Finset.mem_range.1 h1
    have h2' : (p.2 : ℝ) + 1 ≤ 2 * H := by exact_mod_cast Finset.mem_range.1 h2
    have p1 := Nat.cast_nonneg (α := ℝ) p.1
    have p2 := Nat.cast_nonneg (α := ℝ) p.2
    dsimp only
    split_ifs
    · rw [abs_div, abs_of_pos hm']
      apply (div_le_div_iff_of_pos_right hm').2
      rw [abs_le]; constructor <;> linarith
    · simp
  · have hn : ∀ p : ℕ × ℕ, ‖(tri H p.1 : ℂ) * (tri H p.2 : ℂ)‖ = (tri H p.1 : ℝ) * (tri H p.2 : ℝ) := by
      intro p; rw [norm_mul, Complex.norm_natCast, Complex.norm_natCast]
    simp_rw [hn]
    simp only [Finset.sum_product]
    rw [← Finset.sum_mul_sum]
    have hs : ∑ h ∈ range (2 * H), (tri H h : ℝ) ≤ 2 * H * H := by
      calc ∑ h ∈ range (2 * H), (tri H h : ℝ) ≤ ∑ h ∈ range (2 * H), (H : ℝ) :=
            Finset.sum_le_sum fun h _ => by exact_mod_cast tri_le H h
        _ = 2 * H * H := by simp
    have h0 : 0 ≤ ∑ h ∈ range (2 * H), (tri H h : ℝ) := Finset.sum_nonneg fun _ _ => by positivity
    calc (∑ h ∈ range (2 * H), (tri H h : ℝ)) * ∑ h ∈ range (2 * H), (tri H h : ℝ)
        ≤ (2 * H * H) * (2 * H * H) := mul_le_mul hs hs h0 (by positivity)
      _ = 4 * (H : ℝ) ^ 4 := by ring
  · intro u
    rw [kap1_expand]
    simp only [Finset.sum_product]
    refine Finset.sum_congr rfl fun h _ => Finset.sum_congr rfl fun h' _ => ?_
    simp only [ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    congr 2; ring

theorem dm_eq {m : ℕ} (hm : 0 < m) (x : ℤ) :
    (dm m x : ℂ) = ∑ a ∈ range m, (m : ℂ)⁻¹ * ee ((a : ℝ) * (x : ℝ) / m) := by
  rw [← Finset.mul_sum, sum_ee_div m hm x]
  unfold dm
  have : (m : ℂ) ≠ 0 := by exact_mod_cast hm.ne'
  split_ifs <;> simp [this]

theorem trig_dm {b m : ℕ} (hm : 0 < m) (c : Fin b) :
    TrigRep b (Box (fun c' => if c' = c then (1 : ℝ) else 0)) 1 (fun u => (dm m (u c) : ℂ)) := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  refine TrigRep.ofFinset (range m) (fun a c' => if c' = c then (a : ℝ) / m else 0)
    (fun _ => (m : ℂ)⁻¹) ?_ ?_ ?_
  · intro a ha c'
    have ha' : (a : ℝ) + 1 ≤ m := by exact_mod_cast Finset.mem_range.1 ha
    dsimp only
    split_ifs
    · rw [abs_of_nonneg (by positivity), div_le_one hm']; linarith
    · simp
  · rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, norm_inv, Complex.norm_natCast,
      mul_inv_cancel₀ hm'.ne']
  · intro u
    rw [dm_eq hm]
    refine Finset.sum_congr rfl fun a _ => ?_
    simp only [ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    congr 2; ring

theorem ee_add_ee_neg (y : ℝ) : ee y + ee (-y) = 2 * ((Real.cos (2 * Real.pi * y) : ℝ) : ℂ) := by
  rw [Complex.ofReal_cos, Complex.two_cos]
  unfold ee
  congr 1 <;> congr 1 <;> push_cast <;> ring

theorem tau2_complex (m : ℕ) (x : ℤ) :
    (tau2 m x : ℂ) = (((m : ℝ) ^ 2 / (2 * Real.pi ^ 2) : ℝ) : ℂ)
      - (((m : ℝ) ^ 2 / (4 * Real.pi ^ 2) : ℝ) : ℂ) * (ee ((x : ℝ) / m) + ee (-((x : ℝ) / m))) := by
  have e : ee ((x : ℝ) / m) + ee (-((x : ℝ) / m))
      = 2 * ((Real.cos (2 * Real.pi * (x : ℝ) / m) : ℝ) : ℂ) := by
    rw [ee_add_ee_neg, mul_div_assoc]
  rw [e]; unfold tau2
  generalize Real.cos (2 * Real.pi * (x : ℝ) / m) = C
  push_cast; ring

theorem trig_tau2 {b m : ℕ} (L : (Fin b → ℤ) → ℤ) (a : Fin b → ℝ)
    (hL : ∀ u, (L u : ℝ) = ∑ c, a c * (u c : ℝ)) {ρ : Fin b → ℝ} (h0 : ∀ c, 0 ≤ ρ c)
    (ha : ∀ c, |a c / m| ≤ ρ c) :
    TrigRep b (Box ρ) ((m : ℝ) ^ 2 / Real.pi ^ 2) (fun u => (tau2 m (L u) : ℂ)) := by
  set K := (m : ℝ) ^ 2 / (2 * Real.pi ^ 2) with hK
  set K' := (m : ℝ) ^ 2 / (4 * Real.pi ^ 2) with hK'
  have hK0 : 0 ≤ K := by positivity
  have hK'0 : 0 ≤ K' := by positivity
  have hB0 : Box ρ 0 := fun c => by simpa using h0 c
  have hB1 : Box ρ (fun c => a c / m) := ha
  have hB2 : Box ρ (fun c => -(a c / m)) := fun c => by rw [abs_neg]; exact ha c
  have T0 := ((TrigRep.char (0 : Fin b → ℝ)).smul (K : ℂ)).mono (P' := Box ρ)
    (fun θ hθ => hθ ▸ hB0) le_rfl
  have T1 := ((TrigRep.char (fun c => a c / m)).smul (-(K' : ℂ))).mono (P' := Box ρ)
    (fun θ hθ => hθ ▸ hB1) le_rfl
  have T2 := ((TrigRep.char (fun c => -(a c / m))).smul (-(K' : ℂ))).mono (P' := Box ρ)
    (fun θ hθ => hθ ▸ hB2) le_rfl
  refine ((T0.add T1 (fun _ h => h) (fun _ h => h)).add T2 (fun _ h => h) (fun _ h => h)).mono
    (fun _ h => h) ?_ |>.congr ?_
  · rw [norm_neg, Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg hK0,
      Real.norm_of_nonneg hK'0, hK, hK']
    apply le_of_eq; field_simp; ring
  · intro u
    have s1 : ∑ c, (a c / m) * (u c : ℝ) = (L u : ℝ) / m := by
      rw [hL, Finset.sum_div]; exact Finset.sum_congr rfl fun c _ => by ring
    have s2 : ∑ c, -(a c / m) * (u c : ℝ) = -((L u : ℝ) / m) := by
      rw [← s1, ← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun c _ => by ring
    have s0 : ∑ c, (0 : Fin b → ℝ) c * (u c : ℝ) = 0 := by simp
    have e0 : ee 0 = 1 := by simpa using ee_intCast 0
    rw [s0, s1, s2, tau2_complex, e0]
    ring

theorem trig_Q {b m : ℕ} {Δ2 : ℝ} (hΔ : 0 ≤ Δ2) (I : Finset (Fin b)) :
    TrigRep b (Box (fun c => if c ∈ I then 1 / (m : ℝ) else 0))
      (Δ2 + ((I.card : ℝ) + 1) * (m : ℝ) ^ 2 / Real.pi ^ 2)
      (fun u => ((Δ2 - QI m I u : ℝ) : ℂ)) := by
  set ρ : Fin b → ℝ := fun c => if c ∈ I then 1 / (m : ℝ) else 0 with hρ
  have h0 : ∀ c, 0 ≤ ρ c := fun c => by rw [hρ]; dsimp only; split_ifs <;> positivity
  have TΔ := ((TrigRep.char (0 : Fin b → ℝ)).smul (Δ2 : ℂ)).mono (P' := Box ρ)
    (fun θ hθ => hθ ▸ fun c => by simpa using h0 c) le_rfl
  have Tc : ∀ c ∈ I, TrigRep b (Box ρ) (‖(-1 : ℂ)‖ * ((m : ℝ) ^ 2 / Real.pi ^ 2))
      (fun u => -1 * (tau2 m (u c) : ℂ)) := by
    intro c hc
    refine (trig_tau2 (fun u => u c) (fun c' => if c' = c then 1 else 0) ?_ h0 ?_).smul (-1)
    · intro u; simp [ite_mul, Finset.sum_ite_eq']
    · intro c'; rw [hρ]; dsimp only
      by_cases h : c' = c
      · subst h; simp [hc]
      · simp only [if_neg h, zero_div, abs_zero]; split_ifs <;> positivity
  have TT : TrigRep b (Box ρ) (‖(-1 : ℂ)‖ * ((m : ℝ) ^ 2 / Real.pi ^ 2))
      (fun u => -1 * (tau2 m (∑ c ∈ I, u c) : ℂ)) := by
    refine (trig_tau2 (fun u => ∑ c ∈ I, u c) (fun c' => if c' ∈ I then 1 else 0) ?_ h0 ?_).smul
      (-1)
    · intro u; push_cast
      simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_mem, Finset.univ_inter]
    · intro c'; rw [hρ]; dsimp only
      by_cases h : c' ∈ I <;> simp [h]
  refine (TΔ.add ((TrigRep.sum I Tc).add TT (fun _ h => h) (fun _ h => h))
    (fun _ h => h) (fun _ h => h)).mono (fun _ h => h) ?_ |>.congr ?_
  · rw [norm_neg, norm_one, Complex.norm_real, Real.norm_of_nonneg hΔ, Finset.sum_const,
      nsmul_eq_mul]
    apply le_of_eq; ring
  · intro u
    have e0 : ee 0 = 1 := by simpa using ee_intCast 0
    have s0 : ∑ c, (0 : Fin b → ℝ) c * (u c : ℝ) = 0 := by simp
    rw [s0, e0]
    unfold QI
    push_cast
    rw [← Finset.mul_sum]
    ring

/-- the Fourier side of `Ψ_J` (PROOF Lemma 6.2 (b)) -/
theorem trig_PsiJ {b m H : ℕ} {Δ2 : ℝ} {J I : Finset (Fin b)} (hH : 1 ≤ H) (hm : 0 < m)
    (hΔ : 0 ≤ Δ2) (hJI : Disjoint J I) :
    TrigRep b (Box (rhoV m H J I))
      ((Δ2 + ((I.card : ℝ) + 1) * (m : ℝ) ^ 2 / Real.pi ^ 2) * (4 * (H : ℝ) ^ 4) ^ I.card)
      (fun u => (PsiJ m H Δ2 J I u : ℂ)) := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have KP := TrigRep.prod_box I (fun c _ => trig_kap1 (H := H) hm c)
  have DP := TrigRep.prod_box J (fun c _ => trig_dm hm c)
  have QP := trig_Q (m := m) hΔ I
  have T := TrigRep.mul DP (TrigRep.mul QP KP (fun θ θ' h1 h2 => Box.add h1 h2))
    (fun θ θ' h1 h2 => Box.add h1 h2)
  refine T.mono (fun θ hθ => Box.mono hθ ?_) ?_ |>.congr ?_
  · intro c
    simp only [Pi.add_apply, Finset.sum_apply, Finset.sum_ite_eq]
    unfold rhoV
    by_cases hI : c ∈ I
    · have hJ : c ∉ J := Finset.disjoint_right.1 hJI hI
      simp only [hI, hJ, if_true, if_false]
      apply le_of_eq; field_simp; ring
    · by_cases hJ : c ∈ J <;> simp [hI, hJ]
  · simp only [Finset.prod_const_one, one_mul, Finset.prod_const]; exact le_rfl
  · intro u
    unfold PsiJ PsiI kapI
    push_cast
    ring

/-- `S(f)²` on the box (PROOF Lemma 3.4) -/
theorem Sq_box {b m H : ℕ} {J I : Finset (Fin b)} {θ : Fin b → ℝ} (hθ : Box (rhoV m H J I) θ) :
    Sq b (fth θ) ≤ 4 * J.card + 4 * Real.pi ^ 2 * I.card * (2 * (H : ℝ) / m) ^ 2 := by
  unfold Sq
  rw [← Fin.sum_univ_eq_sum_range (fun c => ‖fth θ c - 1‖ ^ 2) b]
  have e0 : ee 0 = 1 := by simpa using ee_intCast 0
  have hterm : ∀ c : Fin b, ‖fth θ c - 1‖ ^ 2
      ≤ (if c ∈ J then (4 : ℝ) else 0)
        + (if c ∈ I then 4 * Real.pi ^ 2 * (2 * (H : ℝ) / m) ^ 2 else 0) := by
    intro c
    have hf : fth θ (c : ℕ) = ee (θ c) := by unfold fth; rw [dif_pos c.2]
    rw [hf]
    have hc := hθ c
    unfold rhoV at hc
    have hA : ‖ee (θ c) - 1‖ ≤ 2 * Real.pi * |θ c| := by
      have := norm_ee_sub_le (θ c) 0; rwa [e0, sub_zero] at this
    have hB : ‖ee (θ c) - 1‖ ≤ 2 :=
      (norm_sub_le _ _).trans (by rw [norm_ee, norm_one]; norm_num)
    have hn := norm_nonneg (ee (θ c) - 1)
    have hJ0 : (0 : ℝ) ≤ if c ∈ J then 4 else 0 := by split_ifs <;> norm_num
    by_cases hI : c ∈ I
    · rw [if_pos hI] at hc ⊢
      have h1 : ‖ee (θ c) - 1‖ ≤ 2 * Real.pi * (2 * (H : ℝ) / m) :=
        hA.trans (mul_le_mul_of_nonneg_left hc (by positivity))
      have h2 : ‖ee (θ c) - 1‖ ^ 2 ≤ (2 * Real.pi * (2 * (H : ℝ) / m)) ^ 2 :=
        pow_le_pow_left₀ hn h1 2
      nlinarith
    · rw [if_neg hI] at hc ⊢
      by_cases hJ : c ∈ J
      · rw [if_pos hJ]; nlinarith
      · rw [if_neg hJ] at hc ⊢
        have : θ c = 0 := abs_nonpos_iff.1 hc
        rw [this, e0]; simp
  calc ∑ c : Fin b, ‖fth θ c - 1‖ ^ 2
      ≤ ∑ c : Fin b, ((if c ∈ J then (4 : ℝ) else 0)
        + (if c ∈ I then 4 * Real.pi ^ 2 * (2 * (H : ℝ) / m) ^ 2 else 0)) :=
        Finset.sum_le_sum fun c _ => hterm c
    _ = 4 * J.card + 4 * Real.pi ^ 2 * I.card * (2 * (H : ℝ) / m) ^ 2 := by
        rw [Finset.sum_add_distrib, Finset.sum_ite_mem, Finset.sum_ite_mem, Finset.univ_inter,
          Finset.univ_inter, Finset.sum_const, Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul]
        ring

end KNice5
