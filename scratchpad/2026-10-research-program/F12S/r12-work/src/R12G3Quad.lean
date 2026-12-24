import R12Defs
import R10X3Gauss

/-!
# Round 12, leg L2: G3 `quad_bounds` (XII5 Lemmas 7, 8 for any quadratic phase) (`R12G3Quad`)

The Fejér average `Q = Σ_{|κ|<T} w_T(κ)·e(ψ(κ))` of a phase `ψ ≡ (A/r)·C(κ,2) + βκ + γ (mod 1)`,
`gcd(A, r) = 1`. Round 10's `lemma8` route at the centre `0`, with the phase given only modulo integers:
- `Q` is Lemma C's `tent` of the quadratic phase (`g3_tent`); (i) and (i′) are `Lumen.Fejer.lemmaC` with
  round 10's `x3_rho_le`;
- Lemma 7 inside `Q` (`g3_eq`, from `x3_expand`, `x3_kernel`), the coefficient norms `x3_c_norm` (`g3_le`);
  (ii) by the classes `x3_classes`, the expansion (iv) by `x3_DT`.
Helpers carry the prefix `g3_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10 WeylTop

/-- the Fejér average of a quadratic phase given modulo integers is Lemma C's `tent` at `0` -/
lemma g3_tent {T r : ℕ} {A : ℤ} (β γ : ℝ) (ψ : ℤ → ℝ)
    (hψ : ∀ κ : ℤ, ∃ n : ℤ, ψ κ = (A : ℝ) / r * ((κ : ℝ) * ((κ : ℝ) - 1) / 2) + β * κ + γ + n) :
    ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ) =
      Lumen.Fejer.tent T 0 (fun v => ee (Lumen.Fejer.phase ((A : ℝ) / r) β γ v)) := by
  unfold Lumen.Fejer.tent
  rw [x3_Ioo]
  refine sum_congr rfl (fun κ hκ => ?_)
  have h1 : |κ| < T := by rw [mem_Icc] at hκ; rw [abs_lt]; omega
  obtain ⟨n, hn⟩ := hψ κ
  rw [x3_wR T κ h1, x3_eX, hn, ee_add, ee_intCast, mul_one]
  simp only [zero_add, Lumen.Fejer.phase]

/-- Lemma 7 inside `Q`: `Q = e(γ)·T⁻²·Σ_{j<r} c_j·|G(β + η/r + j/r)|²` -/
lemma g3_eq {T r : ℕ} (hT : 1 ≤ T) (hr : 1 ≤ r) {A : ℤ} (hA : Int.gcd A r = 1) (β γ : ℝ) (ψ : ℤ → ℝ)
    (hψ : ∀ κ : ℤ, ∃ n : ℤ, ψ κ = (A : ℝ) / r * ((κ : ℝ) * ((κ : ℝ) - 1) / 2) + β * κ + γ + n) :
    ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ) = ee γ * (1 / (T : ℂ) ^ 2) *
      ∑ j ∈ range r, x3_c A r j *
        ((‖∑ i ∈ range T, ee ((β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r + (j : ℝ) / r) * i)‖ ^ 2 : ℝ) : ℂ) := by
  have hterm : ∀ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ) =
      ee γ * (1 / (T : ℂ) ^ 2) * ∑ j ∈ range r, x3_c A r j *
        ((((T : ℤ) - |κ| : ℤ) : ℂ) * ee ((β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r + (j : ℝ) / r) * κ)) := by
    intro κ hκ
    obtain ⟨n, hn⟩ := hψ κ
    rw [x3_w T κ hκ, x3_eX, hn, ee_add, ee_intCast, mul_one, ee_add, x3_expand hr hA β κ]
    simp only [Finset.mul_sum, Finset.sum_mul]
    refine sum_congr rfl (fun j _ => ?_)
    generalize (((T : ℤ) - |κ| : ℤ) : ℂ) = c
    ring
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum]
  congr 1
  rw [Finset.sum_comm]
  refine sum_congr rfl (fun j _ => ?_)
  rw [← Finset.mul_sum, x3_kernel T hT]

/-- `|Q| ≤ T⁻²·r^(−1/2)·Σ_{j<r} |G(β + η/r + j/r)|²` -/
lemma g3_le {T r : ℕ} (hT : 1 ≤ T) (hr : 1 ≤ r) {A : ℤ} (hA : Int.gcd A r = 1) (β γ : ℝ) (ψ : ℤ → ℝ)
    (hψ : ∀ κ : ℤ, ∃ n : ℤ, ψ κ = (A : ℝ) / r * ((κ : ℝ) * ((κ : ℝ) - 1) / 2) + β * κ + γ + n) :
    ‖∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ)‖ ≤ 1 / (T : ℝ) ^ 2 * (1 / √(r : ℝ) *
      ∑ j ∈ range r, ‖∑ i ∈ range T, ee ((β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r + (j : ℝ) / r) * i)‖ ^ 2) := by
  rw [g3_eq hT hr hA β γ ψ hψ, norm_mul, norm_mul, norm_ee, one_mul, norm_div, norm_one, norm_pow,
    Complex.norm_natCast]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine (norm_sum_le _ _).trans ?_
  rw [mul_sum]
  refine sum_le_sum (fun j _ => ?_)
  rw [norm_mul, x3_c_norm hr hA, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (by positivity)]

/-- G3 `quad_bounds` (XII5 Lemmas 7, 8 for any quadratic phase `ψ(κ) ≡ (A/r)·C(κ,2) + βκ + γ (mod 1)`,
`gcd(A, r) = 1`): the three bounds of the Fejér average and the expansion into `r` kernels at the arguments
`β + (η + j)/r`, `η = 1/2` for even `r`. Consumers: C0 (the cube average) and K2 (ND (8), `T = H₀`) -/
theorem quad_bounds {T r : ℕ} (hT : 1 ≤ T) (hr : 1 ≤ r) {A : ℤ} (hA : Int.gcd A r = 1) (β γ : ℝ) (ψ : ℤ → ℝ)
    (hψ : ∀ κ : ℤ, ∃ n : ℤ, ψ κ = (A : ℝ) / r * ((κ : ℝ) * ((κ : ℝ) - 1) / 2) + β * κ + γ + n) :
    let ηr : ℝ := if r % 2 = 0 then 1 / 2 else 0
    let θ : ℝ := |(r : ℝ) * β + ηr - round ((r : ℝ) * β + ηr)|
    let Q : ℂ := ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ)
    ‖Q‖ ≤ (1 + (r : ℝ) ^ 2 / (4 * (T : ℝ) ^ 2)) / √(r : ℝ) ∧
    (T ≤ r → ‖Q‖ ≤ √(r : ℝ) / T) ∧
    (0 < θ → ‖Q‖ ≤ (r : ℝ) ^ (3 / 2 : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * θ) ^ 2)) ∧
    ‖Q‖ ≤ 1 / √(r : ℝ) * ∑ j ∈ Finset.range r, DT T (β + (ηr + j) / r) := by
  dsimp only
  have hrR : (0 : ℝ) < r := by exact_mod_cast hr
  have htent := g3_tent (T := T) (r := r) β γ ψ hψ
  have hcop : IsCoprime A (r : ℤ) := Int.isCoprime_iff_gcd_eq_one.2 hA
  have hC := Lumen.Fejer.lemmaC r T (by omega) (by omega) A hcop ((A : ℝ) / r) β γ ⟨0, by simp⟩ 0
  have hQC : ‖∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (ψ κ)‖ ≤ Lumen.Fejer.rho T r := by
    rw [htent]; exact hC
  have hU := g3_le hT hr hA β γ ψ hψ
  refine ⟨hQC.trans (x3_rho_le T r hT hr), fun hTr => ?_, fun hθ0 => ?_, ?_⟩
  · refine hQC.trans (le_of_eq ?_)
    unfold Lumen.Fejer.rho
    rw [if_pos hTr]
  · set y : ℝ := (r : ℝ) * β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) with hy
    have hry : (r : ℝ) * (β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r) = y := by
      rw [hy]; field_simp
    have hθle : |y - round y| ≤ 1 / 2 := abs_sub_round y
    have hsinθ : 0 < Real.sin (π * |y - round y|) := by
      apply Real.sin_pos_of_pos_of_lt_pi
      · exact mul_pos Real.pi_pos hθ0
      · nlinarith [Real.pi_pos]
    have hsq : Real.sin (π * |y - round y|) ^ 2 = Real.sin (π * y) ^ 2 := x3_sin_sq y (round y)
    have hsy : Real.sin (π * ((r : ℝ) * (β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r))) ≠ 0 := by
      rw [hry]
      intro h0
      have : Real.sin (π * |y - round y|) ^ 2 = 0 := by rw [hsq, h0]; ring
      have := pow_pos hsinθ 2
      linarith
    have hc := x3_classes T r hr (β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r) hsy
    rw [hry, ← hsq] at hc
    have hsr : 0 < √(r : ℝ) := Real.sqrt_pos.2 hrR
    have hs : √(r : ℝ) * √(r : ℝ) = r := Real.mul_self_sqrt hrR.le
    have hS : 0 < Real.sin (π * |y - round y|) ^ 2 := pow_pos hsinθ 2
    have hc' : ∑ j ∈ range r,
        ‖∑ i ∈ range T, ee ((β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r + (j : ℝ) / r) * i)‖ ^ 2 ≤
        (r : ℝ) ^ 2 / Real.sin (π * |y - round y|) ^ 2 := by
      refine le_of_eq_of_le ?_ hc
      refine sum_congr rfl (fun j _ => ?_)
      rfl
    refine hU.trans ?_
    rw [x3_rpow]
    calc 1 / (T : ℝ) ^ 2 * (1 / √(r : ℝ) * ∑ j ∈ range r,
          ‖∑ i ∈ range T, ee ((β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r + (j : ℝ) / r) * i)‖ ^ 2)
        ≤ 1 / (T : ℝ) ^ 2 * (1 / √(r : ℝ) * ((r : ℝ) ^ 2 / Real.sin (π * |y - round y|) ^ 2)) := by
          gcongr
      _ = (r : ℝ) * √(r : ℝ) / ((T : ℝ) ^ 2 * Real.sin (π * |y - round y|) ^ 2) := by
          rw [show (r : ℝ) ^ 2 = (r : ℝ) * √(r : ℝ) * √(r : ℝ) by rw [mul_assoc, hs]; ring]
          field_simp
  · refine hU.trans (le_of_eq ?_)
    simp only [Finset.mul_sum]
    refine sum_congr rfl (fun j _ => ?_)
    rw [← x3_DT T hT, show β + ((if r % 2 = 0 then 1 / 2 else 0 : ℝ) + (j : ℝ)) / r =
      β + (if r % 2 = 0 then 1 / 2 else 0 : ℝ) / r + (j : ℝ) / r by ring]
    ring

end F12S.R12
