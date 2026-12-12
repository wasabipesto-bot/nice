import DigitSumCore.Compare
import DigitSumLow.Dyadic.Level

/-!
# `CoreHypD` and the big frequencies (BLUEPRINT-T §1.6 "Why the big half must be copied", §3.4;
stage S3, milestone D2)

`CoreHypD` is `CoreHyp` with `G := ln b + 4` (field `hG` and parameter `G` dropped) and `hsmall`
replaced by the dyadic shell bound. The theorems below are copies of `DigitSumCore/Compare` lines
51–61 and 278–700 (`chi_sub`, `mid_nonsmooth`, `mid_smooth`, `mid_none`, `mid_bound`, `big_sum`, the
private `prod_le_pow_of_blocks`) for a `CoreHypD`; their proofs use only the fields that `CoreHypD`
shares with `CoreHyp`. Names carry the suffix `_dy` (the originals are in scope).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `CoreHyp` with `G = ln b + 4` and the dyadic small-frequency hypothesis -/
structure CoreHypD (b w D a e c f a' κ₀ K₁ K₂ Lam T₀ : ℕ) (T : ℕ → ℕ) (Esmall : ℝ) : Prop where
  hb : 10 ≤ b
  hw : 2 * D ≤ w
  hT0 : 1 ≤ T₀
  hQ : QT b a e a' T₀ ≤ b ^ K₁
  hV : VT b c f κ₀ T₀ ≤ b ^ K₂
  hD : K₁ + K₂ + 2 ≤ D
  hLam : StabIndex b K₁ Lam
  hLamD : Lam ≤ D
  hp : pT b a e a' T₀ ≤ D
  hs : sT b c f κ₀ T₀ ≤ D
  hTmono : StrictMono T
  hT : T 0 = T₀
  hsmall : ∀ J : ℕ, ∑ j ∈ range J, massD b a e c f a' κ₀ (T (j + 1)) / (T j : ℝ) ≤ Esmall

variable {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {Esmall : ℝ} {T : ℕ → ℕ}
  {P : ℤ[X]} {m₁ : ℤ}

/-! ## Copies of private helpers of `DigitSumCore/Compare` (verbatim) -/

private theorem range_split {w D : ℕ} (hw : 2 * D ≤ w) :
    range w = (range D ∪ Ico (w - D) w) ∪ Ico D (w - D) := by
  ext i; simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico]; omega

private theorem disj_split {w D : ℕ} : Disjoint (range D ∪ Ico (w - D) w) (Ico D (w - D)) := by
  rw [Finset.disjoint_left]; intro i hi hi'
  simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi hi'; omega

theorem chi_sub_dy (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    chi b w P m₁ M θ - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J
      = ∑ h ∈ range (b ^ w), Delta b w D θ h * Zc b w P m₁ M h := by
  have hb3 : 3 ≤ b := by have := H.hb; omega
  rw [chi_expansion (by omega) PD.range θ,
    Finset.sum_congr rfl (fun J hJ => chiJ_expansion H.hw hb3 (Finset.mem_range.1 hJ) PD.range θ),
    Finset.sum_comm, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun h _ => ?_
  unfold Delta
  rw [sub_mul, Finset.sum_mul]

theorem mid_nonsmooth_dy (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (h : ℕ) (r : ℚ) (J : ℕ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w)
    (hns : ¬ BSmooth b (r - xJ b J)) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ))‖
      ≤ (b : ℝ) ^ (K₁ + 1) / (2 * (b : ℝ) ^ (w - 2 * D)) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hb0 : 0 < b := by omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hbpos : (0 : ℝ) < b := by linarith
  have hw := H.hw
  have hD := H.hD
  set α := (h : ℝ) / (b : ℝ) ^ w with hαdef
  set y : ℝ := α - (xJ b J : ℝ) with hy
  have hshift : ∀ i, phi b ((b : ℝ) ^ i * α - (xJ b J : ℝ)) = phi b ((b : ℝ) ^ i * y) := by
    intro i
    obtain ⟨z, hz⟩ := xJ_fixed hb2 i J
    have hz' : (b : ℝ) ^ i * (xJ b J : ℝ) - (xJ b J : ℝ) = (z : ℝ) := by exact_mod_cast hz
    rw [← phi_add_int b ((b : ℝ) ^ i * y) z, ← hz']
    congr 1
    rw [hy]; ring
  have hprod : ∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * α - (xJ b J : ℝ))
      = phi (b ^ (w - 2 * D)) ((b : ℝ) ^ D * y) := by
    rw [Finset.prod_congr rfl (fun i _ => hshift i), Finset.prod_Ico_eq_prod_range,
      show w - D - D = w - 2 * D by omega, ← prod_phi_pow b D (w - 2 * D) y]
  have hdenK : (r.den : ℝ) ≤ (b : ℝ) ^ K₁ := by exact_mod_cast hr
  have hden1 : (0 : ℝ) < r.den := by exact_mod_cast r.den_pos
  have hX : (0 : ℝ) < (b : ℝ) ^ K₁ := by positivity
  have hb1 : (0 : ℝ) < (b : ℝ) - 1 := by linarith
  have h1 : 1 / ((b : ℝ) ^ K₁ * ((b : ℝ) - 1))
      ≤ distInt ((b : ℝ) ^ D * ((r - xJ b J : ℚ) : ℝ)) :=
    le_trans (one_div_le_one_div_of_le (mul_pos hden1 hb1)
      (mul_le_mul_of_nonneg_right hdenK hb1.le)) (not_smooth_dist hb2 hns D)
  have h2 : |(b : ℝ) ^ D * (α - r)| ≤ 1 / (b : ℝ) ^ (K₁ + 2) := by
    rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (b : ℝ) ^ D)]
    calc (b : ℝ) ^ D * |α - r| ≤ (b : ℝ) ^ D * ((b : ℝ) ^ K₂ / (b : ℝ) ^ w) :=
          mul_le_mul_of_nonneg_left hα (by positivity)
      _ ≤ 1 / (b : ℝ) ^ (K₁ + 2) := by
        rw [mul_div_assoc', div_le_div_iff₀ (by positivity) (by positivity), one_mul,
          ← pow_add, ← pow_add]
        exact pow_le_pow_right₀ (by linarith) (by omega)
  have h3 : 1 / (b : ℝ) ^ (K₁ + 1) ≤ distInt ((b : ℝ) ^ D * y) := by
    have e : (b : ℝ) ^ D * y
        = (b : ℝ) ^ D * ((r - xJ b J : ℚ) : ℝ) + (b : ℝ) ^ D * (α - r) := by
      push_cast; rw [hy]; ring
    rw [e]
    refine le_trans ?_ (distInt_ge_sub _ _)
    have key : 1 / ((b : ℝ) ^ K₁ * ((b : ℝ) - 1)) - 1 / (b : ℝ) ^ (K₁ + 2)
        - 1 / (b : ℝ) ^ (K₁ + 1) = 1 / ((b : ℝ) ^ K₁ * (b : ℝ) ^ 2 * ((b : ℝ) - 1)) := by
      rw [show (b : ℝ) ^ (K₁ + 2) = (b : ℝ) ^ K₁ * (b : ℝ) ^ 2 from pow_add _ _ _,
        show (b : ℝ) ^ (K₁ + 1) = (b : ℝ) ^ K₁ * b from pow_succ _ _]
      have : (b : ℝ) - 1 ≠ 0 := hb1.ne'
      field_simp
      ring
    have : 0 ≤ 1 / ((b : ℝ) ^ K₁ * (b : ℝ) ^ 2 * ((b : ℝ) - 1)) :=
      one_div_nonneg.2 (mul_pos (mul_pos hX (by positivity)) hb1).le
    linarith
  rw [hprod]
  have hδ : 0 < distInt ((b : ℝ) ^ D * y) := lt_of_lt_of_le (by positivity) h3
  refine (norm_phi_le_inv (pow_pos hb0 _) hδ).trans ?_
  push_cast
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have h4 := mul_le_mul_of_nonneg_left h3
    (by positivity : (0 : ℝ) ≤ 2 * (b : ℝ) ^ (w - 2 * D) * (b : ℝ) ^ (K₁ + 1))
  have e2 : 2 * (b : ℝ) ^ (w - 2 * D) * (b : ℝ) ^ (K₁ + 1) * (1 / (b : ℝ) ^ (K₁ + 1))
      = 2 * (b : ℝ) ^ (w - 2 * D) := by field_simp
  linarith

theorem mid_smooth_dy (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (h : ℕ) (r : ℚ) (J : ℕ) (θ : ℝ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w)
    (hs : BSmooth b (r - xJ b J)) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)
      - ∏ i ∈ Ico D (w - D), (phi b ((xJ b J : ℝ) - θ)
          * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))‖
      ≤ 2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hb0 : 0 < b := by omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hbpos : (0 : ℝ) < b := by linarith
  have hw := H.hw
  have hD := H.hD
  have hLD := H.hLamD
  set α := (h : ℝ) / (b : ℝ) ^ w with hαdef
  set A := (xJ b J : ℝ) - θ with hA
  have hterm : ∀ i, D ≤ i → i + 1 ≤ w - D →
      ‖phi b ((b : ℝ) ^ i * α - θ) - phi b A * phi b ((b : ℝ) ^ i * α - (xJ b J : ℝ))‖
        ≤ 2 * Real.pi * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by
    intro i hi1 hi2
    obtain ⟨z2, hz2⟩ := smooth_stab hb2 H.hLam hr hs (by omega : Lam ≤ i)
    obtain ⟨z3, hz3⟩ := xJ_fixed hb2 i J
    have hz2' : (b : ℝ) ^ i * ((r : ℝ) - (xJ b J : ℝ)) = (z2 : ℝ) := by exact_mod_cast hz2
    have hz3' : (b : ℝ) ^ i * (xJ b J : ℝ) - (xJ b J : ℝ) = (z3 : ℝ) := by exact_mod_cast hz3
    set u := (b : ℝ) ^ i * (α - r) with hu
    have e1 : phi b ((b : ℝ) ^ i * α - θ) = phi b (A + u) := by
      rw [← phi_add_int b (A + u) (z2 + z3)]
      congr 1
      push_cast
      rw [← hz2', ← hz3', hA, hu]; ring
    have e2 : phi b ((b : ℝ) ^ i * α - (xJ b J : ℝ)) = phi b u := by
      rw [← phi_add_int b u (z2 + z3)]
      congr 1
      push_cast
      rw [← hz2', ← hz3', hu]; ring
    have hu_le : |u| ≤ (b : ℝ) ^ i * ((b : ℝ) ^ K₂ / (b : ℝ) ^ w) := by
      rw [hu, abs_mul, abs_of_pos (by positivity)]
      exact mul_le_mul_of_nonneg_left hα (by positivity)
    have hpw : (b : ℝ) ^ (i + 1) * (b : ℝ) ^ D ≤ (b : ℝ) ^ w := by
      rw [← pow_add]; exact pow_le_pow_right₀ (by linarith) (by omega)
    have hpow : (b : ℝ) * ((b : ℝ) ^ i * ((b : ℝ) ^ K₂ / (b : ℝ) ^ w))
        ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by
      have e : (b : ℝ) * ((b : ℝ) ^ i * ((b : ℝ) ^ K₂ / (b : ℝ) ^ w))
          = (b : ℝ) ^ K₂ * ((b : ℝ) ^ (i + 1) / (b : ℝ) ^ w) := by rw [pow_succ]; ring
      rw [e, div_eq_mul_one_div ((b : ℝ) ^ K₂)]
      refine mul_le_mul_of_nonneg_left ?_ (by positivity)
      rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]; exact hpw
    have hbu : (b : ℝ) * |u| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ D :=
      (mul_le_mul_of_nonneg_left hu_le hbpos.le).trans hpow
    rw [e1, e2]
    have hl1 := norm_phi_sub_le b (A + u) A
    have hl2 := norm_phi_sub_le b 0 u
    rw [add_sub_cancel_left] at hl1
    rw [zero_sub, abs_neg] at hl2
    have hA1 : ‖phi b A‖ ≤ 1 := norm_phi_le_one hb0 A
    calc ‖phi b (A + u) - phi b A * phi b u‖
        = ‖(phi b (A + u) - phi b A) + phi b A * (phi b 0 - phi b u)‖ := by
          rw [phi_zero hb0]; ring_nf
      _ ≤ ‖phi b (A + u) - phi b A‖ + ‖phi b A‖ * ‖phi b 0 - phi b u‖ := by
          refine (norm_add_le _ _).trans (le_of_eq ?_); rw [norm_mul]
      _ ≤ Real.pi * b * |u| + 1 * (Real.pi * b * |u|) :=
          add_le_add hl1 (mul_le_mul hA1 hl2 (norm_nonneg _) zero_le_one)
      _ = 2 * Real.pi * ((b : ℝ) * |u|) := by ring
      _ ≤ 2 * Real.pi * ((b : ℝ) ^ K₂ / (b : ℝ) ^ D) :=
          mul_le_mul_of_nonneg_left hbu (by positivity)
      _ = 2 * Real.pi * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := by ring
  rw [Finset.prod_Ico_eq_prod_range, Finset.prod_Ico_eq_prod_range,
    show w - D - D = w - 2 * D by omega]
  refine (norm_prod_sub_prod_le (w - 2 * D) (fun k => phi b ((b : ℝ) ^ (D + k) * α - θ))
    (fun k => phi b A * phi b ((b : ℝ) ^ (D + k) * α - (xJ b J : ℝ)))
    (fun k _ => norm_phi_le_one hb0 _) (fun k _ => ?_)).trans ?_
  · rw [norm_mul]
    exact (mul_le_mul (norm_phi_le_one hb0 _) (norm_phi_le_one hb0 _) (norm_nonneg _)
      zero_le_one).trans (le_of_eq (one_mul 1))
  · calc _ ≤ ∑ k ∈ range (w - 2 * D), 2 * Real.pi * (b : ℝ) ^ K₂ / (b : ℝ) ^ D :=
          Finset.sum_le_sum fun k hk =>
            hterm (D + k) (by omega) (by have := Finset.mem_range.1 hk; omega)
      _ = _ := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring

private theorem prod_le_pow_of_blocks (f : ℕ → ℝ) (ρ : ℝ) (D L : ℕ) (hf0 : ∀ i, 0 ≤ f i)
    (hf1 : ∀ i, f i ≤ 1) (nb : ℕ)
    (hgood : ∀ k < nb, ∃ i, D + k * L ≤ i ∧ i < D + k * L + L ∧ f i ≤ ρ) :
    ∏ i ∈ Ico D (D + nb * L), f i ≤ ρ ^ nb := by
  induction nb with
  | zero => simp
  | succ k ih =>
    obtain ⟨i, hi1, hi2, hfi⟩ := hgood k (by omega)
    have hρ : 0 ≤ ρ := (hf0 i).trans hfi
    rw [show D + (k + 1) * L = (D + k * L) + L by ring,
      ← Finset.prod_Ico_consecutive _ (by omega : D ≤ D + k * L)
        (by omega : D + k * L ≤ D + k * L + L), pow_succ]
    have hblock : ∏ j ∈ Ico (D + k * L) (D + k * L + L), f j ≤ ρ := by
      refine le_trans (Finset.prod_le_prod_of_subset_of_le_one₀ (s := {i}) ?_
        (fun j _ => hf0 j) (fun j _ _ => hf1 j)) ?_
      · intro j hj
        rw [Finset.mem_singleton] at hj
        subst hj
        rw [Finset.mem_Ico]; omega
      · simpa using hfi
    exact mul_le_mul (ih fun k' hk' => hgood k' (by omega)) hblock
      (Finset.prod_nonneg fun j _ => hf0 j) (pow_nonneg hρ _)

theorem mid_none_dy (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (h : ℕ) (r : ℚ) (θ : ℝ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w)
    (hnone : ∀ J < b - 1, ¬ BSmooth b (r - xJ b J)) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)‖
      ≤ (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hb0 : 0 < b := by omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hbpos : (0 : ℝ) < b := by linarith
  have hbR1 : (0 : ℝ) < (b : ℝ) - 1 := by linarith
  have hw := H.hw
  have hD := H.hD
  set α := (h : ℝ) / (b : ℝ) ^ w with hαdef
  -- the nearest `x_J` to `θ`: `θ = x_J + m + θ'`, `|θ'| ≤ 1/(2(b − 1))`
  have hq : (0 : ℤ) < (b : ℤ) - 1 := by omega
  obtain ⟨n, hn⟩ : ∃ n : ℤ, n = round (θ * ((b : ℝ) - 1)) := ⟨_, rfl⟩
  have hJ0 : 0 ≤ n % ((b : ℤ) - 1) := Int.emod_nonneg _ hq.ne'
  have hJlt' : n % ((b : ℤ) - 1) < (b : ℤ) - 1 := Int.emod_lt_of_pos _ hq
  obtain ⟨J, hJ⟩ : ∃ J : ℕ, (J : ℤ) = n % ((b : ℤ) - 1) :=
    ⟨(n % ((b : ℤ) - 1)).toNat, Int.toNat_of_nonneg hJ0⟩
  have hJlt : J < b - 1 := by omega
  obtain ⟨m, hm⟩ : ∃ m : ℤ, m = n / ((b : ℤ) - 1) := ⟨_, rfl⟩
  have hnm : n = ((b : ℤ) - 1) * m + J := by
    rw [hm, hJ]; exact (Int.mul_ediv_add_emod n ((b : ℤ) - 1)).symm
  have hnmR : (n : ℝ) = ((b : ℝ) - 1) * m + J := by exact_mod_cast hnm
  obtain ⟨θ', hθ'def⟩ : ∃ θ' : ℝ, θ' = θ - (n : ℝ) / ((b : ℝ) - 1) := ⟨_, rfl⟩
  have hθ' : |θ'| ≤ 1 / (2 * ((b : ℝ) - 1)) := by
    have h := abs_sub_round (θ * ((b : ℝ) - 1))
    rw [← hn] at h
    have e : θ' = (θ * ((b : ℝ) - 1) - n) / ((b : ℝ) - 1) := by
      rw [hθ'def]; field_simp
    rw [e, abs_div, abs_of_pos hbR1, div_le_div_iff₀ hbR1 (by positivity)]
    nlinarith
  have hxJ : ((xJ b J : ℚ) : ℝ) = (J : ℝ) / ((b : ℝ) - 1) := by
    simp [xJ]
  have hθ : θ = (xJ b J : ℝ) + (m : ℝ) + θ' := by
    rw [hθ'def, hxJ, hnmR]; field_simp; ring
  -- a position where `y_J = r − x_J` is far from the integers gives a factor `≤ 24/25`
  have hgoodpos : ∀ i, i + K₂ + 3 ≤ w →
      1 / ((b : ℝ) + 1) ≤ distInt ((b : ℝ) ^ i * ((r - xJ b J : ℚ) : ℝ)) →
      ‖phi b ((b : ℝ) ^ i * α - θ)‖ ≤ 24 / 25 := by
    intro i hi hdi
    apply norm_phi_le_rho H.hb
    obtain ⟨z3, hz3⟩ := xJ_fixed hb2 i J
    have hz3' : (b : ℝ) ^ i * (xJ b J : ℝ) - (xJ b J : ℝ) = (z3 : ℝ) := by exact_mod_cast hz3
    have e : (b : ℝ) ^ i * α - θ = ((b : ℝ) ^ i * ((r - xJ b J : ℚ) : ℝ)
        + ((b : ℝ) ^ i * (α - r) - θ')) + ((z3 - m : ℤ) : ℝ) := by
      rw [hθ]; push_cast; rw [← hz3']; ring
    rw [e, distInt_add_int]
    have hu : |(b : ℝ) ^ i * (α - r)| ≤ 1 / (b : ℝ) ^ 3 := by
      rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (b : ℝ) ^ i)]
      calc (b : ℝ) ^ i * |α - r| ≤ (b : ℝ) ^ i * ((b : ℝ) ^ K₂ / (b : ℝ) ^ w) :=
            mul_le_mul_of_nonneg_left hα (by positivity)
        _ ≤ 1 / (b : ℝ) ^ 3 := by
          rw [mul_div_assoc', div_le_div_iff₀ (by positivity) (by positivity), one_mul,
            ← pow_add, ← pow_add]
          exact pow_le_pow_right₀ (by linarith) (by omega)
    have hY : |(b : ℝ) ^ i * (α - r) - θ'| ≤ 1 / (b : ℝ) ^ 3 + 1 / (2 * ((b : ℝ) - 1)) := by
      have h1 := le_abs_self ((b : ℝ) ^ i * (α - r))
      have h2 := neg_abs_le ((b : ℝ) ^ i * (α - r))
      have h3 := le_abs_self θ'
      have h4 := neg_abs_le θ'
      rw [abs_le]; constructor <;> linarith
    have h5 := distInt_ge_sub ((b : ℝ) ^ i * ((r - xJ b J : ℚ) : ℝ)) ((b : ℝ) ^ i * (α - r) - θ')
    have h6 := tau_ineq H.hb
    linarith
  -- the blocks
  have hnbL : (w - 2 * D) / (K₁ + 2) * (K₁ + 2) ≤ w - 2 * D := Nat.div_mul_le_self _ _
  rw [norm_prod]
  calc ∏ i ∈ Ico D (w - D), ‖phi b ((b : ℝ) ^ i * α - θ)‖
      ≤ ∏ i ∈ Ico D (D + (w - 2 * D) / (K₁ + 2) * (K₁ + 2)), ‖phi b ((b : ℝ) ^ i * α - θ)‖ :=
        Finset.prod_le_prod_of_subset_of_le_one₀
          (by intro i hi; simp only [Finset.mem_Ico] at hi ⊢; omega)
          (fun _ _ => norm_nonneg _) (fun _ _ _ => norm_phi_le_one hb0 _)
    _ ≤ (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) := by
        refine prod_le_pow_of_blocks _ _ D (K₁ + 2) (fun _ => norm_nonneg _)
          (fun _ => norm_phi_le_one hb0 _) _ fun k hk => ?_
        obtain ⟨i, hi1, hi2, hid⟩ := not_smooth_recur hb2 hr (hnone J hJlt) (D + k * (K₁ + 2))
        have hkL : k * (K₁ + 2) + (K₁ + 2) ≤ (w - 2 * D) / (K₁ + 2) * (K₁ + 2) := by
          have := Nat.mul_le_mul_right (K₁ + 2) hk
          rwa [Nat.succ_mul] at this
        exact ⟨i, hi1, by omega, hgoodpos i (by omega) hid⟩

theorem mid_bound_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) (h : ℕ) (hh : h < b ^ w)
    (hZ : 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)
      - ∑ J ∈ range (b - 1), ∏ i ∈ Ico D (w - D), (phi b ((xJ b J : ℝ) - θ)
          * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))‖
      ≤ 2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
        + (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2))
        + (b : ℝ) ^ (K₁ + 2) / (b : ℝ) ^ (w - 2 * D) := by
  classical
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  obtain ⟨r, hrQ, hrα⟩ := transfer hA hd hb2 PD H.hT0 hh hZ
  have hr : r.den ≤ b ^ K₁ := hrQ.trans H.hQ
  have hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w :=
    hrα.trans (div_le_div_of_nonneg_right (by exact_mod_cast H.hV) (by positivity))
  set B1 := 2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D with hB1
  set B2 := (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) with hB2
  set B3 := (b : ℝ) ^ (K₁ + 2) / (b : ℝ) ^ (w - 2 * D) with hB3
  have hB1n : 0 ≤ B1 := by positivity
  have hB2n : 0 ≤ B2 := by positivity
  set c0 := (b : ℝ) ^ (K₁ + 1) / (2 * (b : ℝ) ^ (w - 2 * D)) with hc0
  have hc0n : 0 ≤ c0 := by positivity
  have hMJ : ∀ J < b - 1, ¬ BSmooth b (r - xJ b J) →
      ‖∏ i ∈ Ico D (w - D), (phi b ((xJ b J : ℝ) - θ)
          * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))‖ ≤ c0 := by
    intro J _ hns
    refine le_trans ?_ (mid_nonsmooth_dy H h r J hr hα hns)
    rw [norm_prod, norm_prod]
    refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i _ => ?_
    rw [norm_mul]
    exact mul_le_of_le_one_left (norm_nonneg _) (norm_phi_le_one (by omega) _)
  have hsumc : ∑ J ∈ range (b - 1), c0 ≤ B3 := by
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_sub (by omega), hc0, hB3]
    have hX : 0 ≤ (b : ℝ) ^ (K₁ + 1) / (b : ℝ) ^ (w - 2 * D) := by positivity
    calc ((b : ℝ) - ((1 : ℕ) : ℝ)) * ((b : ℝ) ^ (K₁ + 1) / (2 * (b : ℝ) ^ (w - 2 * D)))
        = (((b : ℝ) - 1) / 2) * ((b : ℝ) ^ (K₁ + 1) / (b : ℝ) ^ (w - 2 * D)) := by
          push_cast; ring
      _ ≤ (b : ℝ) * ((b : ℝ) ^ (K₁ + 1) / (b : ℝ) ^ (w - 2 * D)) :=
          mul_le_mul_of_nonneg_right (by linarith) hX
      _ = (b : ℝ) ^ (K₁ + 2) / (b : ℝ) ^ (w - 2 * D) := by rw [pow_succ _ (K₁ + 1)]; ring
  by_cases hex : ∃ J, J < b - 1 ∧ BSmooth b (r - xJ b J)
  · obtain ⟨J0, hJ0, hs0⟩ := hex
    have hsm := mid_smooth_dy H h r J0 θ hr hα hs0
    rw [← Finset.add_sum_erase _ _ (Finset.mem_range.2 hJ0), ← sub_sub]
    have hrest : ‖∑ J ∈ (range (b - 1)).erase J0, ∏ i ∈ Ico D (w - D),
        (phi b ((xJ b J : ℝ) - θ) * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))‖
          ≤ ∑ J ∈ range (b - 1), c0 := by
      refine (norm_sum_le _ _).trans ((Finset.sum_le_sum fun J hJ => ?_).trans
        (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _) fun _ _ _ => hc0n))
      obtain ⟨hne, hJr⟩ := Finset.mem_erase.1 hJ
      have hJ' := Finset.mem_range.1 hJr
      exact hMJ J hJ' fun hsJ => hne (smooth_unique hb2 hJ' hJ0 hsJ hs0)
    calc _ ≤ ‖_‖ + ‖_‖ := norm_sub_le _ _
      _ ≤ B1 + B3 := add_le_add hsm (hrest.trans hsumc)
      _ ≤ B1 + B2 + B3 := by linarith
  · have hnone : ∀ J < b - 1, ¬ BSmooth b (r - xJ b J) := fun J hJ hs => hex ⟨J, hJ, hs⟩
    have hmn := mid_none_dy H h r θ hr hα hnone
    calc _ ≤ ‖_‖ + ‖_‖ := norm_sub_le _ _
      _ ≤ B2 + ∑ J ∈ range (b - 1), c0 :=
          add_le_add hmn ((norm_sum_le _ _).trans (Finset.sum_le_sum fun J hJ =>
            hMJ J (Finset.mem_range.1 hJ) (hnone J (Finset.mem_range.1 hJ))))
      _ ≤ B1 + B2 + B3 := by linarith

theorem big_sum_dy (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHypD b w D a e c f a' κ₀ K₁ K₂ Lam T₀ T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ∑ h ∈ (range (b ^ w)).filter (fun h => 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖),
        ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖
      ≤ Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) := by
  classical
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hb0 : 0 < b := by omega
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (by omega : 1 ≤ b)
  have hG1 : 1 ≤ Real.log b + 4 := by have := Real.log_nonneg hb1; linarith
  have hQ : 1 ≤ QT b a e a' T₀ :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos hb0 _)) (pow_pos H.hT0 _)
  have hp : 2 * QT b a e a' T₀ ^ 2 ≤ b ^ pT b a e a' T₀ := Nat.le_pow_clog (by omega) _
  have hs : 2 * VT b c f κ₀ T₀ + 1 ≤ b ^ sT b c f κ₀ T₀ := Nat.le_pow_clog (by omega) _
  have hps : pT b a e a' T₀ + sT b c f κ₀ T₀ ≤ w := by
    have := H.hp; have := H.hs; have := H.hw; omega
  set B := 2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
      + (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) + (b : ℝ) ^ (K₁ + 2) / (b : ℝ) ^ (w - 2 * D)
    with hB
  have hB0 : 0 ≤ B := by positivity
  have hdisj : Disjoint (range D) (Ico (w - D) w) := by
    rw [Finset.disjoint_left]; intro i hi hi'
    simp only [Finset.mem_range, Finset.mem_Ico] at hi hi'; have := H.hw; omega
  -- the edge factor and its envelope
  have hedge : ∀ h : ℕ, ‖∏ i ∈ range D ∪ Ico (w - D) w,
        phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)‖
      ≤ (∏ i ∈ Ico (w - pT b a e a' T₀) w, env b θ (digit b i h))
          * ∏ i ∈ range (sT b c f κ₀ T₀), env b θ (digit b i h) := by
    intro h
    rw [norm_prod]
    calc ∏ i ∈ range D ∪ Ico (w - D) w, ‖phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)‖
        ≤ ∏ i ∈ range D ∪ Ico (w - D) w, env b θ (digit b (w - 1 - i) h) := by
          refine Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) fun i hi => ?_
          have hi' : i < w := by
            rcases Finset.mem_union.1 hi with hi | hi
            · have := Finset.mem_range.1 hi; have := H.hw; omega
            · have := Finset.mem_Ico.1 hi; omega
          obtain ⟨z, h1, h2⟩ := cell hb2 hi' h
          exact norm_phi_le_env hb2 (digit_lt _ _ (by omega)) h1 h2
      _ = ∏ j ∈ range D ∪ Ico (w - D) w, env b θ (digit b j h) := by
          refine Finset.prod_nbij' (fun i => w - 1 - i) (fun i => w - 1 - i) ?_ ?_ ?_ ?_ ?_
          all_goals intro i hi
          all_goals simp only [Finset.mem_union, Finset.mem_range, Finset.mem_Ico] at hi ⊢
          all_goals (have := H.hw; omega)
      _ = (∏ j ∈ Ico (w - D) w, env b θ (digit b j h)) * ∏ j ∈ range D, env b θ (digit b j h) := by
          rw [Finset.prod_union hdisj, mul_comm]
      _ ≤ _ := by
          refine mul_le_mul ?_ ?_ (Finset.prod_nonneg fun i _ => env_nonneg _ _ _)
            (Finset.prod_nonneg fun i _ => env_nonneg _ _ _)
          · refine Finset.prod_le_prod_of_subset_of_le_one₀ ?_ (fun i _ => env_nonneg _ _ _)
              (fun i _ _ => env_le_one _ _ _)
            intro i hi; simp only [Finset.mem_Ico] at hi ⊢; have := H.hp; omega
          · refine Finset.prod_le_prod_of_subset_of_le_one₀ ?_ (fun i _ => env_nonneg _ _ _)
              (fun i _ _ => env_le_one _ _ _)
            intro i hi; simp only [Finset.mem_range] at hi ⊢; have := H.hs; omega
  -- `Δ = edge · (middle − Σ_J middle_J)`
  have hfac : ∀ h : ℕ, Delta b w D θ h
      = (∏ i ∈ range D ∪ Ico (w - D) w, phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)) *
        (∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)
          - ∑ J ∈ range (b - 1), ∏ i ∈ Ico D (w - D), (phi b ((xJ b J : ℝ) - θ)
              * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))) := by
    intro h
    unfold Delta Fhat FhatJ
    rw [range_split H.hw, Finset.prod_union disj_split, mul_sub, Finset.mul_sum]
  have hpt : ∀ h ∈ (range (b ^ w)).filter (fun h => 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖),
      ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖
        ≤ ((∏ i ∈ Ico (w - pT b a e a' T₀) w, env b θ (digit b i h))
          * ∏ i ∈ range (sT b c f κ₀ T₀), env b θ (digit b i h)) * B := by
    intro h hh
    obtain ⟨hh1, hh2⟩ := Finset.mem_filter.1 hh
    have hmb := mid_bound_dy hA hd H PD θ h (Finset.mem_range.1 hh1) hh2
    rw [hfac h, norm_mul]
    refine (mul_le_of_le_one_right (by positivity) (norm_Zc_le_one _ _ _ _ _ _)).trans ?_
    exact mul_le_mul (hedge h) hmb (norm_nonneg _)
      (mul_nonneg (Finset.prod_nonneg fun i _ => env_nonneg _ _ _)
        (Finset.prod_nonneg fun i _ => env_nonneg _ _ _))
  calc _ ≤ ∑ h ∈ (range (b ^ w)).filter (fun h => 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖),
        ((∏ i ∈ Ico (w - pT b a e a' T₀) w, env b θ (digit b i h))
          * ∏ i ∈ range (sT b c f κ₀ T₀), env b θ (digit b i h)) * B := Finset.sum_le_sum hpt
    _ = (∑ h ∈ (range (b ^ w)).filter (fun h => 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖),
        (∏ i ∈ Ico (w - pT b a e a' T₀) w, env b θ (digit b i h))
          * ∏ i ∈ range (sT b c f κ₀ T₀), env b θ (digit b i h)) * B := by rw [Finset.sum_mul]
    _ ≤ (∑ h ∈ (range (b ^ w)).filter (InArc b w (QT b a e a' T₀) (VT b c f κ₀ T₀)),
        (∏ i ∈ Ico (w - pT b a e a' T₀) w, env b θ (digit b i h))
          * ∏ i ∈ range (sT b c f κ₀ T₀), env b θ (digit b i h)) * B := by
        refine mul_le_mul_of_nonneg_right (Finset.sum_le_sum_of_subset_of_nonneg ?_ fun h _ _ =>
          mul_nonneg (Finset.prod_nonneg fun i _ => env_nonneg _ _ _)
            (Finset.prod_nonneg fun i _ => env_nonneg _ _ _)) hB0
        intro h hh
        obtain ⟨hh1, hh2⟩ := Finset.mem_filter.1 hh
        exact Finset.mem_filter.2 ⟨hh1, transfer hA hd hb2 PD H.hT0 (Finset.mem_range.1 hh1) hh2⟩
    _ ≤ (2 * (Real.log b + 4) ^ (pT b a e a' T₀ + sT b c f κ₀ T₀)) * B :=
        mul_le_mul_of_nonneg_right (arc_mass hb2 hQ hp hs hps (Real.log b + 4) hG1 (fun _ a => env b θ a)
          (fun _ _ => env_nonneg _ _ _) (fun _ _ => env_le_one _ _ _)
          (fun _ => sum_env_le hb2 θ)) hB0
    _ = Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ (Real.log b + 4) := by rw [hB]; rfl

end DigitSum
