import Mathlib
import F12S.Defs

/-!
# F12S: Proposition V (the field `propV` of `Inputs`, discharged)

Written proof: Proposition V of `PUSH24/XII14/PROOF.md` §5 (record C12.23). Let `n` be nice in base `b`,
`m = b − 1`.

(i) `5 ∣ m`: with `ℓ` digits, `n²` has `2ℓ − 1` or `2ℓ` digits and `n³` has `3ℓ − 2 … 3ℓ`, so the total `b` lies
in `5ℓ − 3 … 5ℓ` and `b ≢ 1 (mod 5)`.

(ii) `m ≡ 2 (mod 4)`: `b ≡ 1 (mod m)`, so `n² + n³ ≡ 0 + 1 + … + m = m(m + 1)/2 (mod m)`; reduced mod 2 the left
side `n²(n + 1)` is even and the right side `(m + 1)·(m/2)` is odd.

`n = 0` needs no case of its own in (ii); in (i) it is not nice (its word is empty and `b ≥ 2`).

The length lemmas `len_sq_ge`, `len_sq_le`, `len_cu_ge`, `len_cu_le` and `nice_len` are copied unchanged from
`F12/conj12p/F12/Digits.lean` (namespace `F12` there); the digit-sum step is Mathlib's `Nat.modEq_digits_sum`.
-/

namespace F12S.PropV

open Niceness

/-! ## Lengths (copied from `F12/conj12p/F12/Digits.lean`) -/

theorem len_sq_ge {b n L : ℕ} (hb : 2 ≤ b) (hL : 1 ≤ L) (h1 : b ^ (L - 1) ≤ n) :
    2 * L - 1 ≤ Niceness.len b (n ^ 2) := by
  unfold Niceness.len
  have : 2 * L - 2 < (Nat.digits b (n ^ 2)).length := by
    rw [Nat.lt_digits_length_iff (by omega)]
    rw [show 2 * L - 2 = (L - 1) * 2 by omega, pow_mul]
    exact Nat.pow_le_pow_left h1 2
  omega

theorem len_sq_le {b n L : ℕ} (hb : 2 ≤ b) (h2 : n < b ^ L) : Niceness.len b (n ^ 2) ≤ 2 * L := by
  unfold Niceness.len
  rw [Nat.digits_length_le_iff (by omega), show 2 * L = L * 2 by ring, pow_mul]
  exact Nat.pow_lt_pow_left h2 (by norm_num)

theorem len_cu_ge {b n L : ℕ} (hb : 2 ≤ b) (hL : 1 ≤ L) (h1 : b ^ (L - 1) ≤ n) :
    3 * L - 2 ≤ Niceness.len b (n ^ 3) := by
  unfold Niceness.len
  have : 3 * L - 3 < (Nat.digits b (n ^ 3)).length := by
    rw [Nat.lt_digits_length_iff (by omega)]
    rw [show 3 * L - 3 = (L - 1) * 3 by omega, pow_mul]
    exact Nat.pow_le_pow_left h1 3
  omega

theorem len_cu_le {b n L : ℕ} (hb : 2 ≤ b) (h2 : n < b ^ L) : Niceness.len b (n ^ 3) ≤ 3 * L := by
  unfold Niceness.len
  rw [Nat.digits_length_le_iff (by omega), show 3 * L = L * 3 by ring, pow_mul]
  exact Nat.pow_lt_pow_left h2 (by norm_num)

theorem nice_len {b n : ℕ} (h : Niceness.Nice b n) :
    Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b := by
  have := List.Perm.length_eq h
  unfold Niceness.word at this
  rw [List.length_append, List.length_range] at this
  exact this

/-! ## (i) the digit count -/

/-- the total length of a nice word is `≢ 1 (mod 5)` -/
theorem not_nice_five {b n : ℕ} (hb : 2 ≤ b) (h5 : 5 ∣ b - 1) : ¬ Nice b n := by
  intro h
  have hl := nice_len h
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · -- `n = 0`: both powers are `0`, whose digit list is empty, so `b = 0`
    simp [Niceness.len] at hl
    omega
  set L := Niceness.len b n with hLdef
  have hL : 1 ≤ L := by
    rw [hLdef, Niceness.len, Nat.one_le_iff_ne_zero, Ne, List.length_eq_zero_iff,
      Nat.digits_eq_nil_iff_eq_zero]
    omega
  have h1 : b ^ (L - 1) ≤ n := by
    rw [← Nat.lt_digits_length_iff (by omega)]
    change L - 1 < L
    omega
  have h2 : n < b ^ L := by
    rw [← Nat.digits_length_le_iff (by omega)]
    exact le_refl _
  have a1 := len_sq_ge hb hL h1
  have a2 := len_sq_le hb h2
  have a3 := len_cu_ge hb hL h1
  have a4 := len_cu_le hb h2
  omega

/-! ## (ii) the digit sum -/

/-- `(0 + 1 + … + (b − 1))·2 = b(b − 1)` -/
theorem range_sum_two : ∀ b : ℕ, (List.range b).sum * 2 = b * (b - 1)
  | 0 => rfl
  | b + 1 => by
    rw [List.range_succ, List.sum_append, List.sum_singleton, add_mul, range_sum_two b,
      Nat.add_sub_cancel]
    cases b with
    | zero => rfl
    | succ b => rw [Nat.add_sub_cancel]; ring

/-- the letters of a nice word add up to `0 + 1 + … + (b − 1)` -/
theorem nice_sum {b n : ℕ} (h : Niceness.Nice b n) :
    ((Nat.digits b (n ^ 2)).sum + (Nat.digits b (n ^ 3)).sum) * 2 = b * (b - 1) := by
  have := List.Perm.sum_eq h
  unfold Niceness.word at this
  rw [List.sum_append] at this
  rw [this, range_sum_two]

/-- `m ≡ 2 (mod 4)` leaves no nice number -/
theorem not_nice_four {b n : ℕ} (hb : 2 ≤ b) (h4 : (b - 1) % 4 = 2) : ¬ Nice b n := by
  intro h
  have hs := nice_sum h
  have hm : b % (b - 1) = 1 := by
    obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
    rw [Nat.add_sub_cancel, Nat.add_mod_left]
    exact Nat.mod_eq_of_lt (by omega)
  have e2 := Nat.modEq_digits_sum (b - 1) b hm (n ^ 2)
  have e3 := Nat.modEq_digits_sum (b - 1) b hm (n ^ 3)
  have e := Nat.ModEq.add e2 e3
  have hd : 2 ∣ b - 1 := by omega
  have e' := Nat.ModEq.of_dvd hd e
  unfold Nat.ModEq at e'
  -- the left side `n²(n + 1)` is even
  have hev : (n ^ 2 + n ^ 3) % 2 = 0 := by
    have : n ^ 2 + n ^ 3 = n * (n * (n + 1)) := by ring
    rw [this, ← Nat.even_iff]
    exact (Nat.even_mul_succ_self n).mul_left n
  -- the right side `S` with `2S = b(b − 1)`, `b − 1 = 4k + 2`, is odd
  set S := (Nat.digits b (n ^ 2)).sum + (Nat.digits b (n ^ 3)).sum with hS
  obtain ⟨k, hk⟩ : ∃ k, b - 1 = 4 * k + 2 := ⟨(b - 1) / 4, by omega⟩
  have hb' : b = 4 * k + 3 := by omega
  rw [hb', show 4 * k + 3 - 1 = 4 * k + 2 by omega] at hs
  have hodd : S % 2 = 1 := by
    have : S = 8 * (k * k) + 10 * k + 3 := by nlinarith
    omega
  omega

/-! ## The field -/

/-- **Proposition V** (XII14 §5, C12.23): if `5 ∣ m` or `m ≡ 2 (mod 4)`, base `b = m + 1` has no nice number.
Exactly the statement of the field `propV` of `Inputs`. -/
theorem propV_holds : ∀ b n, 2 ≤ b → (5 ∣ b - 1 ∨ (b - 1) % 4 = 2) → ¬ Nice b n := by
  intro b n hb hc
  rcases hc with h5 | h4
  · exact not_nice_five hb h5
  · exact not_nice_four hb h4

/-! ## Small cases (the brief's sanity tests) -/

example : Nice 10 69 := by decide
example : ¬ (5 ∣ 10 - 1 ∨ (10 - 1) % 4 = 2) := by decide

end F12S.PropV

namespace F12S
/-- the discharged field, in the package namespace -/
theorem propV_holds : ∀ b n, 2 ≤ b → (5 ∣ b - 1 ∨ (b - 1) % 4 = 2) → ¬ Niceness.Nice b n :=
  PropV.propV_holds
end F12S
