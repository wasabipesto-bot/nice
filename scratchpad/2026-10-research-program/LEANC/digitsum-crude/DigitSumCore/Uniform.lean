import DigitSumCore.Fourier
import DigitSumCore.Phi

/-!
# Sums of uniform digits `U_N` (BLUEPRINT §2.5, §3.9; PROOF §0.1, A3)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `U_N(x)`: the probability that `N` independent uniform digits sum to `x` -/
noncomputable def U (b N : ℕ) (x : ℤ) : ℝ :=
  ((univ.filter fun f : Fin N → Fin b => (∑ i, ((f i : ℕ) : ℤ)) = x).card : ℝ) / (b : ℝ) ^ N

theorem U_nonneg (b N : ℕ) (x : ℤ) : 0 ≤ U b N x := by
  unfold U; positivity

theorem U_zero (b : ℕ) (x : ℤ) : U b 0 x = if x = 0 then 1 else 0 := by
  unfold U
  by_cases hx : x = 0
  · subst hx; simp
  · simp [hx, Ne.symm hx]

/-- the digit sum of `f : Fin N → Fin b` lies in `[0, N(b − 1)]` -/
theorem sum_fin_mem_Icc {b N : ℕ} (f : Fin N → Fin b) :
    (∑ i, ((f i : ℕ) : ℤ)) ∈ Icc 0 (N * ((b : ℤ) - 1)) := by
  rw [Finset.mem_Icc]
  constructor
  · exact Finset.sum_nonneg fun i _ => by positivity
  · calc (∑ i, ((f i : ℕ) : ℤ)) ≤ ∑ _i : Fin N, ((b : ℤ) - 1) :=
          Finset.sum_le_sum fun i _ => by have := (f i).isLt; omega
      _ = N * ((b : ℤ) - 1) := by simp; ring

/-- the counting identity behind `sum_U_mul` -/
theorem sum_card_smul {R : Type*} [AddCommMonoid R] {b N : ℕ} (S : Finset ℤ)
    (hS : Icc 0 (N * ((b : ℤ) - 1)) ⊆ S) (F : ℤ → R) :
    ∑ x ∈ S, (univ.filter fun f : Fin N → Fin b => (∑ i, ((f i : ℕ) : ℤ)) = x).card • F x
      = ∑ f : Fin N → Fin b, F (∑ i, ((f i : ℕ) : ℤ)) := by
  rw [← Finset.sum_fiberwise_of_maps_to' (s := (univ : Finset (Fin N → Fin b))) (t := S)
    (fun f _ => hS (sum_fin_mem_Icc f)) F]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_const]

theorem U_succ (b N : ℕ) (hb : 0 < b) (x : ℤ) :
    U b (N + 1) x = (b : ℝ)⁻¹ * ∑ a ∈ range b, U b N (x - a) := by
  have key : ((univ.filter fun f : Fin (N + 1) → Fin b => (∑ i, ((f i : ℕ) : ℤ)) = x).card : ℝ)
      = ∑ a : Fin b, ((univ.filter fun f : Fin N → Fin b =>
          (∑ i, ((f i : ℕ) : ℤ)) = x - (a : ℕ)).card : ℝ) := by
    simp_rw [Finset.card_filter, Nat.cast_sum]
    rw [← Equiv.sum_comp (Fin.consEquiv fun _ => Fin b), Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun g _ => ?_
    simp [Fin.consEquiv, Fin.sum_univ_succ, eq_sub_iff_add_eq, add_comm]
  have hb' : (b : ℝ) ≠ 0 := by positivity
  unfold U
  rw [key, Finset.sum_range (fun a => _ / (b : ℝ) ^ N), ← Finset.sum_div, pow_succ]
  field_simp

theorem U_support {b N : ℕ} {x : ℤ} (h : U b N x ≠ 0) : 0 ≤ x ∧ x ≤ N * ((b : ℤ) - 1) := by
  unfold U at h
  have hc : (univ.filter fun f : Fin N → Fin b => (∑ i, ((f i : ℕ) : ℤ)) = x).Nonempty := by
    rw [Finset.nonempty_iff_ne_empty]
    intro he
    rw [he] at h
    simp at h
  obtain ⟨f, hf⟩ := hc
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hf
  subst hf
  exact Finset.mem_Icc.1 (sum_fin_mem_Icc f)

/-- the change of variables (real weights) -/
theorem sum_U_mul {b N : ℕ} (hb : 0 < b) (S : Finset ℤ) (hS : Icc 0 (N * ((b : ℤ) - 1)) ⊆ S)
    (F : ℤ → ℝ) :
    ∑ x ∈ S, U b N x * F x = ((b : ℝ) ^ N)⁻¹ * ∑ f : Fin N → Fin b, F (∑ i, ((f i : ℕ) : ℤ)) := by
  rw [← sum_card_smul S hS F, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  unfold U
  rw [nsmul_eq_mul]
  ring

/-- the change of variables (complex weights) -/
theorem sum_U_mul' {b N : ℕ} (hb : 0 < b) (S : Finset ℤ) (hS : Icc 0 (N * ((b : ℤ) - 1)) ⊆ S)
    (F : ℤ → ℂ) :
    ∑ x ∈ S, (U b N x : ℂ) * F x
      = ((b : ℂ) ^ N)⁻¹ * ∑ f : Fin N → Fin b, F (∑ i, ((f i : ℕ) : ℤ)) := by
  rw [← sum_card_smul S hS F, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  unfold U
  rw [nsmul_eq_mul]
  push_cast
  ring

theorem sum_U {b : ℕ} (hb : 0 < b) (N : ℕ) : ∑ x ∈ Icc 0 (N * ((b : ℤ) - 1)), U b N x = 1 := by
  have h := sum_U_mul hb (Icc 0 (N * ((b : ℤ) - 1))) subset_rfl (fun _ => 1)
  simp only [mul_one, Finset.sum_const, Finset.card_univ, Fintype.card_fun, Fintype.card_fin,
    nsmul_eq_mul] at h
  rw [h]
  have : (b : ℝ) ^ N ≠ 0 := by positivity
  push_cast
  exact inv_mul_cancel₀ this

/-- `e` of a finite sum -/
theorem ee_sum {ι : Type*} (s : Finset ι) (g : ι → ℝ) :
    ee (∑ i ∈ s, g i) = ∏ i ∈ s, ee (g i) := by
  unfold ee
  push_cast
  rw [Finset.mul_sum, Complex.exp_sum]

/-- the characteristic function of `U_N` -/
theorem U_char {b : ℕ} (hb : 0 < b) (N : ℕ) (y : ℝ) :
    (phi b (-y)) ^ N = ∑ x ∈ Icc 0 (N * ((b : ℤ) - 1)), (U b N x : ℂ) * ee (y * x) := by
  rw [sum_U_mul' hb _ subset_rfl (fun x => ee (y * x))]
  have h1 : phi b (-y) = (b : ℂ)⁻¹ * ∑ a : Fin b, ee (y * ((((a : ℕ) : ℤ)) : ℝ)) := by
    unfold phi
    congr 1
    rw [Finset.sum_range]
    refine Finset.sum_congr rfl fun a _ => ?_
    congr 1
    push_cast
    ring
  rw [h1, mul_pow, inv_pow]
  congr 1
  rw [← Fin.prod_const, Fintype.prod_sum]
  refine Finset.sum_congr rfl fun f _ => ?_
  rw [← ee_sum]
  congr 1
  push_cast
  rw [Finset.mul_sum]

/-- the count behind `U_conv` -/
theorem card_append {b N₁ N₂ : ℕ} (x : ℤ) :
    ((univ.filter fun g : Fin (N₁ + N₂) → Fin b => (∑ i, ((g i : ℕ) : ℤ)) = x).card : ℝ)
      = ∑ f : Fin N₁ → Fin b, ((univ.filter fun g : Fin N₂ → Fin b =>
          (∑ i, ((g i : ℕ) : ℤ)) = x - ∑ i, ((f i : ℕ) : ℤ)).card : ℝ) := by
  simp_rw [Finset.card_filter, Nat.cast_sum]
  rw [← Equiv.sum_comp (Fin.appendEquiv N₁ N₂), Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun f _ => Finset.sum_congr rfl fun g _ => ?_
  simp only [Fin.appendEquiv_apply, Fin.sum_univ_add, Fin.append_left, Fin.append_right]
  congr 2
  apply propext
  constructor <;> intro h <;> linarith

theorem U_conv {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (x : ℤ) :
    U b (N₁ + N₂) x = ∑ v ∈ Icc 0 (N₁ * ((b : ℤ) - 1)), U b N₁ v * U b N₂ (x - v) := by
  rw [sum_U_mul hb _ subset_rfl (fun v => U b N₂ (x - v))]
  unfold U
  rw [card_append, ← Finset.sum_div, pow_add]
  have : (b : ℝ) ≠ 0 := by positivity
  field_simp

end DigitSum
