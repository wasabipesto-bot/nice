import LemmaC

/- Contributor: Lumen, model GPT-6. The row of frequencies divisible by m. -/
namespace Lumen.FiniteSquare
open WeylTop Finset

theorem opposite (u v : ℝ) : distInt v + distInt u + distInt (v-u) ≤ 1 := by
  have hu := distInt_le_half u
  have hv := distInt_le_half v
  have h := distInt_le (v-u) (round v - round u)
  have h₁ := distInt_le (v-u) (round v - round u + 1)
  have h₂ := distInt_le (v-u) (round v - round u - 1)
  push_cast at h h₁ h₂
  have h₁' := h₁.trans_eq (abs_of_nonpos (show v-u-(round v-(round u : ℝ)+1) ≤ 0 by
    unfold distInt at hu hv
    linarith [(abs_le.mp hu).1, (abs_le.mp hv).2]))
  have h₂' := h₂.trans_eq (abs_of_nonneg (show 0 ≤ v-u-(round v-(round u : ℝ)-1) by
    unfold distInt at hu hv
    linarith [(abs_le.mp hu).2, (abs_le.mp hv).1]))
  unfold distInt at hu hv ⊢
  change |v-↑(round v)| + |u-↑(round u)| + distInt (v-u) ≤ 1
  rcases le_total 0 (v-u-((round v : ℝ)-round u)) with hz|hz
  all_goals first | rw [abs_of_nonneg hz] at h | rw [abs_of_nonpos hz] at h
  all_goals
    rw [abs_le] at hu hv
    rcases le_total 0 (v - round v) with hv'|hv'
      <;> first | rw [abs_of_nonneg hv'] | rw [abs_of_nonpos hv']
  all_goals
    rcases le_total 0 (u - round u) with hu'|hu'
    · rw [abs_of_nonneg hu']
      linarith
    · rw [abs_of_nonpos hu']
      linarith

theorem multiple {β : ℝ} {h : ℕ} {δ : ℝ} (hl : δ ≤ h * distInt β)
    (hu : h * distInt β ≤ 1 - δ) : δ ≤ distInt (h * β) := by
  let j := round (h * β) - (h : ℤ) * round β
  let a := (h : ℝ) * (β - round β)
  have he : |a| = h * distInt β := by
    unfold a distInt
    rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg _)]
  have hd : distInt (h * β) = |a - j| := by
    unfold distInt a j
    push_cast
    congr 1
    ring
  rw [hd]
  by_cases hj : j = 0
  · rw [hj, Int.cast_zero, sub_zero, he]; exact hl
  have hj' : (1 : ℝ) ≤ |(j : ℝ)| := by exact_mod_cast (show 1 ≤ |j| by have := abs_pos.mpr hj; omega)
  linarith [abs_sub_abs_le_abs_sub (j : ℝ) a, abs_sub_comm a (j : ℝ)]

theorem choose_step {m T : ℕ} (hm : 16000000 ≤ m) (ht : m ≤ 20*T+80)
    (β : ℝ) (hb : 20 ≤ m * distInt β) :
    ∃ h : ℕ, h ≤ T ∧ (239/1000 : ℝ)*T ≤
      ((T : ℝ) - h) * (distInt (h * β) - 1/m) := by
  have hm' : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have ht' : (m : ℝ) ≤ 20*(T : ℝ)+80 := by exact_mod_cast ht
  have hu : 1/(m : ℝ) ≤ 1/16000000 := by gcongr
  have hT : 799996 ≤ T := by omega
  have hT' : (799996 : ℝ) ≤ T := by exact_mod_cast hT
  have hp : 0 < distInt β := by nlinarith [distInt_nonneg β]
  by_cases high : 3/10 ≤ distInt β
  · refine ⟨1, by omega, ?_⟩
    push_cast
    rw [one_mul]
    nlinarith [mul_le_mul_of_nonneg_left (sub_le_sub high hu)
      (show 0 ≤ (T : ℝ)-1 by linarith)]
  suffices ∃ h : ℕ, (h : ℝ) ≤ 401/1000*T ∧ 2/5 ≤ distInt (h * β) by
    obtain ⟨h,hh,hl⟩ := this
    have ht'' : h ≤ T := by exact_mod_cast (show (h : ℝ) ≤ T by linarith)
    refine ⟨h, ht'', ?_⟩
    nlinarith [mul_le_mul_of_nonneg_left (sub_le_sub hl hu)
      (show 0 ≤ (T : ℝ)-h by linarith)]
  by_cases mid : 1/5 ≤ distInt β
  · refine ⟨2, by push_cast; linarith, multiple ?_ ?_⟩ <;> push_cast <;> linarith
  let h := ⌈(2/5)/distInt β⌉₊
  have hh : (h : ℝ) < (2/5)/distInt β + 1 := Nat.ceil_lt_add_one (by positivity)
  have he : 2/5 ≤ (h : ℝ)*distInt β := (div_le_iff₀ hp).mp (Nat.le_ceil _)
  have hu' : (2/5)/distInt β ≤ m/50 := (div_le_iff₀ hp).mpr (by linarith)
  have hs := (lt_div_iff₀ hp).mp (show (h : ℝ)-1 < (2/5)/distInt β by linarith)
  exact ⟨h, by linarith, multiple he (by linarith)⟩


theorem pair_average {m T : ℕ} (hm : 16000000 ≤ m) (ht : m ≤ 20*T+80)
    (β : ℝ) (hb : 20 ≤ m * distInt β)
    (f u : ℕ → ℝ) (hf : ∀ i ∈ range T, 0 ≤ f i)
    (hl : ∀ i ∈ range T, 1 - 2 * ((m : ℝ)+1)/m * distInt (u i) ≤ f i)
    (hu : ∀ i h : ℕ, ∃ z : ℤ, u (h+i) - u i = h * β + (z : ℝ)) :
    (239/1000 : ℝ)*T ≤ ∑ i ∈ range T, f i := by
  obtain ⟨h,hT,hδ⟩ := choose_step hm ht β hb
  have hu' : ∀ i ∈ range T, 1 - 2 * distInt (u i) - 1/m ≤ f i := by
    intro i hi
    apply le_trans _ (hl i hi)
    have hm' : 0 < (m : ℝ) := by positivity
    field_simp
    linarith [distInt_le_half (u i)]
  have hp : ∀ i ∈ range (T-h), 2*(distInt (h * β) - 1/m) ≤ f i + f (h+i) := by
    intro i hi
    obtain ⟨z,hz⟩ := hu i h
    have hc := opposite (u i) (u (h+i))
    rw [hz, distInt_add_int] at hc
    rw [mem_range] at hi
    linarith [hu' i (mem_range.mpr (by omega)), hu' (h+i) (mem_range.mpr (by omega))]
  have H := sum_le_sum hp
  rw [sum_const, card_range, nsmul_eq_mul, Nat.cast_sub hT, sum_add_distrib] at H
  have ha : ∑ i ∈ range (T-h), f i ≤ ∑ i ∈ range T, f i :=
    sum_le_sum_of_subset_of_nonneg (range_mono (by omega)) (fun i hi _ => hf i hi)
  have he := sum_range_add f h (T-h)
  rw [Nat.add_sub_of_le hT] at he
  have hh : 0 ≤ ∑ i ∈ range h, f i :=
    sum_nonneg (fun i hi => hf i (range_mono hT hi))
  linarith

theorem gap {m L T : ℕ} (hm : 16000000 ≤ m) (hl : m ≤ 40*L+120)
    (ht : 0 < T) {s : ℝ} (hs : (239/1000 : ℝ)*T ≤ s) :
    59/10000 < (L : ℝ)/m * (s/T) := by
  have hm' : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hl' : (m : ℝ) ≤ 40*(L : ℝ)+120 := by exact_mod_cast hl
  have ht' : (0 : ℝ) < T := by positivity
  have hu : 239/1000 ≤ s / T := (le_div_iff₀ ht').mpr hs
  apply lt_of_lt_of_le _ (mul_le_mul_of_nonneg_left hu (by positivity))
  rw [div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]
  linarith

#print axioms opposite
#print axioms choose_step
#print axioms pair_average
#print axioms gap
end Lumen.FiniteSquare
