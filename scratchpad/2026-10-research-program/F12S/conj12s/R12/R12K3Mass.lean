import R12Defs
import R10E4Mass

/-!
# Round 12, leg L18 (K3 `mass2`): the mass `M > .05` of ND §4.3

Round 10's `e4_mass` (`R10E4Mass`) with the cube-root argument replaced by the separation hypothesis of ND §4.3:
`Σ_h B₁(h)·C₁(u₀ + h·s) = (1/P)·Σ_r K_R(r)·e(·)·K_S(−r·s)`; the frequency `r = 0` gives `R²S²`; for `r ≠ 0` either
`|ν(r)| ≤ 200`, and then `|ν(−r·s)| ≥ 201` by the separation, or `|ν(r)| ≥ 201`; with `‖K_T(ξ)‖·(2|ν(ξ)|)² ≤ P²`
(`e4_Kbound`) and the `ℓ¹`-masses `P·S`, `P·R` (`x6_l1`) the rest costs at most `P²·(R + S)/161604`. The step `s` is
odd, a unit modulo `P = 2^k`. Helpers carry the prefix `k3_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10
open scoped ComplexConjugate

lemma k3_reidx {M : ℕ} [NeZero M] (T : ℕ) (c₀ : ℤ) (s s' : ZMod M) (hs : s * s' = 1) :
    ∑ u : ZMod M, ‖x6_K M T c₀ (-(u * s))‖ = ∑ v : ZMod M, ‖x6_K M T c₀ v‖ := by
  refine Fintype.sum_bijective (fun u => -(u * s)) ?_ _ _ (fun u => rfl)
  rw [← Finite.injective_iff_bijective]
  intro u u' h
  have h' : u * s = u' * s := neg_inj.mp h
  have := congrArg (· * s') h'
  simpa only [mul_assoc, hs, mul_one] using this

/-- the mass with a unit step whose small multiples stay away from `0` -/
lemma k3_mass_gen {P : ℕ} [NeZero P] {S R : ℕ} (hS : S ≤ P) (hR : R ≤ P) (p₀ y₀ : ℤ) (c s s' : ZMod P)
    (hss : s * s' = 1)
    (hsep : ∀ r : ZMod P, r ≠ 0 → |r.valMinAbs| ≤ 200 → 201 ≤ |(-(r * s)).valMinAbs|) :
    (R : ℝ) ^ 2 * S ^ 2 / P - (P : ℝ) ^ 2 * (R + S) / 161604 ≤
      ∑ p ∈ Icc (p₀ - S) (p₀ + S), x6_tri S p₀ p * x6_W P R y₀ (c + (p : ZMod P) * s) := by
  have hMpos : (0 : ℝ) < P := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne P)
  obtain ⟨F, hF⟩ : ∃ F : ZMod P → ℂ, F = fun r => x6_K P R y₀ r * ZMod.stdAddChar (-((r + 0) * c)) *
      x6_K P S p₀ (-((r + 0) * s)) := ⟨_, rfl⟩
  have hform := x6_S2form (Icc (p₀ - S) (p₀ + S)) (fun p => (x6_tri S p₀ p : ℂ)) (x6_K P R y₀)
      (fun z => (x6_W P R y₀ z : ℂ)) (fun z => x6_Wexp R y₀ z) c s 0
  have hz : ((∑ p ∈ Icc (p₀ - S) (p₀ + S), x6_tri S p₀ p * x6_W P R y₀ (c + (p : ZMod P) * s) : ℝ) : ℂ) =
      ((1 / P : ℝ) : ℂ) * ∑ r : ZMod P, F r := by
    rw [Complex.ofReal_sum]
    have h1 : ∀ p ∈ Icc (p₀ - S) (p₀ + S), ((x6_tri S p₀ p * x6_W P R y₀ (c + (p : ZMod P) * s) : ℝ) : ℂ) =
        (x6_tri S p₀ p : ℂ) * (x6_W P R y₀ (c + (p : ZMod P) * s) : ℂ) *
          ZMod.stdAddChar (-((0 : ZMod P) * (c + (p : ZMod P) * s))) := by
      intro p _
      simp only [zero_mul, neg_zero, AddChar.map_zero_eq_one, mul_one]
      push_cast; ring
    rw [Finset.sum_congr rfl h1, hform, hF]
    push_cast
    rfl
  have hre := congrArg Complex.re hz
  rw [Complex.ofReal_re, Complex.re_ofReal_mul, Complex.re_sum] at hre
  rw [hre]
  have hK0 : ∀ (T : ℕ) (c₀ : ℤ), x6_K P T c₀ 0 = ((T : ℝ) ^ 2 : ℝ) := by
    intro T c₀
    unfold x6_K
    simp only [zero_mul, AddChar.map_zero_eq_one, mul_one]
    rw [← Complex.ofReal_sum, x6_sum_tri]
  have hsmall : ∀ (T : ℕ) (c₀ : ℤ) (ξ : ZMod P), ξ ≠ 0 → 201 ≤ |ξ.valMinAbs| →
      ‖x6_K P T c₀ ξ‖ ≤ (P : ℝ) ^ 2 / 161604 := by
    intro T c₀ ξ hξ h201
    have hb := e4_Kbound T c₀ ξ hξ
    have h' : (201 : ℝ) ≤ |(ξ.valMinAbs : ℝ)| := by exact_mod_cast h201
    have hsq : (402 : ℝ) ^ 2 ≤ (2 * |(ξ.valMinAbs : ℝ)|) ^ 2 := pow_le_pow_left₀ (by norm_num) (by linarith) 2
    rw [le_div_iff₀ (by norm_num)]
    have := mul_le_mul_of_nonneg_left hsq (norm_nonneg (x6_K P T c₀ ξ))
    have e : (161604 : ℝ) = 402 ^ 2 := by norm_num
    rw [e]; exact this.trans hb
  have hpt : ∀ r : ZMod P, (if r = 0 then (R : ℝ) ^ 2 * S ^ 2 else 0) -
      ((P : ℝ) ^ 2 / 161604 * ‖x6_K P S p₀ (-((r + 0) * s))‖ + (P : ℝ) ^ 2 / 161604 * ‖x6_K P R y₀ r‖) ≤
      (F r).re := by
    intro r
    have n1 := norm_nonneg (x6_K P S p₀ (-((r + 0) * s)))
    have n2 := norm_nonneg (x6_K P R y₀ r)
    have hnn : 0 ≤ (P : ℝ) ^ 2 / 161604 * ‖x6_K P S p₀ (-((r + 0) * s))‖ +
        (P : ℝ) ^ 2 / 161604 * ‖x6_K P R y₀ r‖ := by positivity
    by_cases hr : r = 0
    · have hF0 : (F r).re = (R : ℝ) ^ 2 * S ^ 2 := by
        rw [hr, hF]
        simp only [zero_add, zero_mul, neg_zero, AddChar.map_zero_eq_one, mul_one, hK0]
        rw [← Complex.ofReal_mul, Complex.ofReal_re]
      rw [if_pos hr, hF0]
      linarith
    · rw [if_neg hr]
      have hF1 : ‖F r‖ = ‖x6_K P R y₀ r‖ * ‖x6_K P S p₀ (-((r + 0) * s))‖ := by
        rw [hF]; simp only; rw [norm_mul, norm_mul, x6_norm, mul_one]
      have hre' : -‖F r‖ ≤ (F r).re := by
        have := Complex.abs_re_le_norm (F r)
        linarith [neg_abs_le (F r).re]
      have hprod : ‖x6_K P R y₀ r‖ * ‖x6_K P S p₀ (-((r + 0) * s))‖ ≤
          (P : ℝ) ^ 2 / 161604 * ‖x6_K P S p₀ (-((r + 0) * s))‖ +
            (P : ℝ) ^ 2 / 161604 * ‖x6_K P R y₀ r‖ := by
        by_cases h200 : |r.valMinAbs| ≤ 200
        · have h201 := hsep r hr h200
          have hne : -((r + 0) * s) ≠ 0 := by
            rw [add_zero, neg_ne_zero]
            intro h0
            apply hr
            calc r = r * s * s' := by rw [mul_assoc, hss, mul_one]
              _ = 0 := by rw [h0, zero_mul]
          have hK2 := hsmall S p₀ _ hne (by rw [add_zero]; exact h201)
          have h7 := mul_le_mul_of_nonneg_left hK2 n2
          have h8 : 0 ≤ (P : ℝ) ^ 2 / 161604 * ‖x6_K P S p₀ (-((r + 0) * s))‖ := by positivity
          linarith
        · push Not at h200
          have hK3 := hsmall R y₀ r hr (by omega)
          have h7 := mul_le_mul_of_nonneg_right hK3 n1
          have h8 : 0 ≤ (P : ℝ) ^ 2 / 161604 * ‖x6_K P R y₀ r‖ := by positivity
          linarith
      linarith
  have hsum := Finset.sum_le_sum (fun r (_ : r ∈ (univ : Finset (ZMod P))) => hpt r)
  rw [Finset.sum_sub_distrib, Finset.sum_ite_eq', if_pos (mem_univ _), Finset.sum_add_distrib,
    ← Finset.mul_sum, ← Finset.mul_sum] at hsum
  have hre2 : ∑ r : ZMod P, ‖x6_K P S p₀ (-((r + 0) * s))‖ = (P : ℝ) * S := by
    simp only [add_zero]
    rw [k3_reidx S p₀ s s' hss, x6_l1 S hS p₀]
  rw [hre2, x6_l1 R hR y₀] at hsum
  have : (R : ℝ) ^ 2 * S ^ 2 / P - (P : ℝ) ^ 2 * (R + S) / 161604 =
      1 / P * ((R : ℝ) ^ 2 * S ^ 2 - ((P : ℝ) ^ 2 / 161604 * (P * S) + (P : ℝ) ^ 2 / 161604 * (P * R))) := by
    field_simp; ring
  rw [this]
  exact mul_le_mul_of_nonneg_left hsum (by positivity)

/-- a triangle sum over the open interval equals the closed one (the ends weigh zero) -/
lemma k3_sum_Ioo (T : ℕ) (c : ℤ) (f : ℤ → ℝ) :
    ∑ x ∈ Ioo (c - T) (c + T), tri T c x * f x = ∑ x ∈ Icc (c - T) (c + T), x6_tri T c x * f x := by
  refine Finset.sum_subset Finset.Ioo_subset_Icc_self (fun x hx hx' => ?_)
  rw [mem_Icc] at hx
  rw [mem_Ioo] at hx'
  have hT : |((x - c : ℤ) : ℝ)| = T := by
    rcases (show x = c - T ∨ x = c + T by omega) with h | h
    · rw [h, show c - T - c = -(T : ℤ) by ring]; push_cast; rw [abs_neg, abs_of_nonneg (by positivity)]
    · rw [h, show c + T - c = (T : ℤ) by ring]; push_cast; rw [abs_of_nonneg (by positivity)]
  unfold tri
  rw [hT, sub_self, max_self, zero_mul]

lemma k3_per (P R : ℕ) (z₀ y : ℤ) : triP P R z₀ y = x6_W P R z₀ (y : ZMod P) := by
  unfold triP x6_W
  refine Finset.sum_congr rfl (fun z' _ => ?_)
  have hiff : (z' - y) % (P : ℤ) = 0 ↔ (z' : ZMod P) - (y : ZMod P) = 0 := by
    rw [x6_cond, Int.cast_sub]
  by_cases h : (z' - y) % (P : ℤ) = 0
  · rw [if_pos h, if_pos (hiff.mp h)]
    rfl
  · rw [if_neg h, if_neg (fun h' => h (hiff.mpr h'))]

/-- the scalar step: `R²S²/P − P²(R + S)/161604 ≥ .05·S²·R` for `S = ⌊.04P⌋`, `R = ⌊.06P⌋`, `P ≥ 2^20` -/
lemma k3_scalar {P S R : ℝ} (hP : 1048576 ≤ P) (hS1 : 4 / 100 * P - 1 ≤ S) (hS2 : S ≤ 4 / 100 * P)
    (hR1 : 6 / 100 * P - 1 ≤ R) (hR2 : R ≤ 6 / 100 * P) :
    5 / 100 * S ^ 2 * R ≤ R ^ 2 * S ^ 2 / P - P ^ 2 * (R + S) / 161604 := by
  have hP0 : 0 < P := by linarith
  have ha : 399 / 10000 * P ≤ S := by linarith
  have hb : 599 / 10000 * P ≤ R := by linarith
  have ha0 : 0 ≤ 399 / 10000 * P := by positivity
  have hS2' : (399 / 10000 * P) ^ 2 ≤ S ^ 2 := pow_le_pow_left₀ ha0 ha 2
  have hS0 : 0 ≤ S := by linarith
  have hR0 : 0 ≤ R := by linarith
  have h1 : (399 / 10000 * P) ^ 2 * (599 / 10000 * P) ≤ S ^ 2 * R :=
    mul_le_mul hS2' hb (by positivity) (by positivity)
  have hRd : 99 / 10000 * P ≤ R - 5 / 100 * P := by linarith
  have h2 : (399 / 10000 * P) ^ 2 * (599 / 10000 * P) * (99 / 10000 * P) ≤ S ^ 2 * R * (R - 5 / 100 * P) :=
    mul_le_mul h1 hRd (by positivity) (by positivity)
  have h3 : P ^ 3 * (R + S) ≤ P ^ 3 * (1 / 10 * P) := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  have hP4 : 0 ≤ P ^ 4 := by positivity
  rw [show R ^ 2 * S ^ 2 / P - P ^ 2 * (R + S) / 161604 = (R ^ 2 * S ^ 2 - P ^ 3 * (R + S) / 161604) / P by
    field_simp, le_div_iff₀ hP0]
  nlinarith [h2, h3]

/-- K3 `mass2` (ND §4.3, the bound `M > .05`): over `P = 2^k`, `S = ⌊.04P⌋`, `R = ⌊.06P⌋`, for odd `s` whose
multiples `v₁·s`, `1 ≤ |v₁| ≤ 200`, stay farther than `200` from the multiples of `P` -/
theorem mass2 {k : ℕ} (hk : 20 ≤ k) {s : ℤ} (hs : Odd s)
    (hsep : ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 200 → 200 < |v₁ * s - n * 2 ^ k|) (u₀ z₀ h₀ : ℤ) :
    (5 / 100 : ℝ) * (Scn (2 ^ k) : ℝ) ^ 2 * (Rcn (2 ^ k) : ℝ) ≤
      ∑ h ∈ Finset.Ioo (h₀ - Scn (2 ^ k)) (h₀ + Scn (2 ^ k)),
        tri (Scn (2 ^ k)) h₀ h * triP (2 ^ k) (Rcn (2 ^ k)) z₀ (u₀ + h * s) := by
  have hk0 : 1048576 ≤ 2 ^ k := by
    have := Nat.pow_le_pow_right (by norm_num : 1 ≤ 2) hk
    norm_num at this; exact this
  haveI : NeZero (2 ^ k) := ⟨by positivity⟩
  -- `s` is a unit modulo `2^k`
  obtain ⟨m, hm⟩ := hs
  have hcop : IsCoprime s (((2 ^ k : ℕ) : ℕ) : ℤ) := by
    have h2 : IsCoprime s 2 := ⟨1, -m, by rw [hm]; ring⟩
    have := h2.pow_right (n := k)
    push_cast; exact this
  have hss : (s : ZMod (2 ^ k)) * (s : ZMod (2 ^ k))⁻¹ = 1 := ZMod.intCast_mul_inv_eq_one hcop
  -- the separation in `ZMod`
  have hsep' : ∀ r : ZMod (2 ^ k), r ≠ 0 → |r.valMinAbs| ≤ 200 →
      201 ≤ |(-(r * (s : ZMod (2 ^ k)))).valMinAbs| := by
    intro r hr h200
    set ν := r.valMinAbs with hν
    have hνr : (ν : ZMod (2 ^ k)) = r := ZMod.coe_valMinAbs r
    have hν0 : ν ≠ 0 := by rw [hν, Ne, ZMod.valMinAbs_eq_zero]; exact hr
    have hw : (((-(r * (s : ZMod (2 ^ k)))).valMinAbs - (-ν) * s : ℤ) : ZMod (2 ^ k)) = 0 := by
      push_cast
      simp only [ZMod.coe_valMinAbs, hνr]
      ring
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at hw
    obtain ⟨n, hn⟩ := hw
    have := hsep (-ν) (-n) (neg_ne_zero.mpr hν0) (by rw [abs_neg]; exact h200)
    have e : (-ν) * s - (-n) * 2 ^ k = (-(r * (s : ZMod (2 ^ k)))).valMinAbs := by
      push_cast at hn; linarith
    rw [e] at this
    omega
  have key := k3_mass_gen (P := 2 ^ k) (S := Scn (2 ^ k)) (R := Rcn (2 ^ k))
    (by unfold Scn; omega) (by unfold Rcn; omega) h₀ z₀ (u₀ : ZMod (2 ^ k)) (s : ZMod (2 ^ k)) _ hss hsep'
  have hsumeq : ∑ h ∈ Finset.Ioo (h₀ - Scn (2 ^ k)) (h₀ + Scn (2 ^ k)),
      tri (Scn (2 ^ k)) h₀ h * triP (2 ^ k) (Rcn (2 ^ k)) z₀ (u₀ + h * s) =
      ∑ p ∈ Icc (h₀ - Scn (2 ^ k)) (h₀ + Scn (2 ^ k)), x6_tri (Scn (2 ^ k)) h₀ p *
        x6_W (2 ^ k) (Rcn (2 ^ k)) z₀ ((u₀ : ZMod (2 ^ k)) + (p : ZMod (2 ^ k)) * (s : ZMod (2 ^ k))) := by
    rw [k3_sum_Ioo]
    refine Finset.sum_congr rfl (fun p _ => ?_)
    rw [k3_per]
    push_cast
    rfl
  rw [hsumeq]
  refine le_trans ?_ key
  have hP : (1048576 : ℝ) ≤ ((2 ^ k : ℕ) : ℝ) := by exact_mod_cast hk0
  have hS1 : 4 / 100 * ((2 ^ k : ℕ) : ℝ) - 1 ≤ (Scn (2 ^ k) : ℝ) := by
    have h := Nat.lt_div_mul_add (a := 4 * 2 ^ k) (by norm_num : 0 < 100)
    unfold Scn
    have h' : ((4 * 2 ^ k : ℕ) : ℝ) < ((4 * 2 ^ k / 100 * 100 + 100 : ℕ) : ℝ) := by exact_mod_cast h
    push_cast at h' ⊢
    linarith
  have hS2 : (Scn (2 ^ k) : ℝ) ≤ 4 / 100 * ((2 ^ k : ℕ) : ℝ) := by
    have h := Nat.div_mul_le_self (4 * 2 ^ k) 100
    unfold Scn
    have h' : ((4 * 2 ^ k / 100 * 100 : ℕ) : ℝ) ≤ ((4 * 2 ^ k : ℕ) : ℝ) := by exact_mod_cast h
    push_cast at h' ⊢
    linarith
  have hR1 : 6 / 100 * ((2 ^ k : ℕ) : ℝ) - 1 ≤ (Rcn (2 ^ k) : ℝ) := by
    have h := Nat.lt_div_mul_add (a := 6 * 2 ^ k) (by norm_num : 0 < 100)
    unfold Rcn
    have h' : ((6 * 2 ^ k : ℕ) : ℝ) < ((6 * 2 ^ k / 100 * 100 + 100 : ℕ) : ℝ) := by exact_mod_cast h
    push_cast at h' ⊢
    linarith
  have hR2 : (Rcn (2 ^ k) : ℝ) ≤ 6 / 100 * ((2 ^ k : ℕ) : ℝ) := by
    have h := Nat.div_mul_le_self (6 * 2 ^ k) 100
    unfold Rcn
    have h' : ((6 * 2 ^ k / 100 * 100 : ℕ) : ℝ) ≤ ((6 * 2 ^ k : ℕ) : ℝ) := by exact_mod_cast h
    push_cast at h' ⊢
    linarith
  have := k3_scalar hP hS1 hS2 hR1 hR2
  push_cast at this ⊢
  linarith

end F12S.R12

#print axioms F12S.R12.mass2
