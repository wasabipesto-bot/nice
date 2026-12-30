/- Second FAM audit (own check file): membership of the families FWide, F3, F16, F40, with numbers of our own
   choice (none of the first audit's), proved without native_decide; an explicit infinite subfamily 20^k.
   Bases are written as products of prime powers; the value is in the comment. -/
import Mathlib
import Fam.ConstFamilies

open Niceness Niceness.Fam

namespace A2

theorem pf2 {p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (ha : a ≠ 0) (hc : c ≠ 0) :
    (p ^ a * q ^ c).primeFactors = {p, q} := by
  rw [Nat.primeFactors_mul (pow_ne_zero _ hp.ne_zero) (pow_ne_zero _ hq.ne_zero),
    Nat.primeFactors_prime_pow ha hp, Nat.primeFactors_prime_pow hc hq]
  ext x; simp

theorem fac2 {p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) :
    (p ^ a * q ^ c).factorization p = a ∧ (p ^ a * q ^ c).factorization q = c := by
  rw [Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) (pow_ne_zero _ hq.ne_zero),
    hp.factorization_pow, hq.factorization_pow]
  simp [Finsupp.single_apply, hpq, Ne.symm hpq]

theorem all2 {p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) (ha : a ≠ 0) (hc : c ≠ 0)
    (Q : ℕ → Prop) (h1 : Q (p ^ a)) (h2 : Q (q ^ c)) :
    ∀ t ∈ (p ^ a * q ^ c).primeFactors, Q (t ^ (p ^ a * q ^ c).factorization t) := by
  intro t ht
  rw [pf2 hp hq ha hc] at ht
  obtain ⟨e1, e2⟩ := fac2 (a := a) (c := c) hp hq hpq
  simp only [Finset.mem_insert, Finset.mem_singleton] at ht
  rcases ht with rfl | rfl
  · rw [e1]; exact h1
  · rw [e2]; exact h2

theorem all1 {p a : ℕ} (hp : p.Prime) (ha : a ≠ 0) (Q : ℕ → Prop) (h : Q (p ^ a)) :
    ∀ t ∈ (p ^ a).primeFactors, Q (t ^ (p ^ a).factorization t) := by
  intro t ht
  rw [Nat.primeFactors_prime_pow ha hp, Finset.mem_singleton] at ht
  subst ht
  rw [hp.factorization_pow, Finsupp.single_eq_same]; exact h

theorem mem2 {p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (ha : a ≠ 0) (hc : c ≠ 0) :
    p ∈ (p ^ a * q ^ c).primeFactors ∧ q ∈ (p ^ a * q ^ c).primeFactors := by
  rw [pf2 hp hq ha hc]; simp

theorem le2 {N p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) (ha : a ≠ 0) (hc : c ≠ 0)
    (h1 : p ^ a * q ^ c ≤ (p ^ a) ^ N) (h2 : p ^ a * q ^ c ≤ (q ^ c) ^ N) :
    ∀ t ∈ (p ^ a * q ^ c).primeFactors, p ^ a * q ^ c ≤ (t ^ (p ^ a * q ^ c).factorization t) ^ N :=
  all2 hp hq hpq ha hc (fun x => p ^ a * q ^ c ≤ x ^ N) h1 h2

theorem lt2 {N p q a c : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q) (ha : a ≠ 0) (hc : c ≠ 0)
    (h1 : p ^ a * q ^ c < (p ^ a) ^ N) (h2 : p ^ a * q ^ c < (q ^ c) ^ N) :
    ∀ t ∈ (p ^ a * q ^ c).primeFactors, p ^ a * q ^ c < (t ^ (p ^ a * q ^ c).factorization t) ^ N :=
  all2 hp hq hpq ha hc (fun x => p ^ a * q ^ c < x ^ N) h1 h2

theorem le1 {N p a : ℕ} (hp : p.Prime) (ha : a ≠ 0) (h : p ^ a ≤ (p ^ a) ^ N) :
    ∀ t ∈ (p ^ a).primeFactors, p ^ a ≤ (t ^ (p ^ a).factorization t) ^ N :=
  all1 hp ha (fun x => p ^ a ≤ x ^ N) h

/-- the membership lemmas are definitional (our own restatement of each carrier) -/
example (b : ℕ) : b ∈ FWide ↔ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b ∧
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) ∧ ∃ q ∈ b.primeFactors, q ≠ 2 := Iff.rfl
example (b : ℕ) : b ∈ F3 ↔
    ∃ p q, p.Prime ∧ q.Prime ∧ p < q ∧ q < p ^ 9 ∧ b = p * q ∧ b % 4 = 1 ∧ b % 5 ≠ 1 := Iff.rfl
example (b : ℕ) : b ∈ F16 ↔ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 2 ≤ b.primeFactors.card ∧
    ∀ p ∈ b.primeFactors, b < (p ^ b.factorization p) ^ 10 := Iff.rfl
example (b : ℕ) : b ∈ F40 ↔ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b ∧
    (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 40) ∧ ∃ q ∈ b.primeFactors, q ≠ 2 := Iff.rfl

/-! ## FWide -/
-- members: 998 = 2·499 (even, odd factor, 2 ≥ b^(1/10)), 133 = 7·19, 49 = 7², 72 = 2³·3², 129 = 3·43,
--          58749 = 3·19583 (just inside 3·q ≤ 3^10)
example : (2 ^ 1 * 499 ^ 1 : ℕ) ∈ FWide := mem_FWide.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 Nat.prime_two (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num),
  ⟨499, (mem2 Nat.prime_two (by norm_num) one_ne_zero one_ne_zero).2, by norm_num⟩⟩
example : (7 ^ 1 * 19 ^ 1 : ℕ) ∈ FWide := mem_FWide.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 (by norm_num) (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num),
  ⟨19, (mem2 (by norm_num) (by norm_num) one_ne_zero one_ne_zero).2, by norm_num⟩⟩
example : (7 ^ 2 : ℕ) ∈ FWide := mem_FWide.mpr ⟨by norm_num, by norm_num, by norm_num,
  le1 (by norm_num) two_ne_zero (by norm_num),
  ⟨7, by rw [Nat.primeFactors_prime_pow two_ne_zero (by norm_num)]; simp, by norm_num⟩⟩
example : (2 ^ 3 * 3 ^ 2 : ℕ) ∈ FWide := mem_FWide.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 Nat.prime_two Nat.prime_three (by norm_num) (by norm_num) two_ne_zero (by norm_num) (by norm_num),
  ⟨3, (mem2 Nat.prime_two Nat.prime_three (by norm_num) two_ne_zero).2, by norm_num⟩⟩
example : (3 ^ 1 * 43 ^ 1 : ℕ) ∈ FWide := mem_FWide.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 Nat.prime_three (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num),
  ⟨43, (mem2 Nat.prime_three (by norm_num) one_ne_zero one_ne_zero).2, by norm_num⟩⟩
example : (3 ^ 1 * 19583 ^ 1 : ℕ) ∈ FWide := mem_FWide.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 Nat.prime_three (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num),
  ⟨19583, (mem2 Nat.prime_three (by norm_num) one_ne_zero one_ne_zero).2, by norm_num⟩⟩
-- non-members: 1082 = 2·541 (2 < b^(1/10)), 59217 = 3·19739 (3 < b^(1/10)), 13122 = 2·3^8 (small prime, small
--              power), 128 = 2^7 (no odd prime), 35 (≡ 3 mod 4), 41 (≡ 1 mod 5), 5 (< 8)
example : (2 ^ 1 * 541 ^ 1 : ℕ) ∉ FWide := fun h => by
  have hc := (mem_FWide.mp h).2.2.2.1 2 (mem2 Nat.prime_two (by norm_num) one_ne_zero one_ne_zero).1
  rw [(fac2 (a := 1) (c := 1) Nat.prime_two (by norm_num) (by norm_num)).1] at hc
  norm_num at hc
example : (3 ^ 1 * 19739 ^ 1 : ℕ) ∉ FWide := fun h => by
  have hc := (mem_FWide.mp h).2.2.2.1 3 (mem2 Nat.prime_three (by norm_num) one_ne_zero one_ne_zero).1
  rw [(fac2 (a := 1) (c := 1) Nat.prime_three (by norm_num) (by norm_num)).1] at hc
  norm_num at hc
example : (2 ^ 1 * 3 ^ 8 : ℕ) ∉ FWide := fun h => by
  have hc := (mem_FWide.mp h).2.2.2.1 2 (mem2 Nat.prime_two Nat.prime_three one_ne_zero (by norm_num)).1
  rw [(fac2 (a := 1) (c := 8) Nat.prime_two Nat.prime_three (by norm_num)).1] at hc
  norm_num at hc
example : (2 ^ 7 : ℕ) ∉ FWide := fun h => by
  obtain ⟨q, hq, h2⟩ := (mem_FWide.mp h).2.2.2.2
  rw [Nat.primeFactors_prime_pow (by norm_num) Nat.prime_two, Finset.mem_singleton] at hq
  exact h2 hq
example : (35 : ℕ) ∉ FWide := fun h => (mem_FWide.mp h).1 (by norm_num)
example : (41 : ℕ) ∉ FWide := fun h => (mem_FWide.mp h).2.1 (by norm_num)
example : (5 : ℕ) ∉ FWide := fun h => by have := (mem_FWide.mp h).2.2.1; omega

/-! ## F16 -/
-- members: 998, 133, 72, 129, 58749 = 3·19583, 377 = 13·29
example : (2 ^ 1 * 499 ^ 1 : ℕ) ∈ F16 := mem_F16.mpr ⟨by norm_num, by norm_num,
  by rw [pf2 Nat.prime_two (by norm_num) one_ne_zero one_ne_zero, Finset.card_pair (by norm_num)],
  lt2 Nat.prime_two (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num)⟩
example : (7 ^ 1 * 19 ^ 1 : ℕ) ∈ F16 := mem_F16.mpr ⟨by norm_num, by norm_num,
  by rw [pf2 (by norm_num) (by norm_num) one_ne_zero one_ne_zero, Finset.card_pair (by norm_num)],
  lt2 (by norm_num) (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num)⟩
example : (2 ^ 3 * 3 ^ 2 : ℕ) ∈ F16 := mem_F16.mpr ⟨by norm_num, by norm_num,
  by rw [pf2 Nat.prime_two Nat.prime_three (by norm_num) two_ne_zero, Finset.card_pair (by norm_num)],
  lt2 Nat.prime_two Nat.prime_three (by norm_num) (by norm_num) two_ne_zero (by norm_num) (by norm_num)⟩
example : (3 ^ 1 * 43 ^ 1 : ℕ) ∈ F16 := mem_F16.mpr ⟨by norm_num, by norm_num,
  by rw [pf2 Nat.prime_three (by norm_num) one_ne_zero one_ne_zero, Finset.card_pair (by norm_num)],
  lt2 Nat.prime_three (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num)⟩
example : (3 ^ 1 * 19583 ^ 1 : ℕ) ∈ F16 := mem_F16.mpr ⟨by norm_num, by norm_num,
  by rw [pf2 Nat.prime_three (by norm_num) one_ne_zero one_ne_zero, Finset.card_pair (by norm_num)],
  lt2 Nat.prime_three (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num)⟩
example : (13 ^ 1 * 29 ^ 1 : ℕ) ∈ F16 := mem_F16.mpr ⟨by norm_num, by norm_num,
  by rw [pf2 (by norm_num) (by norm_num) one_ne_zero one_ne_zero, Finset.card_pair (by norm_num)],
  lt2 (by norm_num) (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num)⟩
-- non-members: 1082, 59217, 13122 (small component), 49 and 128 (one prime factor), 35, 41 (residues)
example : (2 ^ 1 * 541 ^ 1 : ℕ) ∉ F16 := fun h => by
  have hc := (mem_F16.mp h).2.2.2 2 (mem2 Nat.prime_two (by norm_num) one_ne_zero one_ne_zero).1
  rw [(fac2 (a := 1) (c := 1) Nat.prime_two (by norm_num) (by norm_num)).1] at hc
  norm_num at hc
example : (3 ^ 1 * 19739 ^ 1 : ℕ) ∉ F16 := fun h => by
  have hc := (mem_F16.mp h).2.2.2 3 (mem2 Nat.prime_three (by norm_num) one_ne_zero one_ne_zero).1
  rw [(fac2 (a := 1) (c := 1) Nat.prime_three (by norm_num) (by norm_num)).1] at hc
  norm_num at hc
example : (2 ^ 1 * 3 ^ 8 : ℕ) ∉ F16 := fun h => by
  have hc := (mem_F16.mp h).2.2.2 2 (mem2 Nat.prime_two Nat.prime_three one_ne_zero (by norm_num)).1
  rw [(fac2 (a := 1) (c := 8) Nat.prime_two Nat.prime_three (by norm_num)).1] at hc
  norm_num at hc
example : (7 ^ 2 : ℕ) ∉ F16 := fun h => by
  have h2 := (mem_F16.mp h).2.2.1
  rw [Nat.primeFactors_prime_pow two_ne_zero (by norm_num)] at h2
  simp at h2
example : (2 ^ 7 : ℕ) ∉ F16 := fun h => by
  have h2 := (mem_F16.mp h).2.2.1
  rw [Nat.primeFactors_prime_pow (by norm_num) Nat.prime_two] at h2
  simp at h2
example : (35 : ℕ) ∉ F16 := fun h => (mem_F16.mp h).1 (by norm_num)
example : (41 : ℕ) ∉ F16 := fun h => (mem_F16.mp h).2.1 (by norm_num)

/-! ## F3 -/
-- members: 133 = 7·19, 129 = 3·43, 58749 = 3·19583 (19583 < 3^9), 217 = 7·31, 377 = 13·29, 85 = 5·17
example : (133 : ℕ) ∈ F3 := mem_F3.mpr ⟨7, 19, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
  by norm_num, by norm_num⟩
example : (129 : ℕ) ∈ F3 := mem_F3.mpr ⟨3, 43, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
  by norm_num, by norm_num⟩
example : (58749 : ℕ) ∈ F3 := mem_F3.mpr ⟨3, 19583, by norm_num, by norm_num, by norm_num, by norm_num,
  by norm_num, by norm_num, by norm_num⟩
example : (217 : ℕ) ∈ F3 := mem_F3.mpr ⟨7, 31, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
  by norm_num, by norm_num⟩
example : (377 : ℕ) ∈ F3 := mem_F3.mpr ⟨13, 29, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
  by norm_num, by norm_num⟩
example : (85 : ℕ) ∈ F3 := mem_F3.mpr ⟨5, 17, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
  by norm_num, by norm_num⟩
-- non-members: 59217 = 3·19739 (19739 > 3^9), 998 (even), 119 (≡ 3 mod 4), 161 (≡ 1 mod 5), 273 = 3·7·13,
--              49 = 7², 128 = 2^7
example : (59217 : ℕ) ∉ F3 := by
  rintro ⟨p, q, hp, hq, hpq, h9, hb, -, -⟩
  have hq2 : Nat.Prime 19739 := by norm_num
  have hd : p ∣ 3 * 19739 := ⟨q, by omega⟩
  rcases (Nat.Prime.dvd_mul hp).mp hd with h | h
  · have : p = 3 := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp h
    subst this
    have : q = 19739 := by omega
    subst this
    norm_num at h9
  · have : p = 19739 := (Nat.prime_dvd_prime_iff_eq hp hq2).mp h
    subst this
    omega
example : (998 : ℕ) ∉ F3 := fun h => by
  obtain ⟨_, _, _, _, _, _, _, h4, _⟩ := mem_F3.mp h
  norm_num at h4
example : (119 : ℕ) ∉ F3 := fun h => by
  obtain ⟨_, _, _, _, _, _, _, h4, _⟩ := mem_F3.mp h
  norm_num at h4
example : (161 : ℕ) ∉ F3 := fun h => by
  obtain ⟨_, _, _, _, _, _, _, _, h5⟩ := mem_F3.mp h
  exact h5 (by norm_num)
example : (273 : ℕ) ∉ F3 := by
  rintro ⟨p, q, hp, hq, hpq, -, hb, -, -⟩
  have h2 := hp.two_le
  have hp16 : p ≤ 16 := by nlinarith
  interval_cases p <;>
    first
    | omega
    | (have hq' : q = 91 ∨ q = 39 ∨ q = 21 := by omega
       rcases hq' with rfl | rfl | rfl <;> norm_num at hq)
example : (49 : ℕ) ∉ F3 := by
  rintro ⟨p, q, hp, hq, hpq, -, hb, -, -⟩
  have h2 := hp.two_le
  have hp7 : p ≤ 6 := by nlinarith
  interval_cases p <;> omega
example : (128 : ℕ) ∉ F3 := fun h => by
  obtain ⟨_, _, _, _, _, _, _, h4, _⟩ := mem_F3.mp h
  norm_num at h4

/-! ## F40 -/
-- members: 998, 133, 49, 13122 = 2·3^8 (outside FWide, inside F40), 59217 = 3·19739, 72
example : (2 ^ 1 * 499 ^ 1 : ℕ) ∈ F40 := mem_F40.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 Nat.prime_two (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num),
  ⟨499, (mem2 Nat.prime_two (by norm_num) one_ne_zero one_ne_zero).2, by norm_num⟩⟩
example : (7 ^ 1 * 19 ^ 1 : ℕ) ∈ F40 := mem_F40.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 (by norm_num) (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num),
  ⟨19, (mem2 (by norm_num) (by norm_num) one_ne_zero one_ne_zero).2, by norm_num⟩⟩
example : (7 ^ 2 : ℕ) ∈ F40 := mem_F40.mpr ⟨by norm_num, by norm_num, by norm_num,
  le1 (by norm_num) two_ne_zero (by norm_num),
  ⟨7, by rw [Nat.primeFactors_prime_pow two_ne_zero (by norm_num)]; simp, by norm_num⟩⟩
example : (2 ^ 1 * 3 ^ 8 : ℕ) ∈ F40 := mem_F40.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 Nat.prime_two Nat.prime_three (by norm_num) one_ne_zero (by norm_num) (by norm_num) (by norm_num),
  ⟨3, (mem2 Nat.prime_two Nat.prime_three one_ne_zero (by norm_num)).2, by norm_num⟩⟩
example : (3 ^ 1 * 19739 ^ 1 : ℕ) ∈ F40 := mem_F40.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 Nat.prime_three (by norm_num) (by norm_num) one_ne_zero one_ne_zero (by norm_num) (by norm_num),
  ⟨19739, (mem2 Nat.prime_three (by norm_num) one_ne_zero one_ne_zero).2, by norm_num⟩⟩
example : (2 ^ 3 * 3 ^ 2 : ℕ) ∈ F40 := mem_F40.mpr ⟨by norm_num, by norm_num, by norm_num,
  le2 Nat.prime_two Nat.prime_three (by norm_num) (by norm_num) two_ne_zero (by norm_num) (by norm_num),
  ⟨3, (mem2 Nat.prime_two Nat.prime_three (by norm_num) two_ne_zero).2, by norm_num⟩⟩
-- non-members: 2·3^30 (2 < b^(1/40)), 128 (no odd prime), 35, 41, 5
example : (2 ^ 1 * 3 ^ 30 : ℕ) ∉ F40 := fun h => by
  have hc := (mem_F40.mp h).2.2.2.1 2 (mem2 Nat.prime_two Nat.prime_three one_ne_zero (by norm_num)).1
  rw [(fac2 (a := 1) (c := 30) Nat.prime_two Nat.prime_three (by norm_num)).1] at hc
  norm_num at hc
example : (2 ^ 7 : ℕ) ∉ F40 := fun h => by
  obtain ⟨q, hq, h2⟩ := (mem_F40.mp h).2.2.2.2
  rw [Nat.primeFactors_prime_pow (by norm_num) Nat.prime_two, Finset.mem_singleton] at hq
  exact h2 hq
example : (35 : ℕ) ∉ F40 := fun h => (mem_F40.mp h).1 (by norm_num)
example : (41 : ℕ) ∉ F40 := fun h => (mem_F40.mp h).2.1 (by norm_num)
example : (5 : ℕ) ∉ F40 := fun h => by have := (mem_F40.mp h).2.2.1; omega

/-! ## An explicit infinite subfamily: 20^k = 2^(2k)·5^k, k ≥ 1, lies in FWide, F16 and F40 -/
theorem fam20 (k : ℕ) (hk : 1 ≤ k) :
    (2 ^ (2 * k) * 5 ^ k : ℕ) ∈ FWide ∧ (2 ^ (2 * k) * 5 ^ k : ℕ) ∈ F16 ∧
      (2 ^ (2 * k) * 5 ^ k : ℕ) ∈ F40 := by
  have ha : 2 * k ≠ 0 := by omega
  have hc : k ≠ 0 := by omega
  have h25 : (2 : ℕ) ≠ 5 := by norm_num
  have h4d : 4 ∣ 2 ^ (2 * k) * 5 ^ k :=
    Dvd.dvd.mul_right (by rw [pow_mul]; exact dvd_pow_self (2 ^ 2) hc) _
  have h5d : 5 ∣ 2 ^ (2 * k) * 5 ^ k := Dvd.dvd.mul_left (dvd_pow_self 5 hc) _
  have h4 : (2 ^ (2 * k) * 5 ^ k) % 4 ≠ 3 := by rw [Nat.mod_eq_zero_of_dvd h4d]; norm_num
  have h5 : (2 ^ (2 * k) * 5 ^ k) % 5 ≠ 1 := by rw [Nat.mod_eq_zero_of_dvd h5d]; norm_num
  have hA : 4 ≤ 2 ^ (2 * k) := by
    calc (4 : ℕ) = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ (2 * k) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hB : 5 ≤ 5 ^ k := by
    calc (5 : ℕ) = 5 ^ 1 := by norm_num
      _ ≤ 5 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have h8 : 8 ≤ 2 ^ (2 * k) * 5 ^ k := by have := Nat.mul_le_mul hA hB; omega
  -- the two components against the 10th power, strictly
  have s5 : 5 ^ k < 2 ^ (18 * k) := by
    rw [pow_mul]; exact Nat.pow_lt_pow_left (by norm_num) hc
  have s2 : 2 ^ (2 * k) < 5 ^ (9 * k) := by
    rw [pow_mul, pow_mul]; exact Nat.pow_lt_pow_left (by norm_num) hc
  have c2 : 2 ^ (2 * k) * 5 ^ k < (2 ^ (2 * k)) ^ 10 := by
    calc 2 ^ (2 * k) * 5 ^ k < 2 ^ (2 * k) * 2 ^ (18 * k) := by gcongr
      _ = (2 ^ (2 * k)) ^ 10 := by rw [← pow_mul, ← pow_add]; congr 1; ring
  have c5 : 2 ^ (2 * k) * 5 ^ k < (5 ^ k) ^ 10 := by
    calc 2 ^ (2 * k) * 5 ^ k < 5 ^ (9 * k) * 5 ^ k := by gcongr
      _ = (5 ^ k) ^ 10 := by rw [← pow_mul, ← pow_add]; congr 1; ring
  have p2 : 1 ≤ 2 ^ (2 * k) := Nat.one_le_two_pow
  have p5 : 1 ≤ 5 ^ k := Nat.one_le_pow _ _ (by norm_num)
  have odd5 : ∃ q ∈ (2 ^ (2 * k) * 5 ^ k).primeFactors, q ≠ 2 :=
    ⟨5, (mem2 Nat.prime_two (by norm_num) ha hc).2, by norm_num⟩
  refine ⟨mem_FWide.mpr ⟨h4, h5, h8, ?_, odd5⟩, mem_F16.mpr ⟨h4, h5, ?_, ?_⟩,
    mem_F40.mpr ⟨h4, h5, h8, ?_, odd5⟩⟩
  · exact le2 Nat.prime_two (by norm_num) h25 ha hc c2.le c5.le
  · rw [pf2 Nat.prime_two (by norm_num) ha hc, Finset.card_pair h25]
  · exact lt2 Nat.prime_two (by norm_num) h25 ha hc c2 c5
  · exact le2 Nat.prime_two (by norm_num) h25 ha hc
      (c2.le.trans (Nat.pow_le_pow_right p2 (by norm_num)))
      (c5.le.trans (Nat.pow_le_pow_right p5 (by norm_num)))

end A2

#print axioms A2.fam20
