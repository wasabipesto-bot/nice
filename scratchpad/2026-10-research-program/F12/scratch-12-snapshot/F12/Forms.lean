import F12.Digits

/-!
# The digit forms (BLUEPRINT-F12 §2.4; written proof XII5 Lemma 1)

The square digits of both ends are an arithmetic progression modulo `m`, read modulo `b`; the cube
digit is the floor of `b` times the fractional part of a quadratic phase.
-/

namespace F12

open Finset

theorem sqHi_lt {b x k : ℕ} (hb : 2 ≤ b) : sqHi b x k < b := by
  sorry

theorem sqLo_lt {b x i : ℕ} (hb : 2 ≤ b) : sqLo b x i < b := by
  sorry

theorem cubeDig_lt {b x : ℕ} (hb : 2 ≤ b) (k : ℤ) : cubeDig b x k < b := by
  sorry

/-- XII5 Lemma 1(b): with `x² = q m + s`, `(sqHi k + s) mod b = (q + (k+1) s) mod m`. -/
theorem sqHi_form {b x k : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    (sqHi b x k + x ^ 2 % (b - 1)) % b
      = (x ^ 2 / (b - 1) + (k + 1) * (x ^ 2 % (b - 1))) % (b - 1) := by
  sorry

/-- XII5 Lemma 1(a) (positions `i ≥ 2` are the ones used): with `x² = q m + s`,
`sqLo i = ((i s + (m - 1 - q)) mod m + s + 1) mod b`. -/
theorem sqLo_form {b x i : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    sqLo b x i
      = ((i * (x ^ 2 % (b - 1)) + (b - 2 - x ^ 2 / (b - 1))) % (b - 1) + x ^ 2 % (b - 1) + 1) % b := by
  sorry

/-- the square digits in the form used by the certificate: `y ≡ A + (l₀ + p s) mod m (mod b)` -/
theorem sqHi_ap {b x p : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    (b : ℤ) ∣ (sqHi b x p : ℤ) - (-((x ^ 2 % (b - 1) : ℕ) : ℤ)
      + (((x ^ 2 / (b - 1) + x ^ 2 % (b - 1)) + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ)) := by
  sorry

theorem sqLo_ap {b x p : ℕ} (hb : 3 ≤ b) (hx : x < b - 1) (hs : 0 < x ^ 2 % (b - 1)) :
    (b : ℤ) ∣ (sqLo b x (p + 1) : ℤ) - ((((x ^ 2 % (b - 1) : ℕ) : ℤ) + 1)
      + (((x ^ 2 % (b - 1) + (b - 2 - x ^ 2 / (b - 1))) + p * (x ^ 2 % (b - 1))) % (b - 1) : ℕ)) := by
  sorry

/-! ## The cube digit as the floor of a phase -/

theorem cubeDig_eq_floor {b x : ℕ} (hb : 2 ≤ b) (k : ℤ) :
    cubeDig b x k = ⌊(b : ℝ) * Int.fract (phase (b - 1) x k)⌋₊ := by
  sorry

/-- `b · phase` is never an integer (so a phase never sits on the boundary of a digit cell) -/
theorem phase_not_int {b x : ℕ} (hp : (b - 1).Prime) (hx : ¬ (b - 1) ∣ x) (k z : ℤ) :
    (b : ℝ) * phase (b - 1) x k ≠ z := by
  sorry

/-- the phase is a real quadratic polynomial in `k` -/
theorem phase_eq (m x : ℕ) (hm : 0 < m) (k : ℤ) :
    phase m x k = (x : ℝ) ^ 3 * ((k : ℝ) * (k - 1) / 2) / m + (x : ℝ) ^ 3 / (m : ℝ) ^ 2 * k
      + (x : ℝ) ^ 3 / (m : ℝ) ^ 3 := by
  sorry

end F12
