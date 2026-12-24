import R11Defs
import R10E4Mass

/-!
# Round 11, leg L10 (C2 `overlap9`), builder 4

EB (9), the ordinary part of T24 (2): `Σ_p B(p)·C(c + ps) ≥ S²R·(R/N − (N/(3.14·S·V))² − N²/(3.14²·R·S·J²))`,
`N = 2P`, when `|r·s|_P ≥ V` for `1 ≤ |r| ≤ J` and `J, V ≤ N/1000`.

Round 10's `e4_mass` (`R10E4Mass`, prime modulus, the cube-root argument) is the model; here the modulus is
`2P`, `s` is a unit of `ZMod (2P)`, and the two frequency ranges are bounded with the constant `3.14`:
`sin(πt) ≥ 3.14·t` for `0 < t ≤ .001` and monotonicity of `sin` up to `π/2` (`l10_sin3`, `l10_Dbound`):
- `1 ≤ |r| ≤ J`: `|rs|` is at distance `≥ V` from `2Pℤ` (separation), so `|B̂(−rs)| ≤ (N/(3.14·V))²`;
- `|r| > J`: `|Ĉ(r)| ≤ (N/(3.14·J))²`;
and each transform has `ℓ¹`-mass `N·S`, `N·R` (`x6_l1`).
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness
open scoped ComplexConjugate

/-- `sin(πt) ≥ 3.14·t` for `0 < t ≤ 1/1000` -/
lemma l10_sin3 {t : ℝ} (ht0 : 0 < t) (ht : t ≤ 1 / 1000) : 3.14 * t ≤ Real.sin (π * t) := by
  have hpi1 := Real.pi_gt_d4
  have hpi2 := Real.pi_lt_d2
  have hx : 0 < π * t := by positivity
  have h := Real.sin_gt_sub_cube hx
  have ht2 : t ^ 2 ≤ 1 / 1000000 := by nlinarith
  have hp3 : π ^ 3 ≤ 32 := by
    have h1 : π ^ 3 ≤ (3.15 : ℝ) ^ 3 := pow_le_pow_left₀ Real.pi_pos.le hpi2.le 3
    nlinarith
  have hc : (π * t) ^ 3 ≤ 32 / 1000000 * t := by
    have e : (π * t) ^ 3 = π ^ 3 * t ^ 2 * t := by ring
    rw [e]
    have h1 : π ^ 3 * t ^ 2 ≤ 32 * (1 / 1000000) :=
      mul_le_mul hp3 ht2 (by positivity) (by norm_num)
    nlinarith
  nlinarith

/-- `|Σ_{0 ≤ i < T} e(ξ i)| · 3.14·W ≤ M` when `W ≤ |ν(ξ)|` and `1000·W ≤ M` -/
lemma l10_Dbound {M : ℕ} [NeZero M] (T : ℕ) (ξ : ZMod M) {W : ℕ} (hW1 : 1 ≤ W) (hW : 1000 * W ≤ M)
    (hνW : (W : ℤ) ≤ |ξ.valMinAbs|) :
    ‖x6_D M T ξ‖ * (3.14 * W) ≤ M := by
  have hMpos : (0 : ℝ) < M := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne M)
  set ν := ξ.valMinAbs with hν_def
  have hν : (ν : ZMod M) = ξ := ZMod.coe_valMinAbs ξ
  have hνP : |(ν : ℝ)| * 2 ≤ M := by
    have h := ZMod.valMinAbs_mem_Ioc ξ
    rw [Set.mem_Ioc] at h
    have : |ν| * 2 ≤ (M : ℤ) := by
      rcases abs_cases ν with ⟨h1, _⟩ | ⟨h1, _⟩ <;> rw [h1] <;> omega
    exact_mod_cast this
  have hνW' : (W : ℝ) ≤ |(ν : ℝ)| := by
    have : ((W : ℤ) : ℝ) ≤ ((|ν| : ℤ) : ℝ) := by exact_mod_cast hνW
    rw [Int.cast_abs] at this
    exact_mod_cast this
  set ω : ℂ := ZMod.stdAddChar ξ with hω
  have hD : x6_D M T ξ = ∑ i ∈ range T, ω ^ i := by
    unfold x6_D
    refine Finset.sum_nbij' (fun i : ℤ => i.toNat) (fun n : ℕ => (n : ℤ)) ?_ ?_ ?_ ?_ ?_
    · intro i hi; simp only [mem_coe, mem_Ico, mem_range] at hi ⊢; omega
    · intro n hn; simp only [mem_coe, mem_Ico, mem_range] at hn ⊢; omega
    · intro i hi; simp only [mem_coe, mem_Ico] at hi; omega
    · intro n _; simp
    · intro i hi
      simp only [mem_Ico] at hi
      rw [hω, ← AddChar.map_nsmul_eq_pow, nsmul_eq_mul]
      congr 1
      rw [mul_comm]
      congr 1
      have : ((i.toNat : ℕ) : ℤ) = i := Int.toNat_of_nonneg hi.1
      rw [← this]; push_cast; rfl
  have hω1 : ‖ω‖ = 1 := x6_norm ξ
  have hgeom : (∑ i ∈ range T, ω ^ i) * (ω - 1) = ω ^ T - 1 := geom_sum_mul ω T
  have hnum : ‖ω ^ T - 1‖ ≤ 2 := by
    calc ‖ω ^ T - 1‖ ≤ ‖ω ^ T‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
      _ = 2 := by rw [norm_pow, hω1]; norm_num
  -- the denominator, with the constant 3.14
  have hden : 2 * (3.14 * W / M) ≤ ‖ω - 1‖ := by
    have e1 : ω = Complex.exp (Complex.I * ((2 * π * ν / M : ℝ) : ℂ)) := by
      rw [hω, ← hν, ZMod.stdAddChar_coe]; congr 1; push_cast; ring
    rw [e1, Complex.norm_exp_I_mul_ofReal_sub_one, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs]
    have hx : (2 * π * ν / M : ℝ) / 2 = π * ν / M := by ring
    rw [hx, abs_two]
    have hpi : 0 < π := Real.pi_pos
    have habs : |π * ν / M| = π * |(ν : ℝ)| / M := by
      rw [abs_div, abs_mul, abs_of_pos hpi, abs_of_pos hMpos]
    have hy : |π * ν / M| ≤ π / 2 := by
      rw [habs, div_le_iff₀ hMpos]; nlinarith
    -- `|sin x| = sin |x|` for `|x| ≤ π/2`
    have hsabs : |Real.sin (π * ν / M)| = Real.sin |π * ν / M| := by
      rcases le_total 0 (π * ν / M) with h | h
      · rw [abs_of_nonneg h, abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi h (by linarith [abs_of_nonneg h ▸ hy]))]
      · rw [abs_of_nonpos h]
        have h' : 0 ≤ -(π * ν / M) := by linarith
        rw [Real.sin_neg]
        have : 0 ≤ Real.sin (-(π * ν / M)) :=
          Real.sin_nonneg_of_nonneg_of_le_pi h' (by rw [abs_of_nonpos h] at hy; linarith)
        rw [Real.sin_neg] at this
        rw [abs_of_nonpos (by linarith)]
    have ht0 : 0 < (W : ℝ) / M := by
      have : (1 : ℝ) ≤ W := by exact_mod_cast hW1
      positivity
    have ht1 : (W : ℝ) / M ≤ 1 / 1000 := by
      rw [div_le_iff₀ hMpos]
      have : (1000 : ℝ) * W ≤ M := by exact_mod_cast hW
      linarith
    have h3 := l10_sin3 ht0 ht1
    have hle : π * ((W : ℝ) / M) ≤ |π * ν / M| := by
      rw [habs, mul_div_assoc]
      exact mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right hνW' hMpos.le) hpi.le
    have hmono : Real.sin (π * ((W : ℝ) / M)) ≤ Real.sin |π * ν / M| :=
      Real.sin_le_sin_of_le_of_le_pi_div_two (by nlinarith) hy hle
    rw [hsabs]
    have e3 : 3.14 * (W : ℝ) / M = 3.14 * ((W : ℝ) / M) := by ring
    rw [e3]
    linarith
  have key : ‖x6_D M T ξ‖ * ‖ω - 1‖ ≤ 2 := by
    rw [hD, ← norm_mul, hgeom]; exact hnum
  have hD0 := norm_nonneg (x6_D M T ξ)
  have h3 : ‖x6_D M T ξ‖ * (2 * (3.14 * W / M)) ≤ 2 :=
    (mul_le_mul_of_nonneg_left hden hD0).trans key
  have e : ‖x6_D M T ξ‖ * (2 * (3.14 * W / M)) = 2 * (‖x6_D M T ξ‖ * (3.14 * W)) / M := by ring
  rw [e, div_le_iff₀ hMpos] at h3
  nlinarith

lemma l10_Kbound {M : ℕ} [NeZero M] (T : ℕ) (c₀ : ℤ) (ξ : ZMod M) {W : ℕ} (hW1 : 1 ≤ W)
    (hW : 1000 * W ≤ M) (hνW : (W : ℤ) ≤ |ξ.valMinAbs|) :
    ‖x6_K M T c₀ ξ‖ * (3.14 * W) ^ 2 ≤ (M : ℝ) ^ 2 := by
  rw [e4_normK, ← mul_pow]
  have h := l10_Dbound T ξ hW1 hW hνW
  have h0 : 0 ≤ ‖x6_D M T ξ‖ * (3.14 * W) := by positivity
  exact pow_le_pow_left₀ h0 h 2

lemma l10_reidx {M : ℕ} [NeZero M] (T : ℕ) (c₀ : ℤ) (r s s' : ZMod M) (hs : s * s' = 1) :
    ∑ u : ZMod M, ‖x6_K M T c₀ (-((r + u) * s))‖ = ∑ v : ZMod M, ‖x6_K M T c₀ v‖ := by
  refine Fintype.sum_bijective (fun u => -((r + u) * s)) ?_ _ _ (fun u => rfl)
  rw [← Finite.injective_iff_bijective]
  intro u u' h
  have h' : (r + u) * s = (r + u') * s := neg_inj.mp h
  have h'' : r + u = r + u' := by
    have := congrArg (· * s') h'
    simpa only [mul_assoc, hs, mul_one] using this
  exact add_left_cancel h''

/-- C2 `overlap9` (EB (9), the ordinary part of T24 (2)): if `|r·s|_P ≥ V` for `1 ≤ |r| ≤ J` and
`J, V ≤ N/1000`, `N = 2P`, then `Σ_p B(p)·C(c + ps) ≥ S²R·(R/N − (N/(3.14·S·V))² − N²/(3.14²·R·S·J²))` -/
theorem overlap9 {P : ℕ} (hP : P.Prime) (hP2 : P ≠ 2) {s c : ℤ} (hs : ¬ (P : ℤ) ∣ s) (hs2 : Odd s)
    {S R J V : ℕ} (hS1 : 1 ≤ S) (hSP : S ≤ P) (hR1 : 1 ≤ R) (hRP : R ≤ P) (hJ1 : 1 ≤ J) (hJ : 1000 * J ≤ 2 * P)
    (hV1 : 1 ≤ V) (hV : 1000 * V ≤ 2 * P)
    (hsep : ∀ r n : ℤ, r ≠ 0 → |r| ≤ J → (V : ℤ) ≤ |r * s - n * P|) (p₀ z₀ : ℤ) :
    let N : ℕ := 2 * P
    (S : ℝ) ^ 2 * (R : ℝ) ^ 2 / N - (R : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (V : ℝ) ^ 2) -
        (S : ℝ) * (N : ℝ) ^ 2 / (3.14 ^ 2 * (J : ℝ) ^ 2) ≤
      ∑ p ∈ Finset.Icc (p₀ - S) (p₀ + S), triW S p₀ p * triPer N R z₀ (c + p * s) := by
  dsimp only
  haveI : NeZero (2 * P) := ⟨by have := hP.two_le; omega⟩
  have hMpos : (0 : ℝ) < ((2 * P : ℕ) : ℝ) := by
    have : 0 < 2 * P := by have := hP.two_le; omega
    exact_mod_cast this
  -- `s` is a unit modulo `2P`
  have hcop : IsCoprime s ((2 * P : ℕ) : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one, Int.gcd_eq_natAbs]
    show Nat.Coprime s.natAbs (2 * P)
    apply Nat.Coprime.mul_right
    · exact Nat.coprime_two_right.mpr (Int.natAbs_odd.mpr hs2)
    · exact Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hP).mpr
        (fun h => hs (Int.natCast_dvd.mpr h)))
  have hss : (s : ZMod (2 * P)) * (s : ZMod (2 * P))⁻¹ = 1 := ZMod.intCast_mul_inv_eq_one hcop
  set c' : ZMod (2 * P) := (c : ZMod (2 * P))
  set s' : ZMod (2 * P) := (s : ZMod (2 * P))
  have hW : ∀ p : ℤ, triW S p₀ p * triPer (2 * P) R z₀ (c + p * s) =
      x6_tri S p₀ p * x6_W (2 * P) R z₀ (c' + (p : ZMod (2 * P)) * s') := by
    intro p
    have h1 : triPer (2 * P) R z₀ (c + p * s) = e4_w3 (2 * P) R z₀ (c + p * s) := rfl
    rw [h1, e4_w3_eq]
    push_cast
    rfl
  rw [Finset.sum_congr rfl (fun p _ => hW p)]
  -- the complex identity
  set F : ZMod (2 * P) → ℂ := fun r => x6_K (2 * P) R z₀ r * ZMod.stdAddChar (-((r + 0) * c')) *
    x6_K (2 * P) S p₀ (-((r + 0) * s')) with hF
  have hform := x6_S2form (Icc (p₀ - S) (p₀ + S)) (fun p => (x6_tri S p₀ p : ℂ)) (x6_K (2 * P) R z₀)
      (fun z => (x6_W (2 * P) R z₀ z : ℂ)) (fun z => x6_Wexp R z₀ z) c' s' 0
  have hz : ((∑ p ∈ Icc (p₀ - S) (p₀ + S), x6_tri S p₀ p * x6_W (2 * P) R z₀ (c' + (p : ZMod (2 * P)) * s') :
      ℝ) : ℂ) = ((1 / ((2 * P : ℕ) : ℝ) : ℝ) : ℂ) * ∑ r : ZMod (2 * P), F r := by
    rw [Complex.ofReal_sum]
    have h1 : ∀ p ∈ Icc (p₀ - S) (p₀ + S), ((x6_tri S p₀ p * x6_W (2 * P) R z₀ (c' + (p : ZMod (2 * P)) * s') :
        ℝ) : ℂ) = (x6_tri S p₀ p : ℂ) * (x6_W (2 * P) R z₀ (c' + (p : ZMod (2 * P)) * s') : ℂ) *
          ZMod.stdAddChar (-((0 : ZMod (2 * P)) * (c' + (p : ZMod (2 * P)) * s'))) := by
      intro p _
      simp only [zero_mul, neg_zero, AddChar.map_zero_eq_one, mul_one]
      push_cast; ring
    rw [Finset.sum_congr rfl h1]
    rw [hform]
    push_cast
    rfl
  have hre := congrArg Complex.re hz
  rw [Complex.ofReal_re, Complex.re_ofReal_mul, Complex.re_sum] at hre
  rw [hre]
  have hK0 : ∀ (T : ℕ) (c₀ : ℤ), x6_K (2 * P) T c₀ 0 = ((T : ℝ) ^ 2 : ℝ) := by
    intro T c₀
    unfold x6_K
    simp only [zero_mul, AddChar.map_zero_eq_one, mul_one]
    rw [← Complex.ofReal_sum, x6_sum_tri]
  set aV : ℝ := ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * (V : ℝ) ^ 2) with haV
  set aJ : ℝ := ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * (J : ℝ) ^ 2) with haJ
  have hV0 : (0 : ℝ) < V := by exact_mod_cast hV1
  have hJ0 : (0 : ℝ) < J := by exact_mod_cast hJ1
  have haV0 : 0 ≤ aV := by positivity
  have haJ0 : 0 ≤ aJ := by positivity
  have hpt : ∀ r : ZMod (2 * P), (if r = 0 then (R : ℝ) ^ 2 * S ^ 2 else 0) -
      (aV * ‖x6_K (2 * P) R z₀ r‖ + aJ * ‖x6_K (2 * P) S p₀ (-((r + 0) * s'))‖) ≤ (F r).re := by
    intro r
    have n1 := norm_nonneg (x6_K (2 * P) S p₀ (-((r + 0) * s')))
    have n2 := norm_nonneg (x6_K (2 * P) R z₀ r)
    have hnn : 0 ≤ aV * ‖x6_K (2 * P) R z₀ r‖ + aJ * ‖x6_K (2 * P) S p₀ (-((r + 0) * s'))‖ := by
      positivity
    by_cases hr : r = 0
    · have hF0 : (F r).re = (R : ℝ) ^ 2 * S ^ 2 := by
        rw [hr, hF]
        simp only [zero_add, zero_mul, neg_zero, AddChar.map_zero_eq_one, mul_one, hK0]
        rw [← Complex.ofReal_mul, Complex.ofReal_re]
      rw [if_pos hr, hF0]
      linarith
    · rw [if_neg hr]
      have hF1 : ‖F r‖ = ‖x6_K (2 * P) R z₀ r‖ * ‖x6_K (2 * P) S p₀ (-((r + 0) * s'))‖ := by
        rw [hF]; simp only; rw [norm_mul, norm_mul, x6_norm, mul_one]
      have hre' : -‖F r‖ ≤ (F r).re := by
        have := Complex.abs_re_le_norm (F r)
        linarith [neg_abs_le (F r).re]
      have hprod : ‖x6_K (2 * P) R z₀ r‖ * ‖x6_K (2 * P) S p₀ (-((r + 0) * s'))‖ ≤
          aV * ‖x6_K (2 * P) R z₀ r‖ + aJ * ‖x6_K (2 * P) S p₀ (-((r + 0) * s'))‖ := by
        by_cases hsmall : |r.valMinAbs| ≤ J
        · -- separation: `−rs` is at distance `≥ V` from `2Pℤ`
          set ρ := r.valMinAbs with hρdef
          have hρ : (ρ : ZMod (2 * P)) = r := ZMod.coe_valMinAbs r
          have hρ0 : ρ ≠ 0 := by rw [hρdef, Ne, ZMod.valMinAbs_eq_zero]; exact hr
          set ν := (-((r + 0) * s')).valMinAbs with hνdef
          have hν : (ν : ZMod (2 * P)) = -((r + 0) * s') := ZMod.coe_valMinAbs _
          have hdvd : (((2 * P : ℕ) : ℤ)) ∣ ν + ρ * s := by
            rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
            push_cast
            rw [hν, hρ]
            ring
          obtain ⟨k, hk⟩ := hdvd
          have hsep' := hsep ρ (2 * k) hρ0 hsmall
          have hνV : (V : ℤ) ≤ |ν| := by
            have e : ν = -(ρ * s - 2 * k * P) := by push_cast at hk; linarith
            rw [e, abs_neg]
            exact hsep'
          have hb := l10_Kbound S p₀ (-((r + 0) * s')) hV1 (by omega) hνV
          have hK2 : ‖x6_K (2 * P) S p₀ (-((r + 0) * s'))‖ ≤ aV := by
            rw [haV, le_div_iff₀ (by positivity)]
            have e : (3.14 : ℝ) ^ 2 * (V : ℝ) ^ 2 = (3.14 * V) ^ 2 := by ring
            rw [e]; exact hb
          have h7 := mul_le_mul_of_nonneg_left hK2 n2
          have h8 : 0 ≤ aJ * ‖x6_K (2 * P) S p₀ (-((r + 0) * s'))‖ := by positivity
          linarith
        · push_neg at hsmall
          have hb := l10_Kbound R z₀ r hJ1 (by omega) hsmall.le
          have hK3 : ‖x6_K (2 * P) R z₀ r‖ ≤ aJ := by
            rw [haJ, le_div_iff₀ (by positivity)]
            have e : (3.14 : ℝ) ^ 2 * (J : ℝ) ^ 2 = (3.14 * J) ^ 2 := by ring
            rw [e]; exact hb
          have h7 := mul_le_mul_of_nonneg_right hK3 n1
          have h8 : 0 ≤ aV * ‖x6_K (2 * P) R z₀ r‖ := by positivity
          linarith
      linarith
  have hsum := Finset.sum_le_sum (fun r (_ : r ∈ (univ : Finset (ZMod (2 * P)))) => hpt r)
  rw [Finset.sum_sub_distrib, Finset.sum_ite_eq', if_pos (mem_univ _), Finset.sum_add_distrib,
    ← Finset.mul_sum, ← Finset.mul_sum] at hsum
  have hre2 : ∑ r : ZMod (2 * P), ‖x6_K (2 * P) S p₀ (-((r + 0) * s'))‖ = ((2 * P : ℕ) : ℝ) * S := by
    have := l10_reidx S p₀ 0 s' s'⁻¹ hss
    simp only [zero_add, add_zero] at this ⊢
    rw [this, x6_l1 S (by omega) p₀]
  rw [hre2, x6_l1 R (by omega) z₀] at hsum
  have e : (S : ℝ) ^ 2 * (R : ℝ) ^ 2 / ((2 * P : ℕ) : ℝ) -
      (R : ℝ) * ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * (V : ℝ) ^ 2) -
      (S : ℝ) * ((2 * P : ℕ) : ℝ) ^ 2 / (3.14 ^ 2 * (J : ℝ) ^ 2) =
      1 / ((2 * P : ℕ) : ℝ) * ((R : ℝ) ^ 2 * S ^ 2 -
        (aV * (((2 * P : ℕ) : ℝ) * R) + aJ * (((2 * P : ℕ) : ℝ) * S))) := by
    rw [haV, haJ]
    field_simp
    ring
  rw [e]
  exact mul_le_mul_of_nonneg_left hsum (by positivity)

end F12S.R11
