import ScratchE.Final

/-! # scratch-e: test proofs, eighth batch: the fibre moments, the variance and the fibre law of large
numbers (Lemma D2.5, D3.1, D3.2), from the proved `count_avoid''` -/

set_option linter.unusedVariables false

open Finset

namespace Edge

theorem avoid_small' {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) {U : Finset ℕ} (hU : U ⊆ range b)
    (hq : U.card ≤ 2) :
    |(((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ)
        - (b : ℝ) ^ T * (1 - (U.card : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (19 / (b : ℝ) ^ 2) := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have h := count_avoid'' hb (by norm_num) hG hU (K := KL b) le_rfl
  have h1 := one_add_pow_le' hb2 hGb hq
  have h2 := tail_small' hb hGb hq
  refine h.trans ?_
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  obtain ⟨y, hy⟩ : ∃ y : ℝ, y = 1 / (b : ℝ) ^ 2 := ⟨_, rfl⟩
  have hy0 : 0 ≤ y := by rw [hy]; positivity
  have e1 : (2 : ℝ) / (b : ℝ) ^ 2 = 2 * y := by rw [hy]; ring
  have e2 : (1 : ℝ) / (2 * (b : ℝ) ^ 2) = 1 / 2 * y := by rw [hy]; ring
  have e3 : (19 : ℝ) / (b : ℝ) ^ 2 = 19 * y := by rw [hy]; ring
  rw [e2] at h2
  rw [e1, e3]
  have h3 : 2 * y * (1 + (U.card : ℝ) / b) ^ G.card ≤ 2 * y * 9 :=
    mul_le_mul_of_nonneg_left h1 (by positivity)
  linarith

theorem missing_eq_sum (b : ℕ) (G : Finset (ℕ × ℕ)) (n : ℕ) :
    (missing b G n : ℝ) = ∑ v ∈ range b, (if ∀ p ∈ G, dg b p n ≠ v then (1 : ℝ) else 0) := by
  unfold missing
  rw [card_filter, Nat.cast_sum]
  refine sum_congr rfl (fun v _ => ?_)
  split_ifs <;> simp

theorem moment1' {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    |∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ)
        - (b : ℝ) ^ T * (b * (1 - 1 / (b : ℝ)) ^ G.card)|
      ≤ (b : ℝ) ^ T * (19 / b) := by
  classical
  have hbpos : (0 : ℝ) < b := by
    exact_mod_cast (show 0 < b from lt_of_lt_of_le (by positivity) hb)
  have hA : ∀ v ∈ range b,
      |∑ x ∈ range (b ^ T), (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ≠ v then (1 : ℝ) else 0)
          - (b : ℝ) ^ T * (1 - 1 / (b : ℝ)) ^ G.card| ≤ (b : ℝ) ^ T * (19 / (b : ℝ) ^ 2) := by
    intro v hv
    have h := avoid_small' hb hG hGb (U := {v}) (singleton_subset_iff.2 hv) (by simp)
    have e : (((range (b ^ T)).filter
          (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v} : Finset ℕ))).card : ℝ)
        = ∑ x ∈ range (b ^ T), (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ≠ v then (1 : ℝ) else 0) := by
      rw [card_filter, Nat.cast_sum]
      refine sum_congr rfl (fun x _ => ?_)
      simp only [mem_singleton]
      split_ifs <;> simp
    rw [e, card_singleton, Nat.cast_one] at h
    exact h
  simp_rw [missing_eq_sum]
  rw [sum_comm]
  have e : (b : ℝ) ^ T * (b * (1 - 1 / (b : ℝ)) ^ G.card)
      = ∑ v ∈ range b, (b : ℝ) ^ T * (1 - 1 / (b : ℝ)) ^ G.card := by
    rw [sum_const, card_range, nsmul_eq_mul]; ring
  rw [e, ← sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  refine (sum_le_sum hA).trans (le_of_eq ?_)
  rw [sum_const, card_range, nsmul_eq_mul]
  field_simp

theorem moment2' {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    ∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ) ^ 2
      ≤ (b : ℝ) ^ T * (b * (1 - 1 / (b : ℝ)) ^ G.card + 19 / b
          + (b : ℝ) ^ 2 * (1 - 2 / (b : ℝ)) ^ G.card + 19) := by
  classical
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hb2R : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  obtain ⟨X, hX⟩ : ∃ X : ℝ, X = (b : ℝ) ^ T := ⟨_, rfl⟩
  have hX0 : 0 ≤ X := by rw [hX]; positivity
  obtain ⟨η, hη⟩ : ∃ η : ℝ, η = 19 / (b : ℝ) ^ 2 := ⟨_, rfl⟩
  have hη0 : 0 ≤ η := by rw [hη]; positivity
  obtain ⟨c₁, hc₁⟩ : ∃ c : ℝ, c = (1 - 1 / (b : ℝ)) ^ G.card + η := ⟨_, rfl⟩
  obtain ⟨c₂, hc₂⟩ : ∃ c : ℝ, c = (1 - 2 / (b : ℝ)) ^ G.card + η := ⟨_, rfl⟩
  have h1b : (0 : ℝ) ≤ 1 - 1 / (b : ℝ) := by
    rw [sub_nonneg, div_le_one hbpos]; linarith
  have h2b : (0 : ℝ) ≤ 1 - 2 / (b : ℝ) := by
    rw [sub_nonneg, div_le_one hbpos]; exact hb2R
  have hc₁0 : 0 ≤ c₁ := by rw [hc₁]; positivity
  have hc₂0 : 0 ≤ c₂ := by rw [hc₂]; positivity
  -- the square as a double sum of indicators of avoid-events
  have hsq : ∀ n, (missing b G n : ℝ) ^ 2 = ∑ v ∈ range b, ∑ w ∈ range b,
      (if ∀ p ∈ G, dg b p n ∉ ({v, w} : Finset ℕ) then (1 : ℝ) else 0) := by
    intro n
    rw [missing_eq_sum, sq, sum_mul_sum]
    refine sum_congr rfl (fun v _ => sum_congr rfl (fun w _ => ?_))
    have hiff : (∀ p ∈ G, dg b p n ∉ ({v, w} : Finset ℕ))
        ↔ (∀ p ∈ G, dg b p n ≠ v) ∧ (∀ p ∈ G, dg b p n ≠ w) := by
      simp only [mem_insert, mem_singleton, not_or]
      exact ⟨fun h => ⟨fun p hp => (h p hp).1, fun p hp => (h p hp).2⟩,
        fun h p hp => ⟨h.1 p hp, h.2 p hp⟩⟩
    rw [if_congr hiff rfl rfl]
    by_cases h1 : ∀ p ∈ G, dg b p n ≠ v
    · by_cases h2 : ∀ p ∈ G, dg b p n ≠ w
      · rw [if_pos h1, if_pos h2, if_pos ⟨h1, h2⟩]; norm_num
      · rw [if_pos h1, if_neg h2, if_neg (fun h => h2 h.2)]; norm_num
    · rw [if_neg h1, if_neg (show ¬((∀ p ∈ G, dg b p n ≠ v) ∧ (∀ p ∈ G, dg b p n ≠ w)) from
        fun h => h1 h.1)]
      norm_num
  -- each avoid-count
  have hA : ∀ v ∈ range b, ∀ w ∈ range b,
      ∑ x ∈ range (b ^ T),
          (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v, w} : Finset ℕ) then (1 : ℝ) else 0)
        ≤ (if v = w then X * c₁ else 0) + X * c₂ := by
    intro v hv w hw
    have hU : ({v, w} : Finset ℕ) ⊆ range b := by
      intro u hu
      rw [mem_insert, mem_singleton] at hu
      rcases hu with rfl | rfl <;> assumption
    have hcard : ({v, w} : Finset ℕ).card ≤ 2 := card_le_two
    have h := (abs_le.1 (avoid_small' hb hG hGb hU hcard)).2
    have e : (((range (b ^ T)).filter
          (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v, w} : Finset ℕ))).card : ℝ)
        = ∑ x ∈ range (b ^ T),
            (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v, w} : Finset ℕ) then (1 : ℝ) else 0) := by
      rw [card_filter, Nat.cast_sum]
      refine sum_congr rfl (fun x _ => ?_)
      split_ifs <;> simp
    rw [e, ← hX, ← hη] at h
    by_cases hvw : v = w
    · subst hvw
      rw [if_pos rfl]
      have hc : (({v, v} : Finset ℕ).card : ℝ) = 1 := by simp
      rw [hc] at h
      have : X * c₂ ≥ 0 := mul_nonneg hX0 hc₂0
      rw [hc₁]; linarith
    · rw [if_neg hvw, zero_add]
      have hc : (({v, w} : Finset ℕ).card : ℝ) = 2 := by rw [card_pair hvw]; norm_num
      rw [hc] at h
      rw [hc₂]; linarith
  simp_rw [hsq]
  rw [sum_comm]
  have hstep : ∀ v ∈ range b, ∑ x ∈ range (b ^ T), ∑ w ∈ range b,
      (if ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ ({v, w} : Finset ℕ) then (1 : ℝ) else 0)
        ≤ X * c₁ + b * (X * c₂) := by
    intro v hv
    rw [sum_comm]
    refine (sum_le_sum (hA v hv)).trans (le_of_eq ?_)
    rw [sum_add_distrib, sum_ite_eq, if_pos hv, sum_const, card_range, nsmul_eq_mul]
  refine (sum_le_sum hstep).trans (le_of_eq ?_)
  rw [sum_const, card_range, nsmul_eq_mul, hc₁, hc₂, hη, hX]
  field_simp
  ring

theorem fibre_var' {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) :
    ∑ x ∈ range (b ^ T),
        ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2
      ≤ 3 / 2 * b * (b : ℝ) ^ T := by
  have hb116 : (116 : ℝ) ≤ b := by
    exact_mod_cast (le_trans (by norm_num) hb : 116 ≤ b)
  have hbpos : (0 : ℝ) < b := by linarith
  have m1 := moment1' hb hG hGb
  have m2 := moment2' hb hG hGb
  have h1b : (0 : ℝ) ≤ 1 - 1 / (b : ℝ) := by
    rw [sub_nonneg, div_le_one hbpos]; linarith
  have h2b : (0 : ℝ) ≤ 1 - 2 / (b : ℝ) := by
    rw [sub_nonneg, div_le_one hbpos]; linarith
  have hπ21 : (1 - 2 / (b : ℝ)) ^ G.card ≤ ((1 - 1 / (b : ℝ)) ^ G.card) ^ 2 := by
    have hle : 1 - 2 / (b : ℝ) ≤ (1 - 1 / (b : ℝ)) ^ 2 := by
      have e : (1 - 1 / (b : ℝ)) ^ 2 = 1 - 2 / (b : ℝ) + (1 / (b : ℝ)) ^ 2 := by ring
      rw [e]; nlinarith [sq_nonneg (1 / (b : ℝ))]
    calc (1 - 2 / (b : ℝ)) ^ G.card ≤ ((1 - 1 / (b : ℝ)) ^ 2) ^ G.card :=
          pow_le_pow_left₀ h2b hle _
      _ = ((1 - 1 / (b : ℝ)) ^ G.card) ^ 2 := by rw [← pow_mul, ← pow_mul, mul_comm]
  have hπ₁1 : (1 - 1 / (b : ℝ)) ^ G.card ≤ 1 :=
    pow_le_one₀ h1b (by have : (0 : ℝ) ≤ 1 / (b : ℝ) := by positivity
                        linarith)
  obtain ⟨π₁, hπ₁⟩ : ∃ π₁ : ℝ, π₁ = (1 - 1 / (b : ℝ)) ^ G.card := ⟨_, rfl⟩
  obtain ⟨π₂, hπ₂⟩ : ∃ π₂ : ℝ, π₂ = (1 - 2 / (b : ℝ)) ^ G.card := ⟨_, rfl⟩
  obtain ⟨X, hX⟩ : ∃ X : ℝ, X = (b : ℝ) ^ T := ⟨_, rfl⟩
  rw [← hπ₁, ← hX] at m1
  rw [← hπ₁, ← hπ₂, ← hX] at m2
  rw [← hπ₁, ← hπ₂] at hπ21
  rw [← hπ₁] at hπ₁1
  rw [← hπ₁, ← hX]
  have hπ₁0 : 0 ≤ π₁ := by rw [hπ₁]; positivity
  have hX0 : 0 ≤ X := by rw [hX]; positivity
  obtain ⟨S1, hS1⟩ : ∃ S1 : ℝ,
      S1 = ∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ) := ⟨_, rfl⟩
  obtain ⟨S2, hS2⟩ : ∃ S2 : ℝ,
      S2 = ∑ x ∈ range (b ^ T), (missing b G (n₀ + x * b ^ s) : ℝ) ^ 2 := ⟨_, rfl⟩
  rw [← hS1] at m1
  rw [← hS2] at m2
  have e : ∑ x ∈ range (b ^ T), ((missing b G (n₀ + x * b ^ s) : ℝ) - b * π₁) ^ 2
      = S2 - 2 * (b * π₁) * S1 + X * (b * π₁) ^ 2 := by
    have hx : ∀ x : ℕ, ((missing b G (n₀ + x * b ^ s) : ℝ) - b * π₁) ^ 2
        = (missing b G (n₀ + x * b ^ s) : ℝ) ^ 2
          - 2 * (b * π₁) * (missing b G (n₀ + x * b ^ s) : ℝ) + (b * π₁) ^ 2 := fun x => by ring
    simp_rw [hx]
    rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, sum_const, card_range, nsmul_eq_mul, hS1, hS2, hX]
    push_cast; ring
  rw [e]
  obtain ⟨μ, hμ⟩ : ∃ μ : ℝ, μ = b * π₁ := ⟨_, rfl⟩
  rw [← hμ] at m1 m2 ⊢
  have hμ0 : 0 ≤ μ := by rw [hμ]; positivity
  have hμb : μ ≤ b := by rw [hμ]; exact mul_le_of_le_one_right hbpos.le hπ₁1
  have a1 := (abs_le.1 m1).1
  have hS1lo : X * μ - X * (19 / b) ≤ S1 := by linarith
  have h2 : 2 * μ * (X * μ - X * (19 / b)) ≤ 2 * μ * S1 :=
    mul_le_mul_of_nonneg_left hS1lo (by positivity)
  have h19 : (19 : ℝ) / b ≤ 1 := by rw [div_le_one hbpos]; linarith
  have hμdiv : μ * (19 / (b : ℝ)) = 19 * π₁ := by rw [hμ]; field_simp
  have hbπ : (b : ℝ) ^ 2 * π₂ ≤ μ ^ 2 := by
    rw [hμ, mul_pow]; exact mul_le_mul_of_nonneg_left hπ21 (by positivity)
  have hbr : μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19 - μ ^ 2 + 2 * (19 * π₁) ≤ 3 / 2 * b := by
    linarith
  have hfin : S2 - 2 * μ * S1 + X * μ ^ 2
      ≤ X * (μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19 - μ ^ 2 + 2 * (19 * π₁)) := by
    have e3 : X * (μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19 - μ ^ 2 + 2 * (19 * π₁))
        = X * (μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19) - 2 * μ * (X * μ - X * (19 / b)) + X * μ ^ 2 := by
      rw [← hμdiv]; ring
    rw [e3]; linarith
  calc S2 - 2 * μ * S1 + X * μ ^ 2
      ≤ X * (μ + 19 / b + (b : ℝ) ^ 2 * π₂ + 19 - μ ^ 2 + 2 * (19 * π₁)) := hfin
    _ ≤ X * (3 / 2 * b) := mul_le_mul_of_nonneg_left hbr hX0
    _ = 3 / 2 * b * X := by ring

theorem fibre_lln' {b σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b (KL b) 2 σ s T n₀ G) (hGb : G.card ≤ b) {t : ℝ} (ht : 0 < t) :
    (((range (b ^ T)).filter (fun x => t * Real.sqrt b
        < |(missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card|)).card : ℝ)
      ≤ 3 / 2 / t ^ 2 * (b : ℝ) ^ T := by
  classical
  have hv := fibre_var' hb hG hGb
  have hbpos : (0 : ℝ) < b := by
    exact_mod_cast (show 0 < b from lt_of_lt_of_le (by positivity) hb)
  obtain ⟨F, hF⟩ : ∃ F : Finset ℕ, F = (range (b ^ T)).filter (fun x => t * Real.sqrt b
      < |(missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card|) := ⟨_, rfl⟩
  rw [← hF]
  have h1 : (F.card : ℝ) * (t ^ 2 * b)
      ≤ ∑ x ∈ F, ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2 := by
    rw [← nsmul_eq_mul]
    apply Finset.card_nsmul_le_sum
    intro x hx
    rw [hF, mem_filter] at hx
    have h3 : 0 ≤ t * Real.sqrt b := by positivity
    have h4 := pow_le_pow_left₀ h3 hx.2.le 2
    rw [sq_abs, mul_pow, Real.sq_sqrt hbpos.le] at h4
    exact h4
  have h2 : ∑ x ∈ F, ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2
      ≤ ∑ x ∈ range (b ^ T),
          ((missing b G (n₀ + x * b ^ s) : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card) ^ 2 :=
    Finset.sum_le_sum_of_subset_of_nonneg (by rw [hF]; exact filter_subset _ _)
      (fun x _ _ => sq_nonneg _)
  have h3 := h1.trans (h2.trans hv)
  have h4 : (F.card : ℝ) * t ^ 2 * b ≤ 3 / 2 * (b : ℝ) ^ T * b := by
    have e1 : (F.card : ℝ) * t ^ 2 * b = F.card * (t ^ 2 * b) := by ring
    have e2 : 3 / 2 * (b : ℝ) ^ T * b = 3 / 2 * b * (b : ℝ) ^ T := by ring
    rw [e1, e2]; exact h3
  have h5 := le_of_mul_le_mul_right h4 hbpos
  rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  exact h5

end Edge
