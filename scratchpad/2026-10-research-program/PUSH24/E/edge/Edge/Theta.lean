import Edge.Occupancy

/-! # Edge.Theta: θ = 0.6405 in conjecture 6 (BLUEPRINT-E §1.6, §4 E-D5, §5.10)

`numericsT`, `paramsT`, `exists_prefixE`, `T6_of_theta` proved (scratch `Try1`, `Try4`, `Final`);
`count_geT`, `theta_holds`, `theta_I`, `conj6_theta` proved (M2, runner EB) with the auxiliary
`piT_le`, `etaT_le`, `theta_at` (the body of `theta_holds` at `B = 2 ^ 100`). -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-- the numerical inequality behind θ = 0.6405 -/
theorem numericsT {y G π η : ℝ} (hy : (19999 : ℝ) / 100000 ≤ y) (hy1 : y ≤ 1)
    (hG : (79999 : ℝ) / 100000 ≤ G) (hπ : π ≤ Real.exp (-G)) (hη : η ≤ 1 / 1000000) :
    (6405 : ℝ) / 10000 ≤ y + (1 - y) * (1 - π - η) := by
  have h1 : Real.exp (-G) ≤ Real.exp (-(79999 / 100000 : ℝ)) := Real.exp_le_exp.2 (by linarith)
  have h2 : Real.exp (-(79999 / 100000 : ℝ)) ≤ (449335 : ℝ) / 1000000 := by
    rw [Real.exp_neg]
    have h3 := Real.sum_le_exp_of_nonneg (x := (79999 / 100000 : ℝ)) (by norm_num) 9
    have h4 : (1000000 : ℝ) / 449335
        ≤ ∑ i ∈ range 9, (79999 / 100000 : ℝ) ^ i / (i.factorial : ℝ) := by
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
      norm_num
    have h5 : (1000000 : ℝ) / 449335 ≤ Real.exp (79999 / 100000) := h4.trans h3
    rw [inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
    calc ((449335 : ℝ) / 1000000)⁻¹ = 1000000 / 449335 := by norm_num
      _ ≤ _ := h5
  have hc : π + η ≤ 449336 / 1000000 := by linarith
  nlinarith [mul_nonneg (sub_nonneg.2 hy1) (sub_nonneg.2 hc)]

set_option maxRecDepth 20000 in
theorem paramsT {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    1 ≤ lamT b ∧ lamT b ≤ ssT b ∧ ssT b + lamT b + kapT ≤ TTT b ∧
      ssT b + TTT b = Conj6.LL b - 1 ∧ lamT b ≤ Conj6.LL b - 1 ∧ 10 * (ssT b - lamT b) ≤ b ∧
      19999 * b ≤ 100000 * (2 * (ssT b - lamT b)) ∧ 2 * (ssT b - lamT b) ≤ b ∧
      79999 * b ≤ 100000 * (midT b).card ∧ (midT b).card ≤ b ∧
      (∀ p ∈ midT b, (p.1 = 2 ∨ p.1 = 3) ∧ ssT b + 2 * lamT b ≤ p.2 ∧
        (p.1 = 2 → p.2 + kapT + 2 ≤ 2 * (ssT b + TTT b)) ∧
        (p.1 = 3 → p.2 + kapT + 2 ≤ 3 * (ssT b + TTT b)) ∧ p.2 + 1 ≤ b ∧
        (p.1 = 2 → p.2 ∈ P2T b) ∧ (p.1 = 3 → p.2 ∈ P3T b)) ∧
      (∀ i ∈ P2T b, i < 2 * Conj6.LL b - 1) ∧ (∀ i ∈ P3T b, i < 3 * Conj6.LL b - 2) := by
  have hb0 : b ≠ 0 := by
    have : 0 < 2 ^ 100 := by positivity
    omega
  have hl : 100 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by norm_num) hb
  have h1 := (big_ell2 _ hl).trans (Nat.pow_log_le_self 2 hb0)
  have hq : Nat.log 2 b + 1 ≤ (Nat.log 2 b + 1) ^ 2 := by nlinarith
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  have hlam : lamT b = 1668 * (Nat.log 2 b + 1) := by unfold lamT lamE; ring
  have hkap : kapT = 807 := rfl
  unfold midT
  rw [card_midE]
  simp only [midE, P2T, P3T, mem_union, mem_product, mem_singleton, mem_Icc, mem_Ico]
  unfold TTT ssT Conj6.LL
  rw [hlam, hkap]
  generalize (Nat.log 2 b + 1) ^ 2 = q at *
  generalize Nat.log 2 b = l at *
  refine ⟨by omega, by omega, by omega, by omega, by omega, by omega, by omega, by omega, by omega,
    by omega, ?_, ?_, ?_⟩
  · rintro ⟨e, t⟩ hp
    simp only at hp ⊢
    omega
  · intro i hi; omega
  · intro i hi; omega

theorem exists_prefixE {b : ℕ} (hb : 2 ^ 100 ≤ b) :
    ∃ a' : ℕ, a' < b ^ lamT b ∧ a' % b = b - 1 ∧ a' ∉ excE b 10 1 2 := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hl2 : 2 ≤ lamT b := by
    unfold lamT lamE; generalize Nat.log 2 b = l; omega
  obtain ⟨m, hm⟩ : ∃ m, lamT b = m + 2 := ⟨lamT b - 2, by omega⟩
  have hE : (excE b 10 1 2).card * b ^ 2 ≤ b ^ lamT b := card_excE_le hb 10 1 2
  have hP := Conj6.card_prefix (b := b) (lam := lamT b) hb2 (by omega)
  have hlt : (excE b 10 1 2).card
      < ((range (b ^ lamT b)).filter (fun a => a % b = b - 1)).card := by
    rw [hP, hm] at *
    have h1 : (excE b 10 1 2).card ≤ b ^ m := by
      rw [pow_add] at hE
      exact Nat.le_of_mul_le_mul_right hE (by positivity)
    have h2 : b ^ m < b ^ (m + 2 - 1) := Nat.pow_lt_pow_right (by omega) (by omega)
    omega
  obtain ⟨a', ha', hn⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  rw [mem_filter, mem_range] at ha'
  exact ⟨a', ha'.1, ha'.2, hn⟩

/-- the analogue of `Conj6.count_ge` -/
theorem count_geT {b c₀ a x : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) (ha : a < b ^ ssT b) :
    ((Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 3))).card +
      ((range b \ ((Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
          (Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 3)))).filter
        (fun v => ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card
      ≤ ((P2T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 2 / b ^ i % b) ∪
          (P3T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 3 / b ^ i % b)).card := by
  obtain ⟨hl1, hls, hT, hsT, hlL, -, -, -, -, -, hpos, hP2, hP3⟩ := paramsT hb h5
  have hmod : (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) % b ^ ssT b = a % b ^ ssT b := by
    rw [Nat.mod_eq_of_lt ha, add_right_comm]; exact Conj6.root_mod (by omega) ha
  rw [← card_union_of_disjoint]
  · apply card_le_card
    apply union_subset
    · intro v hv
      rcases mem_union.1 hv with hv | hv <;> obtain ⟨i, hi, rfl⟩ := mem_image.1 hv
      · refine mem_union_left _ (mem_image.2 ⟨i, mem_union_left _ hi, ?_⟩)
        have := Conj6.digit_pow_congr (mem_Ico.1 hi).2 hmod 2
        unfold DigitSum.digit at this; exact this
      · refine mem_union_right _ (mem_image.2 ⟨i, mem_union_left _ hi, ?_⟩)
        have := Conj6.digit_pow_congr (mem_Ico.1 hi).2 hmod 3
        unfold DigitSum.digit at this; exact this
    · intro v hv
      obtain ⟨-, p, hp, rfl⟩ := mem_filter.1 hv
      obtain ⟨h23, -, -, -, -, h2P, h3P⟩ := hpos p hp
      rcases h23 with h | h
      · exact mem_union_left _ (mem_image.2 ⟨p.2, h2P h, by unfold dg; rw [h]⟩)
      · exact mem_union_right _ (mem_image.2 ⟨p.2, h3P h, by unfold dg; rw [h]⟩)
  · rw [disjoint_left]
    intro v hv hv'
    exact (mem_sdiff.1 (mem_filter.1 hv').1).2 hv

/-- `π ≤ e^(-g/b)` (auxiliary) -/
theorem piT_le {b g : ℕ} (hb : 2 ≤ b) : (1 - 1 / (b : ℝ)) ^ g ≤ Real.exp (-((g : ℝ) / b)) := by
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have h0 : 0 ≤ 1 - 1 / (b : ℝ) := by
    rw [sub_nonneg, div_le_one hbpos]; exact_mod_cast (by omega : 1 ≤ b)
  have h1 : 1 - 1 / (b : ℝ) ≤ Real.exp (-(1 / (b : ℝ))) := by
    have := Real.add_one_le_exp (-(1 / (b : ℝ))); linarith
  calc (1 - 1 / (b : ℝ)) ^ g ≤ (Real.exp (-(1 / (b : ℝ)))) ^ g := pow_le_pow_left₀ h0 h1 g
    _ = Real.exp (-((g : ℝ) / b)) := by rw [← Real.exp_nat_mul]; congr 1; ring

/-- `η ≤ 10⁻⁶` (auxiliary) -/
theorem etaT_le {b g : ℕ} (hb : 2 ^ 100 ≤ b) (hg : g ≤ b) :
    2 / (b : ℝ) ^ 1 * (1 + 1 / (b : ℝ)) ^ g + 3 * (g.choose 10 : ℝ) * (1 / (b : ℝ)) ^ 10
      ≤ 1 / 1000000 := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have h9 : (1 + ((1 : ℕ) : ℝ) / b) ^ g ≤ 9 := one_add_pow_le hb2 hg (by norm_num)
  rw [Nat.cast_one] at h9
  have hbig : (10 ^ 9 : ℝ) ≤ b := by
    have : 10 ^ 9 ≤ b := le_trans (by norm_num) hb
    exact_mod_cast this
  have h1 : 2 / (b : ℝ) ^ 1 * (1 + 1 / (b : ℝ)) ^ g ≤ 18 / 10 ^ 9 := by
    rw [pow_one]
    calc 2 / (b : ℝ) * (1 + 1 / (b : ℝ)) ^ g ≤ 2 / (b : ℝ) * 9 :=
          mul_le_mul_of_nonneg_left h9 (by positivity)
      _ = 18 / (b : ℝ) := by ring
      _ ≤ 18 / 10 ^ 9 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hbig
  have hc : (g.choose 10 : ℝ) ≤ (g : ℝ) ^ 10 / (Nat.factorial 10 : ℝ) := Nat.choose_le_pow_div 10 g
  have hf : ((Nat.factorial 10 : ℕ) : ℝ) = 3628800 := by norm_num [Nat.factorial]
  rw [hf] at hc
  have hgb : ((g : ℝ) / b) ^ 10 ≤ 1 :=
    pow_le_one₀ (by positivity) ((div_le_one hbpos).2 (by exact_mod_cast hg))
  have h2 : 3 * (g.choose 10 : ℝ) * (1 / (b : ℝ)) ^ 10 ≤ 3 / 3628800 := by
    calc 3 * (g.choose 10 : ℝ) * (1 / (b : ℝ)) ^ 10
        ≤ 3 * ((g : ℝ) ^ 10 / 3628800) * (1 / (b : ℝ)) ^ 10 := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          linarith
      _ = 3 / 3628800 * ((g : ℝ) / b) ^ 10 := by ring
      _ ≤ 3 / 3628800 * 1 := mul_le_mul_of_nonneg_left hgb (by norm_num)
      _ = 3 / 3628800 := by ring
  have : (18 : ℝ) / 10 ^ 9 + 3 / 3628800 ≤ 1 / 1000000 := by norm_num
  linarith

/-- θ = 0.6405 at every base `b ≥ 2 ^ 100`, `b % 5 ≠ 1` (the body of `theta_holds`) -/
theorem theta_at {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ n ℓ₂ ℓ₃ : ℕ, ℓ₂ + ℓ₃ = b ∧
      b ^ ℓ₂ ≤ b * n ^ 2 ∧ n ^ 2 < b ^ ℓ₂ ∧ b ^ ℓ₃ ≤ b * n ^ 3 ∧ n ^ 3 < b ^ ℓ₃ ∧
      ∃ P₂ P₃ : Finset ℕ, (∀ i ∈ P₂, i < ℓ₂) ∧ (∀ i ∈ P₃, i < ℓ₃) ∧
        6405 * b ≤ 10000 *
          (P₂.image (fun i => n ^ 2 / b ^ i % b) ∪ P₃.image (fun i => n ^ 3 / b ^ i % b)).card := by
  -- step 1: parameters and the leading digit
  obtain ⟨hl1, hls, hT, hsT, hlL, h10, hy, hy1, hG, hG1, hpos, hP2, hP3⟩ := paramsT hb h5
  obtain ⟨c₀, ℓ₂, ℓ₃, hsum, hc1, hcb, hℓ₂, hℓ₃, hlen⟩ := Conj6.lead_ok hb h5
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  have hb2 : 2 ≤ b := by omega
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  -- step 2: the prefix
  obtain ⟨a', ha', ha'1, hnE⟩ := exists_prefixE hb
  -- step 3: the greedy completion
  obtain ⟨a, ha, haa', hctl⟩ := Conj6.exists_completion (by omega) hl1 hls h10 ha' ha'1
  have ha1 : a % b = b - 1 := by
    rw [← Nat.mod_mod_of_dvd a (dvd_pow_self b (by omega : lamT b ≠ 0)), haa', ha'1]
  -- step 4: the root and the fibre
  obtain ⟨-, hpre, hint⟩ := Conj6.root_spec (c₀ := c₀) hb2 (by omega) hsT hlL ha ha1
  have hGood : GoodFibre b 10 1 2 (ssT b) (TTT b) (c₀ * b ^ (Conj6.LL b - 1) + a) (midT b) := by
    refine ⟨fun p hp => ?_, hT, ?_⟩
    · obtain ⟨h1, h2, h3, h4, h5, -, -⟩ := hpos p hp
      exact ⟨h1, h2, h3, h4, h5⟩
    · show (c₀ * b ^ (Conj6.LL b - 1) + a) % b ^ lamT b ∉ excE b 10 1 2
      rw [hpre, haa']; exact hnE
  -- the controlled values and the free values
  obtain ⟨S, hS⟩ : ∃ S : Finset ℕ,
      S = (Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 3)) := ⟨_, rfl⟩
  have hScard : S.card = 2 * (ssT b - lamT b) := by rw [hS]; exact hctl
  have hSsub : S ⊆ range b := by
    rw [hS]
    intro v hv
    rcases mem_union.1 hv with hv | hv <;> obtain ⟨i, -, rfl⟩ := mem_image.1 hv <;>
      exact mem_range.2 (Nat.mod_lt _ (by omega))
  have hVcard : (range b \ S).card = b - 2 * (ssT b - lamT b) := by
    rw [card_sdiff_of_subset hSsub, card_range, hScard]
  -- step 5: the moment lemma for each free value
  obtain ⟨π, hπdef⟩ : ∃ π : ℝ, π = (1 - 1 / (b : ℝ)) ^ (midT b).card := ⟨_, rfl⟩
  obtain ⟨η, hηdef⟩ : ∃ η : ℝ, η = 2 / (b : ℝ) ^ 1 * (1 + 1 / (b : ℝ)) ^ (midT b).card
      + 3 * ((midT b).card.choose 10 : ℝ) * (1 / (b : ℝ)) ^ 10 := ⟨_, rfl⟩
  obtain ⟨X, hX⟩ : ∃ X : ℝ, X = (b : ℝ) ^ TTT b := ⟨_, rfl⟩
  have hX0 : 0 ≤ X := by rw [hX]; positivity
  have hXc : ((b ^ TTT b : ℕ) : ℝ) = X := by rw [hX]; push_cast; rfl
  have hhit : ∀ v ∈ range b \ S, X * (1 - π - η) ≤ (((range (b ^ TTT b)).filter (fun x =>
      ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card : ℝ) := by
    intro v hv
    have hvb : v < b := mem_range.1 (mem_sdiff.1 hv).1
    have h := count_avoid hb le_rfl hGood (U := {v}) (singleton_subset_iff.2 (mem_range.2 hvb))
      (K := 10) le_rfl
    rw [card_singleton, Nat.cast_one, ← hπdef, ← hηdef, ← hX] at h
    have hsplit := card_filter_add_card_filter_not (s := range (b ^ TTT b))
      (fun x => ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)
    have hneg : (range (b ^ TTT b)).filter (fun x =>
          ¬ ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)
        = (range (b ^ TTT b)).filter (fun x =>
          ∀ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ∉ ({v} : Finset ℕ)) := by
      apply filter_congr
      intro x _
      simp only [mem_singleton, not_exists, not_and]
    rw [hneg, card_range] at hsplit
    have hsplitR : (((range (b ^ TTT b)).filter (fun x =>
          ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card : ℝ)
        + (((range (b ^ TTT b)).filter (fun x => ∀ p ∈ midT b,
          dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ∉ ({v} : Finset ℕ))).card : ℝ)
        = X := by
      rw [← hXc]; exact_mod_cast hsplit
    rw [abs_le] at h
    have e : X * (1 - π - η) = X - X * π - X * η := by ring
    rw [e]
    linarith only [h.2, hsplitR]
  -- the hits, summed over the free values, are the hits summed over the fibre
  have hswap : ∑ x ∈ range (b ^ TTT b), ((range b \ S).filter (fun v =>
        ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card
      = ∑ v ∈ range b \ S, ((range (b ^ TTT b)).filter (fun x =>
        ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card := by
    simp only [card_filter]
    exact sum_comm
  have hswapR : ∑ x ∈ range (b ^ TTT b), ((((range b \ S).filter (fun v =>
        ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card : ℕ) : ℝ)
      = ∑ v ∈ range b \ S, ((((range (b ^ TTT b)).filter (fun x =>
        ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card : ℕ) : ℝ) := by
    exact_mod_cast hswap
  -- step 6: the count at each `x`
  have hD : ∀ x ∈ range (b ^ TTT b), (((2 * (ssT b - lamT b) : ℕ) : ℝ)
        + (((range b \ S).filter (fun v => ∃ p ∈ midT b,
          dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card : ℝ))
      ≤ (((P2T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 2 / b ^ i % b) ∪
          (P3T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 3 / b ^ i % b)).card
          : ℝ) := by
    intro x _
    have := count_geT (c₀ := c₀) (x := x) hb h5 ha
    rw [← hS, hScard] at this
    exact_mod_cast this
  -- step 7: the numerical inequality
  obtain ⟨Y, hYdef⟩ : ∃ Y : ℝ, Y = ((2 * (ssT b - lamT b) : ℕ) : ℝ) := ⟨_, rfl⟩
  have hπ : π ≤ Real.exp (-(((midT b).card : ℝ) / b)) := by rw [hπdef]; exact piT_le hb2
  have hη : η ≤ 1 / 1000000 := by rw [hηdef]; exact etaT_le hb hG1
  have hyR : (19999 : ℝ) / 100000 ≤ Y / b := by
    rw [le_div_iff₀ hbpos, hYdef]
    have : ((19999 * b : ℕ) : ℝ) ≤ ((100000 * (2 * (ssT b - lamT b)) : ℕ) : ℝ) := by exact_mod_cast hy
    push_cast at this ⊢; linarith
  have hy1R : Y / b ≤ 1 := by
    rw [div_le_one hbpos, hYdef]; exact_mod_cast hy1
  have hGR : (79999 : ℝ) / 100000 ≤ ((midT b).card : ℝ) / b := by
    rw [le_div_iff₀ hbpos]
    have : ((79999 * b : ℕ) : ℝ) ≤ ((100000 * (midT b).card : ℕ) : ℝ) := by exact_mod_cast hG
    push_cast at this; linarith
  have hnum := numericsT hyR hy1R hGR hπ hη
  have hnumb : 6405 / 10000 * (b : ℝ) ≤ Y + ((b : ℝ) - Y) * (1 - π - η) := by
    have e : (b : ℝ) * (Y / b) = Y := by field_simp
    have := mul_le_mul_of_nonneg_left hnum hbpos.le
    rw [show (b : ℝ) * (Y / b + (1 - Y / b) * (1 - π - η))
        = (b : ℝ) * (Y / b) + ((b : ℝ) - (b : ℝ) * (Y / b)) * (1 - π - η) by ring, e] at this
    linarith
  have hVR : (((range b \ S).card : ℕ) : ℝ) = (b : ℝ) - Y := by
    rw [hVcard, Nat.cast_sub hy1, hYdef]
  have htot : ∑ x ∈ range (b ^ TTT b), (6405 / 10000 * (b : ℝ)) ≤
      ∑ x ∈ range (b ^ TTT b), (((P2T b).image
          (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 2 / b ^ i % b) ∪
        (P3T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 3 / b ^ i % b)).card
          : ℝ) := by
    rw [sum_const, card_range, nsmul_eq_mul, hXc]
    calc X * (6405 / 10000 * (b : ℝ)) ≤ X * (Y + ((b : ℝ) - Y) * (1 - π - η)) :=
          mul_le_mul_of_nonneg_left hnumb hX0
      _ = X * Y + (((range b \ S).card : ℕ) : ℝ) * (X * (1 - π - η)) := by rw [hVR]; ring
      _ ≤ X * Y + ∑ v ∈ range b \ S, ((((range (b ^ TTT b)).filter (fun x =>
            ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card : ℕ)
              : ℝ) := by
          apply add_le_add le_rfl
          rw [← nsmul_eq_mul, ← sum_const]
          exact sum_le_sum hhit
      _ = ∑ x ∈ range (b ^ TTT b), (Y + (((range b \ S).filter (fun v => ∃ p ∈ midT b,
            dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card : ℝ)) := by
          rw [sum_add_distrib, sum_const, card_range, nsmul_eq_mul, hXc, hswapR]
      _ ≤ _ := by
          apply sum_le_sum
          intro x hx
          rw [hYdef]
          exact hD x hx
  -- step 8: some `x` does at least as well as the average
  obtain ⟨x, hx, hxD⟩ := exists_le_of_sum_le (nonempty_range_iff.2 (by positivity)) htot
  obtain ⟨hn1, hn2⟩ := hint x (mem_range.1 hx)
  obtain ⟨q1, q2, q3, q4⟩ := hlen _ hn1 hn2
  refine ⟨c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b, ℓ₂, ℓ₃, hsum, q1, q2, q3, q4, P2T b, P3T b,
    fun i hi => by have := hP2 i hi; omega, fun i hi => by have := hP3 i hi; omega, ?_⟩
  have : ((6405 * b : ℕ) : ℝ) ≤ ((10000 * ((P2T b).image
          (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 2 / b ^ i % b) ∪
        (P3T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 3 / b ^ i % b)).card
          : ℕ) : ℝ) := by
    push_cast
    linarith
  exact_mod_cast this

/-- **θ = 0.6405**: the strengthening of `Conj6.T6_holds` -/
theorem theta_holds : Theta 6405 10000 := ⟨2 ^ 100, fun b hb h5 => theta_at hb h5⟩

theorem T6_of_theta (h : Theta 6405 10000) : Conj6.T6 := by
  obtain ⟨B, hB⟩ := h
  refine ⟨B, fun b hb h5 => ?_⟩
  obtain ⟨n, ℓ₂, ℓ₃, h1, h2, h3, h4, h5', P₂, P₃, hP₂, hP₃, hc⟩ := hB b hb h5
  exact ⟨n, ℓ₂, ℓ₃, h1, h2, h3, h4, h5', P₂, P₃, hP₂, hP₃, by omega⟩

/-- in his terms -/
theorem theta_I {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ n ∈ Niceness.I b, 6405 * b ≤ 10000 * Niceness.distinctLetters b n := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  obtain ⟨n, ℓ₂, ℓ₃, hsum, h2a, h2b, h3a, h3b, P₂, P₃, hP₂, hP₃, hcard⟩ := theta_at hb h5
  have hl2 := Conj6.len_eq hb2 h2a h2b
  have hl3 := Conj6.len_eq hb2 h3a h3b
  refine ⟨n, Conj6.mem_I hb2 (by rw [hl2, hl3]; exact hsum), ?_⟩
  have hle := Conj6.card_le_distinctLetters hb2 hl2 hl3 P₂ P₃ hP₂ hP₃
  exact le_trans hcard (Nat.mul_le_mul_left 10000 hle)

/-- his conjecture 6 with θ = 0.6405 in place of 0.633 -/
theorem conj6_theta : ∃ B : ℕ, ∀ b : ℕ, B ≤ b → Niceness.Admissible b →
    ∃ n ∈ Niceness.I b, (6405 / 10000 : ℝ) * b ≤ Niceness.distinctLetters b n := by
  refine ⟨2 ^ 100, fun b hb hadm => ?_⟩
  obtain ⟨n, hn, h⟩ := theta_I hb hadm.1
  refine ⟨n, hn, ?_⟩
  have h' : ((6405 * b : ℕ) : ℝ) ≤ ((10000 * Niceness.distinctLetters b n : ℕ) : ℝ) := by
    exact_mod_cast h
  push_cast at h'
  linarith

end Edge
