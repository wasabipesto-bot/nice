/- FAM audit (ours): the targets of commit 924fbbb with their types written out, their axioms, the printed
   definitions of check B, and membership examples for FWide, F3, F16 proved without native_decide.
   Compiled against the fresh build of 924fbbb only. Proves nothing about the package beyond these examples. -/
import Mathlib
import Fam.Families

open Niceness Niceness.Fam

-- the builders' claimed first plain form, written out
example : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) → ∃ n, Nice b n :=
  every_large_base_comp

example : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 → b % 5 ≠ 1 →
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) →
    ∃ n, (Nat.digits b (n ^ 2) ++ Nat.digits b (n ^ 3)).Perm (List.range b) :=
  every_large_base_comp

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
#print Niceness.BaseFamily
#print Niceness.instMembershipNatBaseFamily
#print Niceness.Audit.Corollaries.Sites
#print Niceness.Fam.FWide
#print Niceness.Fam.F3
#print Niceness.Fam.F16
#print Niceness.primePowBase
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
#check @Niceness.C3.regular_cost
#check @Niceness.Fam.mem_primePow_of_two

namespace FamAudit

/-- ours: prime factors and exponents of `p^a * q^c`. -/
theorem two_comp {p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) (ha : a ≠ 0) (hc : c ≠ 0) :
    (p ^ a * q ^ c).primeFactors = {p, q} ∧ (p ^ a * q ^ c).factorization p = a ∧
      (p ^ a * q ^ c).factorization q = c := by
  have h1 : p ^ a ≠ 0 := pow_ne_zero _ hp.ne_zero
  have h2 : q ^ c ≠ 0 := pow_ne_zero _ hq.ne_zero
  refine ⟨?_, ?_, ?_⟩
  · rw [Nat.primeFactors_mul h1 h2, Nat.primeFactors_prime_pow ha hp, Nat.primeFactors_prime_pow hc hq]
    rfl
  · simp [Nat.factorization_mul h1 h2, hp.factorization_pow, hq.factorization_pow, Finsupp.single_apply,
      Ne.symm hpq]
  · simp [Nat.factorization_mul h1 h2, hp.factorization_pow, hq.factorization_pow, Finsupp.single_apply, hpq]

/-- ours: the component condition for `p^a * q^c`, in both forms (≤ and <). -/
theorem comp_iff {p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) (ha : a ≠ 0) (hc : c ≠ 0)
    (R : ℕ → ℕ → Prop) :
    (∀ t ∈ (p ^ a * q ^ c).primeFactors, R (p ^ a * q ^ c) ((t ^ (p ^ a * q ^ c).factorization t) ^ 10)) ↔
      R (p ^ a * q ^ c) ((p ^ a) ^ 10) ∧ R (p ^ a * q ^ c) ((q ^ c) ^ 10) := by
  obtain ⟨h1, h2, h3⟩ := two_comp hp hq hpq ha hc
  rw [h1]
  simp only [Finset.mem_insert, Finset.mem_singleton, forall_eq_or_imp, forall_eq, h2, h3]

theorem card_two {p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) (ha : a ≠ 0) (hc : c ≠ 0) :
    (p ^ a * q ^ c).primeFactors.card = 2 := by
  rw [(two_comp hp hq hpq ha hc).1, Finset.card_pair hpq]

/-- ours: membership in FWide of `p^a * q^c` (q odd). -/
theorem wide_two {p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) (ha : a ≠ 0) (hc : c ≠ 0)
    (hq2 : q ≠ 2) :
    p ^ a * q ^ c ∈ FWide ↔ (p ^ a * q ^ c) % 4 ≠ 3 ∧ (p ^ a * q ^ c) % 5 ≠ 1 ∧ 8 ≤ p ^ a * q ^ c ∧
      p ^ a * q ^ c ≤ (p ^ a) ^ 10 ∧ p ^ a * q ^ c ≤ (q ^ c) ^ 10 := by
  rw [mem_FWide, comp_iff hp hq hpq ha hc (· ≤ ·)]
  have : ∃ r ∈ (p ^ a * q ^ c).primeFactors, r ≠ 2 :=
    ⟨q, by rw [(two_comp hp hq hpq ha hc).1]; simp, hq2⟩
  tauto

theorem f16_two {p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) (ha : a ≠ 0) (hc : c ≠ 0) :
    p ^ a * q ^ c ∈ F16 ↔ (p ^ a * q ^ c) % 4 ≠ 3 ∧ (p ^ a * q ^ c) % 5 ≠ 1 ∧
      p ^ a * q ^ c < (p ^ a) ^ 10 ∧ p ^ a * q ^ c < (q ^ c) ^ 10 := by
  rw [mem_F16, comp_iff hp hq hpq ha hc (· < ·), card_two hp hq hpq ha hc]
  simp

/-- ours: a prime power has one prime factor. -/
theorem pp_card {p a : ℕ} (hp : p.Prime) (ha : a ≠ 0) : (p ^ a).primeFactors.card = 1 := by
  rw [Nat.primeFactors_prime_pow ha hp]; rfl

-- FWide: six members
example : 2 * 7 ∈ FWide := by
  have := (wide_two (a := 1) (c := 1) Nat.prime_two (by norm_num : Nat.Prime 7) (by norm_num) one_ne_zero
    one_ne_zero (by norm_num)).mpr (by norm_num); simpa using this
example : 3 * 11 ∈ FWide := by
  have := (wide_two (a := 1) (c := 1) (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 11) (by norm_num)
    one_ne_zero one_ne_zero (by norm_num)).mpr (by norm_num); simpa using this
example : 2 ^ 3 * 3 ∈ FWide := by
  have := (wide_two (a := 3) (c := 1) Nat.prime_two (by norm_num : Nat.Prime 3) (by norm_num) (by norm_num)
    one_ne_zero (by norm_num)).mpr (by norm_num); simpa using this
example : 2 * 509 ∈ FWide := by
  have := (wide_two (a := 1) (c := 1) Nat.prime_two (by norm_num : Nat.Prime 509) (by norm_num) one_ne_zero
    one_ne_zero (by norm_num)).mpr (by norm_num); simpa using this
example : 5 * 13 ∈ FWide := by
  have := (wide_two (a := 1) (c := 1) (by norm_num : Nat.Prime 5) (by norm_num : Nat.Prime 13) (by norm_num)
    one_ne_zero one_ne_zero (by norm_num)).mpr (by norm_num); simpa using this
example : 3 ^ 2 ∈ FWide := by
  have h3 : Nat.Prime 3 := by norm_num
  refine mem_FWide.mpr ⟨by norm_num, by norm_num, by norm_num, ?_, ⟨3, ?_, by norm_num⟩⟩
  · intro t ht
    rw [Nat.primeFactors_prime_pow (by norm_num) h3, Finset.mem_singleton] at ht
    subst ht; rw [h3.factorization_pow]; simp
  · rw [Nat.primeFactors_prime_pow (by norm_num) h3]; simp

-- FWide: six non-members
example : 2 * 521 ∉ FWide := by   -- b = 2ℓ with 2^10 < b: the component 2 is too small
  rw [show (2 * 521 : ℕ) = 2 ^ 1 * 521 ^ 1 by norm_num, wide_two Nat.prime_two (by norm_num) (by norm_num)
    one_ne_zero one_ne_zero (by norm_num)]; norm_num
example : 2 * 3 ^ 7 ∉ FWide := by  -- even base with an odd factor, component 2 too small
  rw [show (2 * 3 ^ 7 : ℕ) = 2 ^ 1 * 3 ^ 7 by norm_num, wide_two Nat.prime_two (by norm_num) (by norm_num)
    one_ne_zero (by norm_num) (by norm_num)]; norm_num
example : 2 ^ 5 ∉ FWide := by       -- a power of 2: no odd prime factor
  intro h
  obtain ⟨_, _, _, _, q, hq, hq2⟩ := mem_FWide.mp h
  rw [Nat.primeFactors_prime_pow (by norm_num) Nat.prime_two, Finset.mem_singleton] at hq
  exact hq2 hq
example : 19 ∉ FWide := fun h => (mem_FWide.mp h).1 (by norm_num)          -- 19 ≡ 3 mod 4
example : 3 * 7 ∉ FWide := fun h => (mem_FWide.mp h).2.1 (by norm_num)     -- 21 ≡ 1 mod 5
example : 7 ∉ FWide := fun h => (mem_FWide.mp h).1 (by norm_num)           -- 7 < 8, 7 ≡ 3 mod 4

-- F3: six members (p < q < p^9, b ≡ 1 mod 4, b mod 5 ≠ 1)
example : 3 * 11 ∈ F3 := mem_F3.mpr ⟨3, 11, by norm_num, by norm_num, by norm_num, by norm_num, rfl, by norm_num,
  by norm_num⟩
example : 3 * 19 ∈ F3 := mem_F3.mpr ⟨3, 19, by norm_num, by norm_num, by norm_num, by norm_num, rfl, by norm_num,
  by norm_num⟩
example : 5 * 13 ∈ F3 := mem_F3.mpr ⟨5, 13, by norm_num, by norm_num, by norm_num, by norm_num, rfl, by norm_num,
  by norm_num⟩
example : 7 * 11 ∈ F3 := mem_F3.mpr ⟨7, 11, by norm_num, by norm_num, by norm_num, by norm_num, rfl, by norm_num,
  by norm_num⟩
example : 3 * 19603 ∈ F3 := mem_F3.mpr ⟨3, 19603, by norm_num, by norm_num, by norm_num, by norm_num, rfl,
  by norm_num, by norm_num⟩  -- just below the bound q < 3^9 = 19683
example : 11 * 19 ∈ F3 := mem_F3.mpr ⟨11, 19, by norm_num, by norm_num, by norm_num, by norm_num, rfl, by norm_num,
  by norm_num⟩

/-- ours: the factor pairs of `r * s` (r, s prime) are the obvious ones. -/
theorem pq_unique {p q r s : ℕ} (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (hs : s.Prime)
    (h : p * q = r * s) : (p = r ∧ q = s) ∨ (p = s ∧ q = r) := by
  have hd : p ∣ r * s := ⟨q, h.symm⟩
  rcases (Nat.Prime.dvd_mul hp).mp hd with h1 | h1
  · have := (Nat.prime_dvd_prime_iff_eq hp hr).mp h1
    subst this
    exact Or.inl ⟨rfl, Nat.eq_of_mul_eq_mul_left hp.pos h⟩
  · have := (Nat.prime_dvd_prime_iff_eq hp hs).mp h1
    subst this
    exact Or.inr ⟨rfl, Nat.eq_of_mul_eq_mul_left hp.pos (by rw [h, mul_comm])⟩

-- F3: six non-members
example : 3 * 19699 ∉ F3 := by   -- product of two primes above the bound: 19699 > 3^9
  rintro ⟨p, q, hp, hq, hpq, h9, hb, _, _⟩
  rcases pq_unique hp hq (by norm_num) (by norm_num) hb.symm with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · norm_num at h9
  · omega
example : 2 * 7 ∉ F3 := by       -- even base with an odd factor (b ≡ 2 mod 4)
  rintro ⟨p, q, _, _, _, _, _, h4, _⟩; omega
example : 3 * 7 ∉ F3 := by       -- 21 ≡ 1 mod 5
  rintro ⟨p, q, _, _, _, _, _, _, h5⟩; omega
example : 3 * 5 ∉ F3 := by       -- 15 ≡ 3 mod 4
  rintro ⟨p, q, _, _, _, _, _, h4, _⟩; omega
example : 2 ^ 5 ∉ F3 := by       -- a power of 2
  rintro ⟨p, q, _, _, _, _, _, h4, _⟩; omega
example : 3 * 5 * 7 ∉ F3 := by   -- three primes (105 ≡ 1 mod 4, 0 mod 5)
  rintro ⟨p, q, hp, hq, hpq, _, hb, _, _⟩
  have hp2 := hp.two_le
  have hpp : p * p < 105 := by nlinarith
  have : p ≤ 10 := by nlinarith
  interval_cases p <;> norm_num at hp <;> (try omega) <;>
    (first | (have : q = 35 := by omega) | (have : q = 21 := by omega) | (have : q = 15 := by omega)) <;>
    subst this <;> norm_num at hq

-- F16: six members (two or more prime factors, every component t^v with b < (t^v)^10)
example : 2 * 7 ∈ F16 := by
  have := (f16_two (a := 1) (c := 1) Nat.prime_two (by norm_num : Nat.Prime 7) (by norm_num) one_ne_zero
    one_ne_zero).mpr (by norm_num); simpa using this
example : 2 * 509 ∈ F16 := by
  have := (f16_two (a := 1) (c := 1) Nat.prime_two (by norm_num : Nat.Prime 509) (by norm_num) one_ne_zero
    one_ne_zero).mpr (by norm_num); simpa using this
example : 3 * 11 ∈ F16 := by
  have := (f16_two (a := 1) (c := 1) (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 11) (by norm_num)
    one_ne_zero one_ne_zero).mpr (by norm_num); simpa using this
example : 2 ^ 3 * 3 ∈ F16 := by
  have := (f16_two (a := 3) (c := 1) Nat.prime_two (by norm_num : Nat.Prime 3) (by norm_num) (by norm_num)
    one_ne_zero).mpr (by norm_num); simpa using this
example : 5 * 13 ∈ F16 := by
  have := (f16_two (a := 1) (c := 1) (by norm_num : Nat.Prime 5) (by norm_num : Nat.Prime 13) (by norm_num)
    one_ne_zero one_ne_zero).mpr (by norm_num); simpa using this
example : 7 * 11 ∈ F16 := by
  have := (f16_two (a := 1) (c := 1) (by norm_num : Nat.Prime 7) (by norm_num : Nat.Prime 11) (by norm_num)
    one_ne_zero one_ne_zero).mpr (by norm_num); simpa using this

-- F16: six non-members
example : 2 * 521 ∉ F16 := by
  rw [show (2 * 521 : ℕ) = 2 ^ 1 * 521 ^ 1 by norm_num, f16_two Nat.prime_two (by norm_num) (by norm_num)
    one_ne_zero one_ne_zero]; norm_num
example : 2 * 3 ^ 7 ∉ F16 := by
  rw [show (2 * 3 ^ 7 : ℕ) = 2 ^ 1 * 3 ^ 7 by norm_num, f16_two Nat.prime_two (by norm_num) (by norm_num)
    one_ne_zero (by norm_num)]; norm_num
example : 2 ^ 5 ∉ F16 := fun h => by          -- a power of 2: one prime factor
  have := (mem_F16.mp h).2.2.1; rw [pp_card Nat.prime_two (by norm_num)] at this; omega
example : 3 ^ 2 ∉ F16 := fun h => by          -- an odd prime power: one prime factor
  have := (mem_F16.mp h).2.2.1; rw [pp_card (by norm_num) (by norm_num)] at this; omega
example : 19 ∉ F16 := fun h => (mem_F16.mp h).1 (by norm_num)
example : 3 * 7 ∉ F16 := fun h => (mem_F16.mp h).2.1 (by norm_num)

-- infinite subfamilies: 45^k = 3^(2k) * 5^k for every k ≥ 1 lies in FWide and in F16
example (k : ℕ) (hk : 1 ≤ k) : 3 ^ (2 * k) * 5 ^ k ∈ FWide := by
  rw [wide_two (by norm_num) (by norm_num) (by norm_num) (by omega) (by omega) (by norm_num)]
  have e1 : (3 : ℕ) ^ (2 * k) = 9 ^ k := by rw [pow_mul]; norm_num
  rw [e1]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [← mul_pow, Nat.pow_mod]; norm_num
  · rw [← mul_pow, Nat.mod_eq_zero_of_dvd (dvd_pow (by norm_num : (5:ℕ) ∣ 9 * 5) (by omega))]; norm_num
  · rw [← mul_pow]; exact le_trans (by norm_num) (Nat.le_self_pow (by omega) 45)
  · rw [← mul_pow, ← pow_mul, mul_comm k 10, pow_mul]; exact Nat.pow_le_pow_left (by norm_num) k
  · rw [← mul_pow, ← pow_mul, mul_comm k 10, pow_mul]; exact Nat.pow_le_pow_left (by norm_num) k
example (k : ℕ) (hk : 1 ≤ k) : 3 ^ (2 * k) * 5 ^ k ∈ F16 := by
  rw [f16_two (by norm_num) (by norm_num) (by norm_num) (by omega) (by omega)]
  have e1 : (3 : ℕ) ^ (2 * k) = 9 ^ k := by rw [pow_mul]; norm_num
  rw [e1]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← mul_pow, Nat.pow_mod]; norm_num
  · rw [← mul_pow, Nat.mod_eq_zero_of_dvd (dvd_pow (by norm_num : (5:ℕ) ∣ 9 * 5) (by omega))]; norm_num
  · rw [← mul_pow, ← pow_mul, mul_comm k 10, pow_mul]; exact Nat.pow_lt_pow_left (by norm_num) (by omega)
  · rw [← mul_pow, ← pow_mul, mul_comm k 10, pow_mul]; exact Nat.pow_lt_pow_left (by norm_num) (by omega)

end FamAudit
