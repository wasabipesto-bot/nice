import Ladder.Loc
import Conj10.Expand

/-!
# Ladder.ExpandL: the expansion for an arbitrary digit function (J2)

Skeleton S0 (BLUEPRINT-L §2.2, §6); milestone M2: every statement proved.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10

namespace Ladder

noncomputable def FL (b w : ℕ) (f : ℕ → ℂ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))

noncomputable def FLM (b w D : ℕ) (f : ℕ → ℂ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, if i ∈ Ico D (w - D)
    then lmean b f * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
    else lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))

noncomputable def DeltaL (b w₂ w₃ D : ℕ) (f : ℕ → ℂ) (h : ℕ × ℕ) : ℂ :=
  FL b w₂ f h.1 * FL b w₃ f h.2 - FLM b w₂ D f h.1 * FLM b w₃ D f h.2

/-- the product of `f` over the `w` lowest digits -/
noncomputable def pdig (b w : ℕ) (f : ℕ → ℂ) (N : ℕ) : ℂ := ∏ i ∈ range w, f (digit b i N)

/-- the same over the edge positions -/
noncomputable def pdigE (b w D : ℕ) (f : ℕ → ℂ) (N : ℕ) : ℂ :=
  ∏ i ∈ range D ∪ Ico (w - D) w, f (digit b i N)

noncomputable def chiL (b w₂ w₃ N₁ M : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁),
    pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)

noncomputable def chiML (b w₂ w₃ D N₁ M : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁), lmean b f ^ (b - 4 * D) *
    (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3))

theorem pdig_expansion {b w N : ℕ} (hb : 2 ≤ b) (hN : N < b ^ w) (f : ℕ → ℂ) :
    pdig b w f N = ∑ h ∈ range (b ^ w), FL b w f h * ee ((h : ℝ) * N / (b : ℝ) ^ w) := by
  have hinv := digitProd_inversion hb hN (fun (_ : ℕ) (a : ℕ) => f a)
  unfold pdig
  rw [hinv]
  rfl

theorem pdigE_mid {w D : ℕ} (hw : 2 * D ≤ w) (b : ℕ) (f : ℕ → ℂ) (N : ℕ) :
    lmean b f ^ (w - 2 * D) * pdigE b w D f N
      = ∏ i ∈ range w, (if i ∈ Ico D (w - D) then lmean b f else f (digit b i N)) := by
  rw [Finset.prod_ite, mid_filter hw, edge_filter hw, Finset.prod_const, Nat.card_Ico,
    show w - D - D = w - 2 * D by omega]
  rfl

theorem pdigE_expansion {b w D N : ℕ} (hb : 2 ≤ b) (hw : 2 * D ≤ w) (hN : N < b ^ w)
    (f : ℕ → ℂ) :
    lmean b f ^ (w - 2 * D) * pdigE b w D f N
      = ∑ h ∈ range (b ^ w), FLM b w D f h * ee ((h : ℝ) * N / (b : ℝ) ^ w) := by
  have hinv := digitProd_inversion hb hN
    (fun (i : ℕ) (a : ℕ) => if i ∈ Ico D (w - D) then lmean b f else f a)
  have hF : ∀ h : ℕ, (∏ i ∈ range w, (b : ℂ)⁻¹ * ∑ a ∈ range b,
      (if i ∈ Ico D (w - D) then lmean b f else f a)
        * ee (-(a : ℝ) * ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))) = FLM b w D f h := by
    intro h
    unfold FLM
    refine Finset.prod_congr rfl fun i _ => ?_
    split_ifs
    · unfold phi
      rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
      exact Finset.sum_congr rfl fun a _ => by ring
    · rfl
  rw [pdigE_mid hw, hinv]
  simp_rw [hF]

theorem chi_subL {b w₂ w₃ D N₁ M : ℕ} (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (f : ℕ → ℂ) :
    chiL b w₂ w₃ N₁ M f - chiML b w₂ w₃ D N₁ M f
      = ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1), (M : ℂ) *
          ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
            DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h := by
  have hM0 : (M : ℂ) ≠ 0 := by exact_mod_cast (by have := S.hM; omega : M ≠ 0)
  -- step 1: for each `t < M`, both expansions and their difference
  have key : ∀ t ∈ range M, pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)
      - lmean b f ^ (b - 4 * D) *
          (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3))
      = ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), DeltaL b w₂ w₃ D f h *
          (ee ((h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂)
            * ee ((h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃)) := by
    intro t ht
    have ht' := Finset.mem_range.1 ht
    have hB : lmean b f ^ (b - 4 * D) *
          (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3))
        = (lmean b f ^ (w₂ - 2 * D) * pdigE b w₂ D f ((N₁ + t) ^ 2))
          * (lmean b f ^ (w₃ - 2 * D) * pdigE b w₃ D f ((N₁ + t) ^ 3)) := by
      rw [show b - 4 * D = (w₂ - 2 * D) + (w₃ - 2 * D) by have := S.hw; omega, pow_add]
      ring
    rw [hB, pdig_expansion hb (S.r2 t ht') f, pdig_expansion hb (S.r3 t ht') f,
      pdigE_expansion hb h2 (S.r2 t ht') f, pdigE_expansion hb h3 (S.r3 t ht') f,
      Finset.sum_mul_sum, Finset.sum_mul_sum, ← Finset.sum_sub_distrib, Finset.sum_product]
    refine Finset.sum_congr rfl fun h₁ _ => ?_
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun h₂ _ => ?_
    simp only [DeltaL]
    ring
  -- step 2: the indicator of the congruence by `cong_char`
  have step : ∀ t ∈ range M, (if Cong b N₁ t then
      pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)
      - lmean b f ^ (b - 4 * D) *
          (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3)) else 0)
      = ∑ j ∈ range (b - 1), ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
          ((b : ℂ) - 1)⁻¹ * (DeltaL b w₂ w₃ D f h *
            ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1)
              + (h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂
              + (h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃)) := by
    intro t ht
    generalize hX : pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)
      - lmean b f ^ (b - 4 * D) *
          (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3)) = X
    have hk := key t ht
    rw [hX] at hk
    rw [← mul_one X, ← mul_zero X, ← mul_ite, ← cong_char hb N₁ t,
      hk, mul_comm, mul_assoc, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [ee_add, ee_add]
    ring
  unfold chiL chiML
  rw [← Finset.sum_sub_distrib, Finset.sum_filter, Finset.sum_congr rfl step, Finset.sum_comm,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_comm, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun h _ => ?_
  unfold Z10
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [mul_left_comm _ ((M : ℂ)⁻¹), mul_inv_cancel_left₀ hM0]

end Ladder
