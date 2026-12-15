import F6P.Dispatch

/-!
# F6P.Main: the program part of the pinned `Niceness.conj6constructive`, conditional on the existence of a root
with the property for each member `2^k` of the pinned family with `k < 36`.

The stored roots are *chosen* from the hypothesis (`Classical.choose`); the program `progP (storedRoot h)` holds
them as constants of its `const` instructions. For `k ≥ 36` the table is passed over and F6R's audited program
runs unchanged (`F6R.main_run`), its root's property from `F6A.conj6_constructive`. Witnesses: `C = 5191`,
exponent 3.
-/

namespace F6P

open Niceness F6R

theorem keys_le : ∀ k ∈ keys, k ≤ 35 := by decide

theorem mem_keys : ∀ k, k < 36 → 3 ≤ k → ¬ 4 ∣ k → k ∈ keys := by
  intro k h36 h3 h4
  interval_cases k <;> first | (exfalso; omega) | simp [keys]

theorem keys_length : keys.length = 25 := rfl

/-- after the table is passed over and the scratch cells are cleared, the memory is the initial one exactly -/
theorem clear_eq (b : ℕ) (m : Mem)
    (hf : ∀ x, x ≠ 101 → x ≠ 102 → x ≠ 103 → m x = (RAM.initState [b]).mem x) :
    execOps clearOps m = (RAM.initState [b]).mem := by
  funext x
  by_cases h1 : x = 101
  · subst h1; simp [clearOps, execOps, Op.exec, Op.dest, Op.val, RAM.initState]
  by_cases h2 : x = 102
  · subst h2; simp [clearOps, execOps, Op.exec, Op.dest, Op.val, RAM.initState]
  by_cases h3 : x = 103
  · subst h3; simp [clearOps, execOps, Op.exec, Op.dest, Op.val, RAM.initState]
  rw [execOps_frame clearOps m x (by simp [clearOps, Op.dest, h1, h2, h3]), hf x h1 h2 h3]

theorem clear_cost (m : Mem) : costOps clearOps m = 3 := by
  simp [clearOps, costOps, Op.cost, RAM.bits]

/-- **k ≥ 36**: the table is passed over, then F6R's program runs from the initial memory and halts by running
off the end of the list -/
theorem progP_large (r : ℕ → ℕ) (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    ∃ t c, RAM.RunsTo (progP r) (RAM.initState [2 ^ k]) t c ∧ t.mem 0 = F6A.root k ∧
      c ≤ 5191 * (2 ^ k) ^ 3 := by
  have hc : CodeAt (progP r) 0 (disp r 0 keys) := codeAt_self _
  have hmiss : ∀ k' ∈ keys, 2 ^ k ≠ 2 ^ k' := by
    intro k' hk' he
    have := keys_le k' hk'
    have := Nat.pow_right_injective le_rfl he
    omega
  obtain ⟨m1, c1, r1, b1, f1⟩ :=
    disp_miss (progP r) r (2 ^ k) keys keys_le hmiss 0 (RAM.initState [2 ^ k]).mem hc (by simp [RAM.initState])
  have ht := disp_codeAt_tail (progP r) r keys 0 hc
  rw [keys_length] at r1 ht b1
  have ht' : CodeAt (progP r) (0 + 8 * 25)
      (clearOps.map Op.toInstr ++ compileFrom (0 + 8 * 25 + 3) segs) := ht
  have h1 : CodeAt (progP r) (0 + 8 * 25) (clearOps.map Op.toInstr) := codeAt_left ht'
  have h2 := codeAt_right ht'
  have hlen : (clearOps.map Op.toInstr).length = 3 := rfl
  rw [hlen] at h2
  have r2 := reaches_ops (progP r) clearOps _ m1 h1
  rw [clear_eq (2 ^ k) m1 f1, clear_cost] at r2
  have hl : clearOps.length = 3 := rfl
  rw [hl] at r2
  obtain ⟨m', c, hr, hroot, hcost⟩ := main_run k hk h4
  have r3 := reaches_prog (progP r) segs _ _ m' c h2 hr
  have hend : RAM.step (progP r) ⟨0 + 8 * 25 + 3 + progLen segs, m'⟩ = none := by
    apply step_end
    simp only [progP, disp_length, keys_length]
    omega
  refine ⟨_, _, runsTo_of_reaches (r1.trans (r2.trans r3)) hend, hroot, ?_⟩
  -- the cost: table 25 · unitB (2^k), clearing 3, F6R's run K0 · b³
  rw [K0_eq] at hcost
  simp only [unitB, bits_two_pow] at b1
  have hx : 2 ^ 36 ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have hkx : k < 2 ^ k := Nat.lt_two_pow_self
  have e3 : (2 ^ k) ^ 3 = 2 ^ k * 2 ^ k * 2 ^ k := by ring
  have hsq : 2 ^ 36 ≤ 2 ^ k * 2 ^ k := le_trans hx (Nat.le_mul_of_pos_left _ (Nat.two_pow_pos k))
  have hcube : 2 ^ 36 * 2 ^ k ≤ (2 ^ k) ^ 3 := by rw [e3]; exact Nat.mul_le_mul_right _ hsq
  have h36 : (2 : ℕ) ^ 36 = 68719476736 := by norm_num
  rw [h36] at hcube hx
  nlinarith

/-- **k < 36**: the unit of `k` is hit; the run loads `r k` and halts -/
theorem progP_small (r : ℕ → ℕ) (k : ℕ) (hk3 : 3 ≤ k) (hk : k < 36) (h4 : ¬ 4 ∣ k)
    (hr : r k ∈ I (2 ^ k)) :
    ∃ t c, RAM.RunsTo (progP r) (RAM.initState [2 ^ k]) t c ∧ t.mem 0 = r k ∧
      c ≤ 5191 * (2 ^ k) ^ 3 := by
  have hc : CodeAt (progP r) 0 (disp r 0 keys) := codeAt_self _
  obtain ⟨t, c, hrun, ht, hcost⟩ :=
    disp_hit (progP r) r k keys keys_le (mem_keys k hk hk3 h4) 0 (RAM.initState [2 ^ k]).mem hc
      (by simp [RAM.initState])
  refine ⟨t, c, hrun, ht, ?_⟩
  have hb := bits_le_of_mem_I hr
  rw [keys_length] at hcost
  simp only [unitB, bits_two_pow] at hcost
  have h8 : 8 ≤ 2 ^ k := by
    calc 8 = 2 ^ 3 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk3
  have hkx : k < 2 ^ k := Nat.lt_two_pow_self
  have hsq : k * 2 ^ k ≤ 2 ^ k * 2 ^ k := Nat.mul_le_mul_right _ hkx.le
  have hcube : (2 ^ k) ^ 3 = 2 ^ k * 2 ^ k * 2 ^ k := by ring
  have hx8x : 8 * 2 ^ k ≤ 2 ^ k * 2 ^ k := Nat.mul_le_mul_right _ h8
  have hxxx : 8 * (2 ^ k * 2 ^ k) ≤ 2 ^ k * 2 ^ k * 2 ^ k := by
    rw [Nat.mul_comm 8]; exact Nat.mul_le_mul_left _ h8
  rw [hcube]
  nlinarith

/-- the stored root of exponent `k`: chosen from the hypothesis, never computed -/
noncomputable def storedRoot
    (h : ∀ k : ℕ, 3 ≤ k → k < 36 → ¬ 4 ∣ k →
          ∃ n, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n)
    (k : ℕ) : ℕ :=
  if hk : 3 ≤ k ∧ k < 36 ∧ ¬ 4 ∣ k then Classical.choose (h k hk.1 hk.2.1 hk.2.2) else 0

theorem storedRoot_spec
    (h : ∀ k : ℕ, 3 ≤ k → k < 36 → ¬ 4 ∣ k →
          ∃ n, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n)
    (k : ℕ) (h3 : 3 ≤ k) (h36 : k < 36) (h4 : ¬ 4 ∣ k) :
    storedRoot h k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (storedRoot h k) := by
  have e : storedRoot h k = Classical.choose (h k h3 h36 h4) := dif_pos ⟨h3, h36, h4⟩
  rw [e]
  exact Classical.choose_spec (h k h3 h36 h4)

/-- **Conjecture 6, constructive form, exactly as pinned, conditional on the members with k < 36**: if every
member `2^k` of the pinned family with `k < 36` has a root with the property, the program `progP (storedRoot h)`
(the table of those roots in front of F6R's program) outputs such a root for every member, at cost at most
`5191 · b³`. -/
theorem conj6constructive_of_small
    (h : ∀ k : ℕ, 3 ≤ k → k < 36 → ¬ 4 ∣ k →
          ∃ n, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n) :
    Niceness.conj6constructive := by
  refine ⟨progP (storedRoot h), 5191, 3, ?_⟩
  rintro b ⟨k, hk3, h4, rfl⟩
  by_cases hk : 36 ≤ k
  · obtain ⟨t, c, hrun, ht, hc⟩ := progP_large (storedRoot h) k hk h4
    refine ⟨t, c, hrun, ?_, ?_⟩
    · show t.mem 0 ∈ I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * distinctLetters (2 ^ k) (t.mem 0)
      rw [ht]
      exact F6A.conj6_constructive k hk h4
    · exact_mod_cast hc
  · have hs := storedRoot_spec h k hk3 (by omega) h4
    obtain ⟨t, c, hrun, ht, hc⟩ := progP_small (storedRoot h) k hk3 (by omega) h4 hs.1
    refine ⟨t, c, hrun, ?_, ?_⟩
    · show t.mem 0 ∈ I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * distinctLetters (2 ^ k) (t.mem 0)
      rw [ht]
      exact hs
    · exact_mod_cast hc

end F6P
