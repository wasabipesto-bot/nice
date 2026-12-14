import F12.Forms

/-!
# The bridge: digits of `n²`, `n³` for a two-run `n` (BLUEPRINT-F12 §2.5–2.6)

`n = [a]^u [c]^v` in base `b`, `m = b - 1`, `L = u + v`.  No primality here.
-/

namespace F12

open Finset

/-- High square digits: position `2L - 1 - k` of `n²`, for `k + 4 ≤ u`. -/
theorem sq_hi {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : 1 ≤ a) (ha' : a + 2 ≤ b) (hc : c < b)
    (hv : 1 ≤ v) (hk : k + 4 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) (2 * (u + v) - 1 - k) = sqHi b a k := by
  sorry

/-- High cube digits: position `3L - 1 - k` of `n³`, for `k + 5 ≤ u`. -/
theorem cu_hi {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : 1 ≤ a) (ha' : a + 2 ≤ b) (hc : c < b)
    (hv : 1 ≤ v) (hk : k + 5 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 3) (3 * (u + v) - 1 - k) = cubeDig b a k := by
  sorry

/-- Low square digits: position `i` of `n²`, for `2 ≤ i < v`. -/
theorem sq_lo {b n u v a c i : ℕ} (hb : 3 ≤ b) (hc : 1 ≤ c) (hc' : c + 2 ≤ b) (ha : a < b)
    (hu : 1 ≤ u) (hi : 2 ≤ i) (hiv : i < v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) i = sqLo b c i := by
  sorry

/-- Low cube digits: position `i` of `n³`, for `3 ≤ i < v`. -/
theorem cu_lo {b n u v a c i : ℕ} (hb : 3 ≤ b) (hc : 1 ≤ c) (hc' : c + 2 ≤ b) (ha : a < b)
    (hu : 1 ≤ u) (hi : 3 ≤ i) (hiv : i < v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 3) i = cubeDig b c (-(i : ℤ) - 1) := by
  sorry

/-! ## The special digits -/

/-- `c ∈ {0, 1}`: the unit digits of `n²` and `n³` are equal. -/
theorem lo_unit {b n u v a c : ℕ} (hb : 2 ≤ b) (hc : c ≤ 1) (hv : 1 ≤ v)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) 0 = Niceness.dig b (n ^ 3) 0 := by
  sorry

/-- `c = m`, `v ≥ 2`: the two lowest digits of `n³` are both `m`. -/
theorem lo_top {b n u v a : ℕ} (hb : 3 ≤ b) (hv : 2 ≤ v)
    (hd : Nat.digits b n = List.replicate v (b - 1) ++ List.replicate u a) :
    Niceness.dig b (n ^ 3) 0 = b - 1 ∧ Niceness.dig b (n ^ 3) 1 = b - 1 := by
  sorry

/-- `c = m - 1`, `v ≥ 2`: the two lowest digits of `n²` are both `4`. -/
theorem lo_top1 {b n u v a : ℕ} (hb : 6 ≤ b) (hv : 2 ≤ v)
    (hd : Nat.digits b n = List.replicate v (b - 2) ++ List.replicate u a) :
    Niceness.dig b (n ^ 2) 0 = 4 ∧ Niceness.dig b (n ^ 2) 1 = 4 := by
  sorry

/-- `a = m`, `u ≥ 2`: the leading digits of `n²` and of `n³` are both `m`. -/
theorem hi_top {b n u v c : ℕ} (hb : 3 ≤ b) (hu : 2 ≤ u) (hc : c < b)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u (b - 1)) :
    Niceness.dig b (n ^ 2) (2 * (u + v) - 1) = b - 1 ∧
      Niceness.dig b (n ^ 3) (3 * (u + v) - 1) = b - 1 := by
  sorry

theorem sqHi_one {b : ℕ} (hb : 6 ≤ b) : sqHi b 1 1 = 1 := by
  sorry

theorem cubeDig_one {b : ℕ} (hb : 6 ≤ b) : cubeDig b 1 ((2 : ℕ) : ℤ) = 1 := by
  sorry

theorem sqHi_top1 {b : ℕ} (hb : 6 ≤ b) : sqHi b (b - 2) 4 = 2 := by
  sorry

theorem cubeDig_top1 {b : ℕ} (hb : 6 ≤ b) : cubeDig b (b - 2) ((2 : ℕ) : ℤ) = 2 := by
  sorry

end F12
