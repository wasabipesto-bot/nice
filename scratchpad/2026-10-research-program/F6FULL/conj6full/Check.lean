import Conj6Full.Main

/-! conj6full: the statement and axioms of the assembled theorem (compiled, never imported; no olean is written). -/

#check @Conj6Full.conj6constructive
#print axioms Conj6Full.conj6constructive
#print axioms Conj6Full.small29

-- the theorem's type is the pinned constant itself, syntactically (not merely up to unfolding)
#guard_expr type_of% Conj6Full.conj6constructive =ₛ Niceness.conj6constructive
example : Niceness.conj6constructive := Conj6Full.conj6constructive

-- the pinned constant unfolds to the pinned text (`Iff.rfl`, as conj6p's Check.lean)
example : Niceness.conj6constructive ↔
    ∃ p : Niceness.RAM.Program, ∃ C k : ℕ, ∀ b ∈ Niceness.powTwoFamily,
      Niceness.RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (t.mem 0)) := Iff.rfl

-- the hypothesis shape of `F6P.conj6constructive_of_small29`, discharged
#check (F6P.conj6constructive_of_small29 Conj6Full.small29 : Niceness.conj6constructive)
