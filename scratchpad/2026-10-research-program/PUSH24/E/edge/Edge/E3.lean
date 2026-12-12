import Edge.EquiK
import Edge.Roots

/-! # Edge.E3: the middle given the edges (BLUEPRINT-E §1.7, §5.11)

`E3` proved (M3, runner EB) with the auxiliary `card_blocks_filter` (a union of full blocks, filtered by an
event on (top block, low block) and a predicate, as a double sum over fibres) and `abs_sum_aux`. -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-- the summation step of `E3` (auxiliary) -/
theorem abs_sum_aux {ι : Type*} (s : Finset ι) (f g h : ι → ℝ) (D D' : ℝ)
    (hf : ∀ i ∈ s, |f i - g i / D| ≤ 2 * g i / D' + h i) :
    |∑ i ∈ s, f i - (∑ i ∈ s, g i) / D| ≤ 2 * (∑ i ∈ s, g i) / D' + ∑ i ∈ s, h i := by
  rw [sum_div, ← sum_sub_distrib, mul_sum, sum_div, ← sum_add_distrib]
  exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum hf)

/-- a union of full blocks, filtered by an event on (top block, low block) and by `Q`, counted fibre by
fibre (auxiliary) -/
theorem card_blocks_filter {b s T : ℕ} (hb : 1 ≤ b) (𝓗 : Finset ℕ) (P : ℕ → ℕ → Prop)
    [∀ H a, Decidable (P H a)] (Q : ℕ → Prop) [DecidablePred Q] :
    (((𝓗.biUnion (fun H => Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T)))).filter
        (fun n => P (n / b ^ (s + T)) (n % b ^ s))).filter Q).card
      = ∑ H ∈ 𝓗, ∑ a ∈ range (b ^ s), if P H a then
          ((range (b ^ T)).filter (fun x => Q (H * b ^ (s + T) + a + x * b ^ s))).card else 0 := by
  have hM : 0 < b ^ (s + T) := pow_pos (by omega) _
  have hBs : 0 < b ^ s := pow_pos (by omega) s
  rw [filter_filter, filter_biUnion, card_biUnion]
  · refine sum_congr rfl (fun H _ => ?_)
    rw [card_block_fibres b s T H hb]
    refine sum_congr rfl (fun a ha => ?_)
    rw [mem_range] at ha
    have hdiv : ∀ x < b ^ T, (H * b ^ (s + T) + a + x * b ^ s) / b ^ (s + T) = H := by
      intro x hx
      have hr : a + x * b ^ s < b ^ (s + T) := by
        have h1 : (x + 1) * b ^ s ≤ b ^ T * b ^ s := Nat.mul_le_mul_right _ hx
        rw [pow_add]
        nlinarith
      rw [show H * b ^ (s + T) + a + x * b ^ s = (a + x * b ^ s) + b ^ (s + T) * H by ring,
        Nat.add_mul_div_left _ _ hM, Nat.div_eq_of_lt hr, zero_add]
    have hmod : ∀ x, (H * b ^ (s + T) + a + x * b ^ s) % b ^ s = a := by
      intro x
      rw [show H * b ^ (s + T) + a + x * b ^ s = a + (H * b ^ T + x) * b ^ s by rw [pow_add]; ring,
        Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt ha]
    split_ifs with hP
    · congr 1
      apply filter_congr
      intro x hx
      rw [hdiv x (mem_range.1 hx), hmod x]
      exact ⟨fun h => h.2, fun h => ⟨hP, h⟩⟩
    · rw [card_eq_zero, filter_eq_empty_iff]
      intro x hx h
      rw [hdiv x (mem_range.1 hx), hmod x] at h
      exact hP h.1
  · intro H _ H' _ hne
    apply disjoint_filter_filter
    rw [disjoint_left]
    intro n hn hn'
    rw [mem_Ico] at hn hn'
    apply hne
    have e1 : n / b ^ (s + T) = H := Nat.div_eq_of_lt_le (by linarith [hn.1]) (by linarith [hn.2])
    have e2 : n / b ^ (s + T) = H' := Nat.div_eq_of_lt_le (by linarith [hn'.1]) (by linarith [hn'.2])
    rw [← e1, ← e2]

/-- **Theorem E3** for a union of blocks `H ∈ 𝓗` and an event `P` on (top block, low block) -/
theorem E3 {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s T : ℕ} (J : Finset (ℕ × ℕ)) (hJ : J.card ≤ j)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3)
    (hlo : ∀ p ∈ J, s + 2 * lamE b j ρ σ ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * (s + T))
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * (s + T))
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b)
    (hs : lamE b j ρ σ ≤ s) (hT : s + lamE b j ρ σ + kapE j ρ ≤ T)
    (v : ℕ × ℕ → ℕ) (hv : ∀ p ∈ J, v p < b)
    (𝓗 : Finset ℕ) (P : ℕ → ℕ → Prop) [∀ H a, Decidable (P H a)] (S : Finset ℕ)
    (hS : S = (𝓗.biUnion (fun H => Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T)))).filter
      (fun n => P (n / b ^ (s + T)) (n % b ^ s))) :
    |((S.filter (fun n => ∀ p ∈ J, n ^ p.1 / b ^ p.2 % b = v p)).card : ℝ)
        - (S.card : ℝ) / (b : ℝ) ^ J.card|
      ≤ 2 * (S.card : ℝ) / (b : ℝ) ^ (J.card + ρ)
        + ((S.filter (fun n => n % b ^ lamE b j ρ σ ∈ excE b j ρ σ)).card : ℝ) := by
  have hb1 : 1 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hSc : S.card = (S.filter (fun _ => True)).card := by rw [filter_true]
  rw [hSc]
  subst hS
  rw [card_blocks_filter hb1, card_blocks_filter hb1, card_blocks_filter hb1]
  push_cast
  apply abs_sum_aux
  intro H _
  apply abs_sum_aux
  intro a ha
  rw [mem_range] at ha
  by_cases hP : P H a
  · simp only [hP, if_true]
    have hX : (((range (b ^ T)).filter (fun x => True)).card : ℝ) = (b : ℝ) ^ T := by
      rw [filter_true, card_range]; push_cast; rfl
    rw [hX]
    have hexc : ∀ x, (H * b ^ (s + T) + a + x * b ^ s) % b ^ lamE b j ρ σ
        = a % b ^ lamE b j ρ σ := by
      intro x
      have hdvd : b ^ lamE b j ρ σ ∣ b ^ s := pow_dvd_pow b hs
      rw [← Nat.mod_mod_of_dvd _ hdvd,
        show H * b ^ (s + T) + a + x * b ^ s = a + (H * b ^ T + x) * b ^ s by rw [pow_add]; ring,
        Nat.add_mul_mod_self_right, Nat.mod_mod_of_dvd _ hdvd]
    by_cases hE : a % b ^ lamE b j ρ σ ∈ excE b j ρ σ
    · have hall : ((range (b ^ T)).filter (fun x =>
          (H * b ^ (s + T) + a + x * b ^ s) % b ^ lamE b j ρ σ ∈ excE b j ρ σ)) = range (b ^ T) := by
        apply filter_true_of_mem
        intro x _
        rw [hexc x]; exact hE
      rw [hall, card_range]
      push_cast
      have hc0 : (0 : ℝ) ≤ (((range (b ^ T)).filter (fun x => ∀ p ∈ J,
          (H * b ^ (s + T) + a + x * b ^ s) ^ p.1 / b ^ p.2 % b = v p)).card : ℝ) := Nat.cast_nonneg _
      have hcX : (((range (b ^ T)).filter (fun x => ∀ p ∈ J,
          (H * b ^ (s + T) + a + x * b ^ s) ^ p.1 / b ^ p.2 % b = v p)).card : ℝ) ≤ (b : ℝ) ^ T := by
        have := card_filter_le (range (b ^ T)) (fun x => ∀ p ∈ J,
          (H * b ^ (s + T) + a + x * b ^ s) ^ p.1 / b ^ p.2 % b = v p)
        rw [card_range] at this
        exact_mod_cast this
      have hX0 : (0 : ℝ) ≤ (b : ℝ) ^ T := by positivity
      have hk : (1 : ℝ) ≤ (b : ℝ) ^ J.card := one_le_pow₀ (by exact_mod_cast hb1)
      have hd1 : (b : ℝ) ^ T / (b : ℝ) ^ J.card ≤ (b : ℝ) ^ T := div_le_self hX0 hk
      have hd0 : 0 ≤ (b : ℝ) ^ T / (b : ℝ) ^ J.card := by positivity
      have hd2 : 0 ≤ 2 * (b : ℝ) ^ T / (b : ℝ) ^ (J.card + ρ) := by positivity
      rw [abs_le]
      constructor <;> linarith
    · have hnone : ((range (b ^ T)).filter (fun x =>
          (H * b ^ (s + T) + a + x * b ^ s) % b ^ lamE b j ρ σ ∈ excE b j ρ σ)) = ∅ := by
        rw [filter_eq_empty_iff]
        intro x _
        rw [hexc x]; exact hE
      rw [hnone, card_empty, Nat.cast_zero, add_zero]
      have hn₀ : (H * b ^ (s + T) + a) % b ^ lamE b j ρ σ ∉ excE b j ρ σ := by
        rw [block_mod hs H a]; exact hE
      exact E1 hb j ρ σ J hJ hpw hlo hhi2 hhi3 hpb hT hn₀ v hv
  · simp only [hP, if_false, zero_div, sub_zero, abs_zero, mul_zero, add_zero]
    rfl

end Edge
