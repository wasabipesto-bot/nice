import Mathlib

/-!
N13 leg B3a (ours, new): the divisor bound for a composite base, condition (T1) of the B0 reading.
For every base b ≥ 1, every u ≥ 12 and every r ≤ 192·u: τ(b^r) ≤ b^u.
No condition on the number of prime factors or on the size of b is needed: each prime-power
component q^e of b pays for its own factor r·e + 1 of τ(b^r), since r·e + 1 ≤ 192·(u·e) + 1 ≤ 2^(u·e) ≤ (q^e)^u.
-/

namespace Fam

theorem lin_le_two_pow (n : ℕ) (hn : 12 ≤ n) : 192*n+1 ≤ 2^n := by
  induction n, hn using Nat.le_induction with
  | base => decide
  | succ j hj ih => rw [pow_succ]; omega

/-- One component: r·e + 1 ≤ (q^e)^u for q ≥ 2, e ≥ 1, u ≥ 12, r ≤ 192·u. -/
theorem component_factor {q e u r : ℕ} (hq : 2 ≤ q) (he : 1 ≤ e) (hu : 12 ≤ u)
    (hr : r ≤ 192*u) : r*e+1 ≤ (q^e)^u := by
  have h1 : r*e ≤ 192*(u*e) := by nlinarith [Nat.mul_le_mul_right e hr]
  calc r*e+1 ≤ 192*(u*e)+1 := by omega
    _ ≤ 2^(u*e) := lin_le_two_pow (u*e) (by nlinarith)
    _ ≤ q^(u*e) := Nat.pow_le_pow_left hq _
    _ = (q^e)^u := by rw [← pow_mul, mul_comm]

/-- (T1) for every base b ≥ 1: τ(b^r) ≤ b^u for u ≥ 12 and r ≤ 192·u. -/
theorem comp_block_divisors {b u r : ℕ} (hb : 0 < b) (hu : 12 ≤ u) (hr : r ≤ 192*u) :
    (b^r).divisors.card ≤ b^u := by
  rcases Nat.eq_zero_or_pos r with rfl | hr0
  · simpa using Nat.one_le_pow u b hb
  have hbr : b^r ≠ 0 := pow_ne_zero _ hb.ne'
  rw [Nat.card_divisors hbr, Nat.primeFactors_pow _ hr0.ne']
  conv_rhs => rw [Nat.prod_primeFactors_pow_factorization hb.ne']
  rw [← Finset.prod_pow]
  apply Finset.prod_le_prod'
  intro q hq
  have hqp : q.Prime := Nat.prime_of_mem_primeFactors hq
  have he : 1 ≤ b.factorization q :=
    hqp.factorization_pos_of_dvd hb.ne' (Nat.dvd_of_mem_primeFactors hq)
  rw [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul]
  exact component_factor hqp.two_le he hu hr

end Fam
