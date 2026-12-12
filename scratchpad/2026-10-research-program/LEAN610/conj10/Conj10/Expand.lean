import Conj10.Basic
import Conj10.Local
import DigitSumCore.Model

/-!
# `Conj10.Expand`: transforms, `Z`, the two expansions (BLUEPRINT-10 §6.5; PROOF §2; D2.1)

Milestone T3. Everything proved (T3).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- `F̂_e(h) = ∏_{i<w} φ_θ(bⁱα)` -/
noncomputable def Flow (b w : ℕ) (θ : ℝ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))

/-- `F̂_e^m(h)`: edge positions exact, middle positions `μ φ₁` -/
noncomputable def FlowM (b w D : ℕ) (θ : ℝ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, if i ∈ Ico D (w - D) then mu θ * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
    else philow b θ ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))

/-- `Δ(h₂, h₃)` -/
noncomputable def Delta10 (b w₂ w₃ D : ℕ) (θ : ℝ) (h : ℕ × ℕ) : ℂ :=
  Flow b w₂ θ h.1 * Flow b w₃ θ h.2 - FlowM b w₂ D θ h.1 * FlowM b w₃ D θ h.2

/-- `Z_j(h₂, h₃) = E_{t<M} e(j(n² + n³)/(b − 1) + h₂n²/b^{w₂} + h₃n³/b^{w₃})`, `n = N₁ + t` -/
noncomputable def Z10 (b w₂ w₃ N₁ M j : ℕ) (h : ℕ × ℕ) : ℂ :=
  (M : ℂ)⁻¹ * ∑ t ∈ range M,
    ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1)
      + (h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂
      + (h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃)

/-- `χ(θ)·|A_b|` -/
noncomputable def chi10 (b w₂ w₃ N₁ M : ℕ) (θ : ℝ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁), ee (θ * (Scnt b w₂ w₃ N₁ t : ℝ))

/-- `χ_mod(θ)·|A_b|` -/
noncomputable def chiM10 (b w₂ w₃ D N₁ M : ℕ) (θ : ℝ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁), mu θ ^ (b - 4 * D) * ee (θ * (Sedge b w₂ w₃ D N₁ t : ℝ))

private theorem ee_zero'' : ee 0 = 1 := by simpa using ee_intCast 0

/-- `e(θ·#{i ∈ s : digit_i(N) < b/2}) = ∏_{i∈s} f_θ(digit_i(N))` -/
private theorem ee_count (s : Finset ℕ) (b N : ℕ) (θ : ℝ) :
    ee (θ * ((∑ i ∈ s, if digit b i N < b / 2 then 1 else 0 : ℕ) : ℝ))
      = ∏ i ∈ s, flow b θ (digit b i N) := by
  have h : ∀ i ∈ s, flow b θ (digit b i N)
      = ee (θ * ((if digit b i N < b / 2 then 1 else 0 : ℕ) : ℝ)) := by
    intro i _
    unfold flow
    split_ifs <;> simp [ee_zero'']
  rw [Finset.prod_congr rfl h, ← ee_sum, Nat.cast_sum, Finset.mul_sum]

theorem ee_lowc (b w N : ℕ) (θ : ℝ) :
    ee (θ * (lowc b w N : ℝ)) = ∏ i ∈ range w, flow b θ (digit b i N) := by
  unfold lowc
  exact ee_count _ _ _ _

/-- Lemma 2.1 for `F_e` -/
theorem lowc_expansion {b w N : ℕ} (hb : 2 ≤ b) (hN : N < b ^ w) (θ : ℝ) :
    ee (θ * (lowc b w N : ℝ))
      = ∑ h ∈ range (b ^ w), Flow b w θ h * ee ((h : ℝ) * N / (b : ℝ) ^ w) := by
  have hinv := digitProd_inversion hb hN (fun (_ : ℕ) (a : ℕ) => flow b θ a)
  rw [ee_lowc, hinv]
  rfl

theorem ee_lowcE {w D : ℕ} (hw : 2 * D ≤ w) (b N : ℕ) (θ : ℝ) :
    mu θ ^ (w - 2 * D) * ee (θ * (lowcE b w D N : ℝ))
      = ∏ i ∈ range w, (if i ∈ Ico D (w - D) then mu θ else flow b θ (digit b i N)) := by
  rw [Finset.prod_ite, mid_filter hw, edge_filter hw, Finset.prod_const, Nat.card_Ico,
    show w - D - D = w - 2 * D by omega]
  unfold lowcE
  rw [ee_count]

/-- Lemma 2.1 for `F_e^m` -/
theorem lowcE_expansion {b w D N : ℕ} (hb : 2 ≤ b) (hw : 2 * D ≤ w) (hN : N < b ^ w) (θ : ℝ) :
    mu θ ^ (w - 2 * D) * ee (θ * (lowcE b w D N : ℝ))
      = ∑ h ∈ range (b ^ w), FlowM b w D θ h * ee ((h : ℝ) * N / (b : ℝ) ^ w) := by
  have hinv := digitProd_inversion hb hN
    (fun (i : ℕ) (a : ℕ) => if i ∈ Ico D (w - D) then mu θ else flow b θ a)
  have hF : ∀ h : ℕ, (∏ i ∈ range w, (b : ℂ)⁻¹ * ∑ a ∈ range b,
      (if i ∈ Ico D (w - D) then mu θ else flow b θ a)
        * ee (-(a : ℝ) * ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))) = FlowM b w D θ h := by
    intro h
    unfold FlowM
    refine Finset.prod_congr rfl fun i _ => ?_
    split_ifs
    · unfold phi
      rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
      exact Finset.sum_congr rfl fun a _ => by ring
    · rfl
  rw [ee_lowcE hw, hinv]
  simp_rw [hF]

/-- the congruence as an average of additive characters -/
theorem cong_char {b : ℕ} (hb : 2 ≤ b) (N₁ t : ℕ) :
    ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1),
        ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1))
      = if Cong b N₁ t then 1 else 0 := by
  have hq : 0 < b - 1 := by omega
  have h := sum_ee_div (b - 1) hq (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℤ)
  have hc : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
  have hcC : ((b - 1 : ℕ) : ℂ) = (b : ℂ) - 1 := by rw [Nat.cast_sub (by omega)]; simp
  simp only [Int.cast_natCast, hc] at h
  rw [h]
  have hiff : (((b - 1 : ℕ) : ℤ) ∣ (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℤ)) ↔ Cong b N₁ t :=
    Int.natCast_dvd_natCast
  have hne : (b : ℂ) - 1 ≠ 0 := by
    rw [← hcC]; exact_mod_cast (by omega : b - 1 ≠ 0)
  by_cases hd : Cong b N₁ t
  · simp only [hiff, hd, ↓reduceIte, hcC]
    exact inv_mul_cancel₀ hne
  · simp only [hiff, hd, ↓reduceIte, mul_zero]

theorem norm_Z10_le_one (b w₂ w₃ N₁ M j : ℕ) (h : ℕ × ℕ) : ‖Z10 b w₂ w₃ N₁ M j h‖ ≤ 1 := by
  unfold Z10
  rcases Nat.eq_zero_or_pos M with rfl | hM
  · simp
  rw [norm_mul, norm_inv, Complex.norm_natCast]
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  rw [inv_mul_le_iff₀ hM', mul_one]
  refine (norm_sum_le _ _).trans ?_
  simp [norm_ee]

/-- §2.2–2.3 with the congruence expanded (D2) -/
theorem chi_sub10 {b w₂ w₃ D N₁ M : ℕ} (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (θ : ℝ) :
    chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ D N₁ M θ
      = ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1), (M : ℂ) *
          ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
            Delta10 b w₂ w₃ D θ h * Z10 b w₂ w₃ N₁ M j h := by
  have hM0 : (M : ℂ) ≠ 0 := by exact_mod_cast (by have := S.hM; omega : M ≠ 0)
  -- step 1: for each `t < M`, both expansions and their difference
  have key : ∀ t ∈ range M, ee (θ * (Scnt b w₂ w₃ N₁ t : ℝ))
      - mu θ ^ (b - 4 * D) * ee (θ * (Sedge b w₂ w₃ D N₁ t : ℝ))
      = ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃), Delta10 b w₂ w₃ D θ h *
          (ee ((h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂)
            * ee ((h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃)) := by
    intro t ht
    have ht' := Finset.mem_range.1 ht
    have hA : ee (θ * (Scnt b w₂ w₃ N₁ t : ℝ))
        = ee (θ * (lowc b w₂ ((N₁ + t) ^ 2) : ℝ)) * ee (θ * (lowc b w₃ ((N₁ + t) ^ 3) : ℝ)) := by
      simp only [Scnt, Nat.cast_add, mul_add, ee_add]
    have hB : mu θ ^ (b - 4 * D) * ee (θ * (Sedge b w₂ w₃ D N₁ t : ℝ))
        = (mu θ ^ (w₂ - 2 * D) * ee (θ * (lowcE b w₂ D ((N₁ + t) ^ 2) : ℝ)))
          * (mu θ ^ (w₃ - 2 * D) * ee (θ * (lowcE b w₃ D ((N₁ + t) ^ 3) : ℝ))) := by
      rw [show b - 4 * D = (w₂ - 2 * D) + (w₃ - 2 * D) by have := S.hw; omega, pow_add]
      simp only [Sedge, Nat.cast_add, mul_add, ee_add]
      ring
    rw [hA, hB, lowc_expansion hb (S.r2 t ht') θ, lowc_expansion hb (S.r3 t ht') θ,
      lowcE_expansion hb h2 (S.r2 t ht') θ, lowcE_expansion hb h3 (S.r3 t ht') θ,
      Finset.sum_mul_sum, Finset.sum_mul_sum, ← Finset.sum_sub_distrib, Finset.sum_product]
    refine Finset.sum_congr rfl fun h₁ _ => ?_
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun h₂ _ => ?_
    simp only [Delta10]
    ring
  -- step 2: the indicator of the congruence by `cong_char`
  have step : ∀ t ∈ range M, (if Cong b N₁ t then ee (θ * (Scnt b w₂ w₃ N₁ t : ℝ))
      - mu θ ^ (b - 4 * D) * ee (θ * (Sedge b w₂ w₃ D N₁ t : ℝ)) else 0)
      = ∑ j ∈ range (b - 1), ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
          ((b : ℂ) - 1)⁻¹ * (Delta10 b w₂ w₃ D θ h *
            ee ((j : ℝ) * (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) / ((b : ℝ) - 1)
              + (h.1 : ℝ) * (((N₁ + t) ^ 2 : ℕ) : ℝ) / (b : ℝ) ^ w₂
              + (h.2 : ℝ) * (((N₁ + t) ^ 3 : ℕ) : ℝ) / (b : ℝ) ^ w₃)) := by
    intro t ht
    rw [← mul_one (ee (θ * (Scnt b w₂ w₃ N₁ t : ℝ))
      - mu θ ^ (b - 4 * D) * ee (θ * (Sedge b w₂ w₃ D N₁ t : ℝ))), ← mul_zero (ee (θ * (Scnt b w₂ w₃ N₁ t : ℝ))
      - mu θ ^ (b - 4 * D) * ee (θ * (Sedge b w₂ w₃ D N₁ t : ℝ))), ← mul_ite, ← cong_char hb N₁ t,
      key t ht, mul_comm, mul_assoc, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [ee_add, ee_add]
    ring
  unfold chi10 chiM10
  rw [← Finset.sum_sub_distrib, Finset.sum_filter, Finset.sum_congr rfl step, Finset.sum_comm,
    Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_comm, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun h _ => ?_
  unfold Z10
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [mul_left_comm _ ((M : ℂ)⁻¹), mul_inv_cancel_left₀ hM0]

end Conj10
