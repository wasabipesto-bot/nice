import Mathlib
import NicenessConjectures.Statements
import WeylTop

/-!
# F12: conjecture 12 for prime `b - 1`, `b ≥ 2^24`.  Definitions (BLUEPRINT-F12 §1)

`m = b - 1` throughout.  Digits of a natural number are `Niceness.dig b N i = N / b ^ i % b`.
-/

namespace F12

open Finset WeylTop

/-- the base threshold `B = 2^24` -/
def BB : ℕ := 16777216

/-- the half-length of the two windows: `20 T + 50 ≤ b ≤ 20 T + 69` -/
def TT (b : ℕ) : ℕ := (b - 50) / 20

/-- High square digit: digit `k + 1` after the point of `(x/m)²` (`m = b - 1`); it is the digit of
`n²` at position `2L - 1 - k` when `n` begins with `u ≥ k + 4` digits `x`. -/
def sqHi (b x k : ℕ) : ℕ := b * ((x ^ 2 * (1 + k * (b - 1))) % (b - 1) ^ 2) / (b - 1) ^ 2

/-- Low square digit: digit `i` of the `b`-adic number `x²/m²`; it is the digit of `n²` at position
`i ≥ 2` when `n` ends with more than `i` digits `x`. -/
def sqLo (b x i : ℕ) : ℕ := b * ((x ^ 2 * (i * (b - 1) + (b - 2))) % (b - 1) ^ 2) / (b - 1) ^ 2

/-- Numerator of the cube phase: `x³ (m² C(k,2) + m k + 1)`, `k ∈ ℤ` (`k (k-1)` is even, the
division is exact). -/
def cubeNum (m x : ℕ) (k : ℤ) : ℤ := (x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * (k * (k - 1) / 2) + m * k + 1)

/-- Cube digit at position `k ∈ ℤ`: `⌊b {cubeNum / m³}⌋`.  High end: `k ≥ 0` is digit `k + 1` after
the point of `(x/m)³`.  Low end: `k = -i - 1` is digit `i` of the `b`-adic number `-x³/m³`. -/
def cubeDig (b x : ℕ) (k : ℤ) : ℕ :=
  b * (cubeNum (b - 1) x k % (((b - 1 : ℕ) : ℤ)) ^ 3).toNat / (b - 1) ^ 3

/-- the cube phase as a real number -/
noncomputable def phase (m x : ℕ) (k : ℤ) : ℝ := (cubeNum m x k : ℝ) / (m : ℝ) ^ 3

/-- Coefficient of the minorant polynomial at frequency `h ≥ 0`:
`((2b - h) + sin(πh/b)/sin(π/b)) / (4b²)`. -/
noncomputable def ct (b h : ℕ) : ℝ :=
  (((2 * b : ℝ) - h) + Real.sin (Real.pi * h / b) / Real.sin (Real.pi / b)) / (4 * (b : ℝ) ^ 2)

/-- The minorant polynomial `Ψ(θ) = c₀ + 2 Σ_{h=1}^{2b-2} c_h cos(2πhθ)`. -/
noncomputable def Psi (b : ℕ) (θ : ℝ) : ℝ :=
  ct b 0 + 2 * ∑ h ∈ Icc 1 (2 * b - 2), ct b h * Real.cos (2 * Real.pi * h * θ)

end F12
