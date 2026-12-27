import Fam.ConstClear
import Fam.ConstExterior
import Fam.Families

/-!
# N13-R5 (ours): the targets for bases whose whole components are above a constant

* `FGrow F hF`: the bases of a growing admissible family F that are at least 8 and have an odd
  prime factor; `sites_grow`: its four sites.
* `eventually_nice_grow`, `eventually_many_grow`: the `assembly` hypothesis of the contributed
  `cutoff` (powers of 2 go to the prime-power targets).
* `every_large_base_const`, `many_nice_const` (from `cutoff`: K and B existential), `nice_multiples`
  (from `progression`), and the 40th-root forms `every_large_base_comp40`, `many_nice_comp40`.
-/
noncomputable section
namespace Niceness.Fam
open Niceness.Audit Niceness.Audit.Corollaries

theorem admissible_iff {b : ℕ} :
    Lumen.LinearGuard.admissible b ↔ b % 4 ≠ 3 ∧ b % 5 ≠ 1 := Iff.rfl

theorem large_iff {K b : ℕ} :
    Lumen.LinearGuard.large K b ↔ ∀ p : ℕ, p.Prime → p ∣ b → K ≤ p ^ b.factorization p := Iff.rfl

/-- N13-R5: the bases of an admissible family F that are at least 8 and have an odd prime factor. -/
def FGrow (F : ℕ → Prop) (hF : ∀ b, F b → Lumen.LinearGuard.admissible b) : BaseFamily where
  carrier := {b | F b ∧ 8 ≤ b ∧ ∃ q ∈ b.primeFactors, q ≠ 2}
  mod_four := fun b hb => by
    obtain ⟨hFb, _⟩ := hb
    exact (admissible_iff.mp (hF b hFb)).1
  mod_five := fun b hb => by
    obtain ⟨hFb, _⟩ := hb
    exact (admissible_iff.mp (hF b hFb)).2
  eight_le := fun _ hb => by
    obtain ⟨_, h8, _⟩ := hb
    exact h8

theorem mem_FGrow {F : ℕ → Prop} {hF : ∀ b, F b → Lumen.LinearGuard.admissible b} {b : ℕ} :
    b ∈ FGrow F hF ↔ F b ∧ 8 ≤ b ∧ ∃ q ∈ b.primeFactors, q ≠ 2 := Iff.rfl

/-- Growth of F, read on the carrier of `FGrow F hF`. -/
theorem grow_components {F : ℕ → Prop} {hF : ∀ b, F b → Lumen.LinearGuard.admissible b}
    (hg : Lumen.LinearGuard.grows F) (K : ℕ) :
    ∃ N : ℕ, ∀ b ∈ FGrow F hF, N ≤ b → ∀ q ∈ b.primeFactors, K ≤ q ^ b.factorization q := by
  obtain ⟨N, hN⟩ := hg K
  refine ⟨N, fun b hb hNb q hq => ?_⟩
  obtain ⟨hFb, _, _⟩ := mem_FGrow.mp hb
  obtain ⟨hqp, hqb, _⟩ := Nat.mem_primeFactors.mp hq
  exact large_iff.mp (hN b hNb hFb) q hqp hqb

/-- N13-R5: the four sites of `FGrow F hF` for every growing admissible F. -/
theorem sites_grow {F : ℕ → Prop} {hF : ∀ b, F b → Lumen.LinearGuard.admissible b}
    (hg : Lumen.LinearGuard.grows F) : Sites (FGrow F hF) :=
  ⟨Niceness.SparseWork.bridge_field_grow (grow_components hg),
    Niceness.Audit.Low.exteriorSite_const (grow_components hg (2^1024))
      ⟨0, fun _ hb _ => (mem_FGrow.mp hb).2.2⟩,
    Niceness.Audit.Core.bandSite_any _, Niceness.Audit.UpperLayout.upperSite_any _⟩

/-- The `assembly` hypothesis of `cutoff` for "b has a nice number". -/
theorem eventually_nice_grow : ∀ F : ℕ → Prop, (∀ b, F b → Lumen.LinearGuard.admissible b) →
    Lumen.LinearGuard.grows F → ∃ N : ℕ, ∀ b : ℕ, N ≤ b → F b → ∃ n, Nice b n := by
  intro F hF hg
  obtain ⟨B₁, h₁⟩ := every_large_base_of_sites (sites_grow (hF := hF) hg)
  obtain ⟨B₂, h₂⟩ := every_large_base_primePow
  refine ⟨max (max B₁ B₂) 8, fun b hb hFb => ?_⟩
  obtain ⟨hb12, h8⟩ := max_le_iff.mp hb
  obtain ⟨hb1, hb2⟩ := max_le_iff.mp hb12
  obtain ⟨h4, h5⟩ := admissible_iff.mp (hF b hFb)
  by_cases ho : ∃ q ∈ b.primeFactors, q ≠ 2
  · exact h₁ b (mem_FGrow.mpr ⟨hFb, h8, ho⟩) hb1
  · exact h₂ b (mem_primePow_of_two h8 h4 h5 ho) hb2

/-- The `assembly` hypothesis of `cutoff` for the count. -/
theorem eventually_many_grow : ∀ F : ℕ → Prop, (∀ b, F b → Lumen.LinearGuard.admissible b) →
    Lumen.LinearGuard.grows F → ∃ N : ℕ, ∀ b : ℕ, N ≤ b → F b →
      11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ) := by
  intro F hF hg
  obtain ⟨B₁, h₁⟩ := many_nice_of_sites (sites_grow (hF := hF) hg)
  obtain ⟨B₂, h₂⟩ := many_nice_primePow
  refine ⟨max (max B₁ B₂) 8, fun b hb hFb => ?_⟩
  obtain ⟨hb12, h8⟩ := max_le_iff.mp hb
  obtain ⟨hb1, hb2⟩ := max_le_iff.mp hb12
  obtain ⟨h4, h5⟩ := admissible_iff.mp (hF b hFb)
  by_cases ho : ∃ q ∈ b.primeFactors, q ≠ 2
  · exact h₁ b (mem_FGrow.mpr ⟨hFb, h8, ho⟩) hb1
  · exact h₂ b (mem_primePow_of_two h8 h4 h5 ho) hb2

/-- `large K b` from the component form, at b ≠ 0. -/
theorem large_of_components {K b : ℕ} (hb : b ≠ 0)
    (hK : ∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) : Lumen.LinearGuard.large K b :=
  large_iff.mpr fun p hp hpb => hK p (Nat.mem_primeFactors.mpr ⟨hp, hpb, hb⟩)

/-- N13-R5 target: every large admissible base whose every whole component is at least K has a
nice number; K and B from the contributed `cutoff`, neither explicit. -/
theorem every_large_base_const : ∃ K B, ∀ b, B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) → ∃ n, Nice b n := by
  obtain ⟨K, N, h⟩ := Lumen.LinearGuard.cutoff (fun b => ∃ n, Nice b n) eventually_nice_grow
  refine ⟨K, max N 1, fun b hb h4 h5 hK => ?_⟩
  obtain ⟨hN, h1⟩ := max_le_iff.mp hb
  exact h b hN (admissible_iff.mpr ⟨h4, h5⟩) (large_of_components (by omega) hK)

/-- N13-R5 target: the count for the same bases. -/
theorem many_nice_const : ∃ K B, ∀ b, B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) →
    11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ) := by
  obtain ⟨K, N, h⟩ := Lumen.LinearGuard.cutoff
    (fun b => 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ)) eventually_many_grow
  refine ⟨K, max N 1, fun b hb h4 h5 hK => ?_⟩
  obtain ⟨hN, h1⟩ := max_le_iff.mp hb
  exact h b hN (admissible_iff.mpr ⟨h4, h5⟩) (large_of_components (by omega) hK)

/-- N13-R5 corollary: every positive multiple of one M has a nice number (contributed `progression`). -/
theorem nice_multiples : ∃ M, 0 < M ∧ ∀ b, 0 < b → M ∣ b → ∃ n, Nice b n :=
  Lumen.LinearGuard.progression (fun b => ∃ n, Nice b n) eventually_nice_grow

/-! ### The 40th-root family (no cutoff) -/

/-- N13-R5: admissible bases ≥ 8 with an odd prime factor and every whole component above
`b ^ (1/40)` (in the form `b ≤ (t ^ v_t(b)) ^ 40`). -/
def F40 : BaseFamily where
  carrier := {b | b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b ∧
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) ∧ ∃ q ∈ b.primeFactors, q ≠ 2}
  mod_four := fun _ hb => by
    obtain ⟨h4, _⟩ := hb
    exact h4
  mod_five := fun _ hb => by
    obtain ⟨_, h5, _⟩ := hb
    exact h5
  eight_le := fun _ hb => by
    obtain ⟨_, _, h8, _⟩ := hb
    exact h8

theorem mem_F40 {b : ℕ} : b ∈ F40 ↔ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b ∧
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) ∧ ∃ q ∈ b.primeFactors, q ≠ 2 :=
  Iff.rfl

/-- At b ≥ (2^1024)^40 = 2^40960 the 40th-root condition puts every whole component above 2^1024. -/
theorem comp40_large {b : ℕ} (hb : (2^1024)^40 ≤ b)
    (hc : ∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) :
    ∀ q ∈ b.primeFactors, 2^1024 ≤ q ^ b.factorization q :=
  fun q hq => (Nat.pow_le_pow_iff_left (by norm_num)).mp (hb.trans (hc q hq))

theorem sites_F40 : Sites F40 :=
  ⟨Niceness.SparseWork.bridge_field_comp (κ := 40) le_rfl (fun _ hb => (mem_F40.mp hb).2.2.2.1),
    Niceness.Audit.Low.exteriorSite_const
      ⟨(2^1024)^40, fun _ hb hB => comp40_large hB (mem_F40.mp hb).2.2.2.1⟩
      ⟨0, fun _ hb _ => (mem_F40.mp hb).2.2.2.2⟩,
    Niceness.Audit.Core.bandSite_any _, Niceness.Audit.UpperLayout.upperSite_any _⟩

/-- N13-R5 corollary: every large admissible base whose every whole component lies above
`b ^ (1/40)` has a nice number. -/
theorem every_large_base_comp40 : ∃ B, ∀ b, B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) → ∃ n, Nice b n := by
  obtain ⟨B₁, h₁⟩ := every_large_base_of_sites sites_F40
  obtain ⟨B₂, h₂⟩ := every_large_base_primePow
  refine ⟨max (max B₁ B₂) 8, fun b hb h4 h5 hc => ?_⟩
  obtain ⟨hb12, h8⟩ := max_le_iff.mp hb
  obtain ⟨hb1, hb2⟩ := max_le_iff.mp hb12
  by_cases ho : ∃ q ∈ b.primeFactors, q ≠ 2
  · exact h₁ b (mem_F40.mpr ⟨h4, h5, h8, hc, ho⟩) hb1
  · exact h₂ b (mem_primePow_of_two h8 h4 h5 ho) hb2

/-- N13-R5 corollary: the count for the same bases. -/
theorem many_nice_comp40 : ∃ B, ∀ b, B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) →
    11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ) := by
  obtain ⟨B₁, h₁⟩ := many_nice_of_sites sites_F40
  obtain ⟨B₂, h₂⟩ := many_nice_primePow
  refine ⟨max (max B₁ B₂) 8, fun b hb h4 h5 hc => ?_⟩
  obtain ⟨hb12, h8⟩ := max_le_iff.mp hb
  obtain ⟨hb1, hb2⟩ := max_le_iff.mp hb12
  by_cases ho : ∃ q ∈ b.primeFactors, q ≠ 2
  · exact h₁ b (mem_F40.mpr ⟨h4, h5, h8, hc, ho⟩) hb1
  · exact h₂ b (mem_primePow_of_two h8 h4 h5 ho) hb2

end Niceness.Fam
