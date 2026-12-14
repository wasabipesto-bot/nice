import F12B.Junctions

/-!
# F12B.TwoRun: the digits of the square and the cube of a two-run number (PROOF §2 and the
coefficients of §5; CHECK-A "§2: digit formula", experiment 1)
-/

namespace F12B

open Finset

/-- the lengths of `n²` and `n³` -/
theorem tworun_len {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    2 * (u + v) - 1 ≤ Niceness.len b (n ^ 2) ∧ Niceness.len b (n ^ 2) ≤ 2 * (u + v) ∧
    3 * (u + v) - 2 ≤ Niceness.len b (n ^ 3) ∧ Niceness.len b (n ^ 3) ≤ 3 * (u + v) :=
  ⟨F12.len_sq_ge hb (by omega) hT.2.1, F12.len_sq_le hb hT.2.2,
    F12.len_cu_ge hb (by omega) hT.2.1, F12.len_cu_le hb hT.2.2⟩

theorem tworun_exp2 {b n u v a c : ℕ} (hT : TwoRun b n u v a c) :
    ((b : ℤ) - 1) ^ 2 * ((n ^ 2 : ℕ) : ℤ) = ∑ t, jz2 a c t * (b : ℤ) ^ je2 u v t := by
  sorry

theorem tworun_exp3 {b n u v a c : ℕ} (hT : TwoRun b n u v a c) :
    ((b : ℤ) - 1) ^ 3 * ((n ^ 3 : ℕ) : ℤ) = ∑ t, jz3 a c t * (b : ℤ) ^ je3 u v t := by
  sorry

theorem jz2_abs {b a c : ℕ} (ha : a < b) (hc : c < b) :
    ∑ t, |jz2 (a : ℤ) (c : ℤ) t| ≤ (2 * ((b : ℤ) - 1)) ^ 2 := by
  sorry

theorem jz3_abs {b a c : ℕ} (ha : a < b) (hc : c < b) :
    ∑ t, |jz3 (a : ℤ) (c : ℤ) t| ≤ (2 * ((b : ℤ) - 1)) ^ 3 := by
  sorry

/-- **the square digit at a position 3 above the last junction** is the label `sLab`, or the
phase vanishes (then `m ∣ X`, the label is `0` and the digit is `0` or `b - 1`) -/
theorem sq_dig {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hfree : ∀ t, je2 u v t ≤ k → je2 u v t + 3 ≤ k) :
    Niceness.dig b (n ^ 2) k = sLab b (X2 u v a c k) (U2 u v a c k) k ∨
      (Niceness.dig b (n ^ 2) k = b - 1 ∧ sLab b (X2 u v a c k) (U2 u v a c k) k = 0 ∧
        ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c k) := by
  sorry

/-- **the cube digit at a position 4 above the last junction** is the label `qLab`, or the phase
vanishes -/
theorem cube_dig {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hfree : ∀ t, je3 u v t ≤ k → je3 u v t + 4 ≤ k) :
    Niceness.dig b (n ^ 3) k
        = qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k ∨
      (Niceness.dig b (n ^ 3) k = b - 1 ∧
        qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k = 0 ∧
        ((b - 1 : ℕ) : ℤ) ∣ X3 u v a c k) := by
  sorry

/-- a vanishing phase forces `m ∣ X` (so blocks with `m ∤ X` have no zero phase) -/
theorem sLab_zero_phase {b : ℕ} (X U : ℤ) (k : ℕ)
    (h : (((b - 1 : ℕ) : ℤ)) ^ 2 ∣ sY (b - 1) X U k) : ((b - 1 : ℕ) : ℤ) ∣ X := by
  sorry

theorem qLab_zero_phase {b : ℕ} (X U α β : ℤ) (k : ℕ)
    (h : (((b - 1 : ℕ) : ℤ)) ^ 3 ∣ qY (b - 1) X U α β k) : ((b - 1 : ℕ) : ℤ) ∣ X := by
  sorry

/-! ### The coefficient `X` on the intervals that the proof names (PROOF §5) -/

theorem X2_top {u v a c k : ℕ} (h1 : (u + v) + v ≤ k) (h2 : k < 2 * (u + v)) :
    X2 u v a c k = (a : ℤ) ^ 2 := by
  sorry

theorem X2_bot {u v a c k : ℕ} (h : k < v) : X2 u v a c k = -(c : ℤ) ^ 2 := by
  sorry

theorem X3_top {u v a c k : ℕ} (h1 : 2 * (u + v) + v ≤ k) (h2 : k < 3 * (u + v)) :
    X3 u v a c k = (a : ℤ) ^ 3 := by
  sorry

theorem X3_bot {u v a c k : ℕ} (h : k < v) : X3 u v a c k = (c : ℤ) ^ 3 := by
  sorry

/-- `X₁ = c²(3a - 2c)` on `[v, v + min u v)` -/
theorem X3_mid_lo {u v a c k : ℕ} (h1 : v ≤ k) (h2 : k < v + min u v) :
    X3 u v a c k = (c : ℤ) ^ 2 * (3 * a - 2 * c) := by
  sorry

/-- `X₇ = a²(3c - 2a)` on `[2L + v - min u v, 2L + v)` -/
theorem X3_mid_hi {u v a c k : ℕ} (h1 : 2 * (u + v) + v ≤ k + min u v)
    (h2 : k < 2 * (u + v) + v) : X3 u v a c k = (a : ℤ) ^ 2 * (3 * c - 2 * a) := by
  sorry

/-- short low run (`3v < L`): the gap `[3v, L)` -/
theorem X3_gap_hi1 {u v a c k : ℕ} (h1 : 3 * v ≤ k) (h2 : k < u + v) :
    X3 u v a c k = (a : ℤ) ^ 3 := by
  sorry

/-- short low run: the gap `[L + 2v, 2L)` -/
theorem X3_gap_hi2 {u v a c k : ℕ} (h1 : (u + v) + 2 * v ≤ k) (h2 : k < 2 * (u + v)) :
    X3 u v a c k = -(2 * (a : ℤ) ^ 3) := by
  sorry

/-- short high run (`2u < v`): the gap `[v + u, 2v)` -/
theorem X3_gap_lo1 {u v a c k : ℕ} (h1 : v + u ≤ k) (h2 : k < 2 * v) :
    X3 u v a c k = -(2 * (c : ℤ) ^ 3) := by
  sorry

/-- short high run: the gap `[2L, 3v)` -/
theorem X3_gap_lo2 {u v a c k : ℕ} (h1 : 2 * (u + v) ≤ k) (h2 : k < 3 * v) :
    X3 u v a c k = (c : ℤ) ^ 3 := by
  sorry

/-- every cube coefficient is a cubic form in `a`, `c` with absolute coefficient sum at most 64 -/
theorem X3_form (u v a c k : ℕ) :
    ∃ x₀ x₁ x₂ x₃ : ℤ, X3 u v a c k
        = x₀ * (a : ℤ) ^ 3 + x₁ * ((a : ℤ) ^ 2 * c) + x₂ * ((a : ℤ) * (c : ℤ) ^ 2) + x₃ * (c : ℤ) ^ 3 ∧
      |x₀| + |x₁| + |x₂| + |x₃| ≤ 64 := by
  sorry

end F12B
