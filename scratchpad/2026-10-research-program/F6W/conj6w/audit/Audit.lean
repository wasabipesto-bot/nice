import F6W3
import F6W5
import F6W6
import F6W7
import F6W13
import NicenessConjectures.Statements

/-! Auditor's file (not part of the package). -/

set_option pp.all false

#check @F6W.witness_3
#check @F6W.witness_5
#check @F6W.witness_6
#check @F6W.witness_7
#check @F6W.witness_13
#print axioms F6W.witness_3
#print axioms F6W.witness_5
#print axioms F6W.witness_6
#print axioms F6W.witness_7
#print axioms F6W.witness_13

-- the statements, retyped by the auditor against the pinned definitions
example : ∃ n ∈ Niceness.I (2^3), 3 * 2^3 ≤ 4 * Niceness.distinctLetters (2^3) n := F6W.witness_3
example : ∃ n ∈ Niceness.I (2^5), 3 * 2^5 ≤ 4 * Niceness.distinctLetters (2^5) n := F6W.witness_5
example : ∃ n ∈ Niceness.I (2^6), 3 * 2^6 ≤ 4 * Niceness.distinctLetters (2^6) n := F6W.witness_6
example : ∃ n ∈ Niceness.I (2^7), 3 * 2^7 ≤ 4 * Niceness.distinctLetters (2^7) n := F6W.witness_7
example : ∃ n ∈ Niceness.I (2^13), 3 * 2^13 ≤ 4 * Niceness.distinctLetters (2^13) n := F6W.witness_13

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

-- the five bases lie in the family of conj6constructive
example : (2:ℕ)^3 ∈ Niceness.powTwoFamily := ⟨3, by norm_num, by decide, rfl⟩
example : (2:ℕ)^13 ∈ Niceness.powTwoFamily := ⟨13, by norm_num, by decide, rfl⟩
