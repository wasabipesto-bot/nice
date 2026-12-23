import Mathlib

/-!
# Round 6, leg 13 (builder C): the real identities and error bounds of PG §5 ("Limiting data")

Helper file for `R6DiagSound` (I2 `leaf_sound`). Mathlib only. No `sorry`.
-/

namespace F12S.R6

/-- the three identities of PG §5, with `m = hN`, `x = z + aN`, `λ = 1/m`, `z = ±2`, `ε = ±1`
(checked also in exact rationals at 200 random points before writing) -/
theorem diag_ident (h N a z ε k K v J B : ℝ) (hh : h ≠ 0) (hN : N ≠ 0) (hz : z = 2 ∨ z = -2)
    (hε : ε = 1 ∨ ε = -1) (hK : 2 * K = k * (k - 1))
    (hJ : 4 * h ^ 2 * J = h ^ 2 * (z + a * N) ^ 3 * K +
      (h * (12 * a + N * (3 * z * a ^ 2 + a ^ 3 * N)) * k + (3 * z * a ^ 2 + a ^ 3 * N)
        - ε * (2 * z * a + a ^ 2 * N) * h) - v) :
    let m := h * N
    let x := z + a * N
    let c := 2 * z * a + a ^ 2 * N
    let psi := 3 * z * a ^ 2 + a ^ 3 * N
    let E := 12 * a + N * psi
    let V := h ^ 2 * E * K + h * psi * k + a ^ 3 + ε * c * h ^ 2
    let σ := (z ^ 3 * k + 12 * a / h - 4 * ε) / m + z ^ 3 / m ^ 2
    let δ := (z ^ 3 * K + 12 * a * k / h + 3 * z * a ^ 2 / h ^ 2 + 4 * ε) / m + (z ^ 3 * k + 12 * a / h) / m ^ 2
      + z ^ 3 / m ^ 3
    let l := v / h ^ 2 + σ
    let F := x ^ 3 * (k * (k - 1) / 2) + x ^ 3 * k / m + x ^ 3 / m ^ 2
    (F - ε * x ^ 2 / m = l + 4 * J) ∧
    (F / m + ε * x ^ 2 / m = V / h ^ 3 + δ) ∧
    ((4 + B * N) * J / m = (V - ε * (c * h ^ 2 + a ^ 2 * h) + B * J * h ^ 2) / h ^ 3 + δ
        - ε * (4 + 2 * z * a / h + 4 / m) / m - l / m) := by
  intro m x c psi E V σ δ l F
  have hK' : k * (k - 1) / 2 = K := by linarith
  have hJ' : J = (h ^ 2 * (z + a * N) ^ 3 * K + (h * (12 * a + N * (3 * z * a ^ 2 + a ^ 3 * N)) * k
      + (3 * z * a ^ 2 + a ^ 3 * N) - ε * (2 * z * a + a ^ 2 * N) * h) - v) / (4 * h ^ 2) := by
    field_simp; linarith
  simp only [m, x, c, psi, E, V, σ, δ, l, F, hK', hJ']
  rcases hz with rfl | rfl <;> rcases hε with rfl | rfl <;>
    refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- PG §5: `|δ − z³Kλ| ≤ (12j + 12)/M` and `|σ| ≤ (8j + 18)/M` -/
theorem diag_err (h a z ε k K j m : ℝ) (hh : 0 < h) (ha0 : 0 ≤ a) (ha : a < h) (hz : z = 2 ∨ z = -2)
    (hε : ε = 1 ∨ ε = -1) (hk : |k| = j) (hj : j ≤ 50000) (hm : 16000000 ≤ m) :
    |(z ^ 3 * K + 12 * a * k / h + 3 * z * a ^ 2 / h ^ 2 + 4 * ε) / m + (z ^ 3 * k + 12 * a / h) / m ^ 2
        + z ^ 3 / m ^ 3 - z ^ 3 * K / m| ≤ (12 * j + 12) / 16000000 ∧
    |(z ^ 3 * k + 12 * a / h - 4 * ε) / m + z ^ 3 / m ^ 2| ≤ (8 * j + 18) / 16000000 := by
  have hm0 : 0 < m := by linarith
  have hah : a / h < 1 := (div_lt_one hh).mpr ha
  have hah0 : 0 ≤ a / h := div_nonneg ha0 hh.le
  have hz3 : |z ^ 3| = 8 := by rcases hz with rfl | rfl <;> norm_num
  have hz1 : |z| = 2 := by rcases hz with rfl | rfl <;> norm_num
  have hε1 : |ε| = 1 := by rcases hε with rfl | rfl <;> norm_num
  have hj0 : 0 ≤ j := hk ▸ abs_nonneg k
  have e1 : |12 * a * k / h + 3 * z * a ^ 2 / h ^ 2 + 4 * ε| ≤ 12 * j + 10 := by
    have t1 : |12 * a * k / h| ≤ 12 * j := by
      rw [show 12 * a * k / h = 12 * (a / h) * k by ring, abs_mul, abs_mul, hk, abs_of_nonneg hah0]
      nlinarith [abs_nonneg (12 : ℝ)]
    have t2 : |3 * z * a ^ 2 / h ^ 2| ≤ 6 := by
      have hq : (a / h) ^ 2 ≤ 1 := by nlinarith
      rw [show 3 * z * a ^ 2 / h ^ 2 = z * (3 * (a / h) ^ 2) by field_simp, abs_mul, hz1,
        abs_of_nonneg (by positivity : (0 : ℝ) ≤ 3 * (a / h) ^ 2)]
      linarith
    have t3 : |4 * ε| = 4 := by rw [abs_mul, hε1]; norm_num
    calc _ ≤ |12 * a * k / h + 3 * z * a ^ 2 / h ^ 2| + |4 * ε| := abs_add_le _ _
      _ ≤ |12 * a * k / h| + |3 * z * a ^ 2 / h ^ 2| + |4 * ε| := by gcongr; exact abs_add_le _ _
      _ ≤ _ := by linarith
  have e2 : |z ^ 3 * k + 12 * a / h| ≤ 8 * j + 12 := by
    have : |12 * a / h| ≤ 12 := by
      rw [show 12 * a / h = 12 * (a / h) by ring, abs_mul, abs_of_nonneg hah0]; norm_num; linarith
    calc _ ≤ |z ^ 3 * k| + |12 * a / h| := abs_add_le _ _
      _ ≤ _ := by rw [abs_mul, hz3, hk]; linarith
  have e3 : |z ^ 3 * k + 12 * a / h - 4 * ε| ≤ 8 * j + 16 := by
    calc _ ≤ |z ^ 3 * k + 12 * a / h| + |4 * ε| := abs_sub _ _
      _ ≤ _ := by rw [abs_mul, hε1]; linarith
  have hl : 1 / m ≤ 1 / 16000000 := one_div_le_one_div_of_le (by norm_num) hm
  have hl0 : 0 < 1 / m := by positivity
  constructor
  · have eq : (z ^ 3 * K + 12 * a * k / h + 3 * z * a ^ 2 / h ^ 2 + 4 * ε) / m + (z ^ 3 * k + 12 * a / h) / m ^ 2
        + z ^ 3 / m ^ 3 - z ^ 3 * K / m = (12 * a * k / h + 3 * z * a ^ 2 / h ^ 2 + 4 * ε) * (1 / m)
        + (z ^ 3 * k + 12 * a / h) * (1 / m) ^ 2 + z ^ 3 * (1 / m) ^ 3 := by field_simp; ring
    rw [eq]
    set u := 1 / m
    calc _ ≤ |(12 * a * k / h + 3 * z * a ^ 2 / h ^ 2 + 4 * ε) * u| + |(z ^ 3 * k + 12 * a / h) * u ^ 2|
          + |z ^ 3 * u ^ 3| := by
          refine (abs_add_le _ _).trans ?_; gcongr; exact abs_add_le _ _
      _ ≤ (12 * j + 10) * u + (8 * j + 12) * u ^ 2 + 8 * u ^ 3 := by
          rw [abs_mul, abs_mul, abs_mul, hz3, abs_of_pos hl0, abs_of_pos (pow_pos hl0 2),
            abs_of_pos (pow_pos hl0 3)]
          gcongr
      _ ≤ (12 * j + 12) * u := by nlinarith [mul_pos hl0 hl0]
      _ ≤ _ := by rw [div_eq_mul_one_div (12 * j + 12)]; gcongr
  · have eq : (z ^ 3 * k + 12 * a / h - 4 * ε) / m + z ^ 3 / m ^ 2
        = (z ^ 3 * k + 12 * a / h - 4 * ε) * (1 / m) + z ^ 3 * (1 / m) ^ 2 := by field_simp
    rw [eq]
    set u := 1 / m
    calc _ ≤ |(z ^ 3 * k + 12 * a / h - 4 * ε) * u| + |z ^ 3 * u ^ 2| := abs_add_le _ _
      _ ≤ (8 * j + 16) * u + 8 * u ^ 2 := by
          rw [abs_mul, abs_mul, hz3, abs_of_pos hl0, abs_of_pos (pow_pos hl0 2)]; gcongr
      _ ≤ (8 * j + 18) * u := by nlinarith
      _ ≤ _ := by rw [div_eq_mul_one_div (8 * j + 18)]; gcongr

/-- shifting a fractional part that stays inside [0, 1) -/
theorem fract_shift (u e : ℝ) (h0 : 0 ≤ Int.fract u + e) (h1 : Int.fract u + e < 1) :
    Int.fract (u + e) = Int.fract u + e := by
  rw [Int.fract_eq_iff]
  refine ⟨h0, h1, ⌊u⌋, ?_⟩
  rw [Int.fract]; ring

end F12S.R6
