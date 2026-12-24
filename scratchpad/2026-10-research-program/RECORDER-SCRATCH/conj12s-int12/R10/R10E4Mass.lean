import R10E4Count

/-!
# Round 10, leg L11, part 3 (`R10E4Mass`): the square mass `M` of F §2.4

* general class (`s³ ≡ 1`, `s ≢ 1`): `Σ_p A₂(p)·A₃(c + p·s) ≥ R²S²/P − P²S/6724 − P²R/14884` (`e4_mass`), from the
  Fourier expansion, `|Σ_{i<T} e(iξ/P)| ≤ P/(2|ν|)` and the cube-root argument for `1 ≤ |ν(r)| ≤ 40`;
* special class: the periodised triangle of half-width `P` is the constant `P` (`e4_w3_full`).
Helpers carry the prefix `e4_`.
-/

namespace F12S.R10

open Real Finset
open scoped ComplexConjugate

lemma e4_normK {M : ℕ} [NeZero M] (T : ℕ) (c₀ : ℤ) (ξ : ZMod M) :
    ‖x6_K M T c₀ ξ‖ = ‖x6_D M T ξ‖ ^ 2 := by
  unfold x6_K
  rw [x6_conv T c₀ (fun p => ZMod.stdAddChar (ξ * (p : ZMod M)))]
  have : ∑ i ∈ Ico (0 : ℤ) T, ∑ j ∈ Ico (0 : ℤ) T, ZMod.stdAddChar (ξ * ((c₀ + i - j : ℤ) : ZMod M)) =
      ZMod.stdAddChar (ξ * (c₀ : ZMod M)) * (x6_D M T ξ * conj (x6_D M T ξ)) := by
    unfold x6_D
    rw [map_sum, Finset.sum_mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    rw [← AddChar.map_neg_eq_conj, ← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul]
    congr 1; push_cast; ring
  rw [this, norm_mul, x6_norm, one_mul, norm_mul, Complex.norm_conj]
  ring

/-- `|Σ_{0 ≤ i < T} e(ξ i)| · 2|ν(ξ)| ≤ P` -/
lemma e4_Dbound {M : ℕ} [NeZero M] (T : ℕ) (ξ : ZMod M) (hξ : ξ ≠ 0) :
    ‖x6_D M T ξ‖ * (2 * |(ξ.valMinAbs : ℝ)|) ≤ M := by
  have hMpos : (0 : ℝ) < M := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne M)
  set ν := ξ.valMinAbs with hν_def
  have hν : (ν : ZMod M) = ξ := ZMod.coe_valMinAbs ξ
  have hν0 : ν ≠ 0 := by rw [hν_def, Ne, ZMod.valMinAbs_eq_zero]; exact hξ
  have hνP : |(ν : ℝ)| * 2 ≤ M := by
    have h := ZMod.valMinAbs_mem_Ioc ξ
    rw [Set.mem_Ioc] at h
    have : |ν| * 2 ≤ (M : ℤ) := by
      rcases abs_cases ν with ⟨h1, _⟩ | ⟨h1, _⟩ <;> rw [h1] <;> omega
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
  -- the denominator
  have hden : 4 * |(ν : ℝ)| / M ≤ ‖ω - 1‖ := by
    have e1 : ω = Complex.exp (Complex.I * ((2 * π * ν / M : ℝ) : ℂ)) := by
      rw [hω, ← hν, ZMod.stdAddChar_coe]; congr 1; push_cast; ring
    rw [e1, Complex.norm_exp_I_mul_ofReal_sub_one, norm_mul, Real.norm_eq_abs, Real.norm_eq_abs]
    have hx : (2 * π * ν / M : ℝ) / 2 = π * ν / M := by ring
    rw [hx]
    have hpi : 0 < π := Real.pi_pos
    have hy : |π * ν / M| ≤ π / 2 := by
      rw [abs_div, abs_mul, abs_of_pos hpi, abs_of_pos hMpos]
      rw [div_le_iff₀ hMpos]; nlinarith
    have hsin : 2 / π * |π * ν / M| ≤ |Real.sin (π * ν / M)| := by
      rcases le_total 0 (π * ν / M) with h | h
      · rw [abs_of_nonneg h] at hy ⊢
        rw [abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi h (by linarith))]
        exact Real.mul_le_sin h hy
      · rw [abs_of_nonpos h] at hy ⊢
        have h2 := Real.mul_le_sin (by linarith : 0 ≤ -(π * ν / M)) hy
        rw [Real.sin_neg] at h2
        have : Real.sin (π * ν / M) ≤ 0 := by linarith [Real.sin_nonneg_of_nonneg_of_le_pi (by linarith : 0 ≤ -(π * ν / M)) (by linarith), Real.sin_neg (π * ν / M)]
        rw [abs_of_nonpos this]; linarith
    have e2 : 2 / π * |π * ν / M| = 2 * |(ν : ℝ)| / M := by
      rw [abs_div, abs_mul, abs_of_pos hpi, abs_of_pos hMpos]; field_simp
    have e3 : 4 * |(ν : ℝ)| / M = 2 * (2 * |(ν : ℝ)| / M) := by ring
    rw [abs_two, e3]
    linarith [hsin, e2]
  have hνpos : 0 < |(ν : ℝ)| := by
    have : (ν : ℝ) ≠ 0 := by exact_mod_cast hν0
    exact abs_pos.mpr this
  have key : ‖x6_D M T ξ‖ * ‖ω - 1‖ ≤ 2 := by
    rw [hD, ← norm_mul, hgeom]; exact hnum
  have hD0 := norm_nonneg (x6_D M T ξ)
  have h3 : ‖x6_D M T ξ‖ * (4 * |(ν : ℝ)| / M) ≤ 2 :=
    (mul_le_mul_of_nonneg_left hden hD0).trans key
  rw [mul_div_assoc'] at h3
  rw [div_le_iff₀ hMpos] at h3
  nlinarith

lemma e4_Kbound {M : ℕ} [NeZero M] (T : ℕ) (c₀ : ℤ) (ξ : ZMod M) (hξ : ξ ≠ 0) :
    ‖x6_K M T c₀ ξ‖ * (2 * |(ξ.valMinAbs : ℝ)|) ^ 2 ≤ (M : ℝ) ^ 2 := by
  rw [e4_normK, ← mul_pow]
  have h := e4_Dbound T ξ hξ
  have h0 : 0 ≤ ‖x6_D M T ξ‖ * (2 * |(ξ.valMinAbs : ℝ)|) := by positivity
  exact pow_le_pow_left₀ h0 h 2

/-- the cube-root argument: a small frequency is sent far by `−s` -/
lemma e4_cuberoot {P : ℕ} [Fact P.Prime] (hP0 : 280000 < P) (s : ZMod P) (hs3 : s ^ 3 = 1)
    (hs1 : s ≠ 1) (r : ZMod P) (hr : r ≠ 0) (hr40 : |r.valMinAbs| ≤ 40) :
    61 ≤ |(-(r * s)).valMinAbs| := by
  by_contra h
  push_neg at h
  set a := r.valMinAbs
  set b := (-(r * s)).valMinAbs
  have ha : (a : ZMod P) = r := ZMod.coe_valMinAbs r
  have hb : (b : ZMod P) = -(r * s) := ZMod.coe_valMinAbs _
  have hz : ((a ^ 3 + b ^ 3 : ℤ) : ZMod P) = 0 := by
    push_cast; rw [ha, hb]
    have : (-(r * s)) ^ 3 = -(r ^ 3 * s ^ 3) := by ring
    rw [this, hs3]; ring
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at hz
  have hb60 : |b| ≤ 60 := by omega
  have ha3 : |a ^ 3| ≤ 64000 := by
    rw [abs_pow]
    have := pow_le_pow_left₀ (abs_nonneg a) hr40 3
    norm_num at this ⊢; linarith
  have hb3 : |b ^ 3| ≤ 216000 := by
    rw [abs_pow]
    have := pow_le_pow_left₀ (abs_nonneg b) hb60 3
    norm_num at this ⊢; linarith
  have hlt : |a ^ 3 + b ^ 3| < (P : ℤ) := by
    have := abs_add_le (a ^ 3) (b ^ 3)
    have : (280000 : ℤ) < P := by exact_mod_cast hP0
    linarith
  have h0 := Int.eq_zero_of_abs_lt_dvd hz hlt
  have hba : b = -a := by
    have h3 : b ^ 3 = (-a) ^ 3 := by linear_combination h0
    exact (Odd.strictMono_pow (R := ℤ) (by decide : Odd 3)).injective h3
  have : -(r * s) = -r := by rw [← hb, ← ha, hba]; push_cast; ring
  have h5 : r * (s - 1) = 0 := by linear_combination -this
  rcases mul_eq_zero.mp h5 with h6 | h6
  · exact hr h6
  · exact hs1 (sub_eq_zero.mp h6)

/-- F §2.4, general class: the square mass of the two triangles -/
theorem e4_mass {P : ℕ} (hP : P.Prime) (hP0 : 280000 < P) {S R : ℕ} (hS : S ≤ P) (hR : R ≤ P)
    (p₀ y₀ c s : ℤ) (hs3 : ((s : ZMod P)) ^ 3 = 1) (hs1 : (s : ZMod P) ≠ 1) :
    (R : ℝ) ^ 2 * S ^ 2 / P - (P : ℝ) ^ 2 * S / 6724 - (P : ℝ) ^ 2 * R / 14884 ≤
      ∑ p ∈ Icc (p₀ - S) (p₀ + S), x6_tri S p₀ p * e4_w3 P R y₀ (c + p * s) := by
  haveI := Fact.mk hP
  haveI : NeZero P := ⟨hP.ne_zero⟩
  have hMpos : (0 : ℝ) < P := by exact_mod_cast hP.pos
  have hs0 : (s : ZMod P) ≠ 0 := by
    intro h; rw [h] at hs3; norm_num at hs3
  set c' : ZMod P := (c : ZMod P)
  set s' : ZMod P := (s : ZMod P)
  have hW : ∀ p : ℤ, e4_w3 P R y₀ (c + p * s) = x6_W P R y₀ (c' + (p : ZMod P) * s') := by
    intro p; rw [e4_w3_eq]; push_cast; rfl
  simp_rw [hW]
  -- the complex identity
  set F : ZMod P → ℂ := fun r => x6_K P R y₀ r * ZMod.stdAddChar (-((r + 0) * c')) *
    x6_K P S p₀ (-((r + 0) * s')) with hF
  have hform := x6_S2form (Icc (p₀ - S) (p₀ + S)) (fun p => (x6_tri S p₀ p : ℂ)) (x6_K P R y₀)
      (fun z => (x6_W P R y₀ z : ℂ)) (fun z => x6_Wexp R y₀ z) c' s' 0
  have hz : ((∑ p ∈ Icc (p₀ - S) (p₀ + S), x6_tri S p₀ p * x6_W P R y₀ (c' + (p : ZMod P) * s') : ℝ) : ℂ) =
      ((1 / P : ℝ) : ℂ) * ∑ r : ZMod P, F r := by
    rw [Complex.ofReal_sum]
    have h1 : ∀ p ∈ Icc (p₀ - S) (p₀ + S), ((x6_tri S p₀ p * x6_W P R y₀ (c' + (p : ZMod P) * s') : ℝ) : ℂ) =
        (x6_tri S p₀ p : ℂ) * (x6_W P R y₀ (c' + (p : ZMod P) * s') : ℂ) *
          ZMod.stdAddChar (-((0 : ZMod P) * (c' + (p : ZMod P) * s'))) := by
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
  -- pointwise lower bounds for the real parts
  have hK0 : ∀ (T : ℕ) (c₀ : ℤ), x6_K P T c₀ 0 = ((T : ℝ) ^ 2 : ℝ) := by
    intro T c₀
    unfold x6_K
    simp only [zero_mul, AddChar.map_zero_eq_one, mul_one]
    rw [← Complex.ofReal_sum, x6_sum_tri]
  have hpt : ∀ r : ZMod P, (if r = 0 then (R : ℝ) ^ 2 * S ^ 2 else 0) -
      ((P : ℝ) ^ 2 / 6724 * ‖x6_K P S p₀ (-((r + 0) * s'))‖ + (P : ℝ) ^ 2 / 14884 * ‖x6_K P R y₀ r‖) ≤
      (F r).re := by
    intro r
    have n1 := norm_nonneg (x6_K P S p₀ (-((r + 0) * s')))
    have n2 := norm_nonneg (x6_K P R y₀ r)
    have hnn : 0 ≤ (P : ℝ) ^ 2 / 6724 * ‖x6_K P S p₀ (-((r + 0) * s'))‖ +
        (P : ℝ) ^ 2 / 14884 * ‖x6_K P R y₀ r‖ := by positivity
    by_cases hr : r = 0
    · have hF0 : (F r).re = (R : ℝ) ^ 2 * S ^ 2 := by
        rw [hr, hF]
        simp only [zero_add, zero_mul, neg_zero, AddChar.map_zero_eq_one, mul_one, hK0]
        rw [← Complex.ofReal_mul, Complex.ofReal_re]
      rw [if_pos hr, hF0]
      linarith
    · rw [if_neg hr]
      have hF1 : ‖F r‖ = ‖x6_K P R y₀ r‖ * ‖x6_K P S p₀ (-((r + 0) * s'))‖ := by
        rw [hF]; simp only; rw [norm_mul, norm_mul, x6_norm, mul_one]
      have hre' : -‖F r‖ ≤ (F r).re := by
        have := Complex.abs_re_le_norm (F r)
        linarith [neg_abs_le (F r).re]
      have hprod : ‖x6_K P R y₀ r‖ * ‖x6_K P S p₀ (-((r + 0) * s'))‖ ≤
          (P : ℝ) ^ 2 / 6724 * ‖x6_K P S p₀ (-((r + 0) * s'))‖ + (P : ℝ) ^ 2 / 14884 * ‖x6_K P R y₀ r‖ := by
        by_cases h40 : |r.valMinAbs| ≤ 40
        · have h61 := e4_cuberoot hP0 s' hs3 hs1 r hr h40
          have hne : -((r + 0) * s') ≠ 0 := by
            rw [add_zero, neg_ne_zero]; exact mul_ne_zero hr hs0
          have hb := e4_Kbound S p₀ _ hne
          rw [add_zero] at hb ⊢
          have h61' : (61 : ℝ) ≤ |((-(r * s')).valMinAbs : ℝ)| := by exact_mod_cast h61
          have hsq : (122 : ℝ) ^ 2 ≤ (2 * |((-(r * s')).valMinAbs : ℝ)|) ^ 2 :=
            pow_le_pow_left₀ (by norm_num) (by linarith) 2
          have hK2 : ‖x6_K P S p₀ (-(r * s'))‖ ≤ (P : ℝ) ^ 2 / 14884 := by
            rw [le_div_iff₀ (by norm_num)]
            have := mul_le_mul_of_nonneg_left hsq (norm_nonneg (x6_K P S p₀ (-(r * s'))))
            have e : (14884 : ℝ) = 122 ^ 2 := by norm_num
            rw [e]; exact this.trans hb
          have h7 := mul_le_mul_of_nonneg_left hK2 (norm_nonneg (x6_K P R y₀ r))
          have h8 : 0 ≤ (P : ℝ) ^ 2 / 6724 * ‖x6_K P S p₀ (-(r * s'))‖ := by positivity
          linarith
        · push_neg at h40
          have hb := e4_Kbound R y₀ r hr
          have h41' : (41 : ℝ) ≤ |(r.valMinAbs : ℝ)| := by
            have : (41 : ℤ) ≤ |r.valMinAbs| := by omega
            exact_mod_cast this
          have hsq : (82 : ℝ) ^ 2 ≤ (2 * |(r.valMinAbs : ℝ)|) ^ 2 :=
            pow_le_pow_left₀ (by norm_num) (by linarith) 2
          have hK3 : ‖x6_K P R y₀ r‖ ≤ (P : ℝ) ^ 2 / 6724 := by
            rw [le_div_iff₀ (by norm_num)]
            have := mul_le_mul_of_nonneg_left hsq (norm_nonneg (x6_K P R y₀ r))
            have e : (6724 : ℝ) = 82 ^ 2 := by norm_num
            rw [e]; exact this.trans hb
          have h7 := mul_le_mul_of_nonneg_right hK3 (norm_nonneg (x6_K P S p₀ (-((r + 0) * s'))))
          have h8 : 0 ≤ (P : ℝ) ^ 2 / 14884 * ‖x6_K P R y₀ r‖ := by positivity
          linarith
      linarith
  have hsum := Finset.sum_le_sum (fun r (_ : r ∈ (univ : Finset (ZMod P))) => hpt r)
  rw [Finset.sum_sub_distrib, Finset.sum_ite_eq', if_pos (mem_univ _), Finset.sum_add_distrib,
    ← Finset.mul_sum, ← Finset.mul_sum] at hsum
  have hre2 : ∑ r : ZMod P, ‖x6_K P S p₀ (-((r + 0) * s'))‖ = (P : ℝ) * S := by
    have := x6_reidx S p₀ 0 s' hs0
    simp only [zero_add, add_zero] at this ⊢
    rw [this, x6_l1 S hS p₀]
  rw [hre2, x6_l1 R hR y₀] at hsum
  have : (R : ℝ) ^ 2 * S ^ 2 / P - (P : ℝ) ^ 2 * S / 6724 - (P : ℝ) ^ 2 * R / 14884 =
      1 / P * ((R : ℝ) ^ 2 * S ^ 2 - ((P : ℝ) ^ 2 / 6724 * (P * S) + (P : ℝ) ^ 2 / 14884 * (P * R))) := by
    field_simp; ring
  rw [this]
  exact mul_le_mul_of_nonneg_left hsum (by positivity)

/-- F §2.4, special class: the periodised triangle of half-width `P` is constant -/
lemma e4_w3_full {P : ℕ} [NeZero P] (y₀ y : ℤ) : e4_w3 P P y₀ y = P := by
  have hMpos : (0 : ℝ) < P := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne P)
  rw [e4_w3_eq]
  have hK0 : x6_K P P y₀ 0 = (((P : ℝ) ^ 2 : ℝ) : ℂ) := by
    unfold x6_K
    simp only [zero_mul, AddChar.map_zero_eq_one, mul_one]
    rw [← Complex.ofReal_sum, x6_sum_tri]
  have hl1 := x6_l1 (M := P) P le_rfl y₀
  rw [← Finset.add_sum_erase _ _ (mem_univ (0 : ZMod P)), hK0, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (by positivity)] at hl1
  have hrest : ∑ r ∈ univ.erase (0 : ZMod P), ‖x6_K P P y₀ r‖ = 0 := by
    have : (P : ℝ) * P = (P : ℝ) ^ 2 := by ring
    linarith
  have hzero : ∀ r ∈ univ.erase (0 : ZMod P), x6_K P P y₀ r = 0 := by
    intro r hr
    have := (Finset.sum_eq_zero_iff_of_nonneg (fun r _ => norm_nonneg (x6_K P P y₀ r))).mp hrest r hr
    exact norm_eq_zero.mp this
  have hW := x6_Wexp (M := P) P y₀ (y : ZMod P)
  rw [Finset.sum_eq_single (0 : ZMod P)] at hW
  · rw [zero_mul, neg_zero, AddChar.map_zero_eq_one, one_mul, hK0] at hW
    have : ((x6_W P P y₀ (y : ZMod P) : ℝ) : ℂ) = ((P : ℝ) : ℂ) := by
      rw [hW]; push_cast; field_simp
    exact_mod_cast this
  · intro r _ hr
    rw [hzero r (mem_erase.mpr ⟨hr, mem_univ _⟩), mul_zero]
  · intro h; exact absurd (mem_univ _) h

end F12S.R10
