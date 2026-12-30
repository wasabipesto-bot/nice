/- Second FAM audit (own check file): statements, axioms, printed definitions, the claimed types as `example`s,
   membership examples of our own choice (no native_decide), and `Nice 10 69`, `¬ Nice 10 68`.
   Compiled against our fresh build of 984c6ba only. Proves nothing about the targets beyond what it states. -/
import Mathlib
import Corollaries
import FiniteBound
import Joined
import Fam.ConstFamilies

open Niceness Niceness.Audit Niceness.Audit.Corollaries Niceness.Fam

/-! ## 1. Statements and axioms of every target and helper -/
#check @Niceness.Fam.every_large_base_comp
#check @Niceness.Fam.many_nice_comp
#check @Niceness.Fam.every_large_base_two_primes
#check @Niceness.Fam.many_nice_two_primes
#check @Niceness.Fam.sites_FWide
#check @Niceness.Fam.every_large_base_FWide
#check @Niceness.Fam.many_nice_FWide
#check @Niceness.Fam.sites_F3
#check @Niceness.Fam.every_large_base_F3
#check @Niceness.Fam.many_nice_F3
#check @Niceness.Fam.sites_F16
#check @Niceness.Fam.every_large_base_F16
#check @Niceness.Fam.many_nice_F16
#check @Niceness.Fam.sites_of_comp
#check @Niceness.Audit.Corollaries.every_large_base_of_sites
#check @Niceness.Audit.Corollaries.many_nice_of_sites
#check @Niceness.Audit.Corollaries.primePow_sites
#check @Niceness.Fam.every_large_base_const
#check @Niceness.Fam.many_nice_const
#check @Niceness.Fam.nice_multiples
#check @Niceness.Fam.every_large_base_comp40
#check @Niceness.Fam.many_nice_comp40
#check @Niceness.Fam.sites_grow
-- helpers of the increment
#check @Niceness.SparseWork.bridge_field_grow
#check @Niceness.Audit.Low.exteriorSite_const
#check @Niceness.Fam.eventually_nice_grow
#check @Niceness.Fam.eventually_many_grow
#check @Niceness.Audit.Low.high_first_const
#check @Niceness.Audit.Low.transferRateAt_const
#check @Niceness.SparseWork.cleared_of_lumen
#check @Lumen.LinearGuard.cutoff
#check @Lumen.LinearGuard.progression
#check @Lumen.LinearGuard.multiples
-- prime-power theorems of the earlier audits
#check @Niceness.Audit.Corollaries.every_large_base_primePow
#check @Niceness.Audit.Corollaries.many_nice_primePow
#check @Niceness.Audit.Corollaries.every_large_base_pp
#check @Niceness.Audit.Corollaries.many_nice_pp

#print axioms Niceness.Fam.every_large_base_comp
#print axioms Niceness.Fam.many_nice_comp
#print axioms Niceness.Fam.every_large_base_two_primes
#print axioms Niceness.Fam.many_nice_two_primes
#print axioms Niceness.Fam.sites_FWide
#print axioms Niceness.Fam.every_large_base_FWide
#print axioms Niceness.Fam.many_nice_FWide
#print axioms Niceness.Fam.sites_F3
#print axioms Niceness.Fam.every_large_base_F3
#print axioms Niceness.Fam.many_nice_F3
#print axioms Niceness.Fam.sites_F16
#print axioms Niceness.Fam.every_large_base_F16
#print axioms Niceness.Fam.many_nice_F16
#print axioms Niceness.Fam.sites_of_comp
#print axioms Niceness.Audit.Corollaries.every_large_base_of_sites
#print axioms Niceness.Audit.Corollaries.many_nice_of_sites
#print axioms Niceness.Audit.Corollaries.primePow_sites
#print axioms Niceness.Fam.every_large_base_const
#print axioms Niceness.Fam.many_nice_const
#print axioms Niceness.Fam.nice_multiples
#print axioms Niceness.Fam.every_large_base_comp40
#print axioms Niceness.Fam.many_nice_comp40
#print axioms Niceness.Fam.sites_grow
#print axioms Niceness.SparseWork.bridge_field_grow
#print axioms Niceness.Audit.Low.exteriorSite_const
#print axioms Niceness.Fam.eventually_nice_grow
#print axioms Niceness.Fam.eventually_many_grow
#print axioms Niceness.Audit.Low.high_first_const
#print axioms Niceness.Audit.Low.transferRateAt_const
#print axioms Niceness.SparseWork.cleared_of_lumen
#print axioms Niceness.Audit.Corollaries.every_large_base_primePow
#print axioms Niceness.Audit.Corollaries.many_nice_primePow

/-! ## 2. Printed definitions -/
#print Niceness.BaseFamily
#print Niceness.instMembershipNatBaseFamily
#print Niceness.Audit.Corollaries.Sites
#print Niceness.Fam.FWide
#print Niceness.Fam.F3
#print Niceness.Fam.F16
#print Niceness.Fam.F40
#print Niceness.Fam.FGrow
#print Niceness.primePowBase
#print Niceness.primePowFamily
#print Niceness.Audit.Low.TransferRateAt
#print Niceness.Audit.Low.lossRate
#print Lumen.LinearGuard.grows
#print Lumen.LinearGuard.large
#print Lumen.LinearGuard.admissible
#print Lumen.LinearGuard.Cleared
#print Lumen.LinearGuard.loss
#print Niceness.Nice
#print Niceness.Pandigital
#print Niceness.word
#print Niceness.niceList
#print Niceness.Audit.mainTerm

/-! ## 3. The claimed statements, typed out by us, closed by the targets -/
example : ∃ K B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) → ∃ n, Nice b n :=
  Niceness.Fam.every_large_base_const
example : ∃ M, 0 < M ∧ ∀ (b : ℕ), 0 < b → M ∣ b → ∃ n, Nice b n :=
  Niceness.Fam.nice_multiples
example : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) → ∃ n, Nice b n :=
  Niceness.Fam.every_large_base_comp
example : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) → ∃ n, Nice b n :=
  Niceness.Fam.every_large_base_comp40
-- the same, with `Nice` unfolded by hand to Mathlib's digits and List.Perm
example : ∃ K B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) →
    ∃ n, (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Perm (List.range b) :=
  Niceness.Fam.every_large_base_const
example : ∃ M, 0 < M ∧ ∀ (b : ℕ), 0 < b → M ∣ b →
    ∃ n, (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Perm (List.range b) :=
  Niceness.Fam.nice_multiples
-- the 10th-root form follows from the 40th-root form (our derivation)
example : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) → ∃ n, Nice b n := by
  obtain ⟨B, hB⟩ := Niceness.Fam.every_large_base_comp40
  refine ⟨max B 1, fun b hb h4 h5 hc => hB b (le_of_max_le_left hb) h4 h5 fun t ht => ?_⟩
  have h1 : 1 ≤ t ^ b.factorization t :=
    Nat.one_le_pow _ _ (Nat.prime_of_mem_primeFactors ht).pos
  calc b ≤ (t ^ b.factorization t) ^ 10 := hc t ht
    _ ≤ (t ^ b.factorization t) ^ 40 := Nat.pow_le_pow_right h1 (by norm_num)

/-! ## 4. The definitions mean what the record says: Nice 10 69 and ¬ Nice 10 68 -/
example : Nice 10 69 := by decide
example : ¬ Nice 10 68 := by decide
example : Nice 10 69 := by
  simp only [Nice, Pandigital, word]; norm_num <;> decide
example : ¬ Nice 10 68 := by
  simp only [Nice, Pandigital, word]; norm_num <;> decide
