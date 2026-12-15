import F6W11
import F6W14
import F6W15
import NicenessConjectures.Statements

/-! Auditor's file (not part of the package). -/

set_option pp.all false

#check @F6W.witness_11
#check @F6W.witness_14
#check @F6W.witness_15
#print axioms F6W.witness_11
#print axioms F6W.witness_14
#print axioms F6W.witness_15

-- the statements, retyped by the auditor against the pinned definitions
example : ∃ n ∈ Niceness.I (2^11), 3 * 2^11 ≤ 4 * Niceness.distinctLetters (2^11) n := F6W.witness_11
example : ∃ n ∈ Niceness.I (2^14), 3 * 2^14 ≤ 4 * Niceness.distinctLetters (2^14) n := F6W.witness_14
example : ∃ n ∈ Niceness.I (2^15), 3 * 2^15 ≤ 4 * Niceness.distinctLetters (2^15) n := F6W.witness_15

-- which root each diverse<k> uses (F6W.n11, not the contributor's Lumen.Small.n11 of D = 1500)
set_option pp.fullNames true in
#check @F6W.diverse11
set_option pp.fullNames true in
#check @F6W.diverse14
set_option pp.fullNames true in
#check @F6W.diverse15
#print axioms F6W.diverse11
#print axioms F6W.diverse14
#print axioms F6W.diverse15

-- the definitions the statements use, printed from the pinned package
#print Niceness.I
#print Niceness.lengthRoots
#print Niceness.rootBound
#print Niceness.len
#print Niceness.distinctLetters
#print Niceness.word
#print Niceness.conj6constructive
#print Niceness.powTwoFamily
#check @Lumen.Small.atPin
#print Lumen.Small.diverse

-- the three bases lie in the family of conj6constructive
example : (2:ℕ)^11 ∈ Niceness.powTwoFamily := ⟨11, by norm_num, by decide, rfl⟩
example : (2:ℕ)^14 ∈ Niceness.powTwoFamily := ⟨14, by norm_num, by decide, rfl⟩
example : (2:ℕ)^15 ∈ Niceness.powTwoFamily := ⟨15, by norm_num, by decide, rfl⟩
