import F12S.C70.Bridge

/-!
# C70, part 2: arithmetic tools and the exhaustion of shapes (DESIGN-DISCHARGE.md §1(c))
Split from `F12S/sketch/C70.lean` (§§2–3).
-/

namespace F12S.C70
open F12S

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

end F12S.C70
