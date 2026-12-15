import NicenessConjectures.Basic
import C6K.Fields

/-! C6-KERNEL spike: the correctness lemma for design 2 (`C6K.ok2`), against the pinned definitions.
`ok2_sound` is the statement wanted; it rests on `spread_fld`, `sortB_fld` and `changes2_le` in `C6K.Fields`. -/

open Niceness

namespace C6K

/-- The length of `Nat.digits` from two-sided bounds (proved). -/
theorem digits_length_of_bounds {b x l : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ l)
    (h1 : b ^ (l - 1) ≤ x) (h2 : x < b ^ l) : (Nat.digits b x).length = l := by
  have hx : x ≠ 0 := by
    intro h; subst h; have := Nat.one_le_pow (l - 1) b (by omega); omega
  rw [Nat.length_digits b x (by omega) hx]
  have hlog : Nat.log b x = l - 1 := by
    apply Nat.log_eq_of_pow_le_of_lt_pow h1
    rwa [show l - 1 + 1 = l by omega]
  omega

theorem mem_digits_of_lt {b x i : ℕ} (hb : 2 ≤ b) (hi : i < (Nat.digits b x).length) :
    x / b ^ i % b ∈ Nat.digits b x := by
  rw [← Nat.getD_digits x i hb, List.getD_eq_getElem _ _ hi]; exact List.getElem_mem hi

theorem fld_pow (k x i : ℕ) : fld k x i = x / (2 ^ k) ^ i % 2 ^ k := by
  rw [fld, ← pow_mul]

/-- (D) The fields of the re-packed word are digits of n² or n³. -/
theorem word2_fields (k l2 l3 n : ℕ) (hk : 1 ≤ k)
    (h2 : n ^ 2 < (2 ^ k) ^ l2) (h3 : n ^ 3 < (2 ^ k) ^ l3) (hs : l2 + l3 = 2 ^ k)
    (e2 : (Nat.digits (2 ^ k) (n ^ 2)).length = l2) (e3 : (Nat.digits (2 ^ k) (n ^ 3)).length = l3) :
    word2 k l2 n < 2 ^ ((k + 1) * 2 ^ k) ∧
    (∀ i < 2 ^ k, fld (k + 1) (word2 k l2 n) i < 2 ^ k) ∧
    fset (k + 1) (2 ^ k) (word2 k l2 n) ⊆ (Niceness.word (2 ^ k) 2 3 n).toFinset := by
  have hb : 2 ≤ 2 ^ k := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  rw [← pow_mul] at h2 h3
  set W := n ^ 2 + (n ^ 3 <<< (k * l2)) with hW
  have hWlt : W < 2 ^ (k * 2 ^ k) := by
    rw [hW, Nat.shiftLeft_eq, ← hs, Nat.mul_add, pow_add]
    have : (n ^ 3 + 1) * 2 ^ (k * l2) ≤ 2 ^ (k * l3) * 2 ^ (k * l2) := Nat.mul_le_mul_right _ h3
    rw [Nat.add_mul, one_mul] at this
    rw [Nat.mul_comm (2 ^ (k * l2))]; omega
  have hWlt' : W < 2 ^ ((k + 1) * 2 ^ k) :=
    lt_of_lt_of_le hWlt (Nat.pow_le_pow_right (by norm_num) (Nat.mul_le_mul_right _ (by omega)))
  have hg : ∀ g, fld ((k + 1) * 2 ^ k) W g < 2 ^ (k * 2 ^ k) := fun g =>
    lt_of_le_of_lt (le_trans (Nat.mod_le _ _) (Nat.div_le_self _ _)) hWlt
  obtain ⟨r1, r2⟩ := spread_fld k k le_rfl W hWlt' hg
  have hfi : ∀ i < 2 ^ k, fld (k + 1) (word2 k l2 n) i = fld k W i := by
    intro i hi
    show fld (k + 1) (spread k k W) i = _
    rw [r2, Nat.div_eq_of_lt hi, Nat.mod_eq_of_lt hi, fld_zero,
      Nat.mod_eq_of_lt hWlt']
  refine ⟨r1, fun i hi => by rw [hfi i hi]; exact fld_lt _ _ _, ?_⟩
  intro v hv
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hv
  have hi' := Finset.mem_range.mp hi
  rw [hfi i hi', hW, fld_add, fld_shl]
  · rw [List.mem_toFinset, Niceness.word, List.mem_append]
    by_cases hl : l2 ≤ i
    · right
      rw [fld_eq_zero_of_lt h2 hl, if_pos hl, Nat.zero_add, fld_pow]
      exact mem_digits_of_lt hb (by omega)
    · left
      rw [if_neg hl, Nat.add_zero, fld_pow]
      exact mem_digits_of_lt hb (by omega)
  · intro j
    rw [fld_shl]
    split_ifs with hl
    · rw [fld_eq_zero_of_lt h2 hl, Nat.zero_add]; exact fld_lt _ _ _
    · rw [Nat.add_zero]; exact fld_lt _ _ _

/-- (C) Every field of the sorting network's output is a field of its input. -/
theorem sortB_fields (k x : ℕ) (hx : x < 2 ^ ((k + 1) * 2 ^ k)) :
    sortB k (k + 1) k x < 2 ^ ((k + 1) * 2 ^ k) ∧
    fset (k + 1) (2 ^ k) (sortB k (k + 1) k x) ⊆ fset (k + 1) (2 ^ k) x := by
  obtain ⟨s1, s2⟩ := sortB_fld k (k + 1) (by omega) k x le_rfl hx
  refine ⟨s1, fun v hv => ?_⟩
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hv
  obtain ⟨i', hi', e⟩ := s2 i (Finset.mem_range.mp hi)
  exact Finset.mem_image.mpr ⟨i', Finset.mem_range.mpr hi', e.symm⟩

/-- The correctness lemma: a passing kernel check gives the output condition of
`Niceness.conj6constructive` at b = 2^k. Proved from the three lemmas above. -/
theorem ok2_sound (k l2 l3 n : ℕ) (hk : 1 ≤ k) (h : ok2 k l2 l3 n = true) :
    n ∈ I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * distinctLetters (2 ^ k) n := by
  simp only [ok2, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨hs, hn⟩, a1⟩, a2⟩, c1⟩, c2⟩, hsort⟩, hcount⟩ := h
  have hb : 2 ≤ 2 ^ k := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have hl2 : 1 ≤ l2 := by
    rcases Nat.eq_zero_or_pos l2 with h0 | h0
    · subst h0; simp at a2; have : n = 0 := by nlinarith [a2]
      subst this; simp at c1
    · exact h0
  have hl3 : 1 ≤ l3 := by
    rcases Nat.eq_zero_or_pos l3 with h0 | h0
    · subst h0; simp at c2; have : n = 0 := by nlinarith [c2]
      subst this; simp at a1
    · exact h0
  have e2 := digits_length_of_bounds hb hl2 a1 a2
  have e3 := digits_length_of_bounds hb hl3 c1 c2
  refine ⟨?_, ?_⟩
  · unfold I lengthRoots rootBound len
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ?_, ?_⟩
    · simpa using hn
    · rw [e2, e3, hs]
  · obtain ⟨wb, wf, ws⟩ := word2_fields k l2 l3 n hk a2 c2 hs e2 e3
    obtain ⟨sb, ss⟩ := sortB_fields k (word2 k l2 n) wb
    have sf : ∀ i < 2 ^ k, fld (k + 1) (sortB k (k + 1) k (word2 k l2 n)) i < 2 ^ k := by
      intro i hi
      have hm : fld (k + 1) (sortB k (k + 1) k (word2 k l2 n)) i ∈
          fset (k + 1) (2 ^ k) (sortB k (k + 1) k (word2 k l2 n)) :=
        Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hi, rfl⟩
      obtain ⟨i', hi', he⟩ := Finset.mem_image.mp (ss hm)
      rw [← he]; exact wf i' (Finset.mem_range.mp hi')
    have hc := changes2_le k _ hk sb sf hsort
    have hcard := Finset.card_le_card (ss.trans ws)
    unfold distinctLetters
    omega

end C6K
