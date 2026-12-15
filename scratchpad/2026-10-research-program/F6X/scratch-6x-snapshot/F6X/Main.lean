import F6X.Count
import F6X.Cert

/-!
# F6X.Main: conjecture 6, constructive form, for every admissible `k ≥ 29`, with the root of `F6A`
(BLUEPRINT-F6X §1, §7). Everything in this file is proved from the lemmas of the other modules.
-/

namespace F6X

open F6A Finset

/-- **the digit values of the extended set are letters of the word of `root k`** -/
theorem GsetX_sub {k : ℕ} (h : Side k) (hh : HeadOK k) :
    GsetX k ⊆ (Niceness.word (2 ^ k) 2 3 (root k)).toFinset := by
  have hb := two_le_pow h
  intro v hv
  unfold GsetX at hv
  simp only [Finset.mem_union, Finset.mem_image] at hv
  rcases hv with ((hv | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩)
  · exact Gset_sub h hh hv
  · obtain ⟨hi, hr, -, -, -⟩ := mem_IT00 hx
    rw [List.mem_toFinset]
    unfold Niceness.word
    rw [List.mem_append]
    right
    have e : fT0 k x = Niceness.dig (2 ^ k) (root k ^ 3) (posC k 0 x.1 x.2) := (dig_T0 h hi hr).symm
    rw [e]
    exact digit_mem hb ((pos_lt h hh hi (mem_rowsC_lt hr)).1 0 (by norm_num))
  · obtain ⟨hi, hr, -, -, -⟩ := mem_IT23 hx
    rw [List.mem_toFinset]
    unfold Niceness.word
    rw [List.mem_append]
    right
    have e : fT2 k x = Niceness.dig (2 ^ k) (root k ^ 3) (posC k 2 x.1 x.2) := (dig_T2 h hi hr).symm
    rw [e]
    exact digit_mem hb ((pos_lt h hh hi (mem_rowsC_lt hr)).1 2 (by norm_num))

/-- **Theorem T for a certified exponent**: the length equation, and a set of at least `3 b / 4` values each
of which is a digit of `n²` or of `n³` -/
theorem theoremX {k : ℕ} (c : Cert k) :
    Niceness.len (2 ^ k) (root k ^ 2) + Niceness.len (2 ^ k) (root k ^ 3) = 2 ^ k
      ∧ GsetX k ⊆ (Niceness.word (2 ^ k) 2 3 (root k)).toFinset
      ∧ 3 * 2 ^ k ≤ 4 * (GsetX k).card :=
  ⟨root_len c.side c.head, GsetX_sub c.side c.head, count_X c⟩

theorem of_cert {k : ℕ} (c : Cert k) :
    root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (root k) := by
  obtain ⟨hlen, hsub, hcount⟩ := theoremX c
  have hb := two_le_pow c.side
  refine ⟨mem_I hb hlen, ?_⟩
  unfold Niceness.distinctLetters
  have := Finset.card_le_card hsub
  omega

/-- **Conjecture 6, constructive form, for every admissible `k ≥ 29`, with the explicit root of `F6A`.** -/
theorem conj6_constructive_29 : ∀ k : ℕ, 29 ≤ k → ¬ 4 ∣ k →
    F6A.root k ∈ Niceness.I (2 ^ k)
      ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k) := by
  intro k hk h4
  by_cases h36 : 36 ≤ k
  · exact F6A.conj6_constructive k h36 h4
  · have hlt : k < 36 := by omega
    interval_cases k
    · exact of_cert cert_29
    · exact of_cert cert_30
    · exact of_cert cert_31
    · omega
    · exact of_cert cert_33
    · exact of_cert cert_34
    · exact of_cert cert_35

/-- the root, read off a member of the family (`F6A.family_root` from `2 ^ 29`) -/
theorem family_root_29 {b : ℕ} (hb : b ∈ Niceness.powTwoFamily) (hB : 2 ^ 29 ≤ b) :
    ∃ n ∈ Niceness.I b, 3 * b ≤ 4 * Niceness.distinctLetters b n := by
  obtain ⟨k, -, h4, rfl⟩ := hb
  have hk : 29 ≤ k := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 2)).1 hB
  exact ⟨F6A.root k, (conj6_constructive_29 k hk h4).1, (conj6_constructive_29 k hk h4).2⟩

end F6X
