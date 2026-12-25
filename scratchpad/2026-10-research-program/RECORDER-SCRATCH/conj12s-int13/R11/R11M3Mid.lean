import R11E1Ineq
import R11Y1Cert
import R11Y2Gauss
import R11M2Cross

/-!
# Round 11, leg L21: M3 `mid_ineq` (EB §2, "For Z = Z₇, Z₁ use XII8 Theorem 2 with G = 8, M = P, X = 8Z")
(`R11M3Mid`)

For even digits `a = 2A`, `c = 2C` the segment phases are `X·C(k, 2) + (−X/m + 8c₁)k + γ` with `X = X₇ = 8Z₇`,
`X = X₁ = 8Z₁` (M1b `mid_quad`). The certificate for a foreign phase (Y1 `cert_cross`) on the LONGER end (its
square window by `Window.high`/`low`, its median weights by round 10's `median_mass` at the half-width
`T₂ = (B − 3)/2 ≥ .3999P`), against the cube window of half-width `T8 P` inside the segment (M2 `cross_windows`
parts 3, 4; design decision D-4), with Y2 `gauss_gen`: at `P ∤ h` the denominator is `r = P` (`|U| ≤ √P/T₁`), at
`h = jP` it is `r = 1` and `|U| = D_T(jZ/(8P) − jc₁) = D_T(jZ/(8P))` (`l21_DT_shift`). The cost is
`(√P/T₁)(2b/T₂) + 8/b³ ≤ .0949 + .0001 = .095` (`l21_numeric`). The fold over `±jP` is leg L16's `l16_fold`.
Helpers carry the prefix `l21_`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

set_option maxRecDepth 100000

/-- `sin²(nπ − x) = sin² x` -/
theorem l21_sin_sq (n : ℤ) (x : ℝ) : Real.sin ((n : ℝ) * π - x) ^ 2 = Real.sin x ^ 2 := by
  have h := Real.sin_sq_add_cos_sq ((n : ℝ) * π)
  rw [Real.sin_int_mul_pi] at h
  rw [Real.sin_sub, Real.sin_int_mul_pi, zero_mul, zero_sub, neg_sq, mul_pow]
  have hc : Real.cos ((n : ℝ) * π) ^ 2 = 1 := by linarith
  rw [hc, one_mul]

/-- `D_T(n − w) = D_T(w)` for an integer `n` -/
theorem l21_DT_shift (T : ℕ) (n : ℤ) (w : ℝ) : DT T ((n : ℝ) - w) = DT T w := by
  unfold DT
  have e1 : Real.sin (π * ((n : ℝ) - w)) ^ 2 = Real.sin (π * w) ^ 2 := by
    rw [show π * ((n : ℝ) - w) = (n : ℝ) * π - π * w by ring]; exact l21_sin_sq n _
  have e2 : Real.sin (π * T * ((n : ℝ) - w)) ^ 2 = Real.sin (π * T * w) ^ 2 := by
    rw [show π * T * ((n : ℝ) - w) = (((T : ℤ) * n : ℤ) : ℝ) * π - π * T * w by push_cast; ring]
    exact l21_sin_sq _ _
  have hz : Real.sin (π * ((n : ℝ) - w)) = 0 ↔ Real.sin (π * w) = 0 := by
    rw [← pow_eq_zero_iff (n := 2) two_ne_zero, e1, pow_eq_zero_iff two_ne_zero]
  by_cases h : Real.sin (π * w) = 0
  · rw [if_pos (hz.mpr h), if_pos h]
  · rw [if_neg (fun h' => h (hz.mp h')), if_neg h, div_pow, div_pow, mul_pow, mul_pow, e1, e2]

/-- `|U(−h)| = |U(h)|` for any real phase -/
theorem l21_U_neg (m : ℕ) (F : ℤ → ℝ) (T : ℕ) (k₀ h : ℤ) : ‖Ugen m F T k₀ (-h)‖ = ‖Ugen m F T k₀ h‖ := by
  have : Ugen m F T k₀ (-h) = (starRingEnd ℂ) (Ugen m F T k₀ h) := by
    unfold Ugen
    rw [map_sum]
    refine Finset.sum_congr rfl fun κ _ => ?_
    rw [map_mul, Complex.conj_ofReal]
    congr 1
    unfold eX
    rw [← Complex.exp_conj]
    congr 1
    simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, map_ofNat]
    push_cast
    ring

  rw [this, Complex.norm_conj]

/-- at `P ∤ h`, for the segment phase with `X = 8Z`, `P ∤ Z`: `r = P`, so `|U(h)| ≤ √P/T` -/
theorem l21_nondiv {P T : ℕ} (hP : P.Prime) (hT1 : 1 ≤ T) (hTP : T ≤ P) {F : ℤ → ℝ} {Z c₁ : ℤ} {γ : ℝ}
    (hZ : ¬ (P : ℤ) ∣ Z)
    (hF : ∀ k : ℤ, F k = ((8 * Z : ℤ) : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) +
      (-((8 * Z : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ) + 8 * (c₁ : ℝ)) * k + γ)
    (k₀ h : ℤ) (hPh : ¬ (P : ℤ) ∣ h) : ‖Ugen (8 * P) F T k₀ h‖ ≤ √(P : ℝ) / T := by
  have hP2 := hP.two_le
  have hg := gauss_gen (m := 8 * P) (by omega) hT1 F (8 * Z) _ γ hF k₀ h
  dsimp only at hg
  obtain ⟨hg1, -⟩ := hg
  have hN : (h * (8 * Z)).natAbs = 8 * (h * Z).natAbs := by
    rw [show h * (8 * Z) = 8 * (h * Z) by ring, Int.natAbs_mul]
    rfl
  have hpr : Prime (P : ℤ) := Nat.prime_iff_prime_int.mp hP
  have hcop : Nat.gcd P (h * Z).natAbs = 1 := by
    apply (Nat.Prime.coprime_iff_not_dvd hP).2
    intro hd
    have h1 : (P : ℤ) ∣ h * Z := Int.natCast_dvd.mpr hd
    rcases hpr.dvd_or_dvd h1 with h2 | h2
    · exact hPh h2
    · exact hZ h2
  have hr : 8 * P / Nat.gcd (8 * P) (h * (8 * Z)).natAbs = P := by
    rw [hN, Nat.gcd_mul_left, hcop, mul_one, Nat.mul_div_cancel_left _ (by norm_num)]
  rw [hr] at hg1
  exact hg1 hTP

/-- at `h = jP`: `r = 1`, and `|U(jP)| = D_T(jZ/(8P))` -/
theorem l21_div {P T : ℕ} (hP : P.Prime) (hT1 : 1 ≤ T) {F : ℤ → ℝ} {Z c₁ : ℤ} {γ : ℝ}
    (hF : ∀ k : ℤ, F k = ((8 * Z : ℤ) : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) +
      (-((8 * Z : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ) + 8 * (c₁ : ℝ)) * k + γ)
    (k₀ : ℤ) (j : ℕ) :
    ‖Ugen (8 * P) F T k₀ ((j * P : ℕ) : ℤ)‖ = DT T ((j : ℝ) * (Z : ℝ) / (8 * (P : ℝ))) := by
  have hP2 := hP.two_le
  have hg := gauss_gen (m := 8 * P) (by omega) hT1 F (8 * Z) _ γ hF k₀ ((j * P : ℕ) : ℤ)
  dsimp only at hg
  obtain ⟨-, hg2⟩ := hg
  have hN : (((j * P : ℕ) : ℤ) * (8 * Z)).natAbs = 8 * P * ((j : ℤ) * Z).natAbs := by
    rw [show ((j * P : ℕ) : ℤ) * (8 * Z) = ((8 * P : ℕ) : ℤ) * ((j : ℤ) * Z) by push_cast; ring, Int.natAbs_mul]
    rfl
  have hr : 8 * P / Nat.gcd (8 * P) (((j * P : ℕ) : ℤ) * (8 * Z)).natAbs = 1 := by
    rw [hN, Nat.gcd_eq_left (dvd_mul_right _ _), Nat.div_self (by omega)]
  rw [hg2 hr]
  have hPR : (0 : ℝ) < P := by exact_mod_cast hP.pos
  have e : (((j * P : ℕ) : ℤ) : ℝ) * (-((8 * Z : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ) + 8 * (c₁ : ℝ)) / ((8 * P : ℕ) : ℝ) =
      (((j : ℤ) * c₁ : ℤ) : ℝ) - (j : ℝ) * (Z : ℝ) / (8 * (P : ℝ)) := by
    push_cast
    field_simp
    ring
  rw [e, l21_DT_shift]

/-- the scalar inequality `(√P/T₁)(2b/T₂) ≤ .0949`, `s = √P ≥ 1414`, `T₁ ≥ .29968P`, `T₂ ≥ .3999P` -/
theorem l21_numeric {s T₁ T₂ : ℝ} (hs : 1414 ≤ s) (h1 : 29968 * s ^ 2 ≤ 100000 * T₁)
    (h2 : 3999 * s ^ 2 ≤ 10000 * T₂) :
    (s / T₁) * (2 * (8 * s ^ 2 + 1) / T₂) ≤ 949 / 10000 := by
  have hs0 : 0 < s := by linarith
  have hT1 : 0 < T₁ := by nlinarith
  have hT2 : 0 < T₂ := by nlinarith
  have h12 : (29968 * s ^ 2) * (3999 * s ^ 2) ≤ (100000 * T₁) * (10000 * T₂) :=
    mul_le_mul h1 h2 (by positivity) (by positivity)
  have h4 : 1414 * s ^ 3 ≤ s ^ 4 := by
    have := mul_le_mul_of_nonneg_right hs (pow_nonneg hs0.le 3)
    nlinarith [this]
  have h3 : 1414 * 1414 * s ≤ s ^ 3 := by
    have h1' : 1414 * 1414 ≤ s ^ 2 := by nlinarith
    have := mul_le_mul_of_nonneg_right h1' hs0.le
    nlinarith [this]
  rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) (by norm_num)]
  nlinarith [h12, h4, h3]

/-- M3 for one segment phase, one square window and its median weights -/
theorem l21_core {P x E : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    {ε A lo' hi' : ℤ} (hε : ε = 1 ∨ ε = -1) (hW : Window (8 * P) x E ε A lo' hi')
    {T₂ : ℕ} (hT2 : 1 ≤ T₂) (h39 : 3999 * P ≤ 10000 * T₂) {a₀ : ℤ} (hA : A ≤ a₀ - T₂ + 1)
    (hA' : a₀ + T₂ - 1 ≤ A + E - 5)
    {F : ℤ → ℝ} {lo hi k₀ : ℤ} (hC : CrossWin (8 * P) x E ε A F lo hi) (hlo : lo ≤ k₀ - T8 P + 1)
    (hhi : k₀ + T8 P - 1 ≤ hi) {Z c₁ : ℤ} {γ : ℝ} (hZ : ¬ (P : ℤ) ∣ Z)
    (hF : ∀ k : ℤ, F k = ((8 * Z : ℤ) : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) +
      (-((8 * Z : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ) + 8 * (c₁ : ℝ)) * k + γ) :
    Ineq7 P (95 / 1000) Z := by
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  set T := T8 P with hTdef'
  have hTdef : T = (E8 P - 5) / 2 := rfl
  have hT1 : 1 ≤ T := by omega
  have hTP : T ≤ P := by omega
  have hT29 : 29968 * P ≤ 100000 * T := by omega
  -- the median weights and the certificate
  obtain ⟨S, v, hSr, hv, hsum, hmed⟩ := median_mass (by omega : 2 ≤ 8 * P) hx1 hxm hε hW hT2 hA hA'
  have hcert := cert_cross (by omega : 2 ≤ 8 * P) hC hT1 hlo hhi S
    (fun a ha => ⟨by have := (hSr a ha).1; omega, by have := (hSr a ha).2; omega⟩) v hv hsum.le
  rw [hsum] at hcert
  set m : ℕ := 8 * P with hm
  set b : ℝ := (m : ℝ) + 1 with hb
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hbP : b = 8 * (P : ℝ) + 1 := by rw [hb, hm]; push_cast; ring
  have hbpos : 0 < b := by rw [hbP]; linarith
  have hT0 : (0 : ℝ) < T := by exact_mod_cast (show 0 < T by omega)
  have hT20 : (0 : ℝ) < T₂ := by exact_mod_cast (show 0 < T₂ by omega)
  set s : ℝ := √(P : ℝ) with hs
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hs2 : s ^ 2 = P := Real.sq_sqrt (by linarith)
  set f : ℤ → ℝ := fun h => Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖ with hf
  have hf0 : ∀ h, 0 ≤ f h := fun h => mul_nonneg (e1_Fmin_nonneg _) (norm_nonneg _)
  set ψ : ℤ → ℝ := fun h => Fmin ((h : ℝ) / b) * ‖Ugen m F T k₀ h‖ with hψ
  have hψ0 : ∀ h, 0 ≤ ψ h := fun h => mul_nonneg (e1_Fmin_nonneg _) (norm_nonneg _)
  have hψneg : ∀ h, ψ (-h) = ψ h := by
    intro h
    simp only [hψ]
    rw [l21_U_neg, Int.cast_neg, neg_div, l16_Fmin_neg]
  set Hs : Finset ℤ := (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0) with hHs
  -- termwise bound
  have hterm : ∀ h ∈ Hs, Fmin ((h : ℝ) / b) * ‖Ugen m F T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤
      (s / T) * f h + (if (P : ℤ) ∣ h then ψ h else 0) := by
    intro h hh
    have hF0 := e1_Fmin_nonneg ((h : ℝ) / b)
    have hV0 := norm_nonneg (Vsq m x ε S v h)
    have hfh : f h = Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖ := rfl
    by_cases hPh : (P : ℤ) ∣ h
    · rw [if_pos hPh]
      have hV1 : ‖Vsq m x ε S v h‖ ≤ 1 := (e1_V_le m x ε S v hv h).trans (le_of_eq hsum)
      have hprod : Fmin ((h : ℝ) / b) * ‖Ugen m F T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤ ψ h * 1 :=
        mul_le_mul (le_refl _) hV1 hV0 (hψ0 h)
      have : 0 ≤ (s / T) * f h := mul_nonneg (div_nonneg hs0 hT0.le) (hf0 h)
      linarith
    · rw [if_neg hPh, add_zero]
      have hU : ‖Ugen m F T k₀ h‖ ≤ s / T := l21_nondiv hP hT1 hTP hZ hF k₀ h hPh
      rw [hfh]
      have h1 := mul_le_mul_of_nonneg_left hU hF0
      have h2 := mul_le_mul_of_nonneg_right h1 hV0
      linarith [show Fmin ((h : ℝ) / b) * (s / T) * ‖Vsq m x ε S v h‖ =
        s / T * (Fmin ((h : ℝ) / b) * ‖Vsq m x ε S v h‖) by ring]
  -- summability of `f` (finite support) and the median mass
  have hfs : Summable f := by
    apply summable_of_ne_finset_zero (s := Finset.Icc (-(3 * (m : ℤ))) (3 * m))
    intro h hns
    rw [Finset.mem_Icc] at hns
    have hh : (3 * (m : ℤ) + 1) ≤ |h| := by
      rw [le_abs]
      by_contra hc
      push Not at hc
      omega
    have hh' : (3 * (m : ℝ) + 1) ≤ |(h : ℝ)| := by
      rw [← Int.cast_abs]
      exact_mod_cast hh
    have : 2 < |(h : ℝ) / b| := by
      rw [abs_div, abs_of_pos hbpos, lt_div_iff₀ hbpos, hb]
      have : (0 : ℝ) ≤ m := Nat.cast_nonneg _
      linarith
    simp only [hf, e1_Fmin_zero this, zero_mul]
  have hsumf : ∑ h ∈ Hs, f h ≤ 2 * b / T₂ := by
    have h1 : ∑ h ∈ Hs, f h ≤ ∑' h, f h := by
      first
        | exact hfs.sum_le_tsum Hs (fun h _ => hf0 h)
        | exact sum_le_tsum Hs (fun h _ => hf0 h) hfs
    exact h1.trans hmed
  -- the multiples of `P`
  have hfold := l16_fold hP.pos ψ hψ0 hψneg
  have hψj : ∀ j ∈ Finset.Icc (1 : ℕ) 15, 2 * ψ ((j * P : ℕ) : ℤ) =
      2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) * DT T ((j : ℝ) * (Z : ℝ) / (8 * (P : ℝ))) := by
    intro j hj
    simp only [hψ]
    rw [l21_div hP hT1 hF k₀ j, hbP]
    push_cast
    ring
  rw [Finset.sum_congr rfl hψj] at hfold
  -- assemble
  have hS1 : ∑ h ∈ Hs, Fmin ((h : ℝ) / b) * ‖Ugen m F T k₀ h‖ * ‖Vsq m x ε S v h‖ ≤
      (s / T) * (2 * b / T₂) + ∑ j ∈ Finset.Icc (1 : ℕ) 15, 2 * Fmin ((j : ℝ) * P / (8 * (P : ℝ) + 1)) *
        DT T ((j : ℝ) * (Z : ℝ) / (8 * (P : ℝ))) := by
    refine (Finset.sum_le_sum hterm).trans ?_
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_filter]
    have h1 := mul_le_mul_of_nonneg_left hsumf (div_nonneg hs0 hT0.le)
    linarith
  -- the scalar inequality `(√P/T₁)(2b/T₂) + 8/b³ ≤ .095`
  have hs1414 : 1414 ≤ s := by
    by_contra hc
    push Not at hc
    have : s ^ 2 < 1414 ^ 2 := pow_lt_pow_left₀ hc hs0 two_ne_zero
    linarith
  have hTR : 29968 * s ^ 2 ≤ 100000 * (T : ℝ) := by
    rw [hs2]; exact_mod_cast hT29
  have hT2R : 3999 * s ^ 2 ≤ 10000 * (T₂ : ℝ) := by
    rw [hs2]; exact_mod_cast h39
  have hmain : (s / T) * (2 * b / T₂) ≤ 949 / 10000 := by
    rw [hbP, ← hs2]
    exact l21_numeric hs1414 hTR hT2R
  have hb3 : 8 / b ^ 3 ≤ 1 / 10000 := by
    have h20 : (200 : ℝ) ≤ b := by rw [hbP]; linarith
    have : (200 : ℝ) ^ 3 ≤ b ^ 3 := pow_le_pow_left₀ (by norm_num) h20 3
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith
  unfold Ineq7
  linarith

/-- `X₇ = 8Z₇` and `X₁ = 8Z₁` for even digits -/
theorem l21_X8 {a c : ℕ} (hae : Even a) (hce : Even c) : X7 a c = 8 * Z7 a c ∧ X1 a c = 8 * Z1 a c := by
  obtain ⟨A, rfl⟩ := hae
  obtain ⟨C, rfl⟩ := hce
  have ha : (A + A) / 2 = A := by omega
  have hc : (C + C) / 2 = C := by omega
  unfold X7 Z7 X1 Z1
  rw [ha, hc]
  push_cast
  constructor <;> ring

/-- M3 `mid_ineq` (EB §2, "For Z = Z₇, Z₁ use XII8 Theorem 2 with G = 8, M = P, X = 8Z", error `< .095`; the
cube window of half-width `T8 P` inside either segment, the median square weights on the LONGER end) -/
theorem mid_ineq {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n)
    (hS : PairShape P u v a c) :
    (¬ (P : ℤ) ∣ Z7 a c → Ineq7 P (95 / 1000) (Z7 a c)) ∧
    (¬ (P : ℤ) ∣ Z1 a c → Ineq7 P (95 / 1000) (Z1 a c)) := by
  obtain ⟨ha1, ham, hc1, hcm, hac, hae, hce, hL, hu, hv, hut, hvt, -, hJ, hK⟩ := hS
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  have hTdef : T8 P = (E8 P - 5) / 2 := rfl
  have hLw : Lw (8 * P + 1) = (8 * P + 1 + 5 - 1) / 5 := rfl
  have h7d : cut7 u v = u + v + v + max u v := rfl
  obtain ⟨hX7, hX1⟩ := l21_X8 hae hce
  obtain ⟨-, -, hcw1, hcw7⟩ := cross_windows (m := 8 * P) (by omega) hd hN hac ha1 ham hc1 hcm (by omega)
    (by omega)
  obtain ⟨⟨c1, g1, hF1⟩, ⟨c7, g7, hF7⟩⟩ := mid_quad (m := 8 * P) (by omega : 1 ≤ u) (by omega : 1 ≤ v) hae hce
  have hWa := Lumen.Address.high (m := 8 * P) (by omega) ha1 ham (by omega : 8 ≤ u) hK
  have hWc := Lumen.Address.low (m := 8 * P) (by omega) hc1 hcm hJ
  have hnd : ∀ Z : ℤ, ¬ (P : ℤ) ∣ Z → ¬ ((8 * P : ℕ) : ℤ) ∣ 8 * Z := by
    intro Z hZ h
    apply hZ
    push_cast at h
    exact (mul_dvd_mul_iff_left (by norm_num : (8 : ℤ) ≠ 0)).mp h
  refine ⟨fun hZ => ?_, fun hZ => ?_⟩
  · obtain ⟨hCa, hCc⟩ := hcw7 (by rw [hX7]; exact hnd _ hZ)
    have hF : ∀ k : ℤ, Fcut (8 * P) a c u v (cut7 u v) k = ((8 * Z7 a c : ℤ) : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) +
        (-((8 * Z7 a c : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ) + 8 * (c7 : ℝ)) * k + g7 := by
      intro k; rw [hF7 k, hX7]
    rcases le_total v u with huv | huv
    · exact l21_core hP hP2 ha1 ham (Or.inl rfl) hWa (T₂ := (u - 3) / 2) (by omega) (by omega)
        (a₀ := (((u - 3) / 2 : ℕ) : ℤ)) (by omega) (by omega) hCa
        (k₀ := (cut7 u v : ℤ) + 4 + T8 P - 1) (by omega) (by omega) hZ hF
    · exact l21_core hP hP2 hc1 hcm (Or.inr rfl) hWc (T₂ := (v - 3) / 2) (by omega) (by omega)
        (a₀ := (((v - 3) / 2 : ℕ) : ℤ) + 2) (by omega) (by omega) hCc
        (k₀ := (cut7 u v : ℤ) + 4 + T8 P - 1) (by omega) (by omega) hZ hF
  · obtain ⟨hCa, hCc⟩ := hcw1 (by rw [hX1]; exact hnd _ hZ)
    have hF : ∀ k : ℤ, Fcut (8 * P) a c u v v k = ((8 * Z1 a c : ℤ) : ℝ) * ((k : ℝ) * ((k : ℝ) - 1) / 2) +
        (-((8 * Z1 a c : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ) + 8 * (c1 : ℝ)) * k + g1 := by
      intro k; rw [hF1 k, hX1]
    rcases le_total v u with huv | huv
    · exact l21_core hP hP2 ha1 ham (Or.inl rfl) hWa (T₂ := (u - 3) / 2) (by omega) (by omega)
        (a₀ := (((u - 3) / 2 : ℕ) : ℤ)) (by omega) (by omega) hCa
        (k₀ := (v : ℤ) + 4 + T8 P - 1) (by omega) (by omega) hZ hF
    · exact l21_core hP hP2 hc1 hcm (Or.inr rfl) hWc (T₂ := (v - 3) / 2) (by omega) (by omega)
        (a₀ := (((v - 3) / 2 : ℕ) : ℤ) + 2) (by omega) (by omega) hCc
        (k₀ := (v : ℤ) + 4 + T8 P - 1) (by omega) (by omega) hZ hF

end F12S.R11
