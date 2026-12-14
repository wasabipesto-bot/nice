import NicenessConjectures.Statements

/-!
# F6R: the restricted constructive statement that is within reach (type-checked with `sorry`)

Against the pinned conjectures repository (`7eb2feab…`). Nothing here is proved except the two
sanity facts; the point is that the statements elaborate against his definitions.
-/

namespace F6R

open Niceness

/-- ℬ cut at exponent `K`: {2ᵏ : k ≥ K, 4 ∤ k}. -/
def powTwoFamilyFrom (K : ℕ) : Set ℕ := {b | ∃ k, K ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}

theorem powTwoFamilyFrom_sub {K : ℕ} (hK : 3 ≤ K) : powTwoFamilyFrom K ⊆ powTwoFamily := by
  rintro b ⟨k, hk, h4, rfl⟩
  exact ⟨k, le_trans hK hk, h4, rfl⟩

/-- The pinned statement, unfolded (sanity: it is literally this). -/
example : conj6constructive ↔
    ∃ p : RAM.Program, ∃ C k : ℕ, ∀ b ∈ powTwoFamily,
      RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0)) := Iff.rfl

/-- **The restricted constructive form**: conjecture 6, constructive form, exactly as pinned, for the
members of ℬ with k ≥ 36 (the range of `F6A.conj6_constructive`). -/
theorem conj6constructive_from36 :
    ∃ p : RAM.Program, ∃ C k : ℕ, ∀ b ∈ powTwoFamilyFrom 36,
      RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0)) := by
  sorry

/-! ### The interface the verification would be built on (statements only) -/

/-- `Reaches p s t c`: from `s`, `p` takes zero or more steps to `t` at total cost `c` (no halting
required). `RunsTo` is `Reaches` followed by a state where `step` is `none`. -/
inductive Reaches (p : RAM.Program) : RAM.State → RAM.State → ℕ → Prop
  | refl (s : RAM.State) : Reaches p s s 0
  | step (s s' t : RAM.State) (c c' : ℕ) :
      RAM.step p s = some (s', c) → Reaches p s' t c' → Reaches p s t (c + c')

theorem Reaches.trans {p : RAM.Program} {s t u : RAM.State} {c c' : ℕ}
    (h₁ : Reaches p s t c) (h₂ : Reaches p t u c') : Reaches p s u (c + c') := by
  sorry

theorem runsTo_of_reaches {p : RAM.Program} {s t : RAM.State} {c : ℕ}
    (h : Reaches p s t c) (hh : RAM.step p t = none) : RAM.RunsTo p s t c := by
  sorry

/-- What the program must compute on `b = 2ᵏ`, `k ≥ 36`: `F6A.root k` (from `conj6a`), here as a
placeholder so that this file does not depend on `conj6a`. -/
theorem runsWithin_of_spec {p : RAM.Program} {f : ℕ → ℕ} {T : ℕ → ℕ}
    (hrun : ∀ k, 36 ≤ k → ¬ 4 ∣ k → ∃ t c, RAM.RunsTo p (RAM.initState [2 ^ k]) t c ∧
      t.mem 0 = f k ∧ c ≤ T k)
    (hroot : ∀ k, 36 ≤ k → ¬ 4 ∣ k →
      f k ∈ I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * distinctLetters (2 ^ k) (f k))
    (C e : ℕ) (hT : ∀ k, 36 ≤ k → (T k : ℝ) ≤ C * ((2 ^ k : ℕ) : ℝ) ^ e) :
    ∀ b ∈ powTwoFamilyFrom 36, RAM.RunsWithin p [b] (C * (b : ℝ) ^ e)
        (fun t => t.mem 0 ∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0)) := by
  rintro b ⟨k, hk, h4, rfl⟩
  obtain ⟨t, c, hr, hf, hc⟩ := hrun k hk h4
  refine ⟨t, c, hr, ?_, ?_⟩
  · show t.mem 0 ∈ I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * distinctLetters (2 ^ k) (t.mem 0)
    rw [hf]; exact hroot k hk h4
  exact le_trans (by exact_mod_cast hc) (hT k hk)

end F6R
