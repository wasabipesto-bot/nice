import DigitSumCore.Generic
import DigitSumExact.Lambda

/-!
# The parameters of Theorem T and the `CoreHyp` instance (BLUEPRINT-T §2.1, §2.2; stage S1,
milestone T1)

`G = ln b + 4` (a real number), levels `T_j = (b^m·2^j)^k`, `E_small = 2^(k+1)·b·G^c₀/b^m` with
`c₀ = 2a′ + κ₀ + 3`. The sub-lemmas `low_term`, `low_br1`, `low_br2`, `low_br3` of §3.3 are left to
the leg (informal in the blueprint).
-/

open Finset WeylTop Polynomial

namespace DigitSum

/-- the parameters of Theorem T (stages 1 and 2) -/
structure LowParams where
  (k₂ m K₁ K₂ Y D W : ℕ)

noncomputable def lowParams (e f k b a' κ₀ A : ℕ) : LowParams :=
  let k₂ := (k + 1) / Nat.log 2 b + 1
  let m := a' + κ₀ + 2 * A + 3 + k₂
  let K₁ := e * k * m + a' + 1
  let K₂ := f * k * m + κ₀ + 1
  let Y := (k - 1) * m + a' + κ₀ + 2 * A + 4
  let D := ⌈lam b * K₁⌉₊ + 2 * K₁ + K₂ + A + Y + 2
  { k₂ := k₂, m := m, K₁ := K₁, K₂ := K₂, Y := Y, D := D,
    W := 2 * D + 17 * (K₁ + 2) * Y * (Nat.log 2 b + 1) }

/-- the levels `T_j = (b^m·2^j)^k` -/
def lowT (b k m j : ℕ) : ℕ := (b ^ m * 2 ^ j) ^ k

/-! ## Consequences of `(K_k)` (§2.2) -/

/-- `G^g ≤ b` from `(K_k)`. -/
theorem G_le {k g b : ℕ} (hk : 2 ≤ k)
    (hK : (Real.log b + 4) ^ (k * g) ≤ (b : ℝ) ^ (k - 1)) :
    (Real.log b + 4) ^ g ≤ (b : ℝ) := sorry

/-- `b > 1024` from `(K_k)` with `g ≥ 5`. -/
theorem b_ge {k g b : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ g)
    (hK : (Real.log b + 4) ^ (k * g) ≤ (b : ℝ) ^ (k - 1)) : 1024 < b := sorry

/-- `G^c₀ ≤ b^(a′+κ₀+1)` from `G^g ≤ b`, `g ≥ 3`. -/
theorem G_c0_le {g b a' κ₀ : ℕ} (hg : 3 ≤ g) (hG : (Real.log b + 4) ^ g ≤ (b : ℝ)) :
    (Real.log b + 4) ^ (2 * a' + κ₀ + 3) ≤ (b : ℝ) ^ (a' + κ₀ + 1) := sorry

/-- `2^(k+1) ≤ b^k₂`. -/
theorem two_pow_le {k b : ℕ} (hb : 2 ≤ b) : 2 ^ (k + 1) ≤ b ^ ((k + 1) / Nat.log 2 b + 1) := sorry

/-- `b^n < T^g` with `n = p_T + s_T − c₀` (in ℕ; the inequality inside the proof of
`DigitSum.G_pow_le`). -/
theorem bn_lt {b a e c f a' κ₀ T : ℕ} (hb : 2 ≤ b) (hab : 2 ^ (2 * a + c + 4) ≤ b) (hT : 1 ≤ T)
    (hn : 0 < pT b a e a' T + sT b c f κ₀ T - (2 * a' + κ₀ + 3)) :
    b ^ (pT b a e a' T + sT b c f κ₀ T - (2 * a' + κ₀ + 3)) < T ^ (2 * e + f) := sorry

/-- `G^(p_T+s_T) ≤ G^c₀·X^(k−1)` for `T = X^k` (§1.2). -/
theorem G_pow_low {b a e c f a' κ₀ k X : ℕ} (hb : 2 ≤ b) (hk : 2 ≤ k)
    (hab : 2 ^ (2 * a + c + 4) ≤ b)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1)) (hX : 1 ≤ X) :
    (Real.log b + 4) ^ (pT b a e a' (X ^ k) + sT b c f κ₀ (X ^ k))
      ≤ (Real.log b + 4) ^ (2 * a' + κ₀ + 3) * (X : ℝ) ^ (k - 1) := sorry

/-- `Σ_{j<J} 2^(−j) ≤ 2`. -/
theorem geom (J : ℕ) : ∑ j ∈ range J, (1 / 2 : ℝ) ^ j ≤ 2 := sorry

/-! ## The instance and the error -/

theorem low_coreHyp {a e c f k b a' κ₀ A w : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ 2 * e + f)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * a + c + 4) ≤ b) (hA : 1 ≤ A) (hw : (lowParams e f k b a' κ₀ A).W ≤ w) :
    CoreHyp b w (lowParams e f k b a' κ₀ A).D a e c f a' κ₀ (lowParams e f k b a' κ₀ A).K₁
      (lowParams e f k b a' κ₀ A).K₂ ⌈lam b * (lowParams e f k b a' κ₀ A).K₁⌉₊
      (b ^ (k * (lowParams e f k b a' κ₀ A).m)) (Real.log b + 4)
      (lowT b k (lowParams e f k b a' κ₀ A).m)
      (2 ^ (k + 1) * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3)
        / (b : ℝ) ^ (lowParams e f k b a' κ₀ A).m) := sorry

theorem low_Eadd {a e c f k b a' κ₀ A w : ℕ} (hk : 2 ≤ k) (hg : 5 ≤ 2 * e + f)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * a + c + 4) ≤ b) (hA : 1 ≤ A) (hw : (lowParams e f k b a' κ₀ A).W ≤ w)
    (hwA : w ≤ b ^ A) :
    2 ^ (k + 1) * (b : ℝ) * (Real.log b + 4) ^ (2 * a' + κ₀ + 3)
        / (b : ℝ) ^ (lowParams e f k b a' κ₀ A).m
      + Ebig b w (lowParams e f k b a' κ₀ A).D a e c f a' κ₀ (lowParams e f k b a' κ₀ A).K₁
          (lowParams e f k b a' κ₀ A).K₂ (b ^ (k * (lowParams e f k b a' κ₀ A).m)) (Real.log b + 4)
      ≤ 2 / (b : ℝ) ^ (2 * A + 1) := sorry

end DigitSum
