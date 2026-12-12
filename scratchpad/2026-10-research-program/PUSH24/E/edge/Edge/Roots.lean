import Edge.Defs

/-! # Edge.Roots: the roots of `Niceness.I b` (BLUEPRINT-E §4 E-D4, §5.8)

`mu_near` proved (scratch `Try2`); the rest proved in M1 (runner EA). -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-- the lengths of the powers of a nonzero `n` against `Nat.log b n` -/
theorem len_pow_bounds {b n : ℕ} (hb : 2 ≤ b) (hn : n ≠ 0) (e : ℕ) (he : 1 ≤ e) :
    e * Nat.log b n + 1 ≤ Niceness.len b (n ^ e) ∧ Niceness.len b (n ^ e) ≤ e * (Nat.log b n + 1) := by
  unfold Niceness.len
  rw [Nat.length_digits b (n ^ e) (by omega) (pow_ne_zero e hn)]
  constructor
  · have hpow : b ^ (e * Nat.log b n) ≤ n ^ e := by
      rw [mul_comm, pow_mul]; exact Nat.pow_le_pow_left (Nat.pow_log_le_self b hn) e
    have := Nat.le_log_of_pow_le (by omega : 1 < b) hpow
    omega
  · have hlt : n ^ e < b ^ (e * (Nat.log b n + 1)) := by
      rw [mul_comm, pow_mul]
      exact Nat.pow_lt_pow_left (Nat.lt_pow_succ_log_self (by omega) n) (by omega)
    have := Nat.log_lt_of_lt_pow (pow_ne_zero e hn) hlt
    omega

/-- the length equation of a root of `I b` -/
theorem I_len_sum {b n : ℕ} (h : n ∈ Niceness.I b) :
    Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b := by
  unfold Niceness.I Niceness.lengthRoots at h
  exact (Finset.mem_filter.1 h).2

/-- a root of `I b` is not `0`, and `LL b = Nat.log b n + 1` -/
theorem root_log {b n : ℕ} (hb : 2 ≤ b) (h : n ∈ Niceness.I b) :
    n ≠ 0 ∧ Conj6.LL b = Nat.log b n + 1 := by
  have hsum := I_len_sum h
  have hn : n ≠ 0 := by
    rintro rfl
    simp [Niceness.len] at hsum
    omega
  obtain ⟨a2, b2⟩ := len_pow_bounds hb hn 2 (by norm_num)
  obtain ⟨a3, b3⟩ := len_pow_bounds hb hn 3 (by norm_num)
  refine ⟨hn, ?_⟩
  unfold Conj6.LL
  omega

/-- the lengths of the powers of a root -/
theorem root_lens {b n : ℕ} (hb : 2 ≤ b) (h : n ∈ Niceness.I b) :
    2 * Conj6.LL b - 1 ≤ Niceness.len b (n ^ 2) ∧ 3 * Conj6.LL b - 2 ≤ Niceness.len b (n ^ 3) := by
  obtain ⟨hn, hL⟩ := root_log hb h
  obtain ⟨a2, -⟩ := len_pow_bounds hb hn 2 (by norm_num)
  obtain ⟨a3, -⟩ := len_pow_bounds hb hn 3 (by norm_num)
  rw [hL]
  omega

/-- a root of `I b` has exactly `LL b = (b+3)/5` digits -/
theorem root_len {b n : ℕ} (hb : 2 ≤ b) (h : n ∈ Niceness.I b) :
    b ^ (Conj6.LL b - 1) ≤ n ∧ n < b ^ Conj6.LL b := by
  obtain ⟨hn, hL⟩ := root_log hb h
  rw [hL, Nat.add_sub_cancel]
  exact ⟨Nat.pow_log_le_self b hn, Nat.lt_pow_succ_log_self (by omega) n⟩

/-- `Niceness.len b` is monotone -/
theorem len_mono {b x y : ℕ} (hb : 2 ≤ b) (hxy : x ≤ y) : Niceness.len b x ≤ Niceness.len b y := by
  unfold Niceness.len
  rw [Nat.digits_length_le_iff (by omega)]
  exact lt_of_le_of_lt hxy (Nat.lt_base_pow_length_digits (by omega))

/-- `I b` is order-convex -/
theorem I_convex {b n₁ n n₂ : ℕ} (hb : 2 ≤ b) (h₁ : n₁ ∈ Niceness.I b) (h₂ : n₂ ∈ Niceness.I b)
    (h1 : n₁ ≤ n) (h2 : n ≤ n₂) : n ∈ Niceness.I b := by
  apply Conj6.mem_I hb
  have e1 := I_len_sum h₁
  have e2 := I_len_sum h₂
  have a2 := len_mono hb (Nat.pow_le_pow_left h1 2)
  have a3 := len_mono hb (Nat.pow_le_pow_left h1 3)
  have c2 := len_mono hb (Nat.pow_le_pow_left h2 2)
  have c3 := len_mono hb (Nat.pow_le_pow_left h2 3)
  omega

/-- `I b` contains a block of `b ^ (LL b - 1)` consecutive integers -/
theorem card_I_ge {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    b ^ (Conj6.LL b - 1) ≤ (Niceness.I b).card := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  obtain ⟨c₀, ℓ₂, ℓ₃, hsum, -, -, -, -, hall⟩ := Conj6.lead_ok hb h5
  have hsub : Ico (c₀ * b ^ (Conj6.LL b - 1)) ((c₀ + 1) * b ^ (Conj6.LL b - 1)) ⊆ Niceness.I b := by
    intro n hn
    rw [Finset.mem_Ico] at hn
    obtain ⟨r1, r2, r3, r4⟩ := hall n hn.1 hn.2
    apply Conj6.mem_I hb2
    rw [Conj6.len_eq hb2 r1 r2, Conj6.len_eq hb2 r3 r4, hsum]
  have hc := Finset.card_le_card hsub
  rw [Nat.card_Ico, add_mul, one_mul, Nat.add_sub_cancel_left] at hc
  exact hc

open Classical in
/-- the roots whose block of length `b ^ m` is not contained in `I b` -/
theorem card_partial_le {b m : ℕ} (hb : 2 ≤ b) :
    ((Niceness.I b).filter (fun n =>
        ¬ ∀ n' ∈ Finset.Ico (n / b ^ m * b ^ m) ((n / b ^ m + 1) * b ^ m), n' ∈ Niceness.I b)).card
      ≤ 2 * b ^ m := by
  classical
  have hB : 0 < b ^ m := pow_pos (by omega) m
  generalize b ^ m = B at hB ⊢
  rcases (Niceness.I b).eq_empty_or_nonempty with hI | hI
  · rw [hI]; simp
  have hdiv : ∀ n k : ℕ, n / B * B ≤ k → k < n / B * B + B → k / B = n / B := by
    intro n k h1 h2
    apply le_antisymm
    · have : k / B < n / B + 1 := (Nat.div_lt_iff_lt_mul hB).2 (by rw [add_one_mul]; exact h2)
      omega
    · exact (Nat.le_div_iff_mul_le hB).2 h1
  have hblk : ∀ n : ℕ, n / B * B ≤ n ∧ n < n / B * B + B := by
    intro n
    refine ⟨Nat.div_mul_le_self n B, ?_⟩
    have h1 := Nat.div_add_mod n B
    have h2 := Nat.mod_lt n hB
    rw [mul_comm] at h1
    omega
  set lo := (Niceness.I b).min' hI
  set hi := (Niceness.I b).max' hI
  refine le_trans (card_le_card (t := Ico (lo / B * B) (lo / B * B + B) ∪ Ico (hi / B * B) (hi / B * B + B))
    ?_) (le_trans (card_union_le _ _) ?_)
  · intro n hn
    simp only [mem_filter] at hn
    obtain ⟨hnI, hnot⟩ := hn
    simp only [not_forall] at hnot
    obtain ⟨n', hn', hn'I⟩ := hnot
    rw [mem_Ico, add_one_mul] at hn'
    have hlo : lo ≤ n := Finset.min'_le _ _ hnI
    have hhi : n ≤ hi := Finset.le_max' _ _ hnI
    have hloI : lo ∈ Niceness.I b := Finset.min'_mem _ _
    have hhiI : hi ∈ Niceness.I b := Finset.max'_mem _ _
    obtain ⟨k1, k2⟩ := hblk n
    rw [mem_union, mem_Ico, mem_Ico]
    rcases lt_or_ge n' lo with h' | h'
    · have e : lo / B = n / B := hdiv n lo (by omega) (by omega)
      left; rw [e]; exact ⟨k1, k2⟩
    · rcases le_or_gt n' hi with h'' | h''
      · exact absurd (I_convex hb hloI hhiI h' h'') hn'I
      · have e : hi / B = n / B := hdiv n hi (by omega) (by omega)
        right; rw [e]; exact ⟨k1, k2⟩
  · rw [Nat.card_Ico, Nat.card_Ico]
    omega

/-- a block is the disjoint union of its fibres -/
theorem card_block_fibres (b s T H : ℕ) (hb : 1 ≤ b) (P : ℕ → Prop) [DecidablePred P] :
    ((Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T))).filter P).card
      = ∑ a ∈ range (b ^ s),
          ((range (b ^ T)).filter (fun x => P (H * b ^ (s + T) + a + x * b ^ s))).card := by
  have hBs : 0 < b ^ s := pow_pos (by omega) s
  have hBT : 0 < b ^ T := pow_pos (by omega) T
  rw [Finset.card_eq_sum_card_fiberwise (f := fun n => n % b ^ s) (t := range (b ^ s))
    (fun n _ => by simp only [Finset.mem_coe, Finset.mem_range]; exact Nat.mod_lt _ hBs)]
  apply Finset.sum_congr rfl
  intro a ha
  rw [Finset.mem_range] at ha
  rw [pow_add]
  generalize b ^ s = B at hBs ha ⊢
  generalize b ^ T = C at hBT ⊢
  have hM : H * (B * C) = H * C * B := by ring
  have hmod : ∀ x : ℕ, (H * (B * C) + a + x * B) % B = a := by
    intro x
    rw [hM, show H * C * B + a + x * B = a + (H * C + x) * B by ring, Nat.add_mul_mod_self_right,
      Nat.mod_eq_of_lt ha]
  have hkey : ∀ n : ℕ, H * (B * C) ≤ n → n % B = a →
      H * (B * C) + a + (n - H * (B * C)) / B * B = n := by
    intro n h1 h2
    obtain ⟨d, rfl⟩ : ∃ d, n = H * (B * C) + d := ⟨n - H * (B * C), by omega⟩
    rw [Nat.add_sub_cancel_left]
    have hd : d % B = a := by
      rw [← h2, hM, Nat.add_comm, Nat.add_mul_mod_self_right]
    have := Nat.div_add_mod d B
    rw [hd] at this
    rw [mul_comm] at this
    omega
  symm
  apply Finset.card_nbij' (fun x => H * (B * C) + a + x * B) (fun n => (n - H * (B * C)) / B)
  · intro x hx
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range, Finset.mem_Ico] at hx ⊢
    refine ⟨⟨⟨by omega, ?_⟩, hx.2⟩, hmod x⟩
    have : (x + 1) * B ≤ C * B := Nat.mul_le_mul_right B hx.1
    have : (H + 1) * (B * C) = H * (B * C) + C * B := by ring
    rw [this]
    nlinarith
  · intro n hn
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range, Finset.mem_Ico] at hn ⊢
    obtain ⟨⟨⟨h1, h2⟩, hP⟩, h3⟩ := hn
    refine ⟨?_, by rw [hkey n h1 h3]; exact hP⟩
    rw [Nat.div_lt_iff_lt_mul hBs]
    have : (H + 1) * (B * C) = H * (B * C) + C * B := by ring
    omega
  · intro x hx
    simp only
    rw [Nat.add_assoc, Nat.add_sub_cancel_left, Nat.add_mul_div_right _ _ hBs,
      Nat.div_eq_of_lt ha, Nat.zero_add]
  · intro n hn
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_Ico] at hn
    exact hkey n hn.1.1.1 hn.2

/-- the letters of a digit list are its digits at the positions below its length -/
theorem digits_toFinset {b : ℕ} (hb : 2 ≤ b) (x : ℕ) :
    (Nat.digits b x).toFinset = (range (Niceness.len b x)).image (fun i => x / b ^ i % b) := by
  ext v
  rw [List.mem_toFinset, Finset.mem_image]
  constructor
  · intro hv
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 hv
    refine ⟨i, Finset.mem_range.2 hi, ?_⟩
    have h := Nat.getD_digits x i hb
    rw [List.getD_eq_getElem _ _ hi] at h
    exact h.symm
  · rintro ⟨i, hi, rfl⟩
    exact Conj6.digit_mem_digits hb (Finset.mem_range.1 hi)

/-- all digits: his `distinctLetters` as the number of values of `n² / b^i % b`, `n³ / b^i % b` -/
theorem distinctLetters_eq {b : ℕ} (hb : 2 ≤ b) (n : ℕ) :
    Niceness.distinctLetters b n =
      ((range (Niceness.len b (n ^ 2))).image (fun i => n ^ 2 / b ^ i % b) ∪
        (range (Niceness.len b (n ^ 3))).image (fun i => n ^ 3 / b ^ i % b)).card := by
  unfold Niceness.distinctLetters Niceness.word
  rw [List.toFinset_append, digits_toFinset hb, digits_toFinset hb]

/-- the number of distinct values against the number of values missing from the positions of `G` -/
theorem distinct_vs_missing {b n : ℕ} (hb : 2 ≤ b) (hn : n ∈ Niceness.I b) (G : Finset (ℕ × ℕ))
    (hG : ∀ p ∈ G, (p.1 = 2 ∧ p.2 < 2 * Conj6.LL b - 1) ∨ (p.1 = 3 ∧ p.2 < 3 * Conj6.LL b - 2)) :
    b - missing b G n ≤ Niceness.distinctLetters b n ∧
      Niceness.distinctLetters b n + G.card ≤ (b - missing b G n) + b := by
  classical
  rw [distinctLetters_eq hb]
  obtain ⟨l2, l3⟩ := root_lens hb hn
  have hsum := I_len_sum hn
  generalize Niceness.len b (n ^ 2) = ℓ₂ at l2 hsum ⊢
  generalize Niceness.len b (n ^ 3) = ℓ₃ at l3 hsum ⊢
  set A : Finset (ℕ × ℕ) := ({2} : Finset ℕ) ×ˢ range ℓ₂ ∪ ({3} : Finset ℕ) ×ˢ range ℓ₃ with hAdef
  have hA : ((range ℓ₂).image (fun i => n ^ 2 / b ^ i % b) ∪
      (range ℓ₃).image (fun i => n ^ 3 / b ^ i % b)) = A.image (fun p => dg b p n) := by
    ext v
    simp only [hAdef, mem_union, mem_image, mem_product, mem_singleton, mem_range, dg]
    constructor
    · rintro (⟨i, hi, rfl⟩ | ⟨i, hi, rfl⟩)
      · exact ⟨(2, i), Or.inl ⟨rfl, hi⟩, rfl⟩
      · exact ⟨(3, i), Or.inr ⟨rfl, hi⟩, rfl⟩
    · rintro ⟨⟨e, i⟩, hp, hv⟩
      simp only at hp hv
      rcases hp with ⟨rfl, hi⟩ | ⟨rfl, hi⟩
      · exact Or.inl ⟨i, hi, hv⟩
      · exact Or.inr ⟨i, hi, hv⟩
  have hAcard : A.card = b := by
    rw [hAdef, card_union_of_disjoint, card_product, card_product, card_singleton, card_singleton,
      card_range, card_range]
    · omega
    · rw [Finset.disjoint_left]
      intro p h1 h2
      simp only [mem_product, mem_singleton] at h1 h2
      omega
  have hGA : G ⊆ A := by
    intro p hp
    simp only [hAdef, mem_union, mem_product, mem_singleton, mem_range]
    rcases hG p hp with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · left; exact ⟨h1, by omega⟩
    · right; exact ⟨h1, by omega⟩
  have hV : (range b).filter (fun v => ¬ ∀ p ∈ G, dg b p n ≠ v) = G.image (fun p => dg b p n) := by
    ext v
    simp only [mem_filter, mem_range, mem_image, not_forall, not_not]
    constructor
    · rintro ⟨-, p, hp, hv⟩
      exact ⟨p, hp, hv⟩
    · rintro ⟨p, hp, rfl⟩
      exact ⟨Nat.mod_lt _ (by omega), p, hp, rfl⟩
  have hsplit := card_filter_add_card_filter_not (s := range b) (fun v => ∀ p ∈ G, dg b p n ≠ v)
  rw [hV, card_range] at hsplit
  have hmiss : missing b G n = ((range b).filter (fun v => ∀ p ∈ G, dg b p n ≠ v)).card := by
    unfold missing; congr 1
  rw [← hmiss] at hsplit
  rw [hA]
  have hlow : (G.image (fun p => dg b p n)).card ≤ (A.image (fun p => dg b p n)).card :=
    card_le_card (image_subset_image hGA)
  have hup : (A.image (fun p => dg b p n)).card ≤ (G.image (fun p => dg b p n)).card + (A \ G).card := by
    have e : A = G ∪ (A \ G) := (union_sdiff_of_subset hGA).symm
    calc (A.image (fun p => dg b p n)).card
        = ((G ∪ (A \ G)).image (fun p => dg b p n)).card := by rw [← e]
      _ = (G.image (fun p => dg b p n) ∪ (A \ G).image (fun p => dg b p n)).card := by
          rw [image_union]
      _ ≤ (G.image (fun p => dg b p n)).card + ((A \ G).image (fun p => dg b p n)).card :=
          card_union_le _ _
      _ ≤ _ := Nat.add_le_add_left card_image_le _
  have hsd := card_sdiff_add_card_eq_card hGA
  omega

/-- the model mean against `b / e` -/
theorem mu_near {b g : ℕ} (hb : 2 ≤ b) (hg : g ≤ b) :
    -1 ≤ (b : ℝ) * (1 - 1 / (b : ℝ)) ^ g - b * Real.exp (-1) ∧
      (b : ℝ) * (1 - 1 / (b : ℝ)) ^ g - b * Real.exp (-1) ≤ (b : ℝ) - g := by
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hb0 : (0 : ℝ) < b := by linarith
  have hgR : (g : ℝ) ≤ b := by exact_mod_cast hg
  have hg0 : (0 : ℝ) ≤ g := Nat.cast_nonneg g
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = 1 / (b : ℝ) := ⟨_, rfl⟩
  rw [← hu]
  have hbu : (b : ℝ) * u = 1 := by rw [hu]; field_simp
  have hu0 : 0 < u := by rw [hu]; positivity
  have hu1 : u ≤ 1 / 2 := by rw [hu]; exact one_div_le_one_div_of_le (by norm_num) hbR
  have h1u : 0 < 1 - u := by linarith
  have he1 : Real.exp (-1) ≤ 1 := Real.exp_le_one_iff.2 (by norm_num)
  have he0 : 0 < Real.exp (-1) := Real.exp_pos _
  constructor
  · -- `(1-u)^(b-1) ≥ exp(-1)`
    have hb1 : (0 : ℝ) < (b : ℝ) - 1 := by linarith
    have h1 : (1 - u)⁻¹ ≤ Real.exp (1 / ((b : ℝ) - 1)) := by
      have h := Real.add_one_le_exp (1 / ((b : ℝ) - 1))
      have e : (1 - u)⁻¹ = 1 / ((b : ℝ) - 1) + 1 := by
        rw [hu]; field_simp; ring
      rw [e]; exact h
    have h2 : Real.exp (-(1 / ((b : ℝ) - 1))) ≤ 1 - u := by
      rw [Real.exp_neg]
      exact inv_le_of_inv_le₀ h1u h1
    have hkey : Real.exp (-1) ≤ (1 - u) ^ (b - 1) := by
      have hc : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by
        rw [Nat.cast_sub (by omega)]; simp
      calc Real.exp (-1) = (Real.exp (-(1 / ((b : ℝ) - 1)))) ^ (b - 1) := by
            rw [← Real.exp_nat_mul, hc]; congr 1; field_simp
        _ ≤ (1 - u) ^ (b - 1) := pow_le_pow_left₀ (Real.exp_pos _).le h2 _
    have hgb : (1 - u) ^ b ≤ (1 - u) ^ g := pow_le_pow_of_le_one h1u.le (by linarith) hg
    have hbb : (1 - u) ^ b = (1 - u) * (1 - u) ^ (b - 1) := by
      rw [← pow_succ']; congr 1; omega
    have h3 : (b : ℝ) * ((1 - u) * (1 - u) ^ (b - 1)) ≥ ((b : ℝ) - 1) * Real.exp (-1) := by
      have : (b : ℝ) * (1 - u) = (b : ℝ) - 1 := by rw [mul_sub, hbu, mul_one]
      rw [← mul_assoc, this]
      exact mul_le_mul_of_nonneg_left hkey hb1.le
    have h4 : (b : ℝ) * (1 - u) ^ b ≤ (b : ℝ) * (1 - u) ^ g := mul_le_mul_of_nonneg_left hgb hb0.le
    rw [hbb] at h4
    nlinarith
  · have h1 : 1 - u ≤ Real.exp (-u) := Real.one_sub_le_exp_neg u
    have h2 : (1 - u) ^ g ≤ Real.exp (-((g : ℝ) * u)) := by
      calc (1 - u) ^ g ≤ (Real.exp (-u)) ^ g := pow_le_pow_left₀ h1u.le h1 g
        _ = Real.exp (-((g : ℝ) * u)) := by rw [← Real.exp_nat_mul]; congr 1; ring
    have hgu : (g : ℝ) * u ≤ 1 := by nlinarith
    have hgu0 : 0 ≤ (g : ℝ) * u := mul_nonneg hg0 hu0.le
    have h4 := Real.one_sub_le_exp_neg (1 - (g : ℝ) * u)
    have h5 : Real.exp (-1) = Real.exp (-((g : ℝ) * u)) * Real.exp (-(1 - (g : ℝ) * u)) := by
      rw [← Real.exp_add]; congr 1; ring
    have h6 : Real.exp (-((g : ℝ) * u)) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
    have h7 : 0 < Real.exp (-((g : ℝ) * u)) := Real.exp_pos _
    have h3 : Real.exp (-((g : ℝ) * u)) - Real.exp (-1) ≤ 1 - (g : ℝ) * u := by
      rw [h5]; nlinarith
    have h8 : (b : ℝ) * (1 - u) ^ g ≤ (b : ℝ) * Real.exp (-((g : ℝ) * u)) :=
      mul_le_mul_of_nonneg_left h2 hb0.le
    have h9 : (b : ℝ) * (1 - (g : ℝ) * u) = (b : ℝ) - g := by
      rw [mul_sub, mul_one, ← mul_assoc, mul_comm (b : ℝ) (g : ℝ), mul_assoc, hbu, mul_one]
    nlinarith

end Edge
