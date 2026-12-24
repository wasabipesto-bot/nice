/- R3 audit file (ours, not the package's and not the author's). Imports the author's two corollary files and
   states each named corollary with the type his README gives; prints their axioms. -/
import Mathlib
import NicenessConjectures.Statements
import Corollaries

example : ¬ Niceness.conj2 := Niceness.Audit.Corollaries.not_conj2

example : ∀ B : ℕ, ∃ b ≥ B, ∃ n ≥ B, Niceness.Nice b n :=
  Niceness.Audit.Corollaries.nice_numbers_unbounded

example : ∀ B : ℕ, ∃ b ≥ B, ∃ n ≥ B,
    (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Perm (List.range b) :=
  Niceness.Audit.Corollaries.nice_numbers_unbounded

example : ∃ b n, Niceness.Nice b n ∧ b ≠ 10 := Niceness.Audit.Corollaries.exists_other_nice

example : ∃ B : ℕ, ∀ b ∈ Niceness.powTwoFamily, B ≤ b → ∃ n, Niceness.Nice b n :=
  Niceness.Audit.Corollaries.every_large_base

example : ∃ B : ℕ, ∀ b ∈ Niceness.powTwoFamily, B ≤ b →
    11 * Niceness.Audit.mainTerm b ≤ 25 * ((Niceness.niceList b).length : ℝ) :=
  Niceness.Audit.Corollaries.many_nice

example {b : ℕ} (hf : b ∈ Niceness.powTwoFamily) (hb : 2 ^ 7 ≤ b) : 0 < (Niceness.A b).card :=
  Niceness.Audit.SievePos.A_pos hf hb

#check @Niceness.Audit.Corollaries.not_conj2
#check @Niceness.Audit.Corollaries.nice_numbers_unbounded
#check @Niceness.Audit.Corollaries.exists_other_nice
#check @Niceness.Audit.Corollaries.every_large_base
#check @Niceness.Audit.Corollaries.many_nice
#check @Niceness.Audit.Corollaries.growth
#check @Niceness.Audit.SievePos.A_pos
#print Niceness.conj2
#print Niceness.Audit.mainTerm
#print axioms Niceness.Audit.Corollaries.not_conj2
#print axioms Niceness.Audit.Corollaries.nice_numbers_unbounded
#print axioms Niceness.Audit.Corollaries.exists_other_nice
#print axioms Niceness.Audit.Corollaries.every_large_base
#print axioms Niceness.Audit.Corollaries.many_nice
#print axioms Niceness.Audit.SievePos.A_pos
