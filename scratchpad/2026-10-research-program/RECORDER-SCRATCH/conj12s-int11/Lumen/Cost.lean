import Tail

/- Contributor: Lumen, model GPT-6. Finite summation of the Lemma C cost. -/
namespace Lumen.FiniteSquare
open Finset WeylTop Lumen.Fejer

noncomputable def extra (m : ℕ) (x : ℝ) : ℝ :=
  ∑ j ∈ range m, if ((j : ℝ)+18)^2 ≤ x then (1 : ℝ) else 0

theorem extra_nonneg (m : ℕ) (x : ℝ) : 0 ≤ extra m x :=
  sum_nonneg fun _ _ => by split <;> norm_num

theorem root_cost (m : ℕ) (x : ℝ) (hx : x ≤ ((m : ℝ)+18)^2) :
    Real.sqrt x ≤ 18 + extra m x := by
  unfold extra
  induction m with
  | zero => simpa using (Real.sqrt_le_iff.mpr ⟨by norm_num,
      show x ≤ (18:ℝ)^2 by simpa using hx⟩)
  | succ m ih =>
    rw [sum_range_succ]
    split
    · rename_i h
      have he : (∑ j ∈ range m, if ((j : ℝ)+18)^2 ≤ x then (1 : ℝ) else 0) =
          (m : ℝ) := by
        calc
          _ = ∑ _j ∈ range m, (1 : ℝ) := by
            apply sum_congr rfl
            intro i hi
            rw [ite_eq_left (le_trans (by gcongr; exact (mem_range.mp hi).le) h)]
          _ = _ := by simp
      rw [he]
      apply Real.sqrt_le_iff.mpr
      push_cast at hx
      exact ⟨by positivity, by linarith⟩
    · rename_i h
      rw [add_zero]
      exact ih (le_of_not_ge h)

theorem total_extra {ι : Type*} (s : Finset ι) (w α : ι → ℝ) (m : ℕ)
    (hm : 0 < m) (hw : ∀ i ∈ s, 0 ≤ w i) (ht : TranslationBound s w α m) :
    (∑ i ∈ s, w i * extra m (m * distInt (α i))) ≤ 61/17 := by
  let f := fun j : ℕ => 61/((j : ℝ)+17)
  unfold extra
  simp_rw [mul_sum, mul_ite, mul_one, mul_zero]
  rw [sum_comm]
  calc
    _ ≤ ∑ j ∈ range m, (f j - f (j+1)) := by
      apply sum_le_sum
      intro j _
      rw [← sum_filter]
      apply (tail s w α m hm hw ht _ (by positivity)).trans
      unfold f
      push_cast
      field_simp
      nlinarith
    _ ≤ _ := by
      rw [sum_range_sub']
      unfold f
      simp only [Nat.cast_zero, zero_add]
      exact sub_le_self _ (by positivity)

theorem price {m r T : ℕ} (hm : 16000000 ≤ m) (hr : 0 < r) (hrm : r ≤ m)
    (hT : m ≤ 20*T+80) (x : ℝ) (hx : x ≤ m) (hxr : (m : ℝ) ≤ x*r) :
    rho T r ≤ 5001/1000000 + extra m x / 4000 := by
  have h₁ : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have h₂ : (m : ℝ) ≤ 20*(T : ℝ)+80 := by exact_mod_cast hT
  have ht : (0 : ℝ) < T := by linarith
  have h₃ := extra_nonneg m x
  have h₄ : 0 < (r : ℝ) := by positivity
  unfold rho
  split
  · have hle := Real.sqrt_le_sqrt (show (r : ℝ) ≤ m by exact_mod_cast hrm)
    have hsq := Real.sq_sqrt (by positivity : 0 ≤ (m : ℝ))
    have hmin : 4000 ≤ Real.sqrt m := by
      nlinarith [Real.sqrt_nonneg (m : ℝ)]
    apply le_trans _ (le_add_of_nonneg_right (div_nonneg h₃ (by norm_num : (0:ℝ) ≤ 4000)))
    rw [div_le_iff₀ ht]
    nlinarith
  · rename_i h
    have hrT : (r : ℝ) ≤ T := by exact_mod_cast le_of_not_ge h
    have hs : (894 : ℝ) ≤ Real.sqrt T := by
      nlinarith [Real.sqrt_nonneg (T : ℝ), Real.sq_sqrt ht.le]
    have ht' := Real.sq_sqrt ht.le
    have hb : r * Real.sqrt r / (4 * (T : ℝ)^2) ≤ 1/(4*894) := by
      have hu : (r : ℝ) * Real.sqrt r ≤ T * Real.sqrt T := by gcongr
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]
      have hu' := mul_le_mul_of_nonneg_left hs (show 0 ≤ (T : ℝ) * Real.sqrt T by positivity)
      nlinarith [show (T : ℝ) * Real.sqrt T * Real.sqrt T = (T : ℝ)^2 by
        rw [mul_assoc, ← sq, ht']; ring]
    have hroot : 4000 ≤ Real.sqrt x * Real.sqrt r := by
      rw [← Real.sqrt_mul' _ h₄.le]
      apply Real.le_sqrt_of_sq_le
      linarith
    have hx' : Real.sqrt x ≤ 18 + extra m x := root_cost m x (by nlinarith)
    have ha : 1/Real.sqrt r ≤ (18 + extra m x)/4000 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith [mul_le_mul_of_nonneg_right hx' (Real.sqrt_nonneg (r : ℝ))]
    linarith


theorem off_row {ι : Type*} (s : Finset ι) (w α : ι → ℝ) (r : ι → ℕ) (m T : ℕ)
    (hm : 16000000 ≤ m) (hT : m ≤ 20*T+80)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hs : ∑ i ∈ s, w i ≤ 1)
    (ht : TranslationBound s w α m)
    (hr : ∀ i ∈ s, 0 < r i ∧ r i ≤ m ∧ 1 ≤ distInt (α i) * r i) :
    (∑ i ∈ s, w i * rho T (r i)) < 59/10000 := by
  let e := fun i => extra m (m * distInt (α i))
  have he : (∑ i ∈ s, w i * e i) ≤ 61/17 := total_extra s w α m (by omega) hw ht
  calc
    _ ≤ ∑ i ∈ s, (w i * (5001/1000000) + (w i * e i) * (1/4000)) := by
      refine sum_le_sum fun i hi => ?_
      obtain ⟨hp,hl,hq⟩ := hr i hi
      have ha : (m : ℝ)*distInt (α i) ≤ m := by
        nlinarith [distInt_le_half (α i)]
      have hb : (m : ℝ) ≤ m * distInt (α i) * (r i : ℝ) := by
        rw [mul_assoc]
        exact le_mul_of_one_le_right (by positivity) hq
      exact (mul_le_mul_of_nonneg_left (price hm hp hl hT _ ha hb) (hw i hi)).trans_eq
        (by unfold e; ring)
    _ < _ := by
      rw [sum_add_distrib, ← sum_mul, ← sum_mul]
      linarith

#print axioms total_extra
#print axioms price
#print axioms off_row
end Lumen.FiniteSquare
