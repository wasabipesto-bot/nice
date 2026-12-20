import Integral
import Small
import F12S.Defs

/-!
# Skeleton for the discharge of `c12_70` (DESIGN-DISCHARGE.md §1). Statements only; `sorry` marks the legs.
Compiled on eventeo against the unmodified contributed modules `Nine Wall Scaled Translate Integral Small`
(sha256 in `contrib.sha256`) and the package's built `F12S.Defs`.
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

/-! ## 2. Arithmetic tools for §4 -/

theorem bezout2 (t H : ℤ) (h : IsCoprime (2 * t) H) : ∃ z w : ℤ, 2 * t * z = 1 + H * w := by
  obtain ⟨u, v, huv⟩ := h
  exact ⟨u, -v, by linarith⟩

theorem bezout6 (H : ℤ) (h : IsCoprime (6 : ℤ) H) : ∃ z w : ℤ, 6 * z = 1 + H * w := by
  obtain ⟨u, v, huv⟩ := h
  exact ⟨u, -v, by linarith⟩

/-- U prime to 30, composite: D = least prime factor ≥ 7, H = U / D ≥ D -/
theorem split_lpf (U : ℕ) (h30 : Nat.Coprime U 30) (hU : 2 ≤ U) (hnp : ¬ U.Prime) :
    7 ≤ U.minFac ∧ U.minFac * (U / U.minFac) = U ∧ U.minFac ≤ U / U.minFac ∧
      Nat.Coprime (U / U.minFac) 30 := by
  sorry

/-- the window from the two-run equation with the factors of §4 (`placed`, cases G = 3, 4, 8, 9) -/
theorem window_placed (m X q D G H B t c : ℤ) (hm : m = G * D * H) (hD : 0 < D) (hG : 0 < G)
    (hM : 0 < m) (hq : 0 < q) (hx : q * X = m * B + G * t) (hdv : G ∣ 2 * B)
    (hcop : IsCoprime (2 * t) H) (hc : 5 ≤ c) (ho : c % 2 = 1) (hb : 2 * (c + 2) ^ 2 ≤ H)
    (ht : 4 * |t| * (m + 1) ≤ c * m) (hwidth : 500 * (H + 6 * c * q * D) < 49 * m) : Window m X := by
  intro a
  obtain ⟨z, w, hz⟩ := bezout2 t H hcop
  exact Lumen.ThreeResiduals.placed m X q D G H B t z w c a hm hD hG hM hq hx hdv hz hc ho hb ht hwidth

/-- the conclusion of `translate8` / `shortTranslate8` is a window (12·(j − a) < m ⇒ 500·(j − a) < 49·m) -/
theorem window_of_translate (m X : ℤ) (hm : 0 < m)
    (h : ∀ a : ℤ, ∃ l R : ℤ, a ≤ l ∧ l < l + 2 * R ∧ 12 * (l + 2 * R - a) < m ∧
      Lumen.HeavyNine.Z m X l = Lumen.HeavyNine.Z m X (l + 2 * R)) : Window m X := by
  intro a
  obtain ⟨l, R, h1, h2, h3, h4⟩ := h a
  refine ⟨l, l + 2 * R, h1, h2, by omega, ?_⟩
  rwa [Z_eq_lab, Z_eq_lab] at h4

/-- z₃ ≤ 2 -/
theorem lead0_le_two (b p q : ℕ) : lead0 b p q ≤ 2 := by
  unfold lead0; split_ifs <;> omega

/-! ## 3. §4, the exhaustion of shapes (m > 16·10⁶, Adm m, 1 ≤ x < m, g = gcd(m, x²), e = ±1) -/

/-- row (3; 1; 18): m odd, 9 ∤ m, U = m/3 prime to 30; U composite → §2 with G = 3, h = 6e, c = 25 -/
theorem row3 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hadm : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 3) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = 3 * m * A + 18 * e)
    (hexc : ¬ IsGP 3 m) : Window m ((x : ℤ) ^ 3) := by
  sorry

/-- row (9; 4; 27): m odd, 27 ∤ m (cubes mod 9), U = m/9 prime to 30; §2 with G = 9, h = 3e, c = 13 -/
theorem row9 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hadm : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 9) (he : e = 1 ∨ e = -1) (hX : 4 * (x : ℤ) ^ 3 = 9 * m * A + 27 * e)
    (hexc : ¬ IsGP 9 m) : Window m ((x : ℤ) ^ 3) := by
  sorry

/-- row (4; 1; 24), the structure: 3 ∤ m, m = 4·2^j·U with U prime to 30 -/
theorem row4_shape (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hadm : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 4) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = 4 * m * A + 24 * e) :
    ∃ j U : ℕ, m = 4 * 2 ^ j * U ∧ Nat.Coprime U 30 := by
  sorry

/-- j = 0: U composite, G = 4, h = 6e, c = 25, H ≥ 2001 -/
theorem row4_j0 (m : ℕ) (X A e : ℤ) (U : ℕ) (hm : 16000000 < m) (hmU : m = 4 * U)
    (hU : Nat.Coprime U 30) (hnp : ¬ U.Prime) (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) :
    Window m X := by
  sorry

/-- j = 1: U composite, G = 8, h = 3e, c = 13, H ≥ 1415 -/
theorem row4_j1 (m : ℕ) (X A e : ℤ) (U : ℕ) (hm : 16000000 < m) (hmU : m = 8 * U)
    (hU : Nat.Coprime U 30) (hnp : ¬ U.Prime) (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) :
    Window m X := by
  sorry

/-- j ≥ 2, H = U ≥ 450: G = 8, D = 2^(j−1), h = 3e, c = 13 -/
theorem row4_big (m : ℕ) (X A e : ℤ) (j U : ℕ) (hj : 2 ≤ j) (hmU : m = 4 * 2 ^ j * U)
    (hU : Nat.Coprime U 30) (hH : 450 ≤ U) (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) :
    Window m X := by
  sorry

/-- j ≥ 2, 61 ≤ U ≤ 449: `translate8` with R = 2^(j−1) (R even, 3U odd, so R ∤ 3U) -/
theorem row4_mid (m : ℕ) (X A e : ℤ) (j U : ℕ) (hm : 16000000 < m) (hj : 2 ≤ j)
    (hmU : m = 4 * 2 ^ j * U) (hU : Nat.Coprime U 30) (hH : 61 ≤ U) (hH' : U ≤ 449)
    (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) : Window m X := by
  sorry

/-- j ≥ 2, 7 ≤ U ≤ 60: `shortTranslate8` -/
theorem row4_small (m : ℕ) (X A e : ℤ) (j U : ℕ) (hm : 16000000 < m) (hj : 2 ≤ j)
    (hmU : m = 4 * 2 ^ j * U) (hU : Nat.Coprime U 30) (hH : 7 ≤ U) (hH' : U ≤ 60)
    (he : e = 1 ∨ e = -1) (hX : X = 4 * m * A + 24 * e) : Window m X := by
  sorry

theorem row4 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hadm : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 4) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = 4 * m * A + 24 * e)
    (hexc : ¬ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m)) : Window m ((x : ℤ) ^ 3) := by
  sorry

/-- unpacking the field's hypotheses into the three rows -/
theorem resid_rows (m x Q : ℕ) (A τ : ℤ) (hR : Rel m x (gN m x) Q A τ)
    (hT : (gN m x, Q, τ.natAbs) ∈ ResidT) :
    ∃ e : ℤ, (e = 1 ∨ e = -1) ∧
      ((gN m x = 3 ∧ (x : ℤ) ^ 3 = 3 * m * A + 18 * e) ∨
       (gN m x = 4 ∧ (x : ℤ) ^ 3 = 4 * m * A + 24 * e) ∨
       (gN m x = 9 ∧ 4 * (x : ℤ) ^ 3 = 9 * m * A + 27 * e)) := by
  sorry

/-! ## 4. The field -/

theorem c12_70_holds : ∀ m x (Q : ℕ) (A τ : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → (gN m x, Q, τ.natAbs) ∈ ResidT → ¬ Exc70 (gN m x) m →
    ¬ Long (m + 1) x := by
  intro m x Q A τ hm hadm h1 hx hR hT hexc
  apply not_long_of_window m x hm h1 hx
  obtain ⟨e, he, h3 | h4 | h9⟩ := resid_rows m x Q A τ hR hT
  · exact row3 m x A e hm hadm h1 hx h3.1 he h3.2 (fun h => hexc (Or.inl ⟨h3.1, h⟩))
  · exact row4 m x A e hm hadm h1 hx h4.1 he h4.2 (fun h => hexc (Or.inr (Or.inl ⟨h4.1, h⟩)))
  · exact row9 m x A e hm hadm h1 hx h9.1 he h9.2 (fun h => hexc (Or.inr (Or.inr ⟨h9.1, h⟩)))

/-- the field's exact type, for the audit -/
example : ∀ m x (Q : ℕ) (A τ : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → (gN m x, Q, τ.natAbs) ∈ ResidT → ¬ Exc70 (gN m x) m →
    ¬ Long (m + 1) x := c12_70_holds

end F12S.C70
