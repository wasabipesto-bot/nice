import Ladder.ExpandL
import Conj10.Compare

/-!
# Ladder.CompareL: the comparison with abstract local facts and abstract arcs (J3)

Skeleton S0 (BLUEPRINT-L §2.2, §6). Statements as in the blueprint; `sorry` where not yet proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

/-- a transfer statement: a large `Z` puts `h₂`, `h₃` on arcs `(Q₂, V₂)`, `(Q₃, V₃)` -/
structure Arcs (b w₂ w₃ N₁ M : ℕ) (Q₂ V₂ Q₃ V₃ : ℕ → ℕ) : Prop where
  pos2 : ∀ T, 1 ≤ T → 1 ≤ Q₂ T
  pos3 : ∀ T, 1 ≤ T → 1 ≤ Q₃ T
  tr : ∀ (T j : ℕ) (h : ℕ × ℕ), 1 ≤ T → 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖ →
    InArc b w₂ (Q₂ T) (V₂ T) h.1 ∧ InArc b w₃ (Q₃ T) (V₃ T) h.2

/-- `p + s` for an arc `(Q, V)`: `⌈log_b 2Q²⌉ + ⌈log_b (2V + 1)⌉` -/
def psA (b Q V : ℕ) : ℕ := Nat.clog b (2 * Q ^ 2) + Nat.clog b (2 * V + 1)

structure HypL (b w₂ w₃ D K₁ K₂ T₀ : ℕ) (Q₂ V₂ Q₃ V₃ : ℕ → ℕ) (G : ℝ) (T : ℕ → ℕ)
    (Esmall : ℝ) : Prop where
  hb : 20 ≤ b
  hw2 : 2 * D ≤ w₂
  hw3 : 2 * D ≤ w₃
  hT0 : 1 ≤ T₀
  hQ2 : Q₂ T₀ ≤ b ^ K₁
  hQ3 : Q₃ T₀ ≤ b ^ K₁
  hV2 : V₂ T₀ ≤ b ^ K₂
  hV3 : V₃ T₀ ≤ b ^ K₂
  hD : K₂ + 2 ≤ D
  hLam : StabIndex b K₁ D
  hp2 : Nat.clog b (2 * Q₂ T₀ ^ 2) ≤ D
  hs2 : Nat.clog b (2 * V₂ T₀ + 1) ≤ D
  hp3 : Nat.clog b (2 * Q₃ T₀ ^ 2) ≤ D
  hs3 : Nat.clog b (2 * V₃ T₀ + 1) ≤ D
  hTmono : StrictMono T
  hT : T 0 = T₀
  hsmall : ∀ J : ℕ, ∑ j ∈ range J,
    8 * G ^ (psA b (Q₂ (T (j + 1))) (V₂ (T (j + 1))) + psA b (Q₃ (T (j + 1))) (V₃ (T (j + 1))))
      / (T j : ℝ) ≤ Esmall

noncomputable def etaL (b w D K₁ K₂ : ℕ) (ρ : ℝ) : ℝ :=
  3 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
    + 2 * ρ ^ ((w - 2 * D) / (K₁ + 2))

noncomputable def EbigL (b w₂ w₃ D K₁ K₂ T₀ : ℕ) (Q₂ V₂ Q₃ V₃ : ℕ → ℕ) (G ρ : ℝ) : ℝ :=
  4 * G ^ (psA b (Q₂ T₀) (V₂ T₀) + psA b (Q₃ T₀) (V₃ T₀)) *
    (etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ)

section compare
variable {b w₂ w₃ D K₁ K₂ T₀ N₁ M : ℕ} {Q₂ V₂ Q₃ V₃ : ℕ → ℕ} {G ρ Esmall : ℝ} {T : ℕ → ℕ}
  {f : ℕ → ℂ} {g : ℕ → ℝ}

theorem norm_FL_le (hb : 2 ≤ b) (L : Loc b f g G ρ) (w h : ℕ) :
    ‖FL b w f h‖ ≤ ∏ j ∈ range w, g (digit b j h) := sorry

theorem norm_FLM_le (hb : 2 ≤ b) (L : Loc b f g G ρ) (w D h : ℕ) :
    ‖FLM b w D f h‖ ≤ ∏ j ∈ range w, g (digit b j h) := sorry

theorem FL_split {w : ℕ} (hw : 2 * D ≤ w) (b : ℕ) (f : ℕ → ℂ) (h : ℕ) :
    FL b w f h
      = (∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D), lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)) := sorry

theorem FLM_split {w : ℕ} (hw : 2 * D ≤ w) (b : ℕ) (f : ℕ → ℂ) (h : ℕ) :
    FLM b w D f h
      = (∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D),
            (lmean b f * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))) := sorry

theorem norm_edgeL_le {w p s : ℕ} (hb : 2 ≤ b) (L : Loc b f g G ρ) (hw : 2 * D ≤ w)
    (hp : p ≤ D) (hs : s ≤ D) (h : ℕ) :
    ‖∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))‖
      ≤ (∏ i ∈ Ico (w - p) w, g (digit b i h)) * ∏ i ∈ range s, g (digit b i h) := sorry

theorem mid_boundL {w h : ℕ} (hb : 20 ≤ b) (L : Loc b f g G ρ) (hw : 2 * D ≤ w)
    (hD : K₂ + 2 ≤ D) (hLam : StabIndex b K₁ D) (r : ℚ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w) :
    ‖∏ i ∈ Ico D (w - D), lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
      - ∏ i ∈ Ico D (w - D), (lmean b f * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))‖
      ≤ etaL b w D K₁ K₂ ρ := sorry

theorem big_ratL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (j : ℕ) (h : ℕ × ℕ)
    (hZ : 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.1 : ℝ) / (b : ℝ) ^ w₂ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₂) ∧
      (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.2 : ℝ) / (b : ℝ) ^ w₃ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₃) := sorry

theorem level_massL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ) (hb : 2 ≤ b)
    (j T' : ℕ) (hT' : 1 ≤ T') :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖), ‖DeltaL b w₂ w₃ D f h‖
      ≤ 8 * G ^ (psA b (Q₂ T') (V₂ T') + psA b (Q₃ T') (V₃ T')) := sorry

theorem big_sumL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (j : ℕ) :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
      ≤ EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ := sorry

/-- the raw comparison for one character `j` (composed here from `shells_abs`, `level_massL`,
`big_sumL`) -/
theorem compareL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (j : ℕ) :
    ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ := by
  classical
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hTpos : ∀ i, 0 < T i := fun i =>
    lt_of_lt_of_le (by rw [H.hT]; exact H.hT0) (H.hTmono.monotone (Nat.zero_le i))
  have hsmall := shells_abs (range (b ^ w₂) ×ˢ range (b ^ w₃))
    (fun h => ‖DeltaL b w₂ w₃ D f h‖) (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖)
    (fun h => norm_nonneg _) T H.hTmono (by rw [H.hT]; exact H.hT0)
    (fun i => 8 * G ^ (psA b (Q₂ (T (i + 1))) (V₂ (T (i + 1)))
      + psA b (Q₃ (T (i + 1))) (V₃ (T (i + 1)))))
    (fun i => level_massL A L hb2 j (T (i + 1)) (hTpos (i + 1))) Esmall H.hsmall
  rw [H.hT] at hsmall
  have hbig := big_sumL A L H j
  calc ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
          ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        refine (norm_sum_le _ _).trans (le_of_eq ?_); simp
    _ = ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ)),
          ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
        + ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
            (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
          ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖ := by
        rw [← Finset.sum_filter_add_sum_filter_not _
          (fun h => ‖Z10 b w₂ w₃ N₁ M j h‖ < 1 / (T₀ : ℝ))]
        simp only [not_lt]
    _ ≤ Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ := add_le_add hsmall hbig

/-- the comparison for the sums over `A_b` -/
theorem chi_compareL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (S : Setup b w₂ w₃ N₁ M) :
    ‖chiL b w₂ w₃ N₁ M f - chiML b w₂ w₃ D N₁ M f‖
      ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ) := by
  have hb2 : 2 ≤ b := by have := H.hb; omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have hq : (0 : ℝ) < (b : ℝ) - 1 := by linarith
  rw [chi_subL hb2 S H.hw2 H.hw3 f]
  have hterm : ∀ j ∈ range (b - 1), ‖(M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h‖
        ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ) := by
    intro j _
    rw [norm_mul, Complex.norm_natCast]
    exact mul_le_mul_of_nonneg_left (compareL A L H j) (Nat.cast_nonneg _)
  have hnorm : ‖((b : ℂ) - 1)⁻¹‖ = ((b : ℝ) - 1)⁻¹ := by
    have h1 : ((b : ℂ) - 1) = (((b : ℝ) - 1 : ℝ) : ℂ) := by push_cast; ring
    rw [norm_inv, h1, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hq]
  rw [norm_mul, hnorm]
  have hsum := (norm_sum_le (range (b - 1)) (fun j => (M : ℂ) *
      ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
      DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h)).trans (Finset.sum_le_sum hterm)
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_sub (by omega)] at hsum
  push_cast at hsum
  calc ((b : ℝ) - 1)⁻¹ * ‖∑ j ∈ range (b - 1), (M : ℂ) *
        ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ ((b : ℝ) - 1)⁻¹ * (((b : ℝ) - 1) *
          (M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ))) :=
        mul_le_mul_of_nonneg_left hsum (inv_nonneg.2 hq.le)
    _ = M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ) := by
        field_simp

end compare

end Ladder
