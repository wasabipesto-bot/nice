/- N5 audit 2 (ours): the two new theorems of legs 15-17, restated with their types written out; primePowFamily
   membership examples proved without native_decide; the builders' inclusion lemmas. Compiled against the fresh
   build of 4b7358e only. -/
import Mathlib
import Corollaries

open Niceness

example : ∃ B : ℕ, ∀ b ∈ Niceness.primePowFamily, B ≤ b → ∃ n, Niceness.Nice b n :=
  Niceness.Audit.Corollaries.every_large_base_primePow

example : ∃ B : ℕ, ∀ b ∈ Niceness.primePowFamily, B ≤ b →
    11 * Niceness.Audit.mainTerm b ≤ 25 * ((Niceness.niceList b).length : ℝ) :=
  Niceness.Audit.Corollaries.many_nice_primePow

example : ∃ B : ℕ, ∀ b ∈ Niceness.primePowFamily, B ≤ b →
    ∃ n, (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Perm (List.range b) :=
  Niceness.Audit.Corollaries.every_large_base_primePow

example (b : ℕ) : b ∈ Niceness.primePowFamily ↔ ∃ P a : ℕ, P.Prime ∧ 1 ≤ a ∧ b = P ^ a ∧
    b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b := Iff.rfl

#check @Niceness.Audit.Corollaries.every_large_base_primePow
#check @Niceness.Audit.Corollaries.many_nice_primePow
#check @Niceness.Audit.Corollaries.every_large_base_pp
#check @Niceness.Audit.Corollaries.many_nice_pp
#check @Niceness.Audit.Joint.pp_mem_primePow
#check @Niceness.Audit.Joint.powTwo_mem_pp
#print Niceness.primePowFamily
#print Niceness.ppFamily
#print axioms Niceness.Audit.Corollaries.every_large_base_primePow
#print axioms Niceness.Audit.Corollaries.many_nice_primePow
#print axioms Niceness.Audit.Corollaries.every_large_base_pp
#print axioms Niceness.Audit.Corollaries.many_nice_pp
#print axioms Niceness.Audit.Joint.pp_mem_primePow

example : Niceness.ppFamily ⊆ Niceness.primePowFamily := fun _ h => Niceness.Audit.Joint.pp_mem_primePow h
example : Niceness.powTwoFamily ⊆ Niceness.primePowFamily :=
  fun _ h => Niceness.Audit.Joint.pp_mem_primePow (Niceness.Audit.Joint.powTwo_mem_pp h)

-- membership (explicit witnesses)
example : 8 ∈ Niceness.primePowFamily := ⟨2, 3, Nat.prime_two, by decide, rfl, by decide, by decide, by decide⟩
example : 9 ∈ Niceness.primePowFamily := ⟨3, 2, Nat.prime_three, by decide, rfl, by decide, by decide, by decide⟩
example : 13 ∈ Niceness.primePowFamily := ⟨13, 1, by norm_num, by decide, rfl, by decide, by decide, by decide⟩
example : 25 ∈ Niceness.primePowFamily := ⟨5, 2, Nat.prime_five, by decide, rfl, by decide, by decide, by decide⟩
example : 32 ∈ Niceness.primePowFamily := ⟨2, 5, Nat.prime_two, by decide, rfl, by decide, by decide, by decide⟩
example : 125 ∈ Niceness.primePowFamily := ⟨5, 3, Nat.prime_five, by decide, rfl, by decide, by decide, by decide⟩
example : 169 ∈ Niceness.primePowFamily := ⟨13, 2, by norm_num, by decide, rfl, by decide, by decide, by decide⟩
example : 729 ∈ Niceness.primePowFamily := ⟨3, 6, Nat.prime_three, by decide, rfl, by decide, by decide, by decide⟩

-- non-membership by a residue condition
example : 7 ∉ Niceness.primePowFamily := fun ⟨_, _, _, _, _, h4, _, _⟩ => h4 (by decide)
example : 27 ∉ Niceness.primePowFamily := fun ⟨_, _, _, _, _, h4, _, _⟩ => h4 (by decide)
example : 243 ∉ Niceness.primePowFamily := fun ⟨_, _, _, _, _, h4, _, _⟩ => h4 (by decide)
example : 11 ∉ Niceness.primePowFamily := fun ⟨_, _, _, _, _, _, h5, _⟩ => h5 (by decide)
example : 16 ∉ Niceness.primePowFamily := fun ⟨_, _, _, _, _, _, h5, _⟩ => h5 (by decide)
example : 81 ∉ Niceness.primePowFamily := fun ⟨_, _, _, _, _, _, h5, _⟩ => h5 (by decide)

-- non-membership: 12 is not a prime power
example : 12 ∉ Niceness.primePowFamily := by
  rintro ⟨P, a, hP, ha, hb, -, -, -⟩
  have h2 := hP.two_le
  have hPle : P ≤ 12 := by
    have : P ∣ P ^ a := dvd_pow_self P (by omega)
    rw [← hb] at this
    exact Nat.le_of_dvd (by norm_num) this
  have hale : a < 4 := by
    by_contra h
    have : 2 ^ 4 ≤ P ^ a :=
      le_trans (Nat.pow_le_pow_left h2 4) (Nat.pow_le_pow_right (by omega) (by omega))
    omega
  interval_cases P <;> interval_cases a <;> (revert hP hb; norm_num)
