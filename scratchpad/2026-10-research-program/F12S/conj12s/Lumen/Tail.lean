import LemmaC
import WeylTop.VanDerCorput

/- Contributor: Lumen, model GPT-6. Spectral tails from finite translations. -/
namespace Lumen.FiniteSquare
open Finset WeylTop

noncomputable def loss (α : ℝ) (j : ℕ) : ℝ := 1 - (ee (α*j)).re

theorem loss_nonneg (α : ℝ) (j : ℕ) : 0 ≤ loss α j := by
  exact sub_nonneg.mpr ((Complex.re_le_norm _).trans_eq (norm_ee _))

theorem box (α : ℝ) (H : ℕ) (h : 1 ≤ (H : ℝ)*distInt α) :
    (H : ℝ)/2 ≤ ∑ j ∈ range H, loss α j := by
  have hd := distInt_nonneg α
  have hp : 0 < distInt α := lt_of_le_of_ne hd (by intro e; rw [← e] at h; linarith)
  have he := linear_sum_bound 0 α H
  simp only [zero_add] at he
  have hn : ‖∑ j ∈ range H, ee (α*j)‖ ≤ (H : ℝ)/2 := by
    apply (mul_le_mul_iff_left₀ hp).mp
    linarith
  have hr := (Complex.re_le_norm _).trans hn
  rw [Complex.re_sum] at hr
  simp only [loss, sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, mul_one]
  linarith

variable {ι : Type*} (s : Finset ι) (w α : ι → ℝ) (m : ℕ)

def TranslationBound : Prop :=
  ∀ j : ℕ, (∑ i ∈ s, w i * loss (α i) j) ≤ 61*(j : ℝ)/m

theorem tail (hm : 0 < m) (hw : ∀ i ∈ s, 0 ≤ w i)
    (ht : TranslationBound s w α m) (B : ℝ) (hb : 0 < B) :
    (∑ i ∈ s with B ≤ m * distInt (α i), w i) ≤ 61/B := by
  let H := ⌈(m : ℝ)/B⌉₊
  have hm' : (0 : ℝ) < m := by positivity
  have hp : 0 < H := Nat.ceil_pos.mpr (by positivity)
  have hp' : (0 : ℝ) < H := by positivity
  have high : (H : ℝ) - 1 < m/B := by
    have : (H : ℝ) < (m : ℝ)/B+1 := Nat.ceil_lt_add_one (by positivity)
    linarith
  have low : (m : ℝ) ≤ H*B := (div_le_iff₀ hb).mp (Nat.le_ceil _)
  have hsum : (∑ j ∈ range H, (j : ℝ))*2 = (H : ℝ)*((H : ℝ)-1) := by
    have h := congrArg (Nat.cast : ℕ → ℝ) (sum_range_id_mul_two H)
    rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_sub hp] at h
    push_cast at h
    exact h
  apply (mul_le_mul_iff_left₀ (show 0 < (H : ℝ)/2 by positivity)).mp
  calc
    _ ≤ ∑ i ∈ s, w i * ∑ j ∈ range H, loss (α i) j := by
      rw [sum_mul, sum_filter]
      refine sum_le_sum fun i hi => ?_
      split
      · rename_i hn
        have h := mul_le_mul_of_nonneg_right low (distInt_nonneg (α i))
        exact mul_le_mul_of_nonneg_left (box _ _ ((mul_le_mul_iff_left₀ hb).mp
          (by linarith))) (hw i hi)
      · exact mul_nonneg (hw i hi) (sum_nonneg fun j _ => loss_nonneg _ _)
    _ = ∑ j ∈ range H, ∑ i ∈ s, w i * loss (α i) j := by
      simp_rw [mul_sum]
      rw [sum_comm]
    _ ≤ ∑ j ∈ range H, 61*(j : ℝ)/m := sum_le_sum fun j _ => ht j
    _ = (61/2)*H*((H : ℝ)-1)/m := by
      simp_rw [div_eq_mul_inv]
      rw [← sum_mul, ← mul_sum]
      linear_combination (61/2 * (m : ℝ)⁻¹) * hsum
    _ ≤ _ := by
      rw [div_le_iff₀ hm']
      have hl := (lt_div_iff₀ hb).mp high
      field_simp
      nlinarith

#print axioms tail
end Lumen.FiniteSquare
