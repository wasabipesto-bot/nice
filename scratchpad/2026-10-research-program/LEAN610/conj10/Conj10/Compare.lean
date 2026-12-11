import Conj10.Transfer
import DigitSumCore.Arc
import DigitSumCore.Smooth

/-!
# `Conj10.Compare`: Proposition 7.3 in raw form (BLUEPRINT-10 §6.7; PROOF §5–§7; D5, D6)

Milestone T5. Proved: `compare10`, `chi_compare` (S0, from the scratch package's `Compose.lean`).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- the hypotheses of the comparison -/
structure Hyp10 (b w₂ w₃ D a e c f K₁ K₂ T₀ : ℕ) (G : ℝ) (T : ℕ → ℕ) (Esmall : ℝ) : Prop where
  hb : 20 ≤ b
  heven : 2 ∣ b
  hw2 : 2 * D ≤ w₂
  hw3 : 2 * D ≤ w₃
  hG : 2 * (Real.log b + 4) ≤ G
  hT0 : 1 ≤ T₀
  hQ : QT b a e 1 T₀ ≤ b ^ K₁
  hV : VT b (c + 2) f 2 T₀ ≤ b ^ K₂
  hD : K₂ + 2 ≤ D
  hLam : StabIndex b K₁ D
  hp : pT b a e 1 T₀ ≤ D
  hs : sT b (c + 2) f 2 T₀ ≤ D
  hTmono : StrictMono T
  hT : T 0 = T₀
  hsmall : ∀ J : ℕ, ∑ j ∈ range J,
    8 * G ^ (2 * (pT b a e 1 (T (j + 1)) + sT b (c + 2) f 2 (T (j + 1)))) / (T j : ℝ) ≤ Esmall

/-- the bound for one power at a large frequency: dyadic and non-dyadic case together -/
noncomputable def eta10 (b w D K₁ K₂ : ℕ) : ℝ :=
  Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
    + 2 * (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2))

/-- the error of the comparison on the large frequencies -/
noncomputable def Ebig10 (b w₂ w₃ D a e c f K₁ K₂ T₀ : ℕ) (G : ℝ) : ℝ :=
  4 * G ^ (2 * (pT b a e 1 T₀ + sT b (c + 2) f 2 T₀)) *
    (eta10 b w₂ D K₁ K₂ + eta10 b w₃ D K₁ K₂)

/-- copy of the core's private `shell_point` -/
theorem shell_point' (T : ℕ → ℕ) (hpos : ∀ j, 0 < T j) (z : ℝ) (hz : z < 1 / (T 0 : ℝ)) :
    ∀ J, 1 / (T J : ℝ) ≤ z →
      z ≤ ∑ j ∈ range J, (if 1 / (T (j + 1) : ℝ) ≤ z then 1 / (T j : ℝ) else 0) := by
  sorry

/-- D6: the small frequencies, abstractly -/
theorem shells_abs {ι : Type*} (S : Finset ι) (Δ z : ι → ℝ) (hΔ : ∀ h, 0 ≤ Δ h)
    (T : ℕ → ℕ) (hT : StrictMono T) (hT0 : 1 ≤ T 0) (Lv : ℕ → ℝ)
    (hlev : ∀ j, ∑ h ∈ S.filter (fun h => 1 / (T (j + 1) : ℝ) ≤ z h), Δ h ≤ Lv j)
    (E : ℝ) (hE : ∀ J, ∑ j ∈ range J, Lv j / (T j : ℝ) ≤ E) :
    ∑ h ∈ S.filter (fun h => z h < 1 / (T 0 : ℝ)), Δ h * z h ≤ E := by
  sorry

/-- copy of the core's private `prod_le_pow_of_blocks` -/
theorem prod_le_pow_of_blocks' (f : ℕ → ℝ) (ρ : ℝ) (D L : ℕ) (hf0 : ∀ i, 0 ≤ f i)
    (hf1 : ∀ i, f i ≤ 1) (nb : ℕ)
    (hgood : ∀ k < nb, ∃ i, D + k * L ≤ i ∧ i < D + k * L + L ∧ f i ≤ ρ) :
    ∏ i ∈ Ico D (D + nb * L), f i ≤ ρ ^ nb := by
  sorry

theorem stabIndex_mono {b K Λ Λ' : ℕ} (h : StabIndex b K Λ) (hΛ : Λ ≤ Λ') :
    StabIndex b K Λ' := by
  sorry

theorem norm_Flow_le {b w : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) (θ : ℝ) (h : ℕ) :
    ‖Flow b w θ h‖ ≤ ∏ j ∈ range w, g10 b (digit b j h) := by
  sorry

theorem norm_FlowM_le {b w D : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) (θ : ℝ) (h : ℕ) :
    ‖FlowM b w D θ h‖ ≤ ∏ j ∈ range w, g10 b (digit b j h) := by
  sorry

theorem Flow_split {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (h : ℕ) :
    Flow b w θ h
      = (∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D), philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)) := by
  sorry

theorem FlowM_split {b w D : ℕ} (hw : 2 * D ≤ w) (θ : ℝ) (h : ℕ) :
    FlowM b w D θ h
      = (∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D), (mu θ * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))) := by
  sorry

/-- the edge factor of `Flow` and of `FlowM` is the same; its envelope -/
theorem norm_edge_le {b w D p s : ℕ} (he : 2 ∣ b) (hb : 4 ≤ b) (hw : 2 * D ≤ w) (hp : p ≤ D)
    (hs : s ≤ D) (θ : ℝ) (h : ℕ) :
    ‖∏ i ∈ range D ∪ Ico (w - D) w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))‖
      ≤ (∏ i ∈ Ico (w - p) w, g10 b (digit b i h)) * ∏ i ∈ range s, g10 b (digit b i h) := by
  sorry

/-- §7.2 for one power -/
theorem mid_bound10 {b w D K₁ K₂ h : ℕ} (hb : 20 ≤ b) (he : 2 ∣ b) (hw : 2 * D ≤ w)
    (hD : K₂ + 2 ≤ D) (hLam : StabIndex b K₁ D) (θ : ℝ) (r : ℚ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w) :
    ‖∏ i ∈ Ico D (w - D), philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
      - ∏ i ∈ Ico D (w - D), (mu θ * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))‖
      ≤ eta10 b w D K₁ K₂ := by
  sorry

section compare
variable {b w₂ w₃ D a e c f K₁ K₂ T₀ N₁ M : ℕ} {G Esmall : ℝ} {T : ℕ → ℕ}

/-- the two rationals of a large frequency -/
theorem big_rat (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (h : ℕ × ℕ) (hZ : 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.1 : ℝ) / (b : ℝ) ^ w₂ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₂) ∧
      (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.2 : ℝ) / (b : ℝ) ^ w₃ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₃) := by
  sorry

theorem level_mass10 (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) (T' : ℕ) (hT' : 1 ≤ T') :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖), ‖Delta10 b w₂ w₃ D θ h‖
      ≤ 8 * G ^ (2 * (pT b a e 1 T' + sT b (c + 2) f 2 T')) := by
  sorry

theorem big_sum10 (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
      ≤ Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G := by
  sorry

/-- **the raw Proposition 7.3** for one character `j` (from `shells_abs`, `level_mass10`, `big_sum10`) -/
theorem compare10 (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (j : ℕ)
    (θ : ℝ) :
    ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G := by
  classical
  have hTpos : ∀ i, 0 < T i := fun i =>
    lt_of_lt_of_le (by rw [H.hT]; exact H.hT0) (H.hTmono.monotone (Nat.zero_le i))
  have hsmall := shells_abs (range (b ^ w₂) ×ˢ range (b ^ w₃))
    (fun h => ‖Delta10 b w₂ w₃ D θ h‖) (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖)
    (fun h => norm_nonneg _) T H.hTmono (by rw [H.hT]; exact H.hT0)
    (fun i => 8 * G ^ (2 * (pT b a e 1 (T (i + 1)) + sT b (c + 2) f 2 (T (i + 1)))))
    (fun i => level_mass10 hW H S j θ (T (i + 1)) (hTpos (i + 1))) Esmall H.hsmall
  rw [H.hT] at hsmall
  have hbig := big_sum10 hW H S j θ
  calc ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
          ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        refine (norm_sum_le _ _).trans (le_of_eq ?_); simp
    _ = ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ)),
          ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
        + ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
          ‖Delta10 b w₂ w₃ D θ h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        rw [← Finset.sum_filter_add_sum_filter_not _
          (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ))]
        simp only [not_lt]
    _ ≤ Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G := add_le_add hsmall hbig

/-- Proposition 7.3 for the sums over `A_b` (from `chi_sub10` and `compare10`) -/
theorem chi_compare (hW : InvTwo a e c f)
    (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup b w₂ w₃ N₁ M) (θ : ℝ) :
    ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ‖
      ≤ M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hq : (0 : ℝ) < (b : ℝ) - 1 := by linarith
  rw [chi_sub10 hb2 S H.hw2 H.hw3 θ]
  have hterm : ∀ j ∈ range (b - 1), ‖(M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
        ≤ M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G) := by
    intro j _
    rw [norm_mul, Complex.norm_natCast]
    exact mul_le_mul_of_nonneg_left (compare10 hW H S j θ) (Nat.cast_nonneg _)
  have hnorm : ‖((b : ℂ) - 1)⁻¹‖ = ((b : ℝ) - 1)⁻¹ := by
    have h1 : ((b : ℂ) - 1) = (((b : ℝ) - 1 : ℝ) : ℂ) := by push_cast; ring
    rw [norm_inv, h1, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hq]
  rw [norm_mul, hnorm]
  have hsum := (norm_sum_le (range (b - 1)) (fun j => (M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h)).trans (Finset.sum_le_sum hterm)
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_sub (by omega)] at hsum
  push_cast at hsum
  calc ((b : ℝ) - 1)⁻¹ * ‖∑ j ∈ range (b - 1), (M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ((b : ℝ) - 1)⁻¹ * (((b : ℝ) - 1) * (M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G))) :=
        mul_le_mul_of_nonneg_left hsum (inv_nonneg.2 hq.le)
    _ = M * (Esmall + Ebig10 b w₂ w₃ D a e c f K₁ K₂ T₀ G) := by
        field_simp

end compare

end Conj10
