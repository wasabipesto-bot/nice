import R10Defs

/-!
# Round 10, leg L1: X0 `sq_prog` (XII5 Lemma 1 in address form)

`square m x ε a = ⌊(m + 1)·fract(x²(ε + ma)/m²)⌋`. With `y = x²ε/m = k₀ + δ` (`k₀ = ⌊y⌋`), `s = x² mod m`,
`r_a = (k₀ + s·a) mod m`, the fractional part is `(r_a + δ)/m`, so the label is `r_a` or `r_a + 1`, the latter
exactly when `r_a ≥ r* = max 0 ⌈m − δ(m + 1)⌉`. Hence the label is `r* + 1 + ((k₀ − r*) + a·s) mod m` modulo `m + 1`.
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

/-- X0 `sq_prog` (XII5 Lemma 1 in address form): the square labels along the addresses form the progression
`y_a ≡ A₀ + [ℓ + a·s]_m (mod b)`, `s = x² mod m`, for EVERY integer address (the package's `square` is the
digit of the real number `x²(ε + ma)/m²`, so no carry exception arises) -/
theorem sq_prog {m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) {ε : ℤ} (hε : ε = 1 ∨ ε = -1) :
    ∃ A₀ ℓ : ℤ, ∀ a : ℤ, square m x ε a ≡ A₀ + (ℓ + a * ((x ^ 2 % m : ℕ) : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)] := by
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
  have hmz : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
  set y : ℝ := (x : ℝ) ^ 2 * ε * (m : ℝ)⁻¹ with hy
  set k₀ : ℤ := ⌊y⌋ with hk₀
  set δ : ℝ := Int.fract y with hδ
  have hδ0 : 0 ≤ δ := Int.fract_nonneg y
  have hδ1 : δ < 1 := Int.fract_lt_one y
  have hyk : (x : ℝ) ^ 2 * ε * (m : ℝ)⁻¹ = k₀ + δ := (Int.floor_add_fract y).symm
  set rs : ℤ := max 0 ⌈(m : ℝ) - δ * ((m : ℝ) + 1)⌉ with hrs
  have hrs0 : 0 ≤ rs := le_max_left _ _
  have hrsm : rs ≤ m := by
    apply max_le hmz.le
    apply Int.ceil_le.mpr
    push_cast
    nlinarith
  refine ⟨rs + 1, k₀ - rs, fun a => ?_⟩
  set s : ℤ := ((x ^ 2 % m : ℕ) : ℤ) with hs
  set q : ℤ := ((x ^ 2 / m : ℕ) : ℤ) with hq
  have hxq : (x : ℤ) ^ 2 = m * q + s := by
    have h := (Nat.div_add_mod (x ^ 2) m).symm
    rw [hs, hq]
    exact_mod_cast h
  set r : ℤ := (k₀ + s * a) % m with hr
  set n : ℤ := (k₀ + s * a) / m with hn
  have hr0 : 0 ≤ r := Int.emod_nonneg _ (ne_of_gt hmz)
  have hrm : r < m := Int.emod_lt_of_pos _ hmz
  have hkn : k₀ + s * a = m * n + r := by
    rw [hr, hn]
    have h := Int.emod_def (k₀ + s * a) m
    linarith
  have hmi : (m : ℝ) * (m : ℝ)⁻¹ = 1 := mul_inv_cancel₀ hm0.ne'
  have hxq' : (x : ℝ) ^ 2 = m * q + s := by exact_mod_cast hxq
  have hkn' : (k₀ : ℝ) + s * a = m * n + r := by exact_mod_cast hkn
  have hr0' : (0 : ℝ) ≤ r := by exact_mod_cast hr0
  have hrm' : (r : ℝ) + 1 ≤ m := by exact_mod_cast hrm
  -- the label is the floor of `(m + 1)(r + δ)/m`
  have hsq : square m x ε a = ⌊((m : ℝ) + 1) * ((r + δ) / m)⌋ := by
    unfold square digit
    congr 2
    rw [Int.fract_eq_iff]
    refine ⟨div_nonneg (by linarith) hm0.le, ?_, n + q * a, ?_⟩
    · rw [div_lt_one hm0]
      linarith
    · push_cast
      simp only [div_eq_mul_inv]
      linear_combination ((x : ℝ) ^ 2 * a * (m : ℝ)⁻¹) * hmi + (m : ℝ)⁻¹ * hyk +
        ((a : ℝ) * (m : ℝ)⁻¹) * hxq' + (m : ℝ)⁻¹ * hkn' + ((a : ℝ) * q + n) * hmi
  set F : ℝ := ((m : ℝ) + 1) * ((r + δ) / m) with hFdef
  have hF : F * m = ((m : ℝ) + 1) * (r + δ) := by
    rw [hFdef]
    field_simp
  -- the residue of the progression
  have hprog : (k₀ - rs + a * s) = (r - rs) + m * n := by linear_combination hkn
  by_cases hc : rs ≤ r
  · have hceil : (m : ℝ) - δ * ((m : ℝ) + 1) ≤ r := Int.ceil_le.mp (le_trans (le_max_right _ _) hc)
    have hfl : ⌊F⌋ = r + 1 := by
      rw [Int.floor_eq_iff]
      push_cast
      constructor <;> nlinarith
    have hmod : (k₀ - rs + a * s) % (m : ℤ) = r - rs := by
      rw [hprog, Int.add_mul_emod_self_left]
      exact Int.emod_eq_of_lt (by omega) (by omega)
    rw [hsq, hfl, hmod]
    exact Int.modEq_iff_dvd.mpr ⟨0, by ring⟩
  · replace hc := not_le.mp hc
    have hc' : r < ⌈(m : ℝ) - δ * ((m : ℝ) + 1)⌉ := by
      rcases lt_max_iff.mp hc with h | h
      · omega
      · exact h
    have hceil : (r : ℝ) < (m : ℝ) - δ * ((m : ℝ) + 1) := Int.lt_ceil.mp hc'
    have hfl : ⌊F⌋ = r := by
      rw [Int.floor_eq_iff]
      constructor <;> nlinarith
    have hmod : (k₀ - rs + a * s) % (m : ℤ) = r - rs + m := by
      rw [show k₀ - rs + a * s = (r - rs + m) + m * (n - 1) by linear_combination hkn,
        Int.add_mul_emod_self_left]
      exact Int.emod_eq_of_lt (by omega) (by omega)
    rw [hsq, hfl, hmod]
    exact Int.modEq_iff_dvd.mpr ⟨1, by ring⟩

end F12S.R10
