import R9C6Phase1

/-!
# Round 9, leg L11, part 2: the charge of one line mode (`R9C6Phase2`)

`l11_charge` (TL (8)–(10)): `fejQ ≤ qR/√d + √d/T` for the alias phase of a line mode.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- `m ∣ r(Lx² + n)` for the line `(L, n)` of a unit with `R x² ≡ 1` -/
theorem l11_line_div {m x : ℕ} {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) (L : ℕ) (n : ℤ) :
    (m : ℤ) ∣ (rN m R L n : ℤ) * ((L : ℤ) * (x : ℤ) ^ 2 + n) := by
  have h1 := l11_rN_dvd m R L n
  have h2 : (m : ℤ) ∣ 1 - R * (x : ℤ) ^ 2 := Int.modEq_iff_dvd.mp hR
  have := (h1.mul_right ((x : ℤ) ^ 2)).add (h2.mul_left ((rN m R L n : ℤ) * n))
  convert this using 1; ring

/-- the distance of (9): `m ∣ r·Q ≠ 0` and `r y² N³ < M ≤ m` give `M − r y² N³ ≤ r L³ t²` -/
theorem l11_distZ {m r M L n t y N : ℤ} (hr : 1 ≤ r) (hMm : M ≤ m) (hN : |n| = N)
    (hQ : L ^ 3 * t ^ 2 + n ^ 3 * y ^ 2 ≠ 0) (hdiv : m ∣ r * (L ^ 3 * t ^ 2 + n ^ 3 * y ^ 2))
    (hlt : r * y ^ 2 * N ^ 3 < M) (hL : 0 ≤ L) : M - r * y ^ 2 * N ^ 3 ≤ r * L ^ 3 * t ^ 2 := by
  have hrne : r * (L ^ 3 * t ^ 2 + n ^ 3 * y ^ 2) ≠ 0 := mul_ne_zero (by omega) hQ
  have hge : m ≤ |r * (L ^ 3 * t ^ 2 + n ^ 3 * y ^ 2)| :=
    Int.le_of_dvd (abs_pos.mpr hrne) ((dvd_abs _ _).mpr hdiv)
  have hn3 : n ^ 3 ≤ N ^ 3 := by rw [← hN, ← abs_pow]; exact le_abs_self _
  have hn3' : -(n ^ 3) ≤ N ^ 3 := by rw [← hN, ← abs_pow]; exact neg_le_abs _
  have hry : 0 ≤ r * y ^ 2 := by positivity
  have A1 : r * y ^ 2 * n ^ 3 ≤ r * y ^ 2 * N ^ 3 := mul_le_mul_of_nonneg_left hn3 hry
  have A2 : r * y ^ 2 * (-(n ^ 3)) ≤ r * y ^ 2 * N ^ 3 := mul_le_mul_of_nonneg_left hn3' hry
  have hLt : 0 ≤ r * (L ^ 3 * t ^ 2) := by positivity
  rcases abs_cases (r * (L ^ 3 * t ^ 2 + n ^ 3 * y ^ 2)) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] at hge
  · nlinarith
  · nlinarith

/-- the arithmetic of (10): `(1/√d)·d²/(4T²δ²) ≤ (M/(2T₀))²σ²d² r L³/Δ/√d` from `|t| = σmδ`, `m T₀ ≤ M T`,
`Δ ≤ r L³ t²` -/
theorem l11_arith10 {d σ m T T0 M r L t δ Δ : ℝ} (hd : 0 < d) (hσ : 0 < σ) (hm : 0 < m) (hT : 0 < T)
    (hT0 : 0 < T0) (hr : 0 ≤ r) (hL : 0 ≤ L) (hΔ : 0 < Δ) (ht : t ≠ 0)
    (htabs : |t| = σ * m * δ) (hTM : m * T0 ≤ M * T) (hkey : Δ ≤ r * L ^ 3 * t ^ 2) :
    (1 / √d) * d ^ 2 / (4 * T ^ 2 * δ ^ 2) ≤ (M / (2 * T0)) ^ 2 * σ ^ 2 * d ^ 2 * r * L ^ 3 / Δ / √d := by
  have hsd : 0 < √d := Real.sqrt_pos.mpr hd
  have hM : 0 < M := by
    by_contra h; push_neg at h; nlinarith [mul_pos hm hT0, mul_nonpos_of_nonpos_of_nonneg h hT.le]
  have hmT : m / T ≤ M / T0 := by rw [div_le_div_iff₀ hT hT0]; linarith
  have ht2p : 0 < t ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 ht))
  have ht2 : 1 / t ^ 2 ≤ r * L ^ 3 / Δ := by rw [div_le_div_iff₀ ht2p hΔ]; linarith
  have hδe : δ = |t| / (σ * m) := by rw [htabs]; field_simp
  have e1 : (1 / √d) * d ^ 2 / (4 * T ^ 2 * δ ^ 2) =
      (1 / √d) * ((d ^ 2 * σ ^ 2 / 4) * ((m / T) ^ 2 * (1 / t ^ 2))) := by
    rw [hδe, div_pow, sq_abs]
    field_simp
  have e2 : (M / (2 * T0)) ^ 2 * σ ^ 2 * d ^ 2 * r * L ^ 3 / Δ / √d =
      (1 / √d) * ((d ^ 2 * σ ^ 2 / 4) * ((M / T0) ^ 2 * (r * L ^ 3 / Δ))) := by
    field_simp
    ring
  rw [e1, e2]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact mul_le_mul (pow_le_pow_left₀ (by positivity) hmT 2) ht2 (by positivity) (by positivity)

/-- the casts of the distance to `ℝ` -/
theorem l11_castR {M r s N L t : ℤ} (h : M - r * s ^ 2 * N ^ 3 ≤ r * L ^ 3 * t ^ 2)
    (h2 : 0 < M - r * s ^ 2 * N ^ 3) :
    ((M : ℝ) - r * s ^ 2 * N ^ 3 ≤ r * L ^ 3 * t ^ 2) ∧ (0 < (M : ℝ) - r * s ^ 2 * N ^ 3) :=
  ⟨by exact_mod_cast h, by exact_mod_cast h2⟩

set_option maxHeartbeats 2000000 in
/-- TL (8)–(10) for one alias of a line mode: Lemma C at full cost, else C1 with the distance from (9) -/
theorem l11_charge {m x : ℕ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) (hS : ¬ Small4 m x)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hL2 : L ≤ 2)
    (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hN9 : n.natAbs ≤ 9)
    {d : ℕ} (hd1 : 1 ≤ d) (hdm : d ∣ m) {P : ℤ} (hPd : Int.gcd P d = 1) (k₀ : ℤ) :
    fejQ (Tw m) (((P * (x : ℤ) ^ 3 : ℤ) : ℝ) / d)
        (((P * (x : ℤ) ^ 3 : ℤ) : ℝ) / d * ((k₀ : ℝ) + 1 / (m : ℝ))) ≤
      LayerI.C62.qR L n.natAbs (rN m R L n) P.natAbs d / √(d : ℝ) + √(d : ℝ) / (Tw m) := by
  obtain ⟨hT1, hTM⟩ := l11_T_bounds hm
  have hm0 : 0 < m := by omega
  have hr1 : 1 ≤ rN m R L n := l11_rN_pos hm0 R L n
  set r := rN m R L n with hr
  set T := Tw m with hTdef
  set A : ℤ := P * (x : ℤ) ^ 3 with hAdef
  -- gcd(A, d) = 1
  have hXd : IsCoprime ((x : ℤ) ^ 3) (d : ℤ) := by
    have h : Nat.Coprime (x ^ 3) d := Nat.Coprime.coprime_dvd_right hdm (Nat.Coprime.pow_left 3 hco)
    have h' : IsCoprime ((x ^ 3 : ℕ) : ℤ) (d : ℤ) := Nat.isCoprime_iff_coprime.mpr h
    simpa using h'
  have hPd' : IsCoprime P (d : ℤ) := Int.isCoprime_iff_gcd_eq_one.mpr hPd
  have hA : Int.gcd A d = 1 := Int.isCoprime_iff_gcd_eq_one.mp (hPd'.mul_left hXd)
  have hC := l11_lemmaC hT1 hd1 hA m k₀
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd1
  have hsd : 0 < √(d : ℝ) := Real.sqrt_pos.mpr hdR
  have hTR : (0 : ℝ) < T := by exact_mod_cast hT1
  have hsT : 0 ≤ √(d : ℝ) / T := by positivity
  set F := fejQ T ((A : ℝ) / d) ((A : ℝ) / d * ((k₀ : ℝ) + 1 / (m : ℝ))) with hF
  unfold LayerI.C62.qR
  split_ifs with hfull
  · exact hC
  · simp only [not_or, not_not] at hfull
    obtain ⟨hp0, hex, hlt⟩ := hfull
    have key : ∀ B : ℝ, F ≤ B / √(d : ℝ) → F ≤ min 1 B / √(d : ℝ) + √(d : ℝ) / T := by
      intro B hB
      rcases min_cases (1 : ℝ) B with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h]
      · exact hC
      · linarith
    apply key
    -- notation
    have hP0 : P ≠ 0 := by intro h; apply hp0; simp [h]
    set σ : ℕ := 2 - d % 2 with hσ
    have hσ1 : 1 ≤ σ := by omega
    set N : ℕ := n.natAbs with hN
    set p : ℕ := P.natAbs with hp
    set y : ℤ := (σ : ℤ) * P with hy
    have hyabs : y.natAbs = σ * p := by rw [hy, Int.natAbs_mul, Int.natAbs_natCast]
    have hy0 : y ≠ 0 := by
      rw [hy]; exact mul_ne_zero (by exact_mod_cast (by omega : σ ≠ 0)) hP0
    set η : ℝ := if d % 2 = 0 then 1 / 2 else 0 with hη
    set β : ℝ := (A : ℝ) / d * ((k₀ : ℝ) + 1 / (m : ℝ)) with hβ
    set c : ℤ := round ((d : ℝ) * β + η) with hc
    set δ : ℝ := |(d : ℝ) * β + η - round ((d : ℝ) * β + η)| with hδ
    have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
    have hdβ : (d : ℝ) * β = (A : ℝ) * k₀ + (A : ℝ) / m := by
      rw [hβ]; field_simp
    -- the integer t ≡ yX with |t| = σmδ
    set t : ℤ := if d % 2 = 0 then 2 * A + m - 2 * (c - A * k₀) * m else A - (c - A * k₀) * m with htdef
    have htR : (t : ℝ) = (σ : ℝ) * m * ((d : ℝ) * β + η - c) := by
      by_cases hd2 : d % 2 = 0
      · rw [htdef, hσ, hdβ, hη, if_pos hd2, if_pos hd2, hd2, Nat.sub_zero]
        push_cast; field_simp; ring
      · have hd2' : d % 2 = 1 := by omega
        have e21 : (2 - 1 : ℕ) = 1 := rfl
        rw [htdef, hσ, hdβ, hη, if_neg hd2, if_neg hd2, hd2', e21]
        push_cast; field_simp; ring
    have htabs : |(t : ℝ)| = (σ : ℝ) * m * δ := by
      rw [htR, abs_mul, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ σ),
        abs_of_nonneg hmR.le]
    have ht : t ≡ y * (x : ℤ) ^ 3 [ZMOD (m : ℤ)] := by
      apply Int.modEq_iff_dvd.mpr
      by_cases hd2 : d % 2 = 0
      · rw [htdef, hy, hσ, hAdef, if_pos hd2, hd2, Nat.sub_zero]
        exact ⟨2 * (c - P * (x : ℤ) ^ 3 * k₀) - 1, by push_cast; ring⟩
      · have hd2' : d % 2 = 1 := by omega
        have e21 : (2 - 1 : ℕ) = 1 := rfl
        rw [htdef, hy, hσ, hAdef, if_neg hd2, hd2', e21]
        exact ⟨c - P * (x : ℤ) ^ 3 * k₀, by push_cast; ring⟩
    have hdivL := l11_line_div hR L n
    have hE9 := elim9 hdivL ht
    by_cases hz : (L : ℤ) ^ 3 * t ^ 2 + n ^ 3 * y ^ 2 = 0
    · exfalso
      have := l11_zero_excluded hm hco hS hr1 hL1 hL2 hn hcop hN9 hy0 hdivL ht hz
      rw [hyabs] at this
      exact hex this
    · -- the distance: `r L³ t² ≥ M − r N³ y²`
      have hy2 : y ^ 2 = ((σ * p : ℕ) : ℤ) ^ 2 := by rw [← hyabs, Int.natCast_natAbs, sq_abs]
      have hltZ : (r : ℤ) * y ^ 2 * (N : ℤ) ^ 3 < (LayerI.C62.M : ℤ) := by
        have : (((r * (σ * p) * (σ * p) * N ^ 3 : ℕ) : ℤ)) < (LayerI.C62.M : ℤ) := by exact_mod_cast hlt
        rw [hy2]; push_cast at this ⊢; nlinarith [this]
      have hMm : (LayerI.C62.M : ℤ) ≤ m := by unfold LayerI.C62.M; exact_mod_cast hm
      have hNabs : |n| = (N : ℤ) := by rw [hN, Int.natCast_natAbs]
      have hkeyZ := l11_distZ (by exact_mod_cast hr1) hMm hNabs hz hE9 hltZ (by positivity)
      have hΔZ : 0 < (LayerI.C62.M : ℤ) - r * y ^ 2 * (N : ℤ) ^ 3 := by linarith
      rw [hy2] at hkeyZ hΔZ
      obtain ⟨hkey, hΔ⟩ := l11_castR hkeyZ hΔZ
      simp only [Int.cast_natCast] at hkey hΔ
      have ht0 : (t : ℝ) ≠ 0 := by
        intro h0
        have : (r : ℝ) * (L : ℝ) ^ 3 * (t : ℝ) ^ 2 = 0 := by rw [h0]; ring
        linarith
      have hσR : (0 : ℝ) < σ := by exact_mod_cast hσ1
      have hδpos : 0 < δ := by
        have h1 : 0 < |(t : ℝ)| := abs_pos.mpr ht0
        rw [htabs] at h1
        by_contra h; push_neg at h
        have : (σ : ℝ) * m * δ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) h
        linarith
      have hT0 : (0 : ℝ) < LayerI.C62.T0 := by unfold LayerI.C62.T0 LayerI.C62.M; norm_num
      exact (fej_alias hT1 hd1 hA β hδpos).trans
        (l11_arith10 hdR hσR hmR hTR hT0 (by positivity) (by positivity) hΔ ht0 htabs hTM hkey)

end F12S.R9
