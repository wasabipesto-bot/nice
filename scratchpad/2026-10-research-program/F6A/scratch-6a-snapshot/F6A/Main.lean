import F6A.Count
import F6A.Length

/-!
# F6A.Main: the bridge to `Niceness.I`, `Niceness.distinctLetters` and the final theorems
(BLUEPRINT-F6A §1). Everything in this file is proved from the lemmas of the other modules.
-/

namespace F6A

open Finset

/-- a digit at a position below the length is a letter of the digit list (conj6 `Bridge.digit_mem_digits`) -/
theorem digit_mem {b x i : ℕ} (hb : 2 ≤ b) (hi : i < Niceness.len b x) :
    Niceness.dig b x i ∈ Nat.digits b x := by
  unfold Niceness.len at hi
  unfold Niceness.dig
  have h := Nat.getD_digits x i hb
  rw [List.getD_eq_getElem _ _ hi] at h
  rw [← h]
  exact List.getElem_mem hi

theorem two_le_pow {k : ℕ} (h : Side k) : 2 ≤ 2 ^ k := by
  have := h.k12
  calc 2 = 2 ^ 1 := by norm_num
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)

theorem mem_IS {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IS k) : x.1 < ss k ∧ x.2 ∈ rowsS k ∧ x.2 < mm k := by
  unfold IS at hx
  rw [Finset.mem_product, Finset.mem_range] at hx
  refine ⟨hx.1, hx.2, ?_⟩
  have := hx.2
  unfold rowsS at this
  rw [Finset.mem_filter, Finset.mem_range] at this
  exact this.1

theorem mem_rowsC_lt {k r : ℕ} (hr : r ∈ rowsC k) : r < mm k := by
  unfold rowsC at hr
  rw [Finset.mem_filter, Finset.mem_range] at hr
  exact hr.1

theorem mem_IT02 {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IT02 k) : x.1 < ss k ∧ x.2 ∈ rowsC k ∧ x.2 < mm k := by
  unfold IT02 at hx
  rw [Finset.mem_product, Finset.mem_range, Finset.mem_filter] at hx
  exact ⟨hx.1, hx.2.1, mem_rowsC_lt hx.2.1⟩

theorem mem_IT1 {k : ℕ} {x : ℕ × ℕ} (hx : x ∈ IT1 k) : x.1 < ss k ∧ x.2 ∈ rowsC k ∧ x.2 < mm k := by
  unfold IT1 IT1all at hx
  rw [Finset.mem_filter, Finset.mem_product, Finset.mem_range, Finset.mem_filter] at hx
  exact ⟨hx.1.1, hx.1.2.1, mem_rowsC_lt hx.1.2.1⟩

/-- **the proved digit values are letters of the word of `root k`** -/
theorem Gset_sub {k : ℕ} (h : Side k) (hh : HeadOK k) :
    Gset k ⊆ (Niceness.word (2 ^ k) 2 3 (root k)).toFinset := by
  have hb := two_le_pow h
  intro v hv
  rw [List.mem_toFinset]
  unfold Niceness.word
  rw [List.mem_append]
  unfold Gset at hv
  simp only [Finset.mem_union, Finset.mem_image] at hv
  rcases hv with ((((⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩)
  · obtain ⟨hi, hr, hrm⟩ := mem_IS hx
    left
    have e : fS0 k x = Niceness.dig (2 ^ k) (root k ^ 2) (posS k 0 x.1 x.2) := (dig_S0 h hi hr).symm
    rw [e]
    exact digit_mem hb ((pos_lt h hh hi hrm).2 0 (by norm_num))
  · obtain ⟨hi, hr, hrm⟩ := mem_IS hx
    left
    have e : fS1 k x = Niceness.dig (2 ^ k) (root k ^ 2) (posS k 1 x.1 x.2) := (dig_S1 h hi hr).symm
    rw [e]
    exact digit_mem hb ((pos_lt h hh hi hrm).2 1 (by norm_num))
  · obtain ⟨hi, hr, hrm⟩ := mem_IT02 hx
    right
    have e : fT0 k x = Niceness.dig (2 ^ k) (root k ^ 3) (posC k 0 x.1 x.2) := (dig_T0 h hi hr).symm
    rw [e]
    exact digit_mem hb ((pos_lt h hh hi hrm).1 0 (by norm_num))
  · obtain ⟨hi, hr, hrm⟩ := mem_IT1 hx
    right
    have e : fT1 k x = Niceness.dig (2 ^ k) (root k ^ 3) (posC k 1 x.1 x.2) := (dig_T1 h hi hr).symm
    rw [e]
    exact digit_mem hb ((pos_lt h hh hi hrm).1 1 (by norm_num))
  · obtain ⟨hi, hr, hrm⟩ := mem_IT02 hx
    right
    have e : fT2 k x = Niceness.dig (2 ^ k) (root k ^ 3) (posC k 2 x.1 x.2) := (dig_T2 h hi hr).symm
    rw [e]
    exact digit_mem hb ((pos_lt h hh hi hrm).1 2 (by norm_num))

/-- **Theorem T (convenient form).** For every admissible `k ≥ 36`: the length equation, and a set of at
least `3 b / 4` values each of which is a digit of `n²` or of `n³`. -/
theorem theoremT {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    Niceness.len (2 ^ k) (root k ^ 2) + Niceness.len (2 ^ k) (root k ^ 3) = 2 ^ k
      ∧ Gset k ⊆ (Niceness.word (2 ^ k) 2 3 (root k)).toFinset
      ∧ 3 * 2 ^ k ≤ 4 * (Gset k).card :=
  ⟨root_len (side_of_ge hk h4) (head_of_ge hk h4), Gset_sub (side_of_ge hk h4) (head_of_ge hk h4),
    count_main hk h4⟩

/-- **Conjecture 6, constructive form, for every admissible `k ≥ 36`, with the explicit root.** -/
theorem conj6_constructive : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k →
    root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (root k) := by
  intro k hk h4
  obtain ⟨hlen, hsub, hcount⟩ := theoremT hk h4
  have hb := two_le_pow (side_of_ge hk h4)
  refine ⟨mem_I hb hlen, ?_⟩
  unfold Niceness.distinctLetters
  have := Finset.card_le_card hsub
  omega

/-- the root, read off a member of the family -/
theorem family_root {b : ℕ} (hb : b ∈ Niceness.powTwoFamily) (hB : 2 ^ 36 ≤ b) :
    ∃ n ∈ Niceness.I b, 3 * b ≤ 4 * Niceness.distinctLetters b n := by
  obtain ⟨k, _, h4, rfl⟩ := hb
  have hk : 36 ≤ k := by
    by_contra hlt
    have : 2 ^ k < 2 ^ 36 := Nat.pow_lt_pow_right (by norm_num) (by omega)
    omega
  exact ⟨root k, (conj6_constructive k hk h4).1, (conj6_constructive k hk h4).2⟩

theorem theta_ok : 1 - Real.exp (-1) < (3 / 4 : ℝ) := by
  have h := Real.exp_one_lt_d9
  rw [Real.exp_neg]
  have hpos : (0 : ℝ) < Real.exp 1 := Real.exp_pos 1
  have : (1 / 4 : ℝ) < (Real.exp 1)⁻¹ := by
    rw [lt_inv_comm₀ (by norm_num) hpos]
    norm_num
    linarith
  linarith

/-- **`Niceness.conj6` restricted to the family `ℬ`, with `θ = 3/4`.** -/
theorem conj6_family : ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b →
    b ∈ Niceness.powTwoFamily → ∃ n ∈ Niceness.I b, θ * b ≤ Niceness.distinctLetters b n := by
  refine ⟨3 / 4, theta_ok, 2 ^ 36, ?_⟩
  intro b hB hb
  obtain ⟨n, hn, h⟩ := family_root hb hB
  refine ⟨n, hn, ?_⟩
  have h' : (3 * (b : ℝ)) ≤ 4 * (Niceness.distinctLetters b n : ℝ) := by exact_mod_cast h
  linarith

end F6A
