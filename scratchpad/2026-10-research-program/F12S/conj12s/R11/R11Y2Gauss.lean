import R11Defs
import R10X3Gauss

/-!
# Round 11, leg L4: Y2 `gauss_gen` (XII8 Lemma 4 and Lemma 3 (c)) (`R11Y2Gauss`)

For `F(k) = X·C(k, 2) + βk + γ` the phase `h·F(k)/m` is `(A/r)·C(k, 2) + (hβ/m)·k + hγ/m` with `g = gcd(m, |hX|)`,
`A = hX/g`, `r = m/g`, `gcd(A, r) = 1`. The bound for `T ≤ r` is the package's Lemma C (`Lumen.Fejer.lemmaC`)
after `Ugen = tent` (`l4_U_tent`, round 10's `x3_U_tent` for a general phase); the identity for `r = 1` is round
10's route (`x3_U_eq`, `x3_U_one`, `x3_DT`) with the quadratic phase taken as a hypothesis (`l4_U_eq`, `l4_U_one`:
round 10's proofs with `Ugen` in place of `Ucube`). Helpers carry the prefix `l4_`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 WeylTop

/-- `Ugen` is Lemma C's `tent` of a quadratic phase -/
lemma l4_U_tent {m T : ℕ} {F : ℤ → ℝ} (k₀ h : ℤ) {θ β γ : ℝ}
    (hφ : ∀ v : ℤ, (h : ℝ) * (F v / m) = θ * ((v : ℝ) * ((v : ℝ) - 1) / 2) + β * v + γ) :
    Ugen m F T k₀ h = Lumen.Fejer.tent T k₀ (fun v => ee (Lumen.Fejer.phase θ β γ v)) := by
  unfold Ugen Lumen.Fejer.tent
  rw [x3_Ioo]
  refine sum_congr rfl (fun κ hκ => ?_)
  have h1 : |κ| < T := by rw [mem_Icc] at hκ; rw [abs_lt]; omega
  rw [x3_wR T κ h1, x3_eX, hφ]
  unfold Lumen.Fejer.phase
  rfl

lemma l4_U_eq {m T : ℕ} {F : ℤ → ℝ} (hT : 1 ≤ T) (k₀ h : ℤ) {A : ℤ} {d : ℕ} (hd : 1 ≤ d)
    (hA : Int.gcd A d = 1) {β γ : ℝ}
    (hφ : ∀ v : ℤ, (h : ℝ) * (F v / m) = (A : ℝ) / d * ((v : ℝ) * ((v : ℝ) - 1) / 2) + β * v + γ) :
    Ugen m F T k₀ h = ee γ * (1 / (T : ℂ) ^ 2) *
      ∑ j ∈ range d, x3_c A d j *
        (ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * k₀) *
          ((‖∑ i ∈ range T, ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * i)‖ ^ 2 : ℝ) : ℂ)) := by
  unfold Ugen
  have hterm : ∀ κ ∈ Finset.Ioo (-(T : ℤ)) T,
      (wT T κ : ℂ) * eX ((h : ℝ) * (F (k₀ + κ) / m)) =
      ee γ * (1 / (T : ℂ) ^ 2) * ∑ j ∈ range d, x3_c A d j *
        (ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * k₀) *
          ((((T : ℤ) - |κ| : ℤ) : ℂ) * ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * κ))) := by
    intro κ hκ
    have e1 : (h : ℝ) * (F (k₀ + κ) / m) =
        ((A : ℝ) / d * (((k₀ + κ : ℤ) : ℝ) * (((k₀ + κ : ℤ) : ℝ) - 1) / 2) + β * ((k₀ + κ : ℤ) : ℝ)) + γ :=
      hφ (k₀ + κ)
    have e2 : ∀ j : ℕ, ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * ((k₀ + κ : ℤ) : ℝ)) =
        ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * k₀) *
          ee ((β + (if d % 2 = 0 then 1 / 2 else 0 : ℝ) / d + (j : ℝ) / d) * κ) := by
      intro j; rw [← ee_add]; congr 1; push_cast; ring
    rw [x3_w T κ hκ, x3_eX, e1, ee_add, x3_expand hd hA β (k₀ + κ)]
    simp_rw [e2]
    rw [Finset.sum_mul, Finset.mul_sum, Finset.mul_sum]
    refine sum_congr rfl (fun j _ => ?_)
    generalize (((T : ℤ) - |κ| : ℤ) : ℂ) = n
    ring
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum]
  congr 1
  rw [Finset.sum_comm]
  refine sum_congr rfl (fun j _ => ?_)
  rw [← Finset.mul_sum, ← Finset.mul_sum, x3_kernel T hT]

lemma l4_U_one {m T : ℕ} {F : ℤ → ℝ} (hT : 1 ≤ T) (k₀ h : ℤ) {A : ℤ}
    (hA : Int.gcd A (1 : ℕ) = 1) {β γ : ℝ}
    (hφ : ∀ v : ℤ, (h : ℝ) * (F v / m) = (A : ℝ) / (1 : ℕ) * ((v : ℝ) * ((v : ℝ) - 1) / 2) + β * v + γ) :
    ‖Ugen m F T k₀ h‖ = 1 / (T : ℝ) ^ 2 * ‖∑ i ∈ range T, ee (β * i)‖ ^ 2 := by
  rw [l4_U_eq hT k₀ h le_rfl hA hφ, sum_range_one, norm_mul, norm_mul, norm_ee, one_mul, norm_div,
    norm_one, norm_pow, Complex.norm_natCast, norm_mul, x3_c_norm le_rfl hA, norm_mul, norm_ee, one_mul,
    Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  have e : β + (if (1 : ℕ) % 2 = 0 then 1 / 2 else 0 : ℝ) / ((1 : ℕ) : ℝ) + ((0 : ℕ) : ℝ) / ((1 : ℕ) : ℝ) = β := by
    norm_num
  rw [e]
  simp

/-- Y2 `gauss_gen` (XII8 Lemma 4 and Lemma 3 (c)): for a phase `F(k) = X·C(k, 2) + β·k + γ` with an integer `X`
and real `β`, `γ`, and `r` the denominator of `hX/m`: `|U(h)| ≤ √r/T` when `T ≤ r`, and `|U(h)| = D_T(hβ/m)`
when `r = 1` -/
theorem gauss_gen {m T : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ)
    (hF : ∀ k : ℤ, F k = (X : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ) (k₀ h : ℤ) :
    let r : ℕ := m / Nat.gcd m (h * X).natAbs
    (T ≤ r → ‖Ugen m F T k₀ h‖ ≤ √(r : ℝ) / T) ∧
    (r = 1 → ‖Ugen m F T k₀ h‖ = DT T ((h : ℝ) * β / m)) := by
  intro r
  have hm0 : 0 < m := by omega
  have hmR : (m : ℝ) ≠ 0 := by positivity
  have hg0 : 0 < Nat.gcd m (h * X).natAbs := Nat.gcd_pos_of_pos_left _ hm0
  have hrg : r * Nat.gcd m (h * X).natAbs = m := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have hr0 : 0 < r := Nat.div_pos (Nat.le_of_dvd hm0 (Nat.gcd_dvd_left _ _)) hg0
  have hgX : ((Nat.gcd m (h * X).natAbs : ℕ) : ℤ) ∣ h * X := Int.natCast_dvd.mpr (Nat.gcd_dvd_right _ _)
  obtain ⟨A, hA⟩ := hgX
  -- `A = hX/g` is prime to `r = m/g`
  have hAabs : A.natAbs * Nat.gcd m (h * X).natAbs = (h * X).natAbs := by
    have e := congrArg Int.natAbs hA
    rw [Int.natAbs_mul (((Nat.gcd m (h * X).natAbs : ℕ) : ℤ)) A, Int.natAbs_natCast] at e
    exact (e.trans (mul_comm _ _)).symm
  have hAdiv : A.natAbs = (h * X).natAbs / Nat.gcd m (h * X).natAbs :=
    (Nat.div_eq_of_eq_mul_left hg0 hAabs.symm).symm
  have hcopA : Int.gcd A r = 1 := by
    show Nat.gcd A.natAbs r = 1
    rw [hAdiv]
    exact (Nat.coprime_div_gcd_div_gcd hg0).symm
  -- the phase
  have hgR : (0 : ℝ) < (Nat.gcd m (h * X).natAbs : ℝ) := by exact_mod_cast hg0
  have hrR : (0 : ℝ) < r := by exact_mod_cast hr0
  have Em : (r : ℝ) * (Nat.gcd m (h * X).natAbs : ℝ) = m := by exact_mod_cast hrg
  have EA : (h : ℝ) * X = (Nat.gcd m (h * X).natAbs : ℝ) * A := by exact_mod_cast hA
  have hθ : (A : ℝ) / r = (h : ℝ) * X / m := by
    rw [div_eq_div_iff hrR.ne' hmR, ← Em, EA]; ring
  have hφ : ∀ v : ℤ, (h : ℝ) * (F v / m) =
      (A : ℝ) / r * ((v : ℝ) * ((v : ℝ) - 1) / 2) + (h : ℝ) * β / m * v + (h : ℝ) * γ / m := by
    intro v
    rw [hF v, hθ]
    field_simp
  refine ⟨?_, ?_⟩
  · intro hTr
    rw [l4_U_tent k₀ h hφ]
    refine (Lumen.Fejer.lemmaC r T hr0 (by omega) A (Int.isCoprime_iff_gcd_eq_one.2 hcopA) _ _ _
      ⟨0, by simp⟩ k₀).trans ?_
    unfold Lumen.Fejer.rho
    rw [if_pos hTr]
  · intro hr1
    have hA1 : Int.gcd A (1 : ℕ) = 1 := by simp
    have hφ1 : ∀ v : ℤ, (h : ℝ) * (F v / m) =
        (A : ℝ) / (1 : ℕ) * ((v : ℝ) * ((v : ℝ) - 1) / 2) + (h : ℝ) * β / m * v + (h : ℝ) * γ / m := by
      intro v; rw [hφ v, hr1]
    rw [l4_U_one hT k₀ h hA1 hφ1, x3_DT T hT]

end F12S.R11
