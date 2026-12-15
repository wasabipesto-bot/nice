import F12C.Defs

/-!
# F12C.Scale: the numeral and the scale `Λ` (BLUEPRINT-F12C §3)

No power with a large exponent is evaluated.  Every fact about a power of ten is proved for a
variable exponent `e` and used at `e = 8000000` by application.  Everything here is proved.
-/

namespace F12C

open F12B

/-- variable exponent: the numeral is never unfolded -/
theorem pow_pred (e : ℕ) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : 10 ^ e ≤ b - 1 := by
  generalize 10 ^ e = P at hb ⊢
  omega

/-- `(j + 1)·670000 < 2^j` for `j ≥ 24` -/
theorem dyadic_aux24 (j : ℕ) (hj : 24 ≤ j) : (j + 1) * 670000 < 2 ^ j := by
  induction j, hj using Nat.le_induction with
  | base => norm_num
  | succ j hj ih =>
    rw [pow_succ]
    generalize 2 ^ j = P at ih ⊢
    linarith

/-- the dyadic inequality: `x^K ≤ 2^(x-1)` for `x ≥ 2^24`, `K = 670000` -/
theorem dyadic_pow24 {x : ℕ} (hx : 2 ^ 24 ≤ x) : x ^ 670000 ≤ 2 ^ (x - 1) := by
  have hx0 : x ≠ 0 := Nat.pos_iff_ne_zero.mp (lt_of_lt_of_le (by norm_num) hx)
  have h24 : 24 ≤ Nat.log 2 x := Nat.le_log_of_pow_le (by norm_num) hx
  have hlo : 2 ^ Nat.log 2 x ≤ x := Nat.pow_log_le_self 2 hx0
  have hhi : x < 2 ^ (Nat.log 2 x + 1) := Nat.lt_pow_succ_log_self (by norm_num) x
  have ha := dyadic_aux24 (Nat.log 2 x) h24
  have hK : (Nat.log 2 x + 1) * 670000 ≤ x - 1 := Nat.le_sub_one_of_lt (lt_of_lt_of_le ha hlo)
  calc x ^ 670000 ≤ (2 ^ (Nat.log 2 x + 1)) ^ 670000 := Nat.pow_le_pow_left hhi.le _
    _ = 2 ^ ((Nat.log 2 x + 1) * 670000) := (pow_mul _ _ _).symm
    _ ≤ 2 ^ (x - 1) := Nat.pow_le_pow_right (by norm_num) hK

/-- **the scale**, for a variable exponent `e ≥ 5592406` (`3e ≥ 2^24`) -/
theorem large_of_pow (e : ℕ) (he : 5592406 ≤ e) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : Large b := by
  have hm : 10 ^ e ≤ b - 1 := pow_pred e hb
  have h1 : 1 ≤ b - 1 := le_trans (Nat.one_le_pow _ _ (by norm_num)) hm
  have h3 : 2 ^ 24 ≤ 3 * e := by
    norm_num
    omega
  have hL : 2 ^ 24 ≤ LL (b - 1) := le_trans h3 (LL_large_gen e hm)
  exact ⟨hL, le_trans (dyadic_pow24 hL) (LL_spec h1).1⟩

/-- **the numeral enters here**, by instantiation only -/
theorem large_of_numeral {b : ℕ} (hb : 10 ^ 8000000 + 1 ≤ b) : Large b :=
  large_of_pow 8000000 (by norm_num) hb

/-- powers of the scale up to `670000` are below `m` -/
theorem Large.pow_le {b : ℕ} (h : Large b) {k : ℕ} (hk : k ≤ 670000) : LL (b - 1) ^ k ≤ b - 1 := by
  have h0 : 0 < LL (b - 1) := lt_of_lt_of_le (by norm_num) h.1
  exact le_trans (Nat.pow_le_pow_right h0 hk) h.2

/-- a numerical factor below `(2^24)^t` is absorbed by `t` powers of the scale -/
theorem Large.absorb {b : ℕ} (h : Large b) {c t : ℕ} (hc : c ≤ (2 ^ 24) ^ t) (k : ℕ) :
    c * LL (b - 1) ^ k ≤ LL (b - 1) ^ (k + t) := by
  have h1 : (2 ^ 24) ^ t ≤ LL (b - 1) ^ t := Nat.pow_le_pow_left h.1 t
  calc c * LL (b - 1) ^ k ≤ LL (b - 1) ^ t * LL (b - 1) ^ k :=
        Nat.mul_le_mul_right _ (le_trans hc h1)
    _ = LL (b - 1) ^ (k + t) := by rw [← pow_add, add_comm]

theorem Large.base_large {b : ℕ} (h : Large b) : 10 ^ 36 ≤ b := by
  have h1 : LL (b - 1) ^ 6 ≤ b - 1 := h.pow_le (by norm_num)
  have h2 : (2 ^ 24) ^ 6 ≤ LL (b - 1) ^ 6 := Nat.pow_le_pow_left h.1 6
  have h3 : 10 ^ 36 ≤ (2 ^ 24) ^ 6 := by norm_num
  exact le_trans h3 (le_trans h2 (le_trans h1 (Nat.sub_le b 1)))

end F12C
