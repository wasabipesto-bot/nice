import Integral
import Small
import F12S.Defs

/-!
# C70, part 1: the labels and the bridge from the concrete ends to them (DESIGN-DISCHARGE.md §1(b))
Split from `F12S/sketch/C70.lean` (header, §0, §1). Imports the unmodified contributed modules (`Lumen/`).
-/

namespace F12S.C70
open F12S

/-! ## 0. What the engines give (types printed by `#check`) -/
#check @Lumen.ThreeResiduals.placed
#check @Lumen.ThreeResiduals.translate8
#check @Lumen.ThreeResiduals.shortTranslate8
#check @Lumen.Wall.digit
#check @Lumen.HeavyNine.Z

/-- the cube label Z(k) of XII16 §1, all integers k -/
abbrev lab (m X k : ℤ) : ℤ := Lumen.Wall.digit m X k

/-- the two contributed spellings of the label agree -/
theorem Z_eq_lab (m X k : ℤ) : Lumen.HeavyNine.Z m X k = lab m X k := by
  have h : Lumen.HeavyNine.raw m X k = Lumen.Wall.raw m X k := by
    unfold Lumen.HeavyNine.raw Lumen.Wall.raw Lumen.Wall.phase; ring
  simp only [Lumen.HeavyNine.Z, lab, Lumen.Wall.digit, Lumen.Wall.scale, h]

/-- the window statement of 104 (L): two equal labels in every 49m/500 consecutive positions -/
def Window (m X : ℤ) : Prop :=
  ∀ a : ℤ, ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 500 * (j - a) < 49 * m ∧ lab m X i = lab m X j

/-! ## 1. Stage 2: the bridge from the concrete ends to the labels -/

/-- the residue ρ(k) = X·(m²·C(k,2) + m·k + 1) mod m³ ≡ X·(1+m)^k (mod m³) -/
def rho (m X k : ℤ) : ℤ := (X * (m ^ 2 * (k * (k - 1) / 2) + m * k + 1)) % m ^ 3

theorem lab_eq_rho (m X k : ℤ) (hm : 0 < m) : lab m X k = (m + 1) * rho m X k / m ^ 3 := by
  sorry

theorem rho_pow (m X : ℤ) (n : ℕ) (hm : 0 < m) :
    (m ^ 3 : ℤ) ∣ rho m X n - (m + 1) ^ n * X := by
  sorry

theorem rho_neg (m X : ℤ) (n : ℕ) (hm : 0 < m) :
    (m ^ 3 : ℤ) ∣ rho m X (-(n : ℤ)) * (m + 1) ^ n - X := by
  sorry

theorem rho_pos (m x : ℕ) (k : ℤ) (h1 : 1 ≤ x) (hx : x < m) : 0 < rho m ((x : ℤ) ^ 3) k := by
  sorry

/-- high end: digit j ≥ 1 after the point of (x/m)³ is Z(j − 1) (XII5 Lemma 1(c), second half) -/
theorem fracDig_eq_lab (m x j : ℕ) (hm : 2 ≤ m) (h1 : 1 ≤ x) (hx : x < m) (hj : 1 ≤ j) :
    (fracDig (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) j : ℤ) = lab m ((x : ℤ) ^ 3) ((j : ℤ) - 1) := by
  sorry

/-- the b-adic digit of a purely periodic −R/Q (the argument of [N]), integer form -/
theorem badic_digit (b Q R v z j ρ : ℕ) (hb : 2 ≤ b) (hQ : Nat.Coprime b Q)
    (hR : 0 < R) (hRQ : R < Q) (hz : z < b ^ v) (hdiv : (b : ℤ) ^ v ∣ (z : ℤ) * Q + R) (hj : j < v)
    (hρ : 0 < ρ) (hρQ : ρ < Q) (hρd : (Q : ℤ) ∣ (ρ : ℤ) * (b : ℤ) ^ (j + 1) - R) :
    Niceness.dig b z j = b * ρ / Q := by
  sorry

/-- low end: digit j of −x³/m³ is Z(−j − 1) (XII5 Lemma 1(c), first half) -/
theorem dig_low_eq_lab (m x v z j : ℕ) (hm : 2 ≤ m) (h1 : 1 ≤ x) (hx : x < m) (hz : z < (m + 1) ^ v)
    (hdiv : ((m + 1 : ℕ) : ℤ) ^ v ∣ (z : ℤ) * (((m + 1 : ℕ) : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3) (hj : j < v) :
    (Niceness.dig (m + 1) z j : ℤ) = lab m ((x : ℤ) ^ 3) (-(j : ℤ) - 1) := by
  sorry

/-- J(x) ≥ v gives v consecutive distinct labels Z(−v), …, Z(−1) -/
theorem lowOK_inj (m x v : ℕ) (hm : 2 ≤ m) (h1 : 1 ≤ x) (hx : x < m) (h : LowOK (m + 1) x v) :
    ∀ i j : ℤ, -(v : ℤ) ≤ i → i < j → j ≤ -1 → lab m ((x : ℤ) ^ 3) i ≠ lab m ((x : ℤ) ^ 3) j := by
  sorry

/-- K(x) ≥ u gives distinct labels on z₃ … u − 5 (at least u − 6 consecutive positions, z₃ ≤ 2) -/
theorem highOK_inj (m x u : ℕ) (hm : 2 ≤ m) (h1 : 1 ≤ x) (hx : x < m) (h : HighOK (m + 1) x u) :
    ∀ i j : ℤ, (lead0 (m + 1) (x ^ 3) ((m + 1 - 1) ^ 3) : ℤ) ≤ i → i < j → j ≤ (u : ℤ) - 5 →
      lab m ((x : ℤ) ^ 3) i ≠ lab m ((x : ℤ) ^ 3) j := by
  sorry

/-- XII16 §1 (E) at the bar: a window property forbids a long end -/
theorem not_long_of_window (m x : ℕ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (hw : Window m ((x : ℤ) ^ 3)) : ¬ Long (m + 1) x := by
  sorry

end F12S.C70
