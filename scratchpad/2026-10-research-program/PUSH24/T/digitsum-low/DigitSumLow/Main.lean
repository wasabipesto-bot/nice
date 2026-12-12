import DigitSumLow.Params
import DigitSumLow.Flat
import DigitSumCore.PolySize
import WeylLow.Main

/-!
# Theorem T (BLUEPRINT-T §2.1, §2.2; stage S1: milestone T3; `gL`, `low_C`: stage S2, milestone W3)

`low_B` on an interval and `low_C_gen` for `0 ≤ n < m` / `1 ≤ n ≤ m`, both generic in the exponents
of Theorem A; `low_C_written` (stage 1, the written exponents) and `low_C` (stage 2, Theorem A′) are
one-line instances of `low_C_gen`.
-/

open Finset WeylTop Polynomial

namespace DigitSum

/-- **Theorem T on an interval** (generic in the exponents of Theorem A). -/
theorem low_B {d a e c f k b a' κ₀ w M A : ℕ} {P : ℤ[X]} {m₁ : ℤ}
    (hA : InvTop d a e c f) (hd : 1 ≤ d) (hk : 2 ≤ k) (hg : 5 ≤ 2 * e + f) (hfd : d ≤ f)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * a + c + 4) ≤ b)
    (PD : PolyData b w d a' κ₀ P m₁ M) (hA1 : 1 ≤ A) (hwA : w ≤ b ^ A)
    (hW : (lowParams e f k b a' κ₀ A).W ≤ w)
    (s : ℤ) (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * (lowParams e f k b a' κ₀ A).D / Real.sqrt w ≤ 1 / 1000) :
    (RP b P s = 0 → prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0 ∧ nu b P m₁ M s = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * ((C + 1) * (lowParams e f k b a' κ₀ A).D / Real.sqrt w)
            + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        prob M (fun t => (sP b w P m₁ t : ℤ) = s)
          = ((b : ℝ) - 1) * nu b P m₁ M s * U b w s * (1 + ϑ)) := sorry

/-- **Theorem T** for `0 ≤ n < m` (or `1 ≤ n ≤ m`), generic in the exponents. -/
theorem low_C_gen (d a e c f : ℕ) (hA : InvTop d a e c f) (hd : 2 ≤ d) (hg : 5 ≤ 2 * e + f)
    (hfd : d ≤ f) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * (2 * e + f)) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * a + c + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParams e f k b a' 1 A).D) (hW : (lowParams e f k b a' 1 A).W ≤ w)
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

/-- **Theorem T (stage 1)**: the written exponents, thresholds `(ln b + 4)^(k·g_d) ≤ b^(k−1)`. -/
theorem low_C_written (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gE d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParams (expE d) (expF d) k b a' 1 A).D)
    (hW : (lowParams (expE d) (expF d) k b a' 1 A).W ≤ w)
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
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) :=
  low_C_gen d _ _ _ _ (invTop d (by omega)) hd (by have := (expo_props d hd).1; omega)
    (expo_props d hd).2.2.1 k hk b hK hb2 P hdeg hlead hpos a' ha' m hm m₁ hm₁ w hw A hAdef
    D hD hW C hC0 hC s hs hlam

/-- `g′_d = 2e′_d + f′_d`: 8, 34, 134 for `d = 2, 3, 4` -/
def gL (d : ℕ) : ℕ := 2 * WeylLow.lowE d + WeylLow.lowF d

/-- **Theorem T (stage 2)**: thresholds `(ln b + 4)^(k·g′_d) ≤ b^(k−1)`. -/
theorem low_C (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gL d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).D)
    (hW : (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).W ≤ w)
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
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ)) :=
  low_C_gen d _ _ _ _ (WeylLow.invTopLow d (by omega)) hd (WeylLow.lowExpo_props d hd).1
    (WeylLow.lowExpo_props d hd).2.1 k hk b hK hb2 P hdeg hlead hpos a' ha' m hm m₁ hm₁ w hw A hAdef
    D hD hW C hC0 hC s hs hlam

end DigitSum
