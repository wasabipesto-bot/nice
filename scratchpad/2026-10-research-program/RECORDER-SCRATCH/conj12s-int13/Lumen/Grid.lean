import Block
import Compare

/- Contributor: Lumen, model GPT-6. The exact grid for the cubic phase. -/
namespace Lumen.FiniteSquare
open F12S Lumen.Address WeylTop
noncomputable section

def grid (m x : ℕ) (Y k : ℤ) : ℤ :=
  2*((m : ℤ)+1)*(x : ℤ)^3*C70.poly m k - (m : ℤ)^3*(2*Y+1)

def size (m : ℕ) : ℕ := 2*(m+1)*m^3

def subsize (m : ℕ) : ℕ := 2*(m+1)*m^2

theorem tri (k : ℤ) :
    ((k*(k-1)/2 : ℤ) : ℝ) = (k : ℝ)*(k-1)/2 := by
  obtain ⟨v,hv⟩ := Int.even_mul_pred_self k
  rw [show k*(k-1)/2 = v by rw [hv]; omega]
  have ht : (k : ℝ)*(k-1) = (v : ℝ)+v := by exact_mod_cast hv
  linarith

theorem grid_eq {m : ℕ} (hm : 0 < m) (x : ℕ) (Y k : ℤ) :
    (grid m x Y k : ℝ) / size m =
      phase m x k / m - (2*(Y : ℝ)+1)/(2*((m : ℝ)+1)) := by
  unfold phase grid size C70.poly
  push_cast
  rw [tri]
  field_simp

theorem poly_eq {m : ℕ} (hm : 0 < m) (x : ℕ) (Y k : ℤ) :
    (grid m x Y k : ℝ) / size m =
      Fejer.phase ((x : ℝ)^3/m) ((x : ℝ)^3/(m : ℝ)^2)
        ((x : ℝ)^3/(m : ℝ)^3 - (2*(Y : ℝ)+1)/(2*((m : ℝ)+1))) k := by
  rw [grid_eq hm]
  unfold phase Fejer.phase
  field_simp
  ring

theorem step {m : ℕ} (hm : 0 < m) (x : ℕ) (Y k : ℤ) (h : ℕ) :
    ∃ q : ℤ, ((grid m x Y (k+h) : ℝ) - grid m x Y k)/subsize m =
      h * ((x : ℝ)^3/m) + (q : ℝ) := by
  refine ⟨(x : ℤ)^3*((k+h)*(k+h-1)/2 - k*(k-1)/2), ?_⟩
  unfold grid subsize C70.poly
  push_cast
  field_simp
  ring

theorem cube_distance {m x : ℕ} (hm : 0 < m) (hb : 20 ≤ t0 m x) :
    20 ≤ m * distInt ((x : ℝ)^3/m) := by
  let a := round ((x : ℝ)^3/m)
  have he : 20 ≤ |(x : ℤ)^3 - (m : ℤ)*a| := by
    have hs := Nat.mod_add_div (x^3) m
    have hs' : ((x^3 % m : ℕ) : ℤ) + m*((x^3/m : ℕ) : ℤ) = (x : ℤ)^3 := by
      exact_mod_cast hs
    unfold t0 at hb
    rcases le_or_gt a ((x^3/m : ℕ) : ℤ) with h|h
    · have hc := mul_le_mul_of_nonneg_left h (Int.natCast_nonneg m)
      exact le_trans (by omega) (le_abs_self _)
    · have h' : ((x^3/m : ℕ) : ℤ) + 1 ≤ a := by omega
      have hc := mul_le_mul_of_nonneg_left h' (Int.natCast_nonneg m)
      rw [mul_add, mul_one] at hc
      exact le_trans (by omega) (neg_le_abs _)
  have he' : 20 ≤ |(x : ℝ)^3 - (m : ℝ)*a| := by exact_mod_cast he
  unfold distInt
  conv_rhs => lhs; rw [← show |(m : ℝ)| = m from abs_of_nonneg (Nat.cast_nonneg _)]
  rw [← abs_mul, mul_sub, mul_div_cancel₀ _ (by positivity : (m : ℝ) ≠ 0)]
  exact he'

theorem hit {m : ℕ} (hm : 0 < m) (x : ℕ) (Y k d i j : ℤ)
    (hj : j ∈ seg (m^3))
    (h : (size m : ℤ) ∣ grid m x Y k - 2*((m^3 : ℕ) : ℤ)*d*i - j) :
    digit m (phase m x k / m) = (Y+d*i) % ((m : ℤ)+1) := by
  obtain ⟨q,hq⟩ := h
  have hq' : (grid m x Y k : ℝ) - 2*(m : ℝ)^3*d*i - j = (size m : ℝ)*q := by
    exact_mod_cast hq
  have hE : ((m : ℝ)+1)*(phase m x k / m) =
      ((Y+d*i+((m : ℤ)+1)*q : ℤ) : ℝ) + 1/2 + (j : ℝ)/(2*(m : ℝ)^3) := by
    have he := grid_eq hm x Y k
    unfold size at he hq'
    push_cast at he hq' ⊢
    field_simp at he ⊢
    linear_combination hq' - he
  have hj' : |(j : ℝ)| < (m : ℝ)^3 := by exact_mod_cast (seg_iff.mp hj)
  have hu : |(j : ℝ)/(2*(m : ℝ)^3)| < 1/2 := by
    rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2*(m : ℝ)^3),
      div_lt_iff₀ (by positivity)]
    linarith
  rw [abs_lt] at hu
  rw [digit_mod, hE, Int.floor_eq_iff.mpr (show
    ((Y+d*i+((m : ℤ)+1)*q : ℤ) : ℝ) ≤ ((Y+d*i+((m : ℤ)+1)*q : ℤ) : ℝ) + 1/2 +
      (j : ℝ)/(2*(m : ℝ)^3) ∧ _ from ⟨by linarith, by linarith⟩),
    Int.add_mul_emod_self_left]


theorem miss {m x : ℕ} {Y k d : ℤ} (hm : 0 < m)
    (h : ∀ i : ℤ, |i| < (width m : ℤ) →
      digit m (phase m x k / m) ≠ (Y+d*i) % ((m : ℤ)+1)) :
    G (size m) (width m) (m^3) (2*((m^3 : ℕ) : ℤ)*d) (grid m x Y k) = 0 := by
  apply Finset.sum_eq_zero
  intro i hi
  rw [Finset.sum_eq_zero, mul_zero]
  intro j hj
  split
  · rename_i hv
    exact (h i (seg_iff.mp hi) (hit hm x Y k d i j hj hv)).elim
  · rfl

#print axioms hit
#print axioms cube_distance
#print axioms poly_eq
#print axioms step
end
end Lumen.FiniteSquare
