import Corollaries

/-!
N13 (leg E1, ours): the concrete families of stage R2 and their targets.

* `sites_of_comp`: `Sites Φ` for every family from two membership conditions, (hc) every whole
  component `t ^ v_t(b)` of every base satisfies `b ≤ (t ^ v_t(b)) ^ 10`, and (ho) every large base
  has a prime factor other than 2.
* `FWide`: the widest family this gives; `F3` (`b = p * q`, `p < q < p ^ 9`) and `F16` (two or more
  prime factors, every whole component above `b ^ (1/10)`) as the design writes them.
* Plain forms, with no family in the statement: `every_large_base_comp`, `many_nice_comp` (no
  condition (ho): a base whose only prime factor is 2 is served by the prime-power targets), and
  `every_large_base_two_primes`, `many_nice_two_primes`.
-/
noncomputable section
namespace Niceness.Fam
open Niceness.Audit Niceness.Audit.Corollaries

/-! ### The general statement -/

/-- N13 (leg E1): the four sites for every family whose bases satisfy (hc) and, from some size on, (ho). -/
theorem sites_of_comp {Φ : BaseFamily}
    (hc : ∀ b ∈ Φ, ∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10)
    (ho : ∃ B₁ : ℕ, ∀ b ∈ Φ, B₁ ≤ b → ∃ q ∈ b.primeFactors, q ≠ 2) : Sites Φ :=
  ⟨Niceness.SparseWork.bridge_field_comp (by norm_num) hc,
    Niceness.Audit.Low.exteriorSite_of_start hc ho,
    Niceness.Audit.Core.bandSite_any Φ, Niceness.Audit.UpperLayout.upperSite_any Φ⟩

/-! ### Two primes -/

theorem pq_le_left {p q : ℕ} (h9 : q ≤ p ^ 9) : p * q ≤ p ^ 10 :=
  calc p * q ≤ p * p ^ 9 := Nat.mul_le_mul le_rfl h9
    _ = p ^ 10 := by ring

theorem pq_le_right {p q : ℕ} (hq : 0 < q) (hpq : p ≤ q) : p * q ≤ q ^ 10 :=
  calc p * q ≤ q * q := Nat.mul_le_mul hpq le_rfl
    _ = q ^ 2 := by ring
    _ ≤ q ^ 10 := Nat.pow_le_pow_right hq (by norm_num)

/-- (hc) for a product of two distinct primes. -/
theorem pq_comp {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (h1 : p * q ≤ p ^ 10) (h2 : p * q ≤ q ^ 10) :
    ∀ t ∈ (p * q).primeFactors, p * q ≤ (t ^ (p * q).factorization t) ^ 10 := by
  intro t ht
  rw [Nat.primeFactors_mul hp.ne_zero hq.ne_zero, hp.primeFactors, hq.primeFactors] at ht
  rw [Nat.factorization_mul hp.ne_zero hq.ne_zero, hp.factorization, hq.factorization]
  rcases Finset.mem_union.mp ht with h | h
  · rw [Finset.mem_singleton.mp h]
    have e : (Finsupp.single p 1 + Finsupp.single q 1 : ℕ →₀ ℕ) p = 1 := by
      rw [Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_apply]
      simp [hpq.symm]
    rw [e, pow_one]
    exact h1
  · rw [Finset.mem_singleton.mp h]
    have e : (Finsupp.single p 1 + Finsupp.single q 1 : ℕ →₀ ℕ) q = 1 := by
      rw [Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_apply]
      simp [hpq]
    rw [e, pow_one]
    exact h2

/-! ### Two or more prime factors -/

theorem two_primeFactors {b : ℕ} (h : 2 ≤ b.primeFactors.card) :
    ∃ p ∈ b.primeFactors, ∃ q ∈ b.primeFactors, p < q := by
  obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.mp (by omega : 1 < b.primeFactors.card)
  rcases lt_or_gt_of_ne hxy with h | h
  · exact ⟨x, hx, y, hy, h⟩
  · exact ⟨y, hy, x, hx, h⟩

theorem six_le_of_two_primeFactors {b : ℕ} (h : 2 ≤ b.primeFactors.card) : 6 ≤ b := by
  obtain ⟨p, hp, q, hq, hpq⟩ := two_primeFactors h
  have hb : b ≠ 0 := (Nat.mem_primeFactors.mp hp).2.2
  have hp' := Nat.prime_of_mem_primeFactors hp
  have hq' := Nat.prime_of_mem_primeFactors hq
  have hd : p * q ∣ b := Nat.Prime.dvd_mul_of_dvd_ne (ne_of_lt hpq) hp' hq'
    (Nat.dvd_of_mem_primeFactors hp) (Nat.dvd_of_mem_primeFactors hq)
  have h2 := hp'.two_le
  have h6 : 2 * 3 ≤ p * q := Nat.mul_le_mul h2 (by omega)
  have := Nat.le_of_dvd (Nat.pos_of_ne_zero hb) hd
  omega

/-! ### The widest family -/

/-- N13 (leg E1): the widest family the general statement gives. -/
def FWide : BaseFamily where
  carrier := {b | b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b ∧
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) ∧ ∃ q ∈ b.primeFactors, q ≠ 2}
  mod_four := fun _ hb => by
    obtain ⟨h4, _⟩ := hb
    exact h4
  mod_five := fun _ hb => by
    obtain ⟨_, h5, _⟩ := hb
    exact h5
  eight_le := fun _ hb => by
    obtain ⟨_, _, h8, _⟩ := hb
    exact h8

theorem mem_FWide {b : ℕ} : b ∈ FWide ↔ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b ∧
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) ∧ ∃ q ∈ b.primeFactors, q ≠ 2 :=
  Iff.rfl

theorem sites_FWide : Sites FWide :=
  sites_of_comp (fun _ hb => (mem_FWide.mp hb).2.2.2.1)
    ⟨0, fun _ hb _ => (mem_FWide.mp hb).2.2.2.2⟩

theorem every_large_base_FWide : ∃ B, ∀ b ∈ FWide, B ≤ b → ∃ n, Nice b n :=
  every_large_base_of_sites sites_FWide

theorem many_nice_FWide :
    ∃ B, ∀ b ∈ FWide, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ) :=
  many_nice_of_sites sites_FWide

/-! ### F3 -/

/-- N13 (leg E1): the family F3 of the design, `b = p * q` with primes `p < q < p ^ 9`. -/
def F3 : BaseFamily where
  carrier := {b | ∃ p q, p.Prime ∧ q.Prime ∧ p < q ∧ q < p ^ 9 ∧ b = p * q ∧ b % 4 = 1 ∧ b % 5 ≠ 1}
  mod_four := fun _ hb => by
    obtain ⟨_, _, _, _, _, _, _, h4, _⟩ := hb
    omega
  mod_five := fun _ hb => by
    obtain ⟨_, _, _, _, _, _, _, _, h5⟩ := hb
    exact h5
  eight_le := fun b hb => by
    obtain ⟨p, q, hp, _, hpq, _, hb, h4, _⟩ := hb
    have h2 := hp.two_le
    have h6 : 2 * 3 ≤ p * q := Nat.mul_le_mul h2 (by omega)
    rw [← hb] at h6
    omega

theorem mem_F3 {b : ℕ} : b ∈ F3 ↔
    ∃ p q, p.Prime ∧ q.Prime ∧ p < q ∧ q < p ^ 9 ∧ b = p * q ∧ b % 4 = 1 ∧ b % 5 ≠ 1 :=
  Iff.rfl

theorem sites_F3 : Sites F3 := by
  refine sites_of_comp (fun b hb => ?_) ⟨0, fun b hb _ => ?_⟩
  · obtain ⟨p, q, hp, hq, hpq, h9, hb, _, _⟩ := mem_F3.mp hb
    subst hb
    exact pq_comp hp hq (ne_of_lt hpq) (pq_le_left h9.le) (pq_le_right hq.pos hpq.le)
  · obtain ⟨p, q, hp, hq, _, _, hb, h4, _⟩ := mem_F3.mp hb
    subst hb
    refine ⟨q, Nat.mem_primeFactors.mpr ⟨hq, dvd_mul_left q p, by omega⟩, ?_⟩
    rintro rfl
    omega

theorem every_large_base_F3 : ∃ B, ∀ b ∈ F3, B ≤ b → ∃ n, Nice b n :=
  every_large_base_of_sites sites_F3

theorem many_nice_F3 : ∃ B, ∀ b ∈ F3, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ) :=
  many_nice_of_sites sites_F3

/-! ### F16 -/

/-- N13 (leg E1): the family F16 of the design, two or more prime factors, every whole component
`p ^ v_p(b)` with `b < (p ^ v_p(b)) ^ 10`. -/
def F16 : BaseFamily where
  carrier := {b | b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 2 ≤ b.primeFactors.card ∧
    ∀ p ∈ b.primeFactors, b < (p ^ b.factorization p) ^ 10}
  mod_four := fun _ hb => by
    obtain ⟨h4, _⟩ := hb
    exact h4
  mod_five := fun _ hb => by
    obtain ⟨_, h5, _⟩ := hb
    exact h5
  eight_le := fun _ hb => by
    obtain ⟨h4, h5, h2, _⟩ := hb
    have := six_le_of_two_primeFactors h2
    omega

theorem mem_F16 {b : ℕ} : b ∈ F16 ↔ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 2 ≤ b.primeFactors.card ∧
    ∀ p ∈ b.primeFactors, b < (p ^ b.factorization p) ^ 10 :=
  Iff.rfl

theorem sites_F16 : Sites F16 := by
  refine sites_of_comp (fun b hb t ht => ((mem_F16.mp hb).2.2.2 t ht).le) ⟨0, fun b hb _ => ?_⟩
  obtain ⟨p, hp, q, hq, hpq⟩ := two_primeFactors (mem_F16.mp hb).2.2.1
  have h2 := (Nat.prime_of_mem_primeFactors hp).two_le
  exact ⟨q, hq, by omega⟩

theorem every_large_base_F16 : ∃ B, ∀ b ∈ F16, B ≤ b → ∃ n, Nice b n :=
  every_large_base_of_sites sites_F16

theorem many_nice_F16 :
    ∃ B, ∀ b ∈ F16, B ≤ b → 11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ) :=
  many_nice_of_sites sites_F16

/-! ### Plain forms -/

/-- A base of at least 8 whose only prime factor is 2 lies in `primePowFamily`. -/
theorem mem_primePow_of_two {b : ℕ} (h8 : 8 ≤ b) (h4 : b % 4 ≠ 3) (h5 : b % 5 ≠ 1)
    (ho : ¬ ∃ q ∈ b.primeFactors, q ≠ 2) : b ∈ primePowFamily := by
  have hb : b ≠ 0 := by omega
  have key : b = 2 ^ b.primeFactorsList.length :=
    Nat.eq_prime_pow_of_unique_prime_dvd hb (fun {d} hd hdb => by
      by_contra hne
      exact ho ⟨d, Nat.mem_primeFactors.mpr ⟨hd, hdb, hb⟩, hne⟩)
  refine ⟨2, b.primeFactorsList.length, Nat.prime_two, ?_, key, h4, h5, h8⟩
  rcases Nat.eq_zero_or_pos b.primeFactorsList.length with h | h
  · rw [h, pow_zero] at key
    omega
  · exact h

/-- N13 (leg E1), plain form: every large admissible base whose every whole component lies above
`b ^ (1/10)` (in the form `b ≤ (t ^ v_t(b)) ^ 10`) has a nice number. -/
theorem every_large_base_comp : ∃ B, ∀ b, B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) → ∃ n, Nice b n := by
  obtain ⟨B₁, h₁⟩ := every_large_base_FWide
  obtain ⟨B₂, h₂⟩ := every_large_base_primePow
  refine ⟨max (max B₁ B₂) 8, fun b hb h4 h5 hc => ?_⟩
  obtain ⟨hb12, h8⟩ := max_le_iff.mp hb
  obtain ⟨hb1, hb2⟩ := max_le_iff.mp hb12
  by_cases ho : ∃ q ∈ b.primeFactors, q ≠ 2
  · exact h₁ b (mem_FWide.mpr ⟨h4, h5, h8, hc, ho⟩) hb1
  · exact h₂ b (mem_primePow_of_two h8 h4 h5 ho) hb2

/-- N13 (leg E1), plain form: the count for the same bases. -/
theorem many_nice_comp : ∃ B, ∀ b, B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) →
    11 * mainTerm b ≤ 25 * ((niceList b).length : ℝ) := by
  obtain ⟨B₁, h₁⟩ := many_nice_FWide
  obtain ⟨B₂, h₂⟩ := many_nice_primePow
  refine ⟨max (max B₁ B₂) 8, fun b hb h4 h5 hc => ?_⟩
  obtain ⟨hb12, h8⟩ := max_le_iff.mp hb
  obtain ⟨hb1, hb2⟩ := max_le_iff.mp hb12
  by_cases ho : ∃ q ∈ b.primeFactors, q ≠ 2
  · exact h₁ b (mem_FWide.mpr ⟨h4, h5, h8, hc, ho⟩) hb1
  · exact h₂ b (mem_primePow_of_two h8 h4 h5 ho) hb2

/-- N13 (leg E1), plain form for two primes. -/
theorem every_large_base_two_primes : ∃ B, ∀ p q : ℕ, p.Prime → q.Prime → p < q → q ≤ p ^ 9 →
    B ≤ p * q → (p * q) % 4 ≠ 3 → (p * q) % 5 ≠ 1 → ∃ n, Nice (p * q) n := by
  obtain ⟨B, hB⟩ := every_large_base_comp
  exact ⟨B, fun p q hp hq hpq h9 hb h4 h5 => hB (p * q) hb h4 h5
    (pq_comp hp hq (ne_of_lt hpq) (pq_le_left h9) (pq_le_right hq.pos hpq.le))⟩

/-- N13 (leg E1), plain form for two primes: the count. -/
theorem many_nice_two_primes : ∃ B, ∀ p q : ℕ, p.Prime → q.Prime → p < q → q ≤ p ^ 9 →
    B ≤ p * q → (p * q) % 4 ≠ 3 → (p * q) % 5 ≠ 1 →
    11 * mainTerm (p * q) ≤ 25 * ((niceList (p * q)).length : ℝ) := by
  obtain ⟨B, hB⟩ := many_nice_comp
  exact ⟨B, fun p q hp hq hpq h9 hb h4 h5 => hB (p * q) hb h4 h5
    (pq_comp hp hq (ne_of_lt hpq) (pq_le_left h9) (pq_le_right hq.pos hpq.le))⟩

end Niceness.Fam
