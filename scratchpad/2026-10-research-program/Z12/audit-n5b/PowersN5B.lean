/- N5 audit 2 (ours): which powers of 3 and of 5 lie in primePowFamily, proved (no native_decide).
   Compiled against the fresh build of 4b7358e only. -/
import Mathlib
import Corollaries

theorem n5b_three_step (k r : ℕ) : 3 ^ (4 * k + r) % 20 = 3 ^ r % 20 := by
  induction k with
  | zero => simp
  | succ k ih =>
    have e : 4 * (k + 1) + r = (4 * k + r) + 4 := by ring
    rw [e, pow_add, show (3:ℕ) ^ 4 = 81 by norm_num]
    generalize 3 ^ (4 * k + r) = x at ih ⊢
    omega

theorem n5b_three_pow (a : ℕ) : 3 ^ a ∈ Niceness.primePowFamily ↔ a % 4 = 2 := by
  have h20 : 3 ^ a % 20 = 3 ^ (a % 4) % 20 := by
    have := n5b_three_step (a / 4) (a % 4)
    rwa [Nat.div_add_mod] at this
  constructor
  · rintro ⟨-, -, -, -, -, h4, h5, -⟩
    obtain h | h | h | h : a % 4 = 0 ∨ a % 4 = 1 ∨ a % 4 = 2 ∨ a % 4 = 3 := by omega
    all_goals (rw [h] at h20; norm_num at h20; omega)
  · intro h
    have ha : 2 ≤ a := by omega
    rw [h] at h20
    norm_num at h20
    refine ⟨3, a, Nat.prime_three, by omega, rfl, by omega, by omega, ?_⟩
    calc 8 ≤ 3 ^ 2 := by norm_num
      _ ≤ 3 ^ a := Nat.pow_le_pow_right (by norm_num) ha

theorem n5b_five_pow (a : ℕ) : 5 ^ a ∈ Niceness.primePowFamily ↔ 2 ≤ a := by
  constructor
  · rintro ⟨-, -, -, -, -, -, -, h8⟩
    by_contra h
    push_neg at h
    interval_cases a <;> norm_num at h8
  · intro ha
    have h5 : 5 ^ a % 5 = 0 := Nat.mod_eq_zero_of_dvd (dvd_pow_self 5 (by omega))
    have h4 : 5 ^ a % 4 = 1 := by rw [Nat.pow_mod]; norm_num
    refine ⟨5, a, Nat.prime_five, by omega, rfl, by omega, by omega, ?_⟩
    calc 8 ≤ 5 ^ 2 := by norm_num
      _ ≤ 5 ^ a := Nat.pow_le_pow_right (by norm_num) ha

#check @n5b_three_pow
#check @n5b_five_pow
#print axioms n5b_three_pow
#print axioms n5b_five_pow
