import DigitSumLow.Dyadic.Generic
import DigitSumLow.Main

/-!
# Theorem T, stage 3 (BLUEPRINT-T §1.6, §2.3; stage S3, milestone D3)

Parameters `m := 2(a′ + κ₀ + 2A + 2k₂ + 7)`, `Y := 2(k − 1)m + a′ + κ₀ + 2A + 4`; levels
`T_j = (b^m·2^j)^k` (`lowT`); `E_small″ = 2^(k+1)·b·G^c₀·N/b^m` with
`N = a + 1 + e·k·(m(L + 1) + 2)`, `L = ⌊log₂ b⌋` (written out in the statements, as `low_coreHyp`
writes out `E_small`).
-/

open Finset WeylTop Polynomial

namespace DigitSum

/-- `Σ_{j<J} (A₀ + B₀·j)/2^j ≤ 2A₀ + 2B₀` (BLUEPRINT-T §1.6 "The shells"). -/
theorem sum_lin_geom (A₀ B₀ : ℝ) (hA₀ : 0 ≤ A₀) (hB₀ : 0 ≤ B₀) (J : ℕ) :
    ∑ j ∈ range J, (A₀ + B₀ * j) / 2 ^ j ≤ 2 * A₀ + 2 * B₀ := sorry

/-- the parameters of stage 3 -/
noncomputable def lowParamsD (e f k b a' κ₀ A : ℕ) : LowParams :=
  let k₂ := (k + 1) / Nat.log 2 b + 1
  let m := 2 * (a' + κ₀ + 2 * A + 2 * k₂ + 7)
  let K₁ := e * k * m + a' + 1
  let K₂ := f * k * m + κ₀ + 1
  let Y := 2 * (k - 1) * m + a' + κ₀ + 2 * A + 4
  let D := ⌈lam b * K₁⌉₊ + 2 * K₁ + K₂ + A + Y + 2
  { k₂ := k₂, m := m, K₁ := K₁, K₂ := K₂, Y := Y, D := D,
    W := 2 * D + 17 * (K₁ + 2) * Y * (Nat.log 2 b + 1) }

/-- the `CoreHypD` instance of stage 3 (BLUEPRINT-T §2.3) -/
theorem low_coreHypD {a e c f k b a' κ₀ A w : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ e + f)
    (hK : (Real.log b + 4) ^ (k * (e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * a + c + 4) ≤ b) (hac : a ≤ c + 1) (hef : e ≤ f) (hA : 1 ≤ A)
    (hw : (lowParamsD e f k b a' κ₀ A).W ≤ w) :
    CoreHypD b w (lowParamsD e f k b a' κ₀ A).D a e c f a' κ₀ (lowParamsD e f k b a' κ₀ A).K₁
      (lowParamsD e f k b a' κ₀ A).K₂ ⌈lam b * (lowParamsD e f k b a' κ₀ A).K₁⌉₊
      (b ^ (k * (lowParamsD e f k b a' κ₀ A).m)) (lowT b k (lowParamsD e f k b a' κ₀ A).m)
      (2 ^ (k + 1) * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3)
        * ((a + 1 + e * k * ((lowParamsD e f k b a' κ₀ A).m * (Nat.log 2 b + 1) + 2) : ℕ) : ℝ)
        / (b : ℝ) ^ (lowParamsD e f k b a' κ₀ A).m) := sorry

/-- `E_small″ + E_big ≤ 2b^(−(2A+1))` (BLUEPRINT-T §2.3) -/
theorem low_EaddD {a e c f k b a' κ₀ A w : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ e + f)
    (hK : (Real.log b + 4) ^ (k * (e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * a + c + 4) ≤ b) (hac : a ≤ c + 1) (hef : e ≤ f) (hA : 1 ≤ A)
    (hw : (lowParamsD e f k b a' κ₀ A).W ≤ w) (hwA : w ≤ b ^ A) :
    2 ^ (k + 1) * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3)
        * ((a + 1 + e * k * ((lowParamsD e f k b a' κ₀ A).m * (Nat.log 2 b + 1) + 2) : ℕ) : ℝ)
        / (b : ℝ) ^ (lowParamsD e f k b a' κ₀ A).m
      + Ebig b w (lowParamsD e f k b a' κ₀ A).D a e c f a' κ₀ (lowParamsD e f k b a' κ₀ A).K₁
          (lowParamsD e f k b a' κ₀ A).K₂ (b ^ (k * (lowParamsD e f k b a' κ₀ A).m))
          (Real.log b + 4)
      ≤ 2 / (b : ℝ) ^ (2 * A + 1) := sorry

/-- `g″_d = e′_d + f′_d`: 6, 24, 92 for `d = 2, 3, 4` -/
def gD (d : ℕ) : ℕ := WeylLow.lowE d + WeylLow.lowF d

/-- **Theorem T (stage 3)**: thresholds `(ln b + 4)^(k·g″_d) ≤ b^(k−1)`. -/
theorem low_C_dy (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gD d) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).D)
    (hW : (lowParamsD (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).W ≤ w)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) := sorry

end DigitSum
