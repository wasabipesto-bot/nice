import N4.Final
import LowSieve

/-!
# Auditor's check file for the N4 modules

Every statement below is typed by the auditor from the package's definitions as read in the
source (`NicenessConjectures/Basic.lean`, `Statements.lean`, `Estimate.lean`, `Levels.lean`,
`Consequences.lean`, `Ratio.lean`, `Joint.lean`, `Assembly.lean`, `PermActual.lean`), with full
names and no `open`. Each is closed by the builder's theorem. Two forms are given: the folded one
(the package's own names `UniformCount`, `ExteriorEstimate`, ...) and an unfolded one (the
definitions written out), which the kernel accepts only up to unfolding of definitions.
-/

namespace N4Audit

/-! ## 1. The exterior estimate -/

theorem exterior_estimate :
    ∀ {p : Niceness.Audit.Joint.Params}, 0 < p.η → p.η ≤ 1/20 →
      Niceness.Audit.Joint.ExteriorEstimate p :=
  N4.exterior_estimate

theorem exterior_estimate_unfolded (p : Niceness.Audit.Joint.Params) (hpos : 0 < p.η)
    (hle : p.η ≤ 1/20) :
    ∀ δ : ℝ, 0 < δ → ∃ B : ℕ, ∀ b ∈ Niceness.powTwoFamily, B ≤ b →
      4 * ⌊3 * p.η * (Niceness.rootLen b : ℝ)⌋₊ ≤ b ∧
      ∀ t : Option {q : ℕ × ℕ // q ∈ Niceness.Audit.swaps b},
        |(∑ n ∈ Niceness.A b, Niceness.Audit.Joint.assignments p b n t) -
          ((Niceness.A b).card : ℝ) *
            ((b.descFactorial (4 * ⌊3 * p.η * (Niceness.rootLen b : ℝ)⌋₊) : ℝ) /
              (b : ℝ) ^ (4 * ⌊3 * p.η * (Niceness.rootLen b : ℝ)⌋₊))| ≤
        δ * (((Niceness.A b).card : ℝ) *
            ((b.descFactorial (4 * ⌊3 * p.η * (Niceness.rootLen b : ℝ)⌋₊) : ℝ) /
              (b : ℝ) ^ (4 * ⌊3 * p.η * (Niceness.rootLen b : ℝ)⌋₊))) :=
  N4.exterior_estimate hpos hle

/-! ## 2. The uniform count -/

theorem uniform_count : Niceness.Audit.UniformCount :=
  N4.uniform_count

theorem uniform_count_unfolded :
    ∀ ε : ℝ, 0 < ε → ∃ B : ℕ, ∀ b ∈ Niceness.powTwoFamily, B ≤ b →
      |((Niceness.niceList b).length : ℝ) - Niceness.Audit.mainTerm b| ≤
          ε * Niceness.Audit.mainTerm b ∧
      ∀ q ∈ Niceness.Audit.swaps b,
        |4 * (Niceness.Audit.profileCount b q.1 q.2 : ℝ) - Niceness.Audit.mainTerm b| ≤
          ε * Niceness.Audit.mainTerm b :=
  N4.uniform_count

/-- With `mainTerm b = |A_b| · ((b-1) · b! / b^b)` written out. -/
theorem uniform_count_elementary :
    ∀ ε : ℝ, 0 < ε → ∃ B : ℕ, ∀ b ∈ Niceness.powTwoFamily, B ≤ b →
      |((Niceness.niceList b).length : ℝ) -
          ((Niceness.A b).card : ℝ) * (((b : ℝ) - 1) * (b.factorial : ℝ) / (b : ℝ) ^ b)| ≤
        ε * (((Niceness.A b).card : ℝ) * (((b : ℝ) - 1) * (b.factorial : ℝ) / (b : ℝ) ^ b)) ∧
      ∀ q ∈ (Finset.range (b / 2)).offDiag,
        |4 * (Niceness.Audit.profileCount b q.1 q.2 : ℝ) -
            ((Niceness.A b).card : ℝ) * (((b : ℝ) - 1) * (b.factorial : ℝ) / (b : ℝ) ^ b)| ≤
          ε * (((Niceness.A b).card : ℝ) * (((b : ℝ) - 1) * (b.factorial : ℝ) / (b : ℝ) ^ b)) :=
  N4.uniform_count

/-! ## 3. Conjecture 1 with the limit 4 of the ratio -/

theorem conj1_and_ratio :
    Niceness.conj1 ∧
      Filter.Tendsto Niceness.Audit.observedRatio
        (Filter.atTop ⊓ Filter.principal Niceness.powTwoFamily) (nhds 4) :=
  N4.conj1_and_ratio

theorem conj1_and_ratio_unfolded :
    (∃ B : ℕ, ∀ b ∈ Niceness.powTwoFamily, B ≤ b →
        Niceness.Q b 2 3 1 ≤ (b / 2) * (b / 2 - 1) * Niceness.Q b 2 3 0) ∧
      Filter.Tendsto
        (fun b : ℕ => ((Niceness.Audit.swaps b).card : ℝ) * (Niceness.Q b 2 3 0 : ℝ) /
          (Niceness.Q b 2 3 1 : ℝ))
        (Filter.atTop ⊓ Filter.principal Niceness.powTwoFamily) (nhds (4 : ℝ)) :=
  N4.conj1_and_ratio

/-! ## 4. The count with a rate -/

theorem count_rate :
    ∃ B : ℕ, ∀ b ∈ Niceness.powTwoFamily, B ≤ b →
      ∃ ε : ℝ, 0 < ε ∧ ε ^ 9 * (b : ℝ) ≤ 262144 ∧
        |((Niceness.niceList b).length : ℝ) - Niceness.Audit.mainTerm b| ≤
          1000000000003 * ε * Niceness.Audit.mainTerm b ∧
        ∀ q ∈ Niceness.Audit.swaps b,
          |4 * (Niceness.Audit.profileCount b q.1 q.2 : ℝ) - Niceness.Audit.mainTerm b| ≤
            1000000000003 * ε * Niceness.Audit.mainTerm b :=
  N4.count_rate

/-! ## 5. The exterior count with a rate -/

theorem etaR_def (s : ℕ) : N4.etaR s = 1 / (2 : ℝ) ^ (s / 9 - 1) := rfl

theorem etaR_pow_nine : ∀ {b s : ℕ}, b = 2 ^ s → N4.etaR s ^ 9 * (b : ℝ) ≤ 262144 :=
  N4.etaR_pow_nine

theorem exterior_rate :
    ∀ {b : ℕ} {p : Niceness.Audit.Joint.Params}, 0 ≤ p.η → p.η ≤ 1/20 →
      b ∈ Niceness.powTwoFamily → ∀ {s : ℕ}, 120000 ≤ s → b = 2 ^ s →
      3840 ≤ Niceness.Audit.Joint.guard p b →
      ∀ t : Niceness.Audit.Joint.Target b,
        |(∑ n ∈ Niceness.A b, Niceness.Audit.Joint.assignments p b n t) -
            Niceness.Audit.Joint.expectedInjections b (Niceness.Audit.Joint.exteriorSize p b)| ≤
          1000000000000 * N4.etaR s *
            Niceness.Audit.Joint.expectedInjections b (Niceness.Audit.Joint.exteriorSize p b) :=
  N4.exterior_rate

theorem exterior_rate_base :
    ∀ {b : ℕ} {p : Niceness.Audit.Joint.Params}, 0 ≤ p.η → p.η ≤ 1/20 →
      b ∈ Niceness.powTwoFamily → 2 ^ 120000 ≤ b →
      3840 ≤ Niceness.Audit.Joint.guard p b →
      ∀ t : Niceness.Audit.Joint.Target b,
        ∃ ε : ℝ, 0 < ε ∧ ε ^ 9 * (b : ℝ) ≤ 262144 ∧
          |(∑ n ∈ Niceness.A b, Niceness.Audit.Joint.assignments p b n t) -
              Niceness.Audit.Joint.expectedInjections b (Niceness.Audit.Joint.exteriorSize p b)| ≤
            1000000000000 * ε *
              Niceness.Audit.Joint.expectedInjections b (Niceness.Audit.Joint.exteriorSize p b) :=
  N4.exterior_rate_base

/-! ## 6. The many-small product statement -/

theorem actual_many : Niceness.Audit.Circle.ActualMany :=
  N4.actual_many

/-! ## 7. Non-vacuity: the main term is positive on the family from 512 on
(by the package's `Low.full_sieve`, `|A_b| ≥ b^(L-2)`), and `niceList` lists exactly the nice
numbers (Dan's `mem_niceList`). -/

theorem mainTerm_pos {b : ℕ} (hf : b ∈ Niceness.powTwoFamily) (hb : 512 ≤ b) :
    0 < Niceness.Audit.mainTerm b := by
  have hA : b ^ (Niceness.rootLen b - 2) ≤ (Niceness.A b).card :=
    Niceness.Audit.Low.full_sieve hf hb
  have hA' : 0 < (Niceness.A b).card := lt_of_lt_of_le (pow_pos (by omega) _) hA
  have h1 : (0 : ℝ) < (b : ℝ) - 1 := by
    have : (512 : ℝ) ≤ b := by exact_mod_cast hb
    linarith
  have h2 : (0 : ℝ) < ((Niceness.A b).card : ℝ) := by exact_mod_cast hA'
  have h3 : (0 : ℝ) < (b.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos b
  have h4 : (0 : ℝ) < (b : ℝ) ^ b := by positivity
  unfold Niceness.Audit.mainTerm
  exact mul_pos h2 (div_pos (mul_pos h1 h3) h4)

theorem niceList_iff : ∀ {b n : ℕ}, 2 ≤ b → (n ∈ Niceness.niceList b ↔ Niceness.Nice b n) :=
  Niceness.mem_niceList

end N4Audit

/-! ## 8. Syntactic comparison of the types (alpha-equivalence of the elaborated terms) -/

open Lean Meta in
#eval show MetaM Unit from do
  let pairs : List (Name × Name) :=
    [(``N4Audit.exterior_estimate, ``N4.exterior_estimate),
     (``N4Audit.exterior_estimate_unfolded, ``N4.exterior_estimate),
     (``N4Audit.uniform_count, ``N4.uniform_count),
     (``N4Audit.uniform_count_unfolded, ``N4.uniform_count),
     (``N4Audit.uniform_count_elementary, ``N4.uniform_count),
     (``N4Audit.conj1_and_ratio, ``N4.conj1_and_ratio),
     (``N4Audit.conj1_and_ratio_unfolded, ``N4.conj1_and_ratio),
     (``N4Audit.count_rate, ``N4.count_rate),
     (``N4Audit.etaR_pow_nine, ``N4.etaR_pow_nine),
     (``N4Audit.exterior_rate, ``N4.exterior_rate),
     (``N4Audit.exterior_rate_base, ``N4.exterior_rate_base),
     (``N4Audit.actual_many, ``N4.actual_many)]
  for (a, b) in pairs do
    let ta := (← getConstInfo a).type
    let tb := (← getConstInfo b).type
    IO.println s!"TYPECMP {a} vs {b}: alpha-equal {ta == tb}"

/-! ## 9. Definitions printed -/

#print N4.etaR
#print Niceness.niceList
#print Niceness.conj1
#print Niceness.powTwoFamily
#print Niceness.Audit.mainTerm
#print Niceness.Audit.UniformCount
#print Niceness.Audit.observedRatio
#print Niceness.Audit.Joint.ExteriorEstimate
#print Niceness.Audit.Joint.guard
#print Niceness.Audit.Joint.exteriorSize
#print Niceness.Audit.Joint.expectedInjections
#print Niceness.Audit.Joint.assignments
#check @N4.count_rate
#check @N4.exterior_rate

/-! ## 10. Axioms -/

#print axioms N4Audit.exterior_estimate
#print axioms N4Audit.exterior_estimate_unfolded
#print axioms N4Audit.uniform_count
#print axioms N4Audit.uniform_count_unfolded
#print axioms N4Audit.uniform_count_elementary
#print axioms N4Audit.conj1_and_ratio
#print axioms N4Audit.conj1_and_ratio_unfolded
#print axioms N4Audit.count_rate
#print axioms N4Audit.etaR_def
#print axioms N4Audit.etaR_pow_nine
#print axioms N4Audit.exterior_rate
#print axioms N4Audit.exterior_rate_base
#print axioms N4Audit.actual_many
#print axioms N4Audit.mainTerm_pos
#print axioms N4Audit.niceList_iff
#print axioms N4.exterior_estimate
#print axioms N4.uniform_count
#print axioms N4.conj1_and_ratio
#print axioms N4.count_rate
#print axioms N4.exterior_rate
#print axioms N4.exterior_rate_base
#print axioms N4.actual_many
