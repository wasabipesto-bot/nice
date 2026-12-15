import F6R.Blocks

/-!
# F6R.Main: the restricted constructive statement, from the run of the program (BLUEPRINT-F6R §1).
Everything in this file is proved from `main_run` (the seventeen segments), `compile_sound` (the compiler) and
`F6A.conj6_constructive` (the root, audited). `powTwoFamilyFrom`, `powTwoFamilyFrom_sub` are those of
`F6R/lean/Restricted.lean`.
-/

namespace F6R

open Niceness

/-- ℬ cut at exponent `K`: {2ᵏ : k ≥ K, 4 ∤ k}. -/
def powTwoFamilyFrom (K : ℕ) : Set ℕ := {b | ∃ k, K ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}

theorem powTwoFamilyFrom_sub {K : ℕ} (hK : 3 ≤ K) : powTwoFamilyFrom K ⊆ powTwoFamily := by
  rintro b ⟨k, hk, h4, rfl⟩
  exact ⟨k, le_trans hK hk, h4, rfl⟩

/-- the program halts on `[2 ^ k]` with `root k` in cell 0, at cost at most `K0 (2^k)^3` (his `RunsTo`) -/
theorem prog_runs (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    ∃ t c, RAM.RunsTo prog (RAM.initState [2 ^ k]) t c ∧ t.mem 0 = F6A.root k ∧ c ≤ K0 * (2 ^ k) ^ 3 := by
  obtain ⟨m', c, hr, hroot, hc⟩ := main_run k hk h4
  exact ⟨⟨progLen segs, m'⟩, c, compile_sound hr, hroot, hc⟩

/-- **Conjecture 6, constructive form, exactly as pinned, for the members of ℬ with k ≥ 36**: the program
`F6R.prog` (273 instructions), cost at most `5190 · b³`. -/
theorem conj6constructive_from36 :
    ∃ p : RAM.Program, ∃ C k : ℕ, ∀ b ∈ powTwoFamilyFrom 36,
      RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0)) := by
  refine ⟨prog, K0, 3, ?_⟩
  rintro b ⟨k, hk, h4, rfl⟩
  obtain ⟨t, c, hr, hroot, hc⟩ := prog_runs k hk h4
  refine ⟨t, c, hr, ?_, ?_⟩
  · show t.mem 0 ∈ I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * distinctLetters (2 ^ k) (t.mem 0)
    rw [hroot]
    exact F6A.conj6_constructive k hk h4
  · exact_mod_cast hc

/-- the pinned statement is the same sentence over the larger family (sanity; `Iff.rfl`) -/
example : conj6constructive ↔
    ∃ p : RAM.Program, ∃ C k : ℕ, ∀ b ∈ powTwoFamily,
      RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0)) := Iff.rfl

end F6R
