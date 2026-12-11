import DigitSumCore.Envelope
import DigitSumCore.Arc
import DigitSumCore.Transfer
import DigitSumCore.Smooth
import DigitSumCore.Model

/-!
# The raw Proposition 7.5 (BLUEPRINT §2.9, §3.11; PROOF Prop. 7.5, D2, D4)

`α` of the blueprint is written out as `((h : ℝ) / (b : ℝ) ^ w)`, `N'` as `w - 2 * D`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- the hypotheses of the generic comparison -/
structure CoreHyp (b w D a e c f a' κ₀ K₁ K₂ Lam T₀ : ℕ) (G : ℝ) (T : ℕ → ℕ) (Esmall : ℝ) :
    Prop where
  hb : 10 ≤ b
  hw : 2 * D ≤ w
  hG : Real.log b + 4 ≤ G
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
  hsmall : ∀ J : ℕ, ∑ j ∈ range J,
    2 * (b : ℝ) * G ^ (pT b a e a' (T (j + 1)) + sT b c f κ₀ (T (j + 1))) / (T j : ℝ) ≤ Esmall

/-- the error of the generic comparison (large `|Z(h)|`) -/
noncomputable def Ebig (b w D a e c f a' κ₀ K₁ K₂ T₀ : ℕ) (G : ℝ) : ℝ :=
  2 * G ^ (pT b a e a' T₀ + sT b c f κ₀ T₀) *
    (2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
      + (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) + (b : ℝ) ^ (K₁ + 2) / (b : ℝ) ^ (w - 2 * D))

/-- `Δ_θ(h) = F̂_θ(h) − Σ_J F̂_{θ,J}(h)` -/
noncomputable def Delta (b w D : ℕ) (θ : ℝ) (h : ℕ) : ℂ :=
  Fhat b w θ h - ∑ J ∈ range (b - 1), FhatJ b w D θ J h

variable {b w D d a e c f a' κ₀ K₁ K₂ Lam T₀ M : ℕ} {G Esmall : ℝ} {T : ℕ → ℕ}
  {P : ℤ[X]} {m₁ : ℤ}

theorem chi_sub (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    chi b w P m₁ M θ - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J
      = ∑ h ∈ range (b ^ w), Delta b w D θ h * Zc b w P m₁ M h := sorry

theorem norm_Zc_le_one (b w : ℕ) (P : ℤ[X]) (m₁ : ℤ) (M h : ℕ) : ‖Zc b w P m₁ M h‖ ≤ 1 := sorry

theorem norm_Fhat_le (hb : 2 ≤ b) (θ : ℝ) (h : ℕ) :
    ‖Fhat b w θ h‖ ≤ ∏ i ∈ range w, env b θ (digit b (w - 1 - i) h) := sorry

theorem norm_FhatJ_le (hb : 2 ≤ b) (hw : 2 * D ≤ w) (θ : ℝ) (J h : ℕ) :
    ‖FhatJ b w D θ J h‖
      ≤ (∏ i ∈ range D ∪ Ico (w - D) w, env b θ (digit b (w - 1 - i) h)) *
          ∏ i ∈ Ico D (w - D), env b (xJ b J : ℝ) (digit b (w - 1 - i) h) := sorry

/-- the mass of `Δ` on a level set of `|Z|` -/
theorem level_mass (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) (T' : ℕ) (hT' : 1 ≤ T') :
    ∑ h ∈ (range (b ^ w)).filter (fun h => 1 / (T' : ℝ) ≤ ‖Zc b w P m₁ M h‖),
        ‖Delta b w D θ h‖
      ≤ 2 * b * G ^ (pT b a e a' T' + sT b c f κ₀ T') := sorry

/-- D4: the small frequencies, finitely many shells -/
theorem shells (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ∑ h ∈ (range (b ^ w)).filter (fun h => ‖Zc b w P m₁ M h‖ < 1 / (T₀ : ℝ)),
        ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖
      ≤ Esmall := sorry

/-- model terms with `y_J` not `b`-smooth -/
theorem mid_nonsmooth (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall)
    (h : ℕ) (r : ℚ) (J : ℕ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w)
    (hns : ¬ BSmooth b (r - xJ b J)) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ))‖
      ≤ (b : ℝ) ^ (K₁ + 1) / (2 * (b : ℝ) ^ (w - 2 * D)) := sorry

/-- the model term with `y_J` `b`-smooth -/
theorem mid_smooth (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall)
    (h : ℕ) (r : ℚ) (J : ℕ) (θ : ℝ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w)
    (hs : BSmooth b (r - xJ b J)) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)
      - ∏ i ∈ Ico D (w - D), (phi b ((xJ b J : ℝ) - θ)
          * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))‖
      ≤ 2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D := sorry

/-- no smooth `y_J` ("no J*"): `ρ = 24/25` -/
theorem mid_none (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall)
    (h : ℕ) (r : ℚ) (θ : ℝ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w)
    (hnone : ∀ J < b - 1, ¬ BSmooth b (r - xJ b J)) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)‖
      ≤ (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2)) := sorry

/-- the middle positions of one large-`|Z|` frequency -/
theorem mid_bound (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) (h : ℕ) (hh : h < b ^ w)
    (hZ : 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖) :
    ‖∏ i ∈ Ico D (w - D), phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - θ)
      - ∑ J ∈ range (b - 1), ∏ i ∈ Ico D (w - D), (phi b ((xJ b J : ℝ) - θ)
          * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - (xJ b J : ℝ)))‖
      ≤ 2 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
        + (24 / 25 : ℝ) ^ ((w - 2 * D) / (K₁ + 2))
        + (b : ℝ) ^ (K₁ + 2) / (b : ℝ) ^ (w - 2 * D) := sorry

/-- the large frequencies -/
theorem big_sum (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ∑ h ∈ (range (b ^ w)).filter (fun h => 1 / (T₀ : ℝ) ≤ ‖Zc b w P m₁ M h‖),
        ‖Delta b w D θ h‖ * ‖Zc b w P m₁ M h‖
      ≤ Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G := sorry

/-- **The raw Proposition 7.5.** -/
theorem compare (hA : InvTop d a e c f) (hd : 1 ≤ d)
    (H : CoreHyp b w D a e c f a' κ₀ K₁ K₂ Lam T₀ G T Esmall)
    (PD : PolyData b w d a' κ₀ P m₁ M) (θ : ℝ) :
    ‖chi b w P m₁ M θ - ∑ J ∈ range (b - 1), chiJ b w D P m₁ M θ J‖
      ≤ Esmall + Ebig b w D a e c f a' κ₀ K₁ K₂ T₀ G := sorry

/-- Lemma 7.4 (c) 3 in natural form (D4); for the packages -/
theorem G_pow_le {b a e c f a' κ₀ k T' : ℕ} {G : ℝ} (hb : 2 ≤ b) (hG : 1 ≤ G)
    (hab : 2 ^ (2 * a + c + 4) ≤ b) (hk : G ^ (k * (2 * e + f)) ≤ (b : ℝ)) (hT' : 1 ≤ T') :
    (G ^ (pT b a e a' T' + sT b c f κ₀ T' - (2 * a' + κ₀ + 3))) ^ k ≤ (T' : ℝ) := sorry

end DigitSum
