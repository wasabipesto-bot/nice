import R6Trap
import Arc

/-!
# Round 6, leg 3: the progression and the vanishing of the test (group B of `F12S/DESIGN-ROUND6.md` §2.2)

B1 `lemmaH` (XII15 Lemma H, drifting grid, any constant `c₀`), B2 `placement`, B3 `vanish` (PG §1, via
`Lumen.Address.Window.forbidden`). Statements as in the sketch `R6Layer.lean`, same names and types.
-/

namespace F12S.R6

open Real Finset F12S

/-! ## B1 -/

/-- an affine function on `[a, b]` comes within `(|z − φ(mid)| − |κ|(b − a)/2)₊` of any target `z` -/
lemma affine_near {a b : ℝ} (hab : a ≤ b) (c₀ κ z : ℝ) :
    ∃ y, a ≤ y ∧ y ≤ b ∧
      |c₀ + κ * y - z| ≤ max 0 (|z - (c₀ + κ * ((a + b) / 2))| - |κ| * (b - a) / 2) := by
  rcases eq_or_ne κ 0 with hκ | hκ
  · refine ⟨a, le_rfl, hab, ?_⟩
    subst hκ
    simp only [zero_mul, add_zero, abs_zero, zero_div, sub_zero]
    rw [abs_sub_comm]; exact le_max_right _ _
  · set ys := (z - c₀) / κ with hys
    have hz : z = c₀ + κ * ys := by rw [hys]; field_simp; ring
    rcases le_or_gt ys a with h1 | h1
    · refine ⟨a, le_rfl, hab, ?_⟩
      apply le_max_of_le_right
      rw [hz, show c₀ + κ * a - (c₀ + κ * ys) = κ * (a - ys) by ring,
        show c₀ + κ * ys - (c₀ + κ * ((a + b) / 2)) = κ * (ys - (a + b) / 2) by ring, abs_mul, abs_mul,
        abs_of_nonneg (by linarith : 0 ≤ a - ys), abs_of_nonpos (by linarith : ys - (a + b) / 2 ≤ 0)]
      have := abs_nonneg κ
      nlinarith
    · rcases le_or_gt ys b with h2 | h2
      · refine ⟨ys, h1.le, h2, ?_⟩
        rw [hz, show c₀ + κ * ys - (c₀ + κ * ys) = 0 by ring, abs_zero]; exact le_max_left _ _
      · refine ⟨b, hab, le_rfl, ?_⟩
        apply le_max_of_le_right
        rw [hz, show c₀ + κ * b - (c₀ + κ * ys) = κ * (b - ys) by ring,
          show c₀ + κ * ys - (c₀ + κ * ((a + b) / 2)) = κ * (ys - (a + b) / 2) by ring, abs_mul, abs_mul,
          abs_of_nonpos (by linarith : b - ys ≤ 0), abs_of_nonneg (by linarith : 0 ≤ ys - (a + b) / 2)]
        have := abs_nonneg κ
        nlinarith

/-- B1 (XII15 Lemma H, drifting grid) for an arbitrary constant `c₀` (here `c₀ = x³/m² − εx²/m`) -/
theorem lemmaH {g m Q : ℕ} {X A τ : ℤ} (hg : 0 < g) (hm : 0 < m) (hQ : 0 < Q)
    (hrel : (Q : ℤ) * X = (g : ℤ) * m * A + τ) (hco : Int.gcd A Q = 1) (c₀ : ℝ) (k₁ k₂ : ℤ) (hk : k₁ ≤ k₂) :
    ∃ (ks : ℤ) (ts : ℝ), (k₁ : ℝ) - (Q : ℝ) / 2 ≤ ks ∧ (ks : ℝ) ≤ (k₂ : ℝ) + (Q : ℝ) / 2 ∧
      |ts| ≤ (1 / 2) * max 0 ((g : ℝ) / Q - |(τ : ℝ)| * ((k₂ : ℝ) - k₁) / (Q * m)) + |(τ : ℝ)| / (2 * m) ∧
      ∀ v : ℤ, ∃ n : ℤ, (X : ℝ) * ((ks + Q * v : ℤ) : ℝ) / m + c₀ = ts + (τ : ℝ) * v / m + g * n := by
  have hQr : (0 : ℝ) < Q := by exact_mod_cast hQ
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm
  have hgr : (0 : ℝ) < g := by exact_mod_cast hg
  have hkr : (k₁ : ℝ) ≤ k₂ := by exact_mod_cast hk
  have hrelR : (Q : ℝ) * X = g * m * A + τ := by exact_mod_cast hrel
  set δ : ℝ := g / Q with hδ
  have hδ0 : 0 < δ := div_pos hgr hQr
  have hδne : δ ≠ 0 := hδ0.ne'
  have hQne : (Q : ℝ) ≠ 0 := hQr.ne'
  have hmne : (m : ℝ) ≠ 0 := hmr.ne'
  set κ : ℝ := τ / (Q * m) with hκ
  set μ : ℝ := c₀ + κ * ((k₁ + k₂) / 2) with hμ
  set i : ℤ := round (μ / δ) with hi
  obtain ⟨y₀, hy1, hy2, hy⟩ := affine_near hkr c₀ κ (δ * i)
  -- |δ i − μ| ≤ δ/2
  have hround : |δ * i - μ| ≤ δ / 2 := by
    have := abs_sub_round (μ / δ)
    rw [← hi] at this
    rw [show δ * i - μ = -(δ * (μ / δ - i)) by field_simp; ring, abs_neg, abs_mul, abs_of_pos hδ0]
    nlinarith
  -- the class of k
  obtain ⟨a', b', hab⟩ : ∃ a' b' : ℤ, 1 = A * a' + Q * b' := by
    refine ⟨A.gcdA Q, A.gcdB Q, ?_⟩
    have := Int.gcd_eq_gcd_ab A Q
    rw [hco] at this
    exact_mod_cast this
  set k₀ : ℤ := -i * a' with hk₀
  set r : ℤ := round ((y₀ - k₀) / Q) with hr
  set ks : ℤ := k₀ + Q * r with hks
  have hksy : |(ks : ℝ) - y₀| ≤ Q / 2 := by
    have := abs_sub_round ((y₀ - k₀) / Q)
    rw [← hr] at this
    rw [hks, show ((k₀ + Q * r : ℤ) : ℝ) - y₀ = -(Q * ((y₀ - k₀) / Q - r)) by push_cast; field_simp; ring,
      abs_neg, abs_mul, abs_of_pos hQr]
    nlinarith
  have hAks : A * ks = -i + Q * (i * b' + A * r) := by
    rw [hks, hk₀]; linear_combination i * hab
  set ts : ℝ := c₀ + κ * ks - δ * i with hts
  refine ⟨ks, ts, ?_, ?_, ?_, ?_⟩
  · have := (abs_le.mp hksy).1; linarith
  · have := (abs_le.mp hksy).2; linarith
  · -- the size of ts
    have h1 : |ts| ≤ |c₀ + κ * y₀ - δ * i| + |κ| * |(ks : ℝ) - y₀| := by
      rw [hts, show c₀ + κ * ks - δ * i = (c₀ + κ * y₀ - δ * i) + κ * ((ks : ℝ) - y₀) by ring, ← abs_mul]
      exact abs_add_le _ _
    have hκa : |κ| = |(τ : ℝ)| / (Q * m) := by rw [hκ, abs_div, abs_of_pos (mul_pos hQr hmr)]
    have h2 : |κ| * |(ks : ℝ) - y₀| ≤ |(τ : ℝ)| / (2 * m) := by
      rw [hκa]
      calc |(τ : ℝ)| / (Q * m) * |(ks : ℝ) - y₀| ≤ |(τ : ℝ)| / (Q * m) * (Q / 2) :=
            mul_le_mul_of_nonneg_left hksy (by positivity)
        _ = |(τ : ℝ)| / (2 * m) := by field_simp
    have h3 : max 0 (|δ * i - μ| - |κ| * (k₂ - k₁) / 2) ≤
        (1 / 2) * max 0 ((g : ℝ) / Q - |(τ : ℝ)| * ((k₂ : ℝ) - k₁) / (Q * m)) := by
      apply max_le
      · have := le_max_left 0 ((g : ℝ) / Q - |(τ : ℝ)| * ((k₂ : ℝ) - k₁) / (Q * m)); linarith
      · have := le_max_right 0 ((g : ℝ) / Q - |(τ : ℝ)| * ((k₂ : ℝ) - k₁) / (Q * m))
        have e : |κ| * (k₂ - k₁) / 2 = (|(τ : ℝ)| * ((k₂ : ℝ) - k₁) / (Q * m)) / 2 := by
          rw [hκa]; ring
        rw [e]
        linarith
    have hy' : |c₀ + κ * y₀ - δ * i| ≤ max 0 (|δ * i - μ| - |κ| * (k₂ - k₁) / 2) := hy
    linarith
  · intro v
    refine ⟨i * b' + A * r + A * v, ?_⟩
    have hAksR : (A : ℝ) * ks = -i + Q * (i * b' + A * r) := by exact_mod_cast hAks
    have hX : (X : ℝ) = (g * m * A + τ) / Q := by rw [← hrelR]; field_simp
    rw [hts, hκ, hδ, hX]
    push_cast
    field_simp
    linear_combination (g : ℝ) * m * hAksR

/-! ## B2 -/

/-- B2: the trimmed progression stays inside the cube window -/
theorem placement {Q T : ℕ} {lo hi ks : ℤ} (h1 : (lo : ℝ) + Q * T - (Q : ℝ) / 2 ≤ ks)
    (h2 : (ks : ℝ) ≤ (hi : ℝ) - Q * T + (Q : ℝ) / 2) {v : ℤ} (hv : |v| ≤ (T : ℤ) - 1) :
    lo ≤ ks + Q * v ∧ ks + Q * v ≤ hi := by
  have hv' := abs_le.mp hv
  have hvl : -((T : ℝ) - 1) ≤ v := by exact_mod_cast hv'.1
  have hvu : (v : ℝ) ≤ (T : ℝ) - 1 := by exact_mod_cast hv'.2
  have hQ : (0 : ℝ) ≤ Q := Nat.cast_nonneg Q
  have a1 : (lo : ℝ) ≤ ks + Q * v := by nlinarith
  have a2 : (ks : ℝ) + Q * v ≤ hi := by nlinarith
  constructor
  · exact_mod_cast a1
  · exact_mod_cast a2

/-! ## B3 -/

/-- a point within `r ≤ (1 − p − c)/2` of a half-integer is where the cell trapezoid centred at `1/2` vanishes -/
lemma trap_half_zero {p c : ℝ} (hc : 0 < c) {s : ℝ} {i : ℤ} {r : ℝ} (hs : |s - i| ≤ r)
    (hr : 2 * r ≤ 1 - p - c) : trap p c (s - 1 / 2) = 0 := by
  apply trap_eq_zero hc
  set z := round (s - 1 / 2)
  have hq : (1 : ℝ) / 2 ≤ |((i - z : ℤ) : ℝ) - 1 / 2| := by
    rcases le_or_gt 1 (i - z) with hq | hq
    · have : (1 : ℝ) ≤ ((i - z : ℤ) : ℝ) := by exact_mod_cast hq
      rw [abs_of_nonneg (by linarith)]; linarith
    · have : ((i - z : ℤ) : ℝ) ≤ 0 := by exact_mod_cast (by omega : i - z ≤ 0)
      rw [abs_of_nonpos (by linarith)]; linarith
  have e : ((i - z : ℤ) : ℝ) - 1 / 2 = (s - 1 / 2 - z) - (s - i) := by push_cast; ring
  rw [e] at hq
  have := abs_sub (s - 1 / 2 - z) (s - i)
  linarith

/-- B3 (PG §1 "Thus the average vanishes"): at a window position, if the lift `l` is small the product of the
address trapezoid (centred in the address arc) and the cell trapezoid (centred at 1/2) is zero -/
theorem vanish {m x E : ℕ} {ε A lo hi : ℤ} (W : Lumen.Address.Window m x E ε A lo hi) (hm : 0 < m)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ gN m x [ZMOD (m : ℤ)])
    {w h p c : ℝ} (hh : 0 < h) (hc : 0 < c) (harc : w + h < ((E : ℝ) - 5) / Lumen.Address.M m x)
    {k j : ℤ} (hk : lo ≤ k) (hk' : k ≤ hi) {l : ℝ}
    (he : Lumen.Address.phase m x k - ε * (x : ℝ) ^ 2 / m = l + gN m x * (j : ℝ))
    (hl : |l| + 2 / ((m : ℝ) + 1) ≤ 1 - p - c) :
    trap w h (((R * j : ℤ) : ℝ) / Lumen.Address.M m x - ((A : ℝ) + ((E : ℝ) - 5) / 2) / Lumen.Address.M m x) *
      trap p c (Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + l / 2 - 1 / 2) = 0 := by
  set V := ((R * j : ℤ) : ℝ) / Lumen.Address.M m x - ((A : ℝ) + ((E : ℝ) - 5) / 2) / Lumen.Address.M m x
    with hV
  rcases (trap_range w h V).1.lt_or_eq with hpos | hzero
  · have hsup := trap_support hh hpos
    have hMp : (0 : ℝ) < Lumen.Address.M m x := by exact_mod_cast Lumen.Address.M_pos hm x
    have hin : Lumen.Address.Inside (Lumen.Address.M m x) E A (((R * j : ℤ) : ℝ) / Lumen.Address.M m x) := by
      refine ⟨round V, ?_, ?_⟩
      · have h1 := (abs_lt.mp hsup).1
        have e : V = ((R * j : ℤ) : ℝ) / Lumen.Address.M m x -
            ((A : ℝ) / Lumen.Address.M m x + ((E : ℝ) - 5) / Lumen.Address.M m x / 2) := by rw [hV]; ring
        linarith
      · have h1 := (abs_lt.mp hsup).2
        have e : ((A : ℝ) + ((E : ℝ) - 5) / 2) / Lumen.Address.M m x =
            (A : ℝ) / Lumen.Address.M m x + ((E : ℝ) - 5) / Lumen.Address.M m x / 2 := by ring
        have e2 : ((A : ℝ) + E - 5) / Lumen.Address.M m x =
            (A : ℝ) / Lumen.Address.M m x + ((E : ℝ) - 5) / Lumen.Address.M m x := by ring
        have e3 : V = ((R * j : ℤ) : ℝ) / Lumen.Address.M m x -
            ((A : ℝ) / Lumen.Address.M m x + ((E : ℝ) - 5) / Lumen.Address.M m x / 2) := by rw [hV]; ring
        rw [e2]
        linarith
    obtain ⟨i, hi⟩ := Lumen.Address.Window.forbidden W hm hR hk hk' hin l he
    rw [trap_half_zero hc (s := Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) + l / 2) hi
      (by rw [show 2 * (|l| / 2 + 1 / ((m : ℝ) + 1)) = |l| + 2 / ((m : ℝ) + 1) by ring]; exact hl),
      mul_zero]
  · rw [← hzero, zero_mul]

end F12S.R6
