/- N5 audit (ours): the two new theorems of the port, restated with their types written out; ppFamily membership
   examples proved without native_decide; powTwo_mem_pp. Compiled against the fresh build only. -/
import Mathlib
import Corollaries

open Niceness

example : ∃ B : ℕ, ∀ b ∈ Niceness.ppFamily, B ≤ b → ∃ n, Niceness.Nice b n :=
  Niceness.Audit.Corollaries.every_large_base_pp

example : ∃ B : ℕ, ∀ b ∈ Niceness.ppFamily, B ≤ b →
    11 * Niceness.Audit.mainTerm b ≤ 25 * ((Niceness.niceList b).length : ℝ) :=
  Niceness.Audit.Corollaries.many_nice_pp

example : ∃ B : ℕ, ∀ b ∈ Niceness.ppFamily, B ≤ b →
    ∃ n, (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Perm (List.range b) :=
  Niceness.Audit.Corollaries.every_large_base_pp

example (b : ℕ) : b ∈ Niceness.ppFamily ↔ ∃ P a : ℕ, P.Prime ∧ P ≠ 3 ∧ P ≠ 5 ∧ 1 ≤ a ∧ b = P ^ a ∧
    b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b := Iff.rfl

#check @Niceness.Audit.Corollaries.every_large_base_pp
#check @Niceness.Audit.Corollaries.many_nice_pp
#check @Niceness.Audit.Joint.powTwo_mem_pp
#print Niceness.ppFamily
#print axioms Niceness.Audit.Corollaries.every_large_base_pp
#print axioms Niceness.Audit.Corollaries.many_nice_pp
#print axioms Niceness.Audit.Joint.powTwo_mem_pp

example : Niceness.powTwoFamily ⊆ Niceness.ppFamily := fun _ h => Niceness.Audit.Joint.powTwo_mem_pp h

-- membership
example : 8 ∈ Niceness.ppFamily := ⟨2, 3, Nat.prime_two, by decide, by decide, by decide, rfl, by decide, by decide, by decide⟩
example : 13 ∈ Niceness.ppFamily := ⟨13, 1, by norm_num, by decide, by decide, by decide, rfl, by decide, by decide, by decide⟩
example : 17 ∈ Niceness.ppFamily := ⟨17, 1, by norm_num, by decide, by decide, by decide, rfl, by decide, by decide, by decide⟩
example : 32 ∈ Niceness.ppFamily := ⟨2, 5, Nat.prime_two, by decide, by decide, by decide, rfl, by decide, by decide, by decide⟩
example : 169 ∈ Niceness.ppFamily := ⟨13, 2, by norm_num, by decide, by decide, by decide, rfl, by decide, by decide, by decide⟩

-- non-membership by a residue condition
example : 7 ∉ Niceness.ppFamily := fun ⟨_, _, _, _, _, _, _, h4, _, _⟩ => h4 (by decide)
example : 27 ∉ Niceness.ppFamily := fun ⟨_, _, _, _, _, _, _, h4, _, _⟩ => h4 (by decide)
example : 11 ∉ Niceness.ppFamily := fun ⟨_, _, _, _, _, _, _, _, h5, _⟩ => h5 (by decide)
example : 16 ∉ Niceness.ppFamily := fun ⟨_, _, _, _, _, _, _, _, h5, _⟩ => h5 (by decide)

-- non-membership because the only prime is 3 or 5
theorem n5_prime_of_pow {P a q : ℕ} (hP : P.Prime) (hq : q.Prime) (ha : 1 ≤ a) (k : ℕ)
    (h : q ^ k = P ^ a) : P = q := by
  have h1 : P ∣ q ^ k := by rw [h]; exact dvd_pow_self P (by omega)
  exact (Nat.prime_dvd_prime_iff_eq hP hq).mp (hP.dvd_of_dvd_pow h1)

example : 9 ∉ Niceness.ppFamily := fun ⟨_, _, hP, h3, _, ha, hb, _, _, _⟩ =>
  h3 (n5_prime_of_pow hP Nat.prime_three ha 2 (by rw [← hb]; norm_num))
example : 25 ∉ Niceness.ppFamily := fun ⟨_, _, hP, _, h5, ha, hb, _, _, _⟩ =>
  h5 (n5_prime_of_pow hP Nat.prime_five ha 2 (by rw [← hb]; norm_num))
