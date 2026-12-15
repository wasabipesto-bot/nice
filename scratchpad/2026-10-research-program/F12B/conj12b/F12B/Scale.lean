import F12B.Defs

/-!
# F12B.Scale: the numeral `10^(10^9)` and the logarithmic scale (BLUEPRINT-F12B §3)

No power with a large exponent is ever evaluated.  Every fact about a power of ten is proved for
a variable exponent `e` and used at `e = 10^9` by application (`big_of_numeral`).
-/

namespace F12B

open Finset

/-- `2^(Λ-1) ≤ m < 2^Λ` -/
theorem LL_spec {m : ℕ} (hm : 1 ≤ m) : 2 ^ (LL m - 1) ≤ m ∧ m < 2 ^ LL m := by
  unfold LL
  refine ⟨?_, Nat.lt_pow_succ_log_self (by norm_num) m⟩
  simpa using Nat.pow_log_le_self 2 (by omega : m ≠ 0)

theorem LL_mono {m m' : ℕ} (h : m ≤ m') : LL m ≤ LL m' := by
  unfold LL
  exact Nat.add_le_add_right (Nat.log_mono_right h) 1

theorem LL_cube (m : ℕ) : LL (m ^ 3) ≤ 3 * LL m := by
  unfold LL
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp
  · have h : m < 2 ^ (Nat.log 2 m + 1) := Nat.lt_pow_succ_log_self (by norm_num) m
    have h3 : m ^ 3 < 2 ^ (3 * (Nat.log 2 m + 1)) := by
      rw [pow_mul']
      exact Nat.pow_lt_pow_left h (by norm_num)
    have := Nat.log_lt_of_lt_pow (by positivity) h3
    omega

/-- the tail of the harmonic sum over `(k, n]` with `n - k ≤ k + 1` is at most `1` -/
theorem harm_tail_le {k n : ℕ} (h : n - k ≤ k + 1) :
    ∑ j ∈ Ioc k n, (1 : ℝ) / j ≤ 1 := by
  calc ∑ j ∈ Ioc k n, (1 : ℝ) / j ≤ ∑ _j ∈ Ioc k n, (1 : ℝ) / ((k : ℝ) + 1) := by
        apply Finset.sum_le_sum
        intro j hj
        rw [Finset.mem_Ioc] at hj
        apply one_div_le_one_div_of_le (by positivity)
        have : k + 1 ≤ j := hj.1
        exact_mod_cast this
    _ = ((n - k : ℕ) : ℝ) * (1 / ((k : ℝ) + 1)) := by
        rw [Finset.sum_const, Nat.card_Ioc, nsmul_eq_mul]
    _ ≤ 1 := by
        rw [mul_one_div, div_le_one (by positivity)]
        exact_mod_cast h

/-- the harmonic sum: `Σ_{j=1}^{n} 1/j ≤ ⌊log₂ n⌋ + 1` -/
theorem harm_le (n : ℕ) : ∑ j ∈ Icc 1 n, (1 : ℝ) / j ≤ LL n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.lt_or_ge n 2 with hn | hn
    · interval_cases n <;> simp [LL]
    · have hI : Icc 1 n = Ioc 0 n := by ext x; simp; omega
      have hI2 : Icc 1 (n / 2) = Ioc 0 (n / 2) := by ext x; simp; omega
      rw [hI, ← Finset.sum_Ioc_consecutive _ (Nat.zero_le (n / 2)) (Nat.div_le_self n 2), ← hI2]
      have h1 := ih (n / 2) (by omega)
      have h2 := harm_tail_le (k := n / 2) (n := n) (by omega)
      have h3 : LL n = LL (n / 2) + 1 := by
        unfold LL
        rw [Nat.log_div_base]
        have : 1 ≤ Nat.log 2 n := Nat.le_log_of_pow_le (by norm_num) (by simpa using hn)
        omega
      rw [h3]
      push_cast
      linarith

/-- from a power of ten to the scale, **for a variable exponent**: `10^e ≥ 8^e = 2^(3e)` -/
theorem LL_large_gen (e : ℕ) {m : ℕ} (h : 10 ^ e ≤ m) : 3 * e ≤ LL m := by
  have h2 : 2 ^ (3 * e) ≤ m := by
    rw [pow_mul]
    exact le_trans (Nat.pow_le_pow_left (by norm_num) e) h
  have := Nat.le_log_of_pow_le (by norm_num) h2
  unfold LL
  omega

/-- `(j + 1)·8·10^6 < 2^j` for `j ≥ 31` -/
theorem dyadic_aux (j : ℕ) (hj : 31 ≤ j) : (j + 1) * 8000000 < 2 ^ j := by
  induction j, hj using Nat.le_induction with
  | base => norm_num
  | succ j hj ih =>
    rw [pow_succ]
    generalize 2 ^ j = P at ih ⊢
    linarith

/-- the dyadic inequality: `x^K ≤ 2^(x-1)` for `x ≥ 3·10^9`, `K = 8·10^6` -/
theorem dyadic_pow {x : ℕ} (hx : 3 * 10 ^ 9 ≤ x) : x ^ 8000000 ≤ 2 ^ (x - 1) := by
  have hx0 : x ≠ 0 := by omega
  have h31 : 31 ≤ Nat.log 2 x := Nat.le_log_of_pow_le (by norm_num) (le_trans (by norm_num) hx)
  have hlo : 2 ^ Nat.log 2 x ≤ x := Nat.pow_log_le_self 2 hx0
  have hhi : x < 2 ^ (Nat.log 2 x + 1) := Nat.lt_pow_succ_log_self (by norm_num) x
  have ha := dyadic_aux (Nat.log 2 x) h31
  have hK : (Nat.log 2 x + 1) * 8000000 ≤ x - 1 := by
    exact Nat.le_sub_one_of_lt (lt_of_lt_of_le ha hlo)
  calc x ^ 8000000 ≤ (2 ^ (Nat.log 2 x + 1)) ^ 8000000 := Nat.pow_le_pow_left hhi.le _
    _ = 2 ^ ((Nat.log 2 x + 1) * 8000000) := (pow_mul _ _ _).symm
    _ ≤ 2 ^ (x - 1) := Nat.pow_le_pow_right (by norm_num) hK

/-- **the scale**, for a variable exponent `e ≥ 10^9` -/
theorem big_of_pow (e : ℕ) (he : 10 ^ 9 ≤ e) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : Big b := by
  have hm : 10 ^ e ≤ b - 1 := by
    generalize 10 ^ e = P at hb ⊢
    omega
  have h1 : 1 ≤ b - 1 := le_trans (Nat.one_le_pow _ _ (by norm_num)) hm
  have hL : 3 * 10 ^ 9 ≤ LL (b - 1) := le_trans (by omega) (LL_large_gen e hm)
  refine ⟨hL, ?_⟩
  unfold Tsc
  rw [← pow_mul]
  calc LL (b - 1) ^ (4 * 2000000) = LL (b - 1) ^ 8000000 := by norm_num
    _ ≤ 2 ^ (LL (b - 1) - 1) := dyadic_pow hL
    _ ≤ b - 1 := (LL_spec h1).1

/-- **the numeral enters here**, by instantiation only: the kernel refuses to evaluate
`10 ^ (10 ^ 9)`, so no tactic may rewrite, simplify or decide a goal that contains it -/
theorem big_of_numeral {b : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) : Big b :=
  big_of_pow (10 ^ 9) le_rfl hb

/-- every logarithmic factor of the proof is below `T` -/
theorem Big.T_large {b : ℕ} (h : Big b) :
    10 ^ 36 ≤ Tsc (b - 1) ∧ 400000 * LL (b - 1) ^ 3 ≤ Tsc (b - 1) := by
  obtain ⟨hL, -⟩ := h
  unfold Tsc
  constructor
  · calc 10 ^ 36 ≤ (3 * 10 ^ 9) ^ 4 := by norm_num
      _ ≤ LL (b - 1) ^ 4 := Nat.pow_le_pow_left hL 4
  · have e : LL (b - 1) ^ 4 = LL (b - 1) * LL (b - 1) ^ 3 := by ring
    rw [e]
    exact Nat.mul_le_mul_right _ (le_trans (by norm_num) hL)

theorem Big.large {b : ℕ} (h : Big b) : 10 ^ 36 ≤ b := by
  have h1 := (Big.T_large h).1
  have h2 := h.2
  have h3 : Tsc (b - 1) ≤ Tsc (b - 1) ^ 2000000 := Nat.le_self_pow (by norm_num) _
  generalize Tsc (b - 1) ^ 2000000 = P at h2 h3
  generalize Tsc (b - 1) = T at h1 h3
  omega

/-- powers of the scale up to `2·10^6` are below `m` -/
theorem Big.pow_le {b : ℕ} (h : Big b) {k : ℕ} (hk : k ≤ 2000000) : Tsc (b - 1) ^ k ≤ b - 1 := by
  have h1 := (Big.T_large h).1
  have h0 : 0 < Tsc (b - 1) := lt_of_lt_of_le (by norm_num) h1
  exact le_trans (Nat.pow_le_pow_right h0 hk) h.2

end F12B
