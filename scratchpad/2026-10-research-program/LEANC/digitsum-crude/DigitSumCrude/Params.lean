import DigitSumCore.Generic

/-!
# The crude parameters and the generic hypotheses for them (BLUEPRINT §3.15, §5.2, §5.3)

The names `crL2 … crG` are this skeleton's: BLUEPRINT §5.2 gives the values in a table only.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `g_d = 2e_d + f_d` -/
def gE (d : ℕ) : ℕ := 2 * expE d + expF d

/-- the crude edge size `D_cr = 2g(L₂ + 1)(a' + A + 5)`, `L₂ = ⌊log₂ b⌋ + 1` -/
def Dcr (d b a' A : ℕ) : ℕ := 2 * gE d * (Nat.log 2 b + 2) * (a' + A + 5)

/-- `L₂ = ⌊log₂ b⌋ + 1` -/
def crL2 (b : ℕ) : ℕ := Nat.log 2 b + 1
/-- `m₁ = a' + A + 5` (the crude `m₁`, not the left end of the interval) -/
def crM (a' A : ℕ) : ℕ := a' + A + 5
/-- `K₁ = 2e·m₁ + a' + 1` -/
def crK1 (d a' A : ℕ) : ℕ := 2 * expE d * crM a' A + a' + 1
/-- `K₂ = 2f·m₁ + 2` -/
def crK2 (d a' A : ℕ) : ℕ := 2 * expF d * crM a' A + 2
/-- `Λ = K₁·L₂` (D5) -/
def crLam (d b a' A : ℕ) : ℕ := crK1 d a' A * crL2 b
/-- the levels `T(j) = b^(2m₁)·4^j`; `T₀ = T 0` -/
def crT (b a' A j : ℕ) : ℕ := b ^ (2 * crM a' A) * 4 ^ j
/-- `W = 2D + 34·g·L₂·m₁²`, the lower end of `w` -/
def crW (d b a' A : ℕ) : ℕ := 2 * Dcr d b a' A + 34 * gE d * crL2 b * crM a' A ^ 2
/-- `G = ⌊log₂ b⌋ + 5` -/
noncomputable def crG (b : ℕ) : ℝ := (Nat.log 2 b : ℝ) + 5

/-- (K′) `G^(2g) ≤ b` -/
theorem crude_threshold {g b : ℕ} (hg : 10 ≤ g) (hb : 2 ^ (2 * g * (2 * Nat.clog 2 g + 3)) ≤ b) :
    ((Nat.log 2 b : ℝ) + 5) ^ (2 * g) ≤ b := sorry

theorem log_le_G {b : ℕ} (hb : 2 ≤ b) : Real.log b + 4 ≤ (Nat.log 2 b : ℝ) + 5 := sorry

/-- §5.3: the crude instance of `CoreHyp` with `E_small = 8/b^(A+3)` -/
theorem crude_coreHyp {d b a' A w : ℕ} (hd : 2 ≤ d)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b)
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) (hA : 1 ≤ A) (hw : crW d b a' A ≤ w) :
    CoreHyp b w (Dcr d b a' A) (expA d) (expE d) (expC d) (expF d) a' 1 (crK1 d a' A)
      (crK2 d a' A) (crLam d b a' A) (crT b a' A 0) (crG b) (crT b a' A)
      (8 / (b : ℝ) ^ (A + 3)) := sorry

/-- §5.3: `E_small + E_big ≤ b^(−(A+2))` when `W ≤ w ≤ b^A` -/
theorem crude_Eadd {d b a' A w : ℕ} (hd : 2 ≤ d)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b)
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b) (hA : 1 ≤ A) (hw : crW d b a' A ≤ w)
    (hwA : w ≤ b ^ A) :
    8 / (b : ℝ) ^ (A + 3) + Ebig b w (Dcr d b a' A) (expA d) (expE d) (expC d) (expF d) a' 1
        (crK1 d a' A) (crK2 d a' A) (crT b a' A 0) (crG b)
      ≤ 1 / (b : ℝ) ^ (A + 2) := sorry

end DigitSum
