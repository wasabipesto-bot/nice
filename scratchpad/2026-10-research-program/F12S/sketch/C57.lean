import Short
import Integral
import F12S.Next.Defs

/-!
# Skeleton for DESIGN-C57.md: `c12_57` (C12.57, six classes with g = 3, 4, 7, 8) from the contributed engines.
Statements only where `sorry`; compiled against `Short.lean` (six-classes, unmodified) and the package's build.
-/

namespace F12S.C57
open F12S F12S.C70 F12S.Next Lumen.Wall

/-! ## 0. The engines (types printed by `#check`) -/
#check @Lumen.SixClasses.scaled
#check @Lumen.SixClasses.small_four
#check @Lumen.ThreeResiduals.nonzero
#check @Lumen.ThreeResiduals.zero
#check @Lumen.ThreeResiduals.center
#check @Lumen.ThreeResiduals.placed

/-- the label of `Short.lean` is the package's `lab` -/
theorem short_Z_eq_lab (m X k : ℤ) : Lumen.SixClasses.Z m X k = lab m X k := by
  have h : Lumen.SixClasses.raw m X k = Lumen.Wall.raw m X k := by
    unfold Lumen.SixClasses.raw Lumen.Wall.raw Lumen.Wall.phase; ring
  simp only [Lumen.SixClasses.Z, lab, Lumen.Wall.digit, Lumen.Wall.scale, h]

/-! ## 1. The new engine: the zero-residue case at a half-integral centre -/

/-- **NEW.** six-classes/NOTES.md, "Proved in writing for H | a₀", with f = 1: the centre s + 2D satisfies the
same wall equation with v + 2u (tD = Hu), so the three positions (s−D)/2, (s+D)/2, (s+3D)/2 have two successive
changes of raw equal to the drift; twice the drift is below the scale, so one floor does not change. -/
theorem zero_half (m X D g H B t s v : ℤ) (hM : 0 < m) (hm : m = g * D * H) (hx : X = m * B + g * t)
    (hw : g * t * (s - 1) + 2 * B = g * H * v) (hs : s % 2 = 1) (hD : D % 2 = 1) (hv : 2 ∣ v)
    (hn : H ∣ t * D) (hsmall : 2 * |drift m D (g * t)| < scale m) :
    digit m X (left s 1 D 1) = digit m X (right s 1 D 1) ∨
    digit m X (right s 1 D 1) = digit m X (right s 1 D 3) := by
  obtain ⟨u, hu⟩ := hn
  have hw' : g * t * (s + 2 * D - 1) + 2 * B = g * H * (v + 2 * u) := by
    linear_combination hw + 2 * g * hu
  have hD1 : (1 * D) % 2 = 1 := by rw [one_mul]; exact hD
  have hp : parity s 1 D v := Or.inr ⟨hs, hD1, hv⟩
  have hp' : parity (s + 2 * D) 1 D (v + 2 * u) :=
    Or.inr ⟨by omega, hD1, dvd_add hv (dvd_mul_right 2 u)⟩
  have hn' : m = D * (g * H) := by rw [hm]; ring
  have hx' : 1 * X = m * B + g * t := by rw [one_mul]; exact hx
  have hab := pair_raw m X 1 D (g * H) B (g * t) s v 1 hn' hx' (by linear_combination hw) hp (by omega)
  have hbc := pair_raw m X 1 D (g * H) B (g * t) (s + 2 * D) (v + 2 * u) 1 hn' hx'
    (by linear_combination hw') hp' (by omega)
  have hl : left (s + 2 * D) 1 D 1 = right s 1 D 1 := by
    unfold left right; congr 1; ring
  have hr : right (s + 2 * D) 1 D 1 = right s 1 D 3 := by
    unfold right; congr 1; ring
  rw [hl, hr] at hbc
  have hs' : 2 * |1 * drift m D (g * t)| < scale m := by rw [one_mul]; exact hsmall
  exact Lumen.ThreeResiduals.adjacent _ _ _ _ _ _ (by unfold scale; positivity) hs' hab hbc

/-- a half-integral centre in every H consecutive k (gcd(t, H) = 1) -/
theorem center_half (a t z w H C : ℤ) (hh : 0 < H) (hz : t * z = 1 + H * w) :
    ∃ k v : ℤ, a ≤ k ∧ k < a + H ∧ t * k + C = H * v := by
  let P := t * a + C
  let y := -z * P
  refine ⟨a + y % H, -w * P - t * (y / H), ?_, ?_, ?_⟩
  · have := Int.emod_nonneg y hh.ne'; omega
  · have := Int.emod_lt_of_pos y hh; omega
  have hy := Int.emod_add_mul_ediv y H
  have hy' : t * y = -(1 + H * w) * P := by unfold y; linear_combination -P * hz
  have hp : P = t * a + C := rfl
  linear_combination t * hy + hy' - hp

/-- the window from a half-integral centre (D odd, g ∣ B, gcd(t, H) = 1; f = 1, c ≥ 2|t| + 1 odd):
`scaled` (f = 1) when H ∤ tD, `zero_half` when H ∣ tD; positions in [a, a + H + 3cD + 1) -/
theorem placed_half (m X D g H B t z w c a : ℤ) (hm : m = g * D * H) (hD : 0 < D) (hDo : D % 2 = 1)
    (hg : 0 < g) (hM : 0 < m) (hx : X = m * B + g * t) (hdv : g ∣ B) (hz : t * z = 1 + H * w)
    (hc : 5 ≤ c) (ho : c % 2 = 1) (hb : 2 * (c + 2) ^ 2 ≤ H) (ht : 2 * |t| * (m + 1) ≤ c * m)
    (hwidth : 500 * (H + 3 * c * D + 1) < 49 * m) :
    ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 500 * (j - a) < 49 * m ∧ digit m X i = digit m X j := by
  sorry

/-- the window with both centre types (D = 1, H odd, g ∣ B, gcd(t, H) = 1): s in any H consecutive integers;
even s: `nonzero`/`zero` (q = 1, c₂ = 4|t| + 1); odd s: `scaled` (f = 1)/`zero_half` (c₁ = 2|t| + 1) -/
theorem placed_both (m X g H B t z w a : ℤ) (hm : m = g * H) (hHo : H % 2 = 1) (hg : 0 < g) (hM : 0 < m)
    (hx : X = m * B + g * t) (hdv : g ∣ B) (hz : t * z = 1 + H * w) (ht2 : 2 ≤ |t|)
    (hb : 2 * (4 * |t| + 3) ^ 2 ≤ H) (ht : 4 * |t| * (m + 1) ≤ (4 * |t| + 1) * m)
    (hwidth : 1000 * (6 * (4 * |t| + 1) + 1) + 500 * H < 98 * m) :
    ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 500 * (j - a) < 49 * m ∧ digit m X i = digit m X j := by
  sorry

/-- `small_four`'s conclusion is a window -/
theorem window_of_small_four (m X A e H D z w : ℤ) (hx : X = 2 * m * A + 8 * e) (hs : e = 1 ∨ e = -1)
    (hm : m = 4 * D * H) (hh : 7 ≤ H) (hz : 4 * z = 1 + H * w) (hup : H ≤ 255) (hbase : 16000000 < m) :
    Window m X := by
  intro a
  obtain ⟨l, h1, h2, h3, h4⟩ := Lumen.SixClasses.small_four m X A e H D z w a hx hs hm hh hz hup hbase
  exact ⟨l, l + 2 * D, h1, h2, h3, by rwa [short_Z_eq_lab, short_Z_eq_lab] at h4⟩

/-! ## 2. Unpacking the field and the valuations -/

/-- the six rows as X = m·B + g·t (six-classes/NOTES.md: (B, |t|) = (3A,3), (4A,2), (2A,2), (4A,4), (7A,7), (8A,8)) -/
theorem six_rows (m x Q : ℕ) (A T : ℤ) (hS : (gN m x, Q, T.natAbs) ∈ Six)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * m * A + T) :
    ∃ e : ℤ, (e = 1 ∨ e = -1) ∧
      ((gN m x = 3 ∧ Q = 1 ∧ T.natAbs = 9 ∧ (x : ℤ) ^ 3 = m * (3 * A) + 3 * (3 * e)) ∨
       (gN m x = 4 ∧ Q = 1 ∧ T.natAbs = 8 ∧ (x : ℤ) ^ 3 = m * (4 * A) + 4 * (2 * e)) ∨
       (gN m x = 4 ∧ Q = 2 ∧ T.natAbs = 16 ∧ (x : ℤ) ^ 3 = m * (2 * A) + 4 * (2 * e)) ∨
       (gN m x = 4 ∧ Q = 1 ∧ T.natAbs = 16 ∧ (x : ℤ) ^ 3 = m * (4 * A) + 4 * (4 * e)) ∨
       (gN m x = 7 ∧ Q = 1 ∧ T.natAbs = 49 ∧ (x : ℤ) ^ 3 = m * (7 * A) + 7 * (7 * e)) ∨
       (gN m x = 8 ∧ Q = 1 ∧ T.natAbs = 64 ∧ (x : ℤ) ^ 3 = m * (8 * A) + 8 * (8 * e))) := by
  sorry

/-- v_p(m) = v_p(g) for g = 3, 7, 8 (v_p(x²) is even) -/
theorem val3 {m x : ℕ} (hg : gN m x = 3) : 3 ∣ m ∧ ¬ 9 ∣ m := by sorry
theorem val7 {m x : ℕ} (hg : gN m x = 7) : 7 ∣ m ∧ ¬ 49 ∣ m := by sorry
theorem val8 {m x : ℕ} (hg : gN m x = 8) : 8 ∣ m ∧ ¬ 16 ∣ m := by sorry
/-- (4,1,16): 8 ∣ m would give v₂(x) = 1, v₂(X) = 3, but v₂(4mA ± 16) ≥ 4 -/
theorem four16_odd {m x : ℕ} (A e : ℤ) (hg : gN m x = 4) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * (4 * A) + 4 * (4 * e)) : ¬ 8 ∣ m := by sorry

/-- m/G = R·U with R = 2^j and U odd -/
theorem split2 (n : ℕ) (hn : 0 < n) : ∃ j U : ℕ, n = 2 ^ j * U ∧ U % 2 = 1 := by
  obtain ⟨j, U, hU, h⟩ := Nat.exists_eq_two_pow_mul_odd hn.ne'
  exact ⟨j, U, h, Nat.odd_iff.mp hU⟩

/-! ## 3. The cases (standing: 16·10⁶ < m, `Adm m`, 1 ≤ x < m, X = x³, e = ±1) -/

/-- g = 8: D = 1, H = m/8 odd, both centre types; |t| = 8, c₂ = 33, λ = 198; H > 2·10⁶ -/
theorem g8 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hg : gN m x = 8) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * (8 * A) + 8 * (8 * e)) : Window m ((x : ℤ) ^ 3) := by sorry

/-- g = 7, m odd: D = 1, H = m/7 odd, both types; |t| = 7, c₂ = 29; H > 2,285,714 -/
theorem g7_odd (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hg : gN m x = 7) (hodd : m % 2 = 1)
    (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * (7 * A) + 7 * (7 * e)) : Window m ((x : ℤ) ^ 3) := by sorry

/-- g = 7 or g = 3, least prime p of the odd part U of m/g with p ≤ 2000: D = p, H = m/(gp) (possibly even),
half-integral centres; c = 2|t| + 1 (7 or 15), H > 16·10⁶/(7·2000) > 1142 ≥ 2(c+2)² -/
theorem small_p (m x : ℕ) (A e : ℤ) (G tt : ℕ) (hG : (G = 3 ∧ tt = 3) ∨ (G = 7 ∧ tt = 7))
    (hm : 16000000 < m) (hA : Adm m) (hg : gN m x = G) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * (G * A) + G * (tt * e)) (j U : ℕ) (hU : m / G = 2 ^ j * U) (hUo : U % 2 = 1)
    (hU1 : U ≠ 1) (hp : U.minFac ≤ 2000) : Window m ((x : ℤ) ^ 3) := by sorry

/-- g = 3 or 7, p > 2000, R = 2^j > 1: D = R ≥ 4, H = U > 2000 odd, integral (`window_placed`), c = 4|t| + 1;
1/4 + 6c/2001 < 49g/500 (g = 3: .28898 < .294, the tightest line of the whole design) -/
theorem large_p_even (m x : ℕ) (A e : ℤ) (G tt : ℕ) (hG : (G = 3 ∧ tt = 3) ∨ (G = 7 ∧ tt = 7))
    (hm : 16000000 < m) (hA : Adm m) (hg : gN m x = G) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * (G * A) + G * (tt * e)) (j U : ℕ) (hU : m / G = 2 ^ j * U) (hUo : U % 2 = 1)
    (hj : 1 ≤ j) (hp : 2000 < U.minFac) (hU1 : U ≠ 1) : Window m ((x : ℤ) ^ 3) := by sorry

/-- g = 3, m odd, U = m/3 composite, p > 2000: D = p, H = U/p ≥ p, integral, c = 13 -/
theorem g3_large_p_odd (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hg : gN m x = 3) (hodd : m % 2 = 1)
    (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * (3 * A) + 3 * (3 * e))
    (hnp : ¬ (m / 3).Prime) (hp : 2000 < (m / 3).minFac) : Window m ((x : ℤ) ^ 3) := by sorry

/-- g = 4, R ∈ {1, 2}, U composite: D = R·p, H = U/p (odd, > 1400), integral, c = 4|t| + 1 ≤ 17 -/
theorem g4_R12 (m x : ℕ) (A' e : ℤ) (tt : ℤ) (htt : tt = 2 ∨ tt = 4) (hm : 16000000 < m)
    (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * A' + 4 * (tt * e)) (hdv : (4 : ℤ) ∣ 2 * A')
    (R U : ℕ) (hR : R = 1 ∨ R = 2) (hmRU : m = 4 * R * U) (hUo : U % 2 = 1)
    (h5 : ¬ 5 ∣ U) (hnp : ¬ U.Prime) (hU1 : U ≠ 1) : Window m ((x : ℤ) ^ 3) := by sorry

/-- g = 4, R ≥ 4, 7 ≤ U ≤ 255: `small_four` with A′ = B/2 (|t| = 2) -/
theorem g4_R4_small (m x : ℕ) (A' e : ℤ) (hm : 16000000 < m) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = 2 * m * A' + 8 * e) (j U : ℕ) (hj : 2 ≤ j) (hmRU : m = 4 * 2 ^ j * U)
    (hUo : U % 2 = 1) (h7 : 7 ≤ U) (h255 : U ≤ 255) : Window m ((x : ℤ) ^ 3) := by sorry

/-- g = 4, R ≥ 4, U ≥ 256: integral, D = R, H = U, c = 9; D = 4 forces H > 10⁶ -/
theorem g4_R4_big (m x : ℕ) (A' e : ℤ) (hm : 16000000 < m) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = 2 * m * A' + 8 * e) (j U : ℕ) (hj : 2 ≤ j) (hmRU : m = 4 * 2 ^ j * U)
    (hUo : U % 2 = 1) (h256 : 256 ≤ U) : Window m ((x : ℤ) ^ 3) := by sorry

/-! ## 4. Dispatch per class with the exception list of `Exc57` -/

theorem row3 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hA : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 3) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * (3 * A) + 3 * (3 * e))
    (hexc : ¬ (IsGP 3 m ∨ IsGPow2 3 m)) : Window m ((x : ℤ) ^ 3) := by sorry

theorem row4 (m x : ℕ) (A' e : ℤ) (tt : ℤ) (htt : tt = 2 ∨ tt = 4) (hm : 16000000 < m) (hA : Adm m)
    (h1 : 1 ≤ x) (hx : x < m) (hg : gN m x = 4) (he : e = 1 ∨ e = -1)
    (hX : (x : ℤ) ^ 3 = m * A' + 4 * (tt * e)) (hdv : (4 : ℤ) ∣ 2 * A')
    (h16 : tt = 4 → ¬ 8 ∣ m)
    (hexc : (tt = 2 → ¬ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m ∨ IsGPow2 3 m)) ∧ (tt = 4 → ¬ IsGP 4 m)) :
    Window m ((x : ℤ) ^ 3) := by sorry

theorem row7 (m x : ℕ) (A e : ℤ) (hm : 16000000 < m) (hA : Adm m) (h1 : 1 ≤ x) (hx : x < m)
    (hg : gN m x = 7) (he : e = 1 ∨ e = -1) (hX : (x : ℤ) ^ 3 = m * (7 * A) + 7 * (7 * e))
    (hexc : ¬ IsGPow2 7 m) : Window m ((x : ℤ) ^ 3) := by sorry

/-! ## 5. The field -/

theorem c12_57_holds : ∀ m x (Q : ℕ) (A T : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    (gN m x, Q, T.natAbs) ∈ Six → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * m * A + T →
    ¬ Exc57 (gN m x) Q T.natAbs m → Window m ((x : ℤ) ^ 3) := by
  intro m x Q A T hm hA h1 hx hS hR hexc
  obtain ⟨e, he, h3 | h48 | h416 | h4116 | h7 | h8⟩ := six_rows m x Q A T hS hR
  · obtain ⟨hg, hQ, hT, hX⟩ := h3
    refine row3 m x A e hm hA h1 hx hg he hX (fun h => hexc (Or.inl ⟨?_, h⟩))
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h48
    refine row4 m x (4 * A) e 2 (Or.inl rfl) hm hA h1 hx hg he hX ⟨2 * A, by ring⟩ (by omega)
      ⟨fun _ h => hexc (Or.inr (Or.inl ⟨Or.inl ?_, h⟩)), fun h => absurd h (by decide)⟩
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h416
    refine row4 m x (2 * A) e 2 (Or.inl rfl) hm hA h1 hx hg he hX ⟨A, by ring⟩ (by omega)
      ⟨fun _ h => hexc (Or.inr (Or.inl ⟨Or.inr ?_, h⟩)), fun h => absurd h (by decide)⟩
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h4116
    refine row4 m x (4 * A) e 4 (Or.inr rfl) hm hA h1 hx hg he hX ⟨2 * A, by ring⟩
      (fun _ => four16_odd A e hg he hX)
      ⟨fun h => absurd h (by decide), fun _ h => hexc (Or.inr (Or.inr (Or.inl ⟨?_, h⟩)))⟩
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h7
    refine row7 m x A e hm hA h1 hx hg he hX (fun h => hexc (Or.inr (Or.inr (Or.inr ⟨?_, h⟩))))
    rw [hg, hQ, hT]
  · obtain ⟨hg, hQ, hT, hX⟩ := h8
    exact g8 m x A e hm hg he hX

/-- the field's exact type -/
example : ∀ m x (Q : ℕ) (A T : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    (gN m x, Q, T.natAbs) ∈ Six → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * m * A + T →
    ¬ Exc57 (gN m x) Q T.natAbs m → Window m ((x : ℤ) ^ 3) := c12_57_holds

end F12S.C57
