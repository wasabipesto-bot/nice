import F6P
import F6P.Probe

/-! Statements and axioms of the two targets (and of the program lemmas and the probe). -/

#check @F6P.conj6constructive_of_small
#check @F6P.conj6constructive_of_small29
#print axioms F6P.conj6constructive_of_small
#print axioms F6P.conj6constructive_of_small29
#print axioms F6P.progP_large
#print axioms F6P.progP_small
#print axioms F6P.disp_miss
#print axioms F6P.disp_hit
#print axioms F6P.probe_run
#print axioms F6P.probe_post
-- the pinned statement, for comparison (`Iff.rfl`)
example : Niceness.conj6constructive ↔
    ∃ p : Niceness.RAM.Program, ∃ C k : ℕ, ∀ b ∈ Niceness.powTwoFamily,
      Niceness.RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (t.mem 0)) := Iff.rfl
example : F6P.keys.length = 25 := rfl
