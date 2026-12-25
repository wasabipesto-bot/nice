import Kernel

/- Contributor: Lumen, model GPT-6. Spatial estimates for the finite cyclic test. -/
namespace Lumen.FiniteSquare
open Finset WeylTop
noncomputable section

def inner (N K : ℕ) (v : ℤ) := ∑ j ∈ seg K, if (N : ℤ) ∣ v-j then B K j else 0

theorem inner_nn (N K : ℕ) (v : ℤ) : 0 ≤ inner N K v := by
  apply sum_nonneg
  intro i hi
  split
  · exact B_nonneg hi
  · exact le_rfl

theorem inner_lead {N K : ℕ} (hk' : 0 < K) (v j : ℤ) (h : (N : ℤ) ∣ v-j) :
    1 - |(j : ℝ)|/K ≤ inner N K v := by
  by_cases hj : j ∈ seg K
  · have hi : (if (N : ℤ) ∣ v-j then B K j else 0) ≤ inner N K v :=
      single_le_sum (f := fun i => if (N : ℤ) ∣ v-i then B K i else 0)
        (fun i hi => by split; exact B_nonneg hi; exact le_rfl) hj
    rw [ite_eq_left h, B, sub_div, div_self (by positivity : (K : ℝ) ≠ 0)] at hi
    exact hi
  · apply le_trans _ (inner_nn N K v)
    rw [seg_iff, not_lt] at hj
    exact sub_nonpos.mpr ((one_le_div (by positivity : (0 : ℝ) < K)).mpr
      (by exact_mod_cast hj))

theorem inner_dist {N K : ℕ} (hn : 0 < N) (hk : 0 < K) (v : ℤ) :
    1 - (N : ℝ)/K * distInt ((v : ℝ)/N) ≤ inner N K v := by
  let i := round ((v : ℝ)/N)
  have hi : (N : ℤ) ∣ v-(v-N*i) := ⟨i, by ring⟩
  apply le_trans _ (inner_lead hk _ _ hi)
  apply le_of_eq
  have he : ((v-N*i : ℤ) : ℝ) = (N : ℝ)*((v : ℝ)/N-i) := by
    push_cast
    field_simp
  rw [he, abs_mul, abs_of_nonneg (Nat.cast_nonneg _)]
  unfold distInt i
  ring

theorem G_lower {N L K : ℕ} {i : ℤ} (hi : i ∈ seg L) (A V : ℤ) :
    B L i * inner N K (V-A*i) ≤ G N L K A V := by
  unfold G
  exact single_le_sum (f := fun a => B L a * inner N K (V-A*a))
    (fun _ ha => mul_nonneg (B_nonneg ha) (inner_nn _ _ _)) hi

theorem B_total {L : ℕ} (hl : 0 < L) : ∑ i ∈ seg L, B L i = (L : ℝ) := by
  have h := expand L hl 0
  simp only [kernel, zero_mul, F12.ee_zero, sum_const, card_range, nsmul_eq_mul,
    mul_one, Complex.norm_natCast, ← Complex.ofReal_sum] at h
  apply Complex.ofReal_injective
  rw [← h, sq, mul_div_cancel_right₀ _ (by positivity)]

theorem G_zero {N L K : ℕ} (_hn : 0 < N) (hl : 0 < L) (hk : 0 < K)
    {A : ℤ} (ha : 2*(K : ℤ) ≤ |A|) (hb : |A| * L + (K : ℤ) ≤ N) :
    G N L K A 0 = 1 := by
  have hz (i j : ℤ) (hi : i ∈ seg L) (hj : j ∈ seg K)
      (h : (N : ℤ) ∣ 0-A*i-j) : i = 0 ∧ j = 0 := by
    have hi' := seg_iff.mp hi
    have hj' := seg_iff.mp hj
    have he : 0-A*i-j = 0 := by
      apply Int.eq_zero_of_abs_lt_dvd h
      rw [zero_sub, sub_eq_add_neg, ← neg_add, abs_neg]
      apply (abs_add_le _ _).trans_lt
      rw [abs_mul]
      have := mul_le_mul_of_nonneg_left hi'.le (abs_nonneg A)
      omega
    have hej : j = -(A*i) := by omega
    by_cases e : i = 0
    · simp [e] at hej
      exact ⟨e,hej⟩
    · have hi1 : 1 ≤ |i| := by have := abs_pos.mpr e; omega
      rw [hej, abs_neg, abs_mul] at hj'
      have := mul_le_mul_of_nonneg_left hi1 (abs_nonneg A)
      omega
  have hl0 : (0 : ℤ) ∈ seg L := seg_iff.mpr (by simp [hl])
  have hk0 : (0 : ℤ) ∈ seg K := seg_iff.mpr (by simp [hk])
  unfold G
  rw [sum_eq_single_of_mem 0 hl0]
  · rw [sum_eq_single_of_mem 0 hk0]
    · simp [B, hl.ne', hk.ne']
    · intro j hj hj'
      split
      · rename_i h
        exact (hj' (hz _ _ hl0 hj h).2).elim
      · rfl
  · intro i hi hi'
    have ht (j : ℤ) (hj : j ∈ seg K) : ¬ (N : ℤ) ∣ 0-A*i-j :=
      fun h => hi' (hz _ _ hi hj h).1
    rw [sum_eq_zero (fun j hj => ite_eq_right (ht j hj)), mul_zero]


theorem G_nn (N L K : ℕ) (A V : ℤ) : 0 ≤ G N L K A V :=
  sum_nonneg fun _ hi => mul_nonneg (B_nonneg hi) (inner_nn _ _ _)

theorem translate {N L K m P : ℕ} (hm : 0 < m) (hk : 0 < K) (hw : m ≤ 41*L)
    (hp : P*m = 2*(m+1)*K) (d : ℤ) (hd : |d| ≤ 10) (j : ℕ) :
    1 - 61*(j : ℝ)/m ≤ G N L K (2*K*d) (P*d*(j : ℤ)) := by
  have hm' : (0 : ℝ) < m := by positivity
  have hw' : (m : ℝ) ≤ 41*(L : ℝ) := by exact_mod_cast hw
  have hl : 0 < (L : ℝ) := by linarith
  by_cases hj : j < L
  · have hi : (j : ℤ) ∈ seg L := seg_iff.mpr (by simpa using hj)
    refine le_trans ?_ (G_lower hi _ _)
    have hh := inner_lead (N := N) hk (P*d*(j : ℤ)-2*K*d*j) (P*d*(j : ℤ)-2*K*d*j)
      (by rw [sub_self]; exact dvd_zero _)
    have he : (P : ℝ)*m = 2*(m+1 : ℝ)*K := by exact_mod_cast hp
    have hs : (P : ℝ)-2*K = 2*K/m := by
      field_simp
      linarith
    have ht : 1 - 20*(j : ℝ)/m ≤ inner N K (P*d*(j : ℤ)-2*K*d*j) := by
      apply le_trans _ hh
      rw [show ((P*d*(j : ℤ)-2*K*d*j : ℤ) : ℝ) =
          ((P : ℝ)-2*K)*d*j by push_cast; ring, hs, abs_mul, abs_mul,
          abs_of_nonneg (by positivity : (0 : ℝ) ≤ 2*K/m),
          show |(j : ℝ)| = (j : ℝ) from abs_of_nonneg (Nat.cast_nonneg j)]
      apply sub_le_sub_left
      have h : |(d : ℝ)| ≤ 10 := by exact_mod_cast hd
      field_simp
      nlinarith [mul_le_mul_of_nonneg_right h (Nat.cast_nonneg (α := ℝ) j)]
    have hb : B L j = 1 - (j : ℝ)/L := by
      unfold B
      rw [Int.cast_natCast, abs_of_nonneg (Nat.cast_nonneg j), sub_div, div_self hl.ne']
    refine le_trans ?_ (mul_le_mul_of_nonneg_left ht (B_nonneg hi))
    rw [hb]
    have h1 : (j : ℝ)/L ≤ 41*j/m := by
      field_simp
      nlinarith [mul_le_mul_of_nonneg_right hw' (Nat.cast_nonneg (α := ℝ) j)]
    have h2 : 0 ≤ (j : ℝ)/L * (20*j/m) := by positivity
    simp only [div_eq_mul_inv] at h1 h2 ⊢
    linarith
  · apply le_trans _ (G_nn _ _ _ _ _)
    rw [sub_nonpos, one_le_div hm']
    have hu : (L : ℝ) ≤ j := by exact_mod_cast (le_of_not_gt hj)
    linarith

#print axioms inner_dist
#print axioms B_total
#print axioms G_zero
#print axioms translate
end
end Lumen.FiniteSquare
