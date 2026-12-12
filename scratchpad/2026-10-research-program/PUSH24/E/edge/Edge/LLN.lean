import Edge.Occupancy
import Edge.Roots

/-! # Edge.LLN: the law of large numbers over `Niceness.I b` (BLUEPRINT-E §1.5, §5.9)

`paramsL_five` (the first five conjuncts of `paramsL`) proved (scratch `Try2.paramsL'`); the sixth
conjunct of `paramsL`, `LLN_cov`, `LLN`, `almost_all_lower` proved in M4 (runner EA), with the auxiliary
lemmas `distinctLetters_le`, `dev_of_bad`, `lln_assembly`. `LLN_cov` now precedes `LLN` (which uses it). -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

set_option maxRecDepth 20000 in
/-- the first five conjuncts of `paramsL` (scratch `paramsL'`) -/
theorem paramsL_five {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    3 * lamL b + kapL b + 2 ≤ Conj6.LL b ∧ (midL b).card ≤ b ∧
      b ≤ (midL b).card + 6 * lamL b + 2 * kapL b + 12 ∧
      12 * lamL b + 4 * kapL b + 25 ≤ 4000 * (Nat.log 2 b + 1) ^ 2 ∧
      (∀ p ∈ midL b, (p.1 = 2 ∧ p.2 < 2 * Conj6.LL b - 1) ∨ (p.1 = 3 ∧ p.2 < 3 * Conj6.LL b - 2)) := by
  have hb0 : b ≠ 0 := by
    have : 0 < 2 ^ 100 := by positivity
    omega
  have hl : 100 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by norm_num) hb
  have h1 := (big_ell2 _ hl).trans (Nat.pow_log_le_self 2 hb0)
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  have hlam : lamL b = 322 * (Nat.log 2 b + 1) ^ 2 + 1076 * (Nat.log 2 b + 1) := by
    unfold lamL lamE KL; ring
  have hkap : kapL b = 156 * (Nat.log 2 b + 1) + 521 := by unfold kapL kapE KL; ring
  have hq : 101 * (Nat.log 2 b + 1) ≤ (Nat.log 2 b + 1) ^ 2 := by nlinarith
  unfold midL
  rw [card_midE]
  simp only [midE, mem_union, mem_product, mem_singleton, mem_Icc]
  rw [hlam, hkap]
  unfold Conj6.LL
  generalize (Nat.log 2 b + 1) ^ 2 = q at *
  generalize Nat.log 2 b = l at *
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  rintro ⟨e, t⟩ hp
  simp only at hp ⊢
  omega

set_option maxRecDepth 20000 in
/-- the parameters of the law of large numbers (D4.8) -/
theorem paramsL {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    3 * lamL b + kapL b + 2 ≤ Conj6.LL b ∧ (midL b).card ≤ b ∧
      b ≤ (midL b).card + 6 * lamL b + 2 * kapL b + 12 ∧
      12 * lamL b + 4 * kapL b + 25 ≤ 4000 * (Nat.log 2 b + 1) ^ 2 ∧
      (∀ p ∈ midL b, (p.1 = 2 ∧ p.2 < 2 * Conj6.LL b - 1) ∨ (p.1 = 3 ∧ p.2 < 3 * Conj6.LL b - 2)) ∧
      ∀ H a : ℕ, a % b ^ lamL b ∉ excE b (KL b) 2 1 →
        GoodFibre b (KL b) 2 1 (lamL b) (Conj6.LL b - 2 - lamL b)
          (H * b ^ (lamL b + (Conj6.LL b - 2 - lamL b)) + a) (midL b) := by
  obtain ⟨h1, h2, h3, h4, h5'⟩ := paramsL_five hb h5
  refine ⟨h1, h2, h3, h4, h5', ?_⟩
  intro H a ha
  have eL : lamE b (KL b) 2 1 = lamL b := rfl
  have eK : kapE (KL b) 2 = kapL b := rfl
  unfold GoodFibre
  rw [eL, eK, block_mod (le_refl (lamL b)) H a]
  have hLb : 5 * Conj6.LL b ≤ b + 3 := by unfold Conj6.LL; omega
  have hl1 : 1 ≤ lamL b := by unfold lamL lamE; exact Nat.mul_pos (by omega) (by omega)
  refine ⟨?_, by omega, ha⟩
  rintro ⟨e, t⟩ hp
  unfold midL midE at hp
  simp only [mem_union, mem_product, mem_singleton, mem_Icc] at hp
  simp only
  generalize Conj6.LL b = L at *
  generalize lamL b = l at *
  generalize kapL b = k at *
  clear hb h4 h2 h3 h5' ha
  rcases hp with ⟨rfl, ht1, ht2⟩ | ⟨rfl, ht1, ht2⟩
  · refine ⟨Or.inl rfl, by omega, fun _ => by omega, fun h => absurd h (by norm_num), by omega⟩
  · refine ⟨Or.inr rfl, by omega, fun h => absurd h (by norm_num), fun _ => by omega, by omega⟩

/-- a root has at most `b` distinct digit values -/
theorem distinctLetters_le {b n : ℕ} (hn : n ∈ Niceness.I b) : Niceness.distinctLetters b n ≤ b := by
  unfold Niceness.distinctLetters Niceness.word
  refine (List.toFinset_card_le _).trans ?_
  rw [List.length_append]
  have := I_len_sum hn
  unfold Niceness.len at this
  omega

set_option maxRecDepth 20000 in
/-- the deviation of `distinctLetters` against the deviation of the missing-value count (D4.9 (i)) -/
theorem dev_of_bad {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} {n : ℕ}
    {G : Finset (ℕ × ℕ)} (hGdef : G = midL b) (hn : n ∈ Niceness.I b)
    (hbad : t * Real.sqrt b + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2
          < |(Niceness.distinctLetters b n : ℝ) - (1 - Real.exp (-1)) * b|) :
    t * Real.sqrt b < |(missing b G n : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card| := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hP := paramsL hb h5
  rw [← hGdef] at hP
  have h2 := hP.2.1
  have h3 := hP.2.2.1
  have h4 := hP.2.2.2.1
  have h5' := hP.2.2.2.2.1
  have hdm := distinct_vs_missing hb2 hn G h5'
  have d1 := hdm.1
  have d2 := hdm.2
  have hN : missing b G n ≤ b := by
    unfold missing
    exact (card_filter_le _ _).trans (by rw [card_range])
  have e1 : b ≤ Niceness.distinctLetters b n + missing b G n := by omega
  have e2 : Niceness.distinctLetters b n + G.card + missing b G n ≤ 2 * b := by omega
  have e3 : 2 * b + 1 ≤ 2 * G.card + 4000 * (Nat.log 2 b + 1) ^ 2 := by linarith
  have r1 : (b : ℝ) ≤ (Niceness.distinctLetters b n : ℝ) + (missing b G n : ℝ) := by
    exact_mod_cast e1
  have r2 : (Niceness.distinctLetters b n : ℝ) + (G.card : ℝ) + (missing b G n : ℝ)
      ≤ 2 * (b : ℝ) := by exact_mod_cast e2
  have r3 : 2 * (b : ℝ) + 1 ≤ 2 * (G.card : ℝ) + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2 := by
    exact_mod_cast e3
  have hmu := mu_near hb2 h2
  have m1 := hmu.1
  have m2 := hmu.2
  have ee : (1 - Real.exp (-1)) * (b : ℝ) = b - b * Real.exp (-1) := by ring
  rw [ee] at hbad
  have hA := le_abs_self ((missing b G n : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card)
  have hB := neg_abs_le ((missing b G n : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card)
  exact (lt_abs.1 hbad).elim (fun hc => by linarith) (fun hc => by linarith)

set_option maxRecDepth 20000 in
open Classical in
/-- the assembly from fibres to roots for any predicate that forces a large deviation of the
missing-value count (D4.9 (ii), (iii)) -/
theorem lln_assembly {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} (ht : 0 < t)
    (P : ℕ → Prop) [DecidablePred P] {G : Finset (ℕ × ℕ)} (hGdef : G = midL b)
    (hdev : ∀ n ∈ Niceness.I b, P n →
      t * Real.sqrt b < |(missing b G n : ℝ) - b * (1 - 1 / (b : ℝ)) ^ G.card|) :
    (((Niceness.I b).filter P).card : ℝ) ≤ (3 / 2 / t ^ 2 + 3 / b) * (Niceness.I b).card := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hbR : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hP := paramsL hb h5
  rw [← hGdef] at hP
  have h1 := hP.1
  have h2 := hP.2.1
  have hgood := hP.2.2.2.2.2
  have hIge := card_I_ge hb h5
  have hE0 := card_excE_le hb (KL b) 2 1
  have hE : (excE b (KL b) 2 1).card * b ≤ b ^ lamL b := by
    rw [pow_one] at hE0; exact hE0
  generalize hs : lamL b = s at hgood h1 hE
  generalize hT : Conj6.LL b - 2 - s = T at hgood
  have hsT : s + T + 1 = Conj6.LL b - 1 := by omega
  rw [← hsT, pow_succ] at hIge
  have hB : 0 < b ^ (s + T) := pow_pos (by omega) _
  -- the full blocks
  refine (⟨_, rfl⟩ : ∃ HH : Finset ℕ, HH = ((Niceness.I b).image (fun n => n / b ^ (s + T))).filter
      (fun H => ∀ n' ∈ Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T)), n' ∈ Niceness.I b)).elim
    (fun HH hHH => ?_)
  have hblk : ∀ n H : ℕ, n / b ^ (s + T) = H ↔
      H * b ^ (s + T) ≤ n ∧ n < (H + 1) * b ^ (s + T) := by
    intro n H
    constructor
    · intro h
      rw [← h]
      exact ⟨Nat.div_mul_le_self n _, (Nat.div_lt_iff_lt_mul hB).1 (Nat.lt_succ_self _)⟩
    · intro hk
      have k1 := hk.1
      have k2 := hk.2
      apply le_antisymm
      · have : n / b ^ (s + T) < H + 1 := (Nat.div_lt_iff_lt_mul hB).2 k2
        omega
      · exact (Nat.le_div_iff_mul_le hB).2 k1
  -- (a) split into full and partial blocks
  have hsplit := card_filter_add_card_filter_not (s := (Niceness.I b).filter P)
    (fun n => n / b ^ (s + T) ∈ HH)
  -- (b) the partial blocks
  have hpart : (((Niceness.I b).filter P).filter (fun n => ¬ n / b ^ (s + T) ∈ HH)).card
      ≤ 2 * b ^ (s + T) := by
    refine le_trans (card_le_card ?_) (card_partial_le (m := s + T) hb2)
    intro n hn
    simp only [mem_filter] at hn ⊢
    have hnI := hn.1.1
    have hnH := hn.2
    refine ⟨hnI, fun hall => hnH ?_⟩
    rw [hHH]
    simp only [mem_filter, mem_image]
    exact ⟨⟨n, hnI, rfl⟩, hall⟩
  -- (c) the full blocks, fibre by fibre
  have hfull : ((((Niceness.I b).filter P).filter (fun n => n / b ^ (s + T) ∈ HH)).card : ℝ)
      ≤ HH.card * ((1 / (b : ℝ) + 3 / 2 / t ^ 2) * (b : ℝ) ^ (s + T)) := by
    rw [card_eq_sum_card_fiberwise (f := fun n => n / b ^ (s + T)) (t := HH)
      (s := ((Niceness.I b).filter P).filter (fun n => n / b ^ (s + T) ∈ HH))
      (fun n hn => mem_coe.2 (mem_filter.1 (mem_coe.1 hn)).2)]
    push_cast
    rw [← nsmul_eq_mul, ← sum_const]
    apply sum_le_sum
    intro H hH
    have hsub : ((((Niceness.I b).filter P).filter (fun n => n / b ^ (s + T) ∈ HH)).filter
        (fun n => n / b ^ (s + T) = H)) ⊆
        (Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T))).filter (fun n => n ∈ Niceness.I b ∧ P n) := by
      intro n hn
      simp only [mem_filter] at hn
      rw [mem_filter, mem_Ico]
      exact ⟨(hblk n H).1 hn.2, hn.1.1.1, hn.1.1.2⟩
    have hc := card_le_card hsub
    rw [card_block_fibres b s T H (by omega)] at hc
    refine le_trans (Nat.cast_le.2 hc) ?_
    push_cast
    have hfib : ∀ a ∈ range (b ^ s),
        ((((range (b ^ T)).filter (fun x => H * b ^ (s + T) + a + x * b ^ s ∈ Niceness.I b ∧
          P (H * b ^ (s + T) + a + x * b ^ s))).card : ℕ) : ℝ)
        ≤ (if a ∈ excE b (KL b) 2 1 then (b : ℝ) ^ T else 0) + 3 / 2 / t ^ 2 * (b : ℝ) ^ T := by
      intro a ha
      rw [mem_range] at ha
      have hc0 : (0 : ℝ) ≤ 3 / 2 / t ^ 2 * (b : ℝ) ^ T := by positivity
      by_cases haE : a ∈ excE b (KL b) 2 1
      · rw [if_pos haE]
        have : (((range (b ^ T)).filter (fun x => H * b ^ (s + T) + a + x * b ^ s ∈ Niceness.I b ∧
            P (H * b ^ (s + T) + a + x * b ^ s))).card : ℝ) ≤ (b : ℝ) ^ T := by
          have := card_filter_le (range (b ^ T)) (fun x => H * b ^ (s + T) + a + x * b ^ s ∈
            Niceness.I b ∧ P (H * b ^ (s + T) + a + x * b ^ s))
          rw [card_range] at this
          exact_mod_cast this
        linarith
      · rw [if_neg haE, zero_add]
        have hG := hgood H a (by rwa [Nat.mod_eq_of_lt ha])
        have hl := fibre_lln hb hG h2 ht
        refine le_trans (Nat.cast_le.2 (card_le_card ?_)) hl
        intro x hx
        simp only [mem_filter] at hx ⊢
        exact ⟨hx.1, hdev _ hx.2.1 hx.2.2⟩
    refine le_trans (sum_le_sum hfib) ?_
    rw [sum_add_distrib, sum_ite, sum_const_zero, add_zero, sum_const, sum_const, card_range,
      nsmul_eq_mul, nsmul_eq_mul]
    have hEf : (((range (b ^ s)).filter (fun a => a ∈ excE b (KL b) 2 1)).card : ℝ)
        ≤ (excE b (KL b) 2 1).card := by
      exact_mod_cast card_le_card (fun a ha => (mem_filter.1 ha).2)
    have hE' : ((excE b (KL b) 2 1).card : ℝ) * b ≤ (b : ℝ) ^ s := by exact_mod_cast hE
    have hpow : (b : ℝ) ^ (s + T) = (b : ℝ) ^ s * (b : ℝ) ^ T := pow_add _ _ _
    have hbT : (0 : ℝ) ≤ (b : ℝ) ^ T := by positivity
    have k1 : (((range (b ^ s)).filter (fun a => a ∈ excE b (KL b) 2 1)).card : ℝ) * (b : ℝ) ^ T
        ≤ 1 / (b : ℝ) * (b : ℝ) ^ (s + T) := by
      rw [hpow, show 1 / (b : ℝ) * ((b : ℝ) ^ s * (b : ℝ) ^ T) = (b : ℝ) ^ s / b * (b : ℝ) ^ T by ring]
      apply mul_le_mul_of_nonneg_right _ hbT
      rw [le_div_iff₀ hbR]
      exact le_trans (mul_le_mul_of_nonneg_right hEf hbR.le) hE'
    have k2 : ((b ^ s : ℕ) : ℝ) * (3 / 2 / t ^ 2 * (b : ℝ) ^ T) = 3 / 2 / t ^ 2 * (b : ℝ) ^ (s + T) := by
      rw [hpow]; push_cast; ring
    rw [k2]
    linarith
  -- (d) the full blocks lie in `I b`
  have hcov : HH.card * b ^ (s + T) ≤ (Niceness.I b).card := by
    rw [card_eq_sum_card_fiberwise (f := fun n => n / b ^ (s + T))
      (t := (Niceness.I b).image (fun n => n / b ^ (s + T)))
      (s := Niceness.I b) (fun n hn => mem_coe.2 (mem_image_of_mem _ (mem_coe.1 hn)))]
    rw [← smul_eq_mul, ← sum_const]
    refine le_trans (sum_le_sum ?_) (sum_le_sum_of_subset (fun H hH => by simp only [hHH, mem_filter] at hH; exact hH.1))
    intro H hH
    have hfullH := hH
    simp only [hHH, mem_filter] at hfullH
    have hsub : Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T)) ⊆
        (Niceness.I b).filter (fun n => n / b ^ (s + T) = H) := by
      intro n hn
      rw [mem_filter]
      exact ⟨hfullH.2 n hn, (hblk n H).2 (mem_Ico.1 hn)⟩
    have := card_le_card hsub
    rw [Nat.card_Ico, add_one_mul, Nat.add_sub_cancel_left] at this
    exact this
  -- (e) combine
  have hX : (((Niceness.I b).filter P).card : ℝ) =
      ((((Niceness.I b).filter P).filter (fun n => n / b ^ (s + T) ∈ HH)).card : ℝ) +
      ((((Niceness.I b).filter P).filter (fun n => ¬ n / b ^ (s + T) ∈ HH)).card : ℝ) := by
    exact_mod_cast hsplit.symm
  have hpartR : ((((Niceness.I b).filter P).filter (fun n => ¬ n / b ^ (s + T) ∈ HH)).card : ℝ)
      ≤ 2 * (b : ℝ) ^ (s + T) := by exact_mod_cast hpart
  have hcovR : (HH.card : ℝ) * (b : ℝ) ^ (s + T) ≤ (Niceness.I b).card := by exact_mod_cast hcov
  have hIgeR : (b : ℝ) ^ (s + T) * b ≤ (Niceness.I b).card := by exact_mod_cast hIge
  have hc : (0 : ℝ) ≤ 1 / (b : ℝ) + 3 / 2 / t ^ 2 := by positivity
  have k1 : (HH.card : ℝ) * ((1 / (b : ℝ) + 3 / 2 / t ^ 2) * (b : ℝ) ^ (s + T))
      ≤ (1 / (b : ℝ) + 3 / 2 / t ^ 2) * (Niceness.I b).card := by
    rw [show (HH.card : ℝ) * ((1 / (b : ℝ) + 3 / 2 / t ^ 2) * (b : ℝ) ^ (s + T))
      = (1 / (b : ℝ) + 3 / 2 / t ^ 2) * ((HH.card : ℝ) * (b : ℝ) ^ (s + T)) by ring]
    exact mul_le_mul_of_nonneg_left hcovR hc
  have k2 : 2 * (b : ℝ) ^ (s + T) ≤ 2 / (b : ℝ) * (Niceness.I b).card := by
    rw [show 2 * (b : ℝ) ^ (s + T) = 2 / (b : ℝ) * ((b : ℝ) ^ (s + T) * b) by field_simp]
    exact mul_le_mul_of_nonneg_left hIgeR (by positivity)
  have k3 : (3 / 2 / t ^ 2 + 3 / (b : ℝ)) * (Niceness.I b).card
      = (1 / (b : ℝ) + 3 / 2 / t ^ 2) * (Niceness.I b).card + 2 / (b : ℝ) * (Niceness.I b).card := by
    ring
  rw [hX, k3]
  linarith

set_option maxRecDepth 20000 in
/-- the same, with the uncovered roots shown: the form the proof gives before the two cases on `t` -/
theorem LLN_cov {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} (ht : 0 < t) :
    (((Niceness.I b).filter (fun n =>
        t * Real.sqrt b + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2
          < |(Niceness.distinctLetters b n : ℝ) - (1 - Real.exp (-1)) * b|)).card : ℝ)
      ≤ (3 / 2 / t ^ 2 + 3 / b) * (Niceness.I b).card := by
  generalize hG : midL b = G
  exact lln_assembly hb h5 ht _ hG.symm (fun n hn hbad => dev_of_bad hb h5 hG.symm hn hbad)

/-- **the law of large numbers** for the number of distinct digit values among all digits of `n²`, `n³` -/
theorem LLN {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {t : ℝ} (ht : 0 < t) :
    (((Niceness.I b).filter (fun n =>
        t * Real.sqrt b + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2
          < |(Niceness.distinctLetters b n : ℝ) - (1 - Real.exp (-1)) * b|)).card : ℝ)
      ≤ 3 / t ^ 2 * (Niceness.I b).card := by
  have hbR : (0 : ℝ) < b := by exact_mod_cast (show 0 < b from lt_of_lt_of_le (by positivity) hb)
  have ht2 : 0 < t ^ 2 := by positivity
  by_cases hcase : t ^ 2 ≤ b / 2
  · refine (LLN_cov hb h5 ht).trans (mul_le_mul_of_nonneg_right ?_ (Nat.cast_nonneg _))
    have h3 : 3 / (b : ℝ) ≤ 3 / 2 / t ^ 2 := by
      rw [div_le_div_iff₀ hbR ht2]; nlinarith
    have h4 : 3 / 2 / t ^ 2 + 3 / 2 / t ^ 2 = 3 / t ^ 2 := by ring
    linarith
  · push Not at hcase
    have hempty : (Niceness.I b).filter (fun n =>
        t * Real.sqrt b + 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2
          < |(Niceness.distinctLetters b n : ℝ) - (1 - Real.exp (-1)) * b|) = ∅ := by
      rw [Finset.filter_eq_empty_iff]
      intro n hn
      rw [not_lt]
      have hD : (Niceness.distinctLetters b n : ℝ) ≤ b := by exact_mod_cast distinctLetters_le hn
      have hD0 : (0 : ℝ) ≤ Niceness.distinctLetters b n := Nat.cast_nonneg _
      have hy0 : 0 < Real.exp (-1) := Real.exp_pos _
      have hy1 : Real.exp (-1) ≤ 1 / 2 := by
        rw [Real.exp_neg, ← one_div]
        apply one_div_le_one_div_of_le (by norm_num)
        have := Real.add_one_le_exp (1 : ℝ)
        linarith
      have hy2 := Conj6.theta_ok
      have hsq : (t * Real.sqrt b) ^ 2 = t ^ 2 * b := by rw [mul_pow, Real.sq_sqrt hbR.le]
      have htb0 : 0 ≤ t * Real.sqrt b := by positivity
      have htb : 7 / 10 * (b : ℝ) < t * Real.sqrt b := by
        by_contra hcon
        push Not at hcon
        have : (t * Real.sqrt b) * (t * Real.sqrt b) ≤ (7 / 10 * (b : ℝ)) * (7 / 10 * (b : ℝ)) :=
          mul_le_mul hcon hcon htb0 (by positivity)
        nlinarith
      have hx0 : (0 : ℝ) ≤ 4000 * ((Nat.log 2 b : ℝ) + 1) ^ 2 := by positivity
      have p1 : Real.exp (-1) * b ≤ 1 / 2 * b := mul_le_mul_of_nonneg_right hy1 hbR.le
      have p2 : (1 - Real.exp (-1)) * b ≤ 633 / 1000 * b := mul_le_mul_of_nonneg_right hy2.le hbR.le
      have ee : (1 - Real.exp (-1)) * (b : ℝ) = b - Real.exp (-1) * b := by ring
      rw [abs_le]
      constructor <;> linarith
    rw [hempty, card_empty, Nat.cast_zero]
    positivity

/-- the law of large numbers read from below: almost every root has at least `(1 - 1/e - ε) b` distinct
digit values -/
theorem almost_all_lower {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) {ε : ℝ} (hε : 0 < ε)
    (hεb : 8000 * ((Nat.log 2 b : ℝ) + 1) ^ 2 ≤ ε * b) :
    (((Niceness.I b).filter (fun n =>
        (Niceness.distinctLetters b n : ℝ) < (1 - Real.exp (-1) - ε) * b)).card : ℝ)
      ≤ 12 / (ε ^ 2 * b) * (Niceness.I b).card := by
  have hbR : (0 : ℝ) < b := by exact_mod_cast (show 0 < b from lt_of_lt_of_le (by positivity) hb)
  have hsq : Real.sqrt b * Real.sqrt b = b := Real.mul_self_sqrt hbR.le
  have hs0 : 0 < Real.sqrt b := Real.sqrt_pos.2 hbR
  have ht : 0 < ε * Real.sqrt b / 2 := by positivity
  have htb : ε * Real.sqrt b / 2 * Real.sqrt b = ε * b / 2 := by
    rw [show ε * Real.sqrt b / 2 * Real.sqrt b = ε * (Real.sqrt b * Real.sqrt b) / 2 by ring, hsq]
  have ht2 : 3 / (ε * Real.sqrt b / 2) ^ 2 = 12 / (ε ^ 2 * b) := by
    rw [show (ε * Real.sqrt b / 2) ^ 2 = ε ^ 2 * (Real.sqrt b * Real.sqrt b) / 4 by ring, hsq]
    field_simp
    ring
  have h := LLN hb h5 ht
  rw [ht2] at h
  refine le_trans ?_ h
  apply Nat.cast_le.2
  apply card_le_card
  intro n hn
  simp only [mem_filter] at hn ⊢
  refine ⟨hn.1, ?_⟩
  rw [htb]
  apply lt_abs.2
  right
  have ee : (1 - Real.exp (-1) - ε) * (b : ℝ) = (1 - Real.exp (-1)) * b - ε * b := by ring
  have := hn.2
  rw [ee] at this
  linarith

end Edge
