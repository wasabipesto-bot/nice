import R12K5aSetup
import R15K5aScal
import R15Defs

/-!
# Round 15, builder 2, leg K5a: the generalised lemmas and core (`R15K5aLem`, helper module of `R15K5aSetup`)

Round 12's `R12K5aLem` and `R12K5aSetup.k5a_core` have the relation `x² = g·y²` and the constants `.08`, `.69`,
`.0071`, `.29` written in. TD §6.1 needs, in the third row, `x² = 9y² = g·(3y²)`: the square step is `Y = w·y²`
(`w = 3` for `d = 3`), not a square. Here:

* `k5a41_sq`: the square digits of an end with `x² = g·Y`, `m = g·N₀`, `N₀ ∤ Y` (model `k5a_sq` with `y²` → `Y`);
* `k5a41_delta0`: `|Δ₀| < A·m²` from the grid with the cube room `c` (model `k5a_delta0` with `.08`, `.69` →
  `c`, `A`);
* `k5a41_room`: the room for the arc (9) from `|Δ₀| < A·m²`, `D₁ ≤ v·m²`, `A + 2v ≤ .9837` and
  `N₀·.0163 − 8 > 4lR` (model `k5a_room` with `.7042` → `.9837`);
* `k5a41_match`: the match for one solution (model `k5a_match` with `y²` → `Y`);
* `k5a41_core`: TD §6.1 for abstract row data with the step `Y` and the parameters `c`, `A`, `v` (model
  `k5a_core`).

The model's `k5a_round`, `k5a_A`, `k5a_arcAB`, `k5a_centre`, `k5a_triP`, `k5a_B2_add`, `k5a_B2_mul`, `k5a_grid`,
`k5a_mod_split`, `k5a_brk` do not involve `y` or these constants and are used as they are. Helpers carry the
prefix `k5a41_`. Part of a Lean check of the assembly of a written proof from named hypotheses, not a Lean
proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R14

/-- the square digits of an end with `x² = g·Y` and `m = g·N₀`, either sign -/
lemma k5a41_sq {m g N₀ x Y : ℕ} (hm : m = g * N₀) (hg : 1 ≤ g) (hN : 1 ≤ N₀) (hx : x ^ 2 = g * Y)
    (hs : ¬ (N₀ : ℤ) ∣ (Y : ℤ)) {ε : ℤ} (hε : ε = 1 ∨ ε = -1) :
    ∃ c₀ ρ σ : ℤ, 0 ≤ ρ ∧ ρ < g ∧ 1 ≤ σ ∧ σ ≤ (N₀ : ℤ) - 1 ∧ ∀ a : ℤ,
      square m x ε a = g * ((c₀ + a * (Y : ℤ)) % N₀) + ρ +
        if σ ≤ (c₀ + a * (Y : ℤ)) % N₀ then 1 else 0 := by
  have hN' : (0 : ℤ) < N₀ := by exact_mod_cast hN
  have hg' : (0 : ℤ) < g := by exact_mod_cast hg
  have hm0 : 0 < m := by rw [hm]; positivity
  have hmZ : (m : ℤ) = g * N₀ := by exact_mod_cast hm
  have hyB := Int.emod_add_mul_ediv ((Y : ℤ)) N₀
  set s : ℤ := (Y : ℤ) % N₀ with hs_def
  set B : ℤ := (Y : ℤ) / N₀ with hB_def
  have hs0 : 0 ≤ s := Int.emod_nonneg _ hN'.ne'
  have hs1 : 1 ≤ s := by
    have : s ≠ 0 := fun h0 => hs (Int.dvd_of_emod_eq_zero h0)
    omega
  have hsN : s < N₀ := Int.emod_lt_of_pos _ hN'
  have hx' : (x : ℤ) ^ 2 = g * (Y : ℤ) := by exact_mod_cast hx
  have hBs : (x : ℤ) ^ 2 = B * (m : ℤ) + g * s := by
    rw [hmZ]; linear_combination hx' - (g : ℤ) * hyB
  have hgs1 : 1 ≤ (g : ℤ) * s := by nlinarith
  have hgsm : (g : ℤ) * s < m := by rw [hmZ]; exact mul_lt_mul_of_pos_left hsN hg'
  -- `a·s` and `a·Y` agree modulo `N₀`
  have hmodN : ∀ c a : ℤ, (c + a * s) % N₀ = (c + a * (Y : ℤ)) % N₀ := by
    intro c a
    have : c + a * (Y : ℤ) = (c + a * s) + N₀ * (a * B) := by
      linear_combination a * hyB.symm
    rw [this, Int.add_mul_emod_self_left]
  rcases hε with rfl | rfl
  · -- high window: `σ = N₀ − s`
    refine ⟨B / g, B % g, N₀ - s, Int.emod_nonneg _ hg'.ne', Int.emod_lt_of_pos _ hg', by omega, by omega,
      fun a => ?_⟩
    rw [e4_sqgen_hi hm0 hBs (by omega) hgsm a]
    have hρ0 : 0 ≤ B % g := Int.emod_nonneg _ hg'.ne'
    have hρg : B % g < g := Int.emod_lt_of_pos _ hg'
    have hB := Int.emod_add_mul_ediv B g
    have e : B + a * (g * s) = B % g + g * (B / g + a * s) := by linear_combination hB.symm
    rw [e, k5a_mod_split hmZ hg' hN' hρ0 hρg, hmodN]
    congr 1
    refine if_congr ⟨fun h => (k5a_brk hg' hρ0 hρg).mp (by rw [hmZ] at h; linarith),
      fun h => by have := (k5a_brk hg' hρ0 hρg).mpr h; rw [hmZ]; linarith⟩ rfl rfl
  · -- low window: `σ = s`
    refine ⟨(-B - 1) / g, (-B - 1) % g, s, Int.emod_nonneg _ hg'.ne', Int.emod_lt_of_pos _ hg', hs1, by omega,
      fun a => ?_⟩
    rw [e4_sqgen_lo hm0 hBs hgs1 hgsm a]
    have hρ0 : 0 ≤ (-B - 1) % g := Int.emod_nonneg _ hg'.ne'
    have hρg : (-B - 1) % g < g := Int.emod_lt_of_pos _ hg'
    have hB := Int.emod_add_mul_ediv (-B - 1) g
    have e : a * (g * s) - B - 1 = (-B - 1) % g + g * ((-B - 1) / g + a * s) := by
      linear_combination hB.symm
    rw [e, k5a_mod_split hmZ hg' hN' hρ0 hρg, hmodN]
    congr 1
    exact if_congr (k5a_brk hg' hρ0 hρg) rfl rfl

/-- `|Δ₀| < A·m²` from the bound of the grid (TD §6.1: `|δ(0)| < A` with the cube room `c`) -/
lemma k5a41_delta0 {m g c q t' K Δ cc cA : ℚ} (hm : 0 < m) (hq : 0 < q) (hg : 0 ≤ g) (hc : 0 ≤ c) (ht : 0 ≤ t')
    (hkk : cc * m ≤ K)
    (hgr : 2 * q * |Δ| ≤ max 0 (m ^ 2 * (g * c) - m * g * c * t' * K) + 2 * (m * g * c * t' * q))
    (sa : max 0 ((g * c / q - cc * (g * c) * t' / q) / 2) + g * c * t' / m < cA) :
    |Δ| < cA * m ^ 2 := by
  generalize hY : (g * c / q - cc * (g * c) * t' / q) / 2 = Y at sa
  have hY2 : 2 * q * m ^ 2 * Y = m ^ 2 * (g * c) - cc * m ^ 2 * (g * c) * t' := by
    rw [← hY]; field_simp <;> ring
  have hmono : m * g * c * t' * (cc * m) ≤ m * g * c * t' * K :=
    mul_le_mul_of_nonneg_left hkk (by positivity)
  have hmax : max 0 (m ^ 2 * (g * c) - m * g * c * t' * K) ≤ 2 * q * m ^ 2 * max 0 Y := by
    rw [mul_max_of_nonneg _ _ (by positivity), mul_zero]
    exact max_le_max le_rfl (by linarith)
  have hsa : 2 * q * m ^ 2 * (max 0 Y + g * c * t' / m) < 2 * q * m ^ 2 * cA :=
    mul_lt_mul_of_pos_left sa (by positivity)
  have he : 2 * q * m ^ 2 * (g * c * t' / m) = 2 * (m * g * c * t' * q) := by
    field_simp <;> ring
  have h3 : 2 * q * |Δ| < 2 * q * (cA * m ^ 2) := by linarith
  exact lt_of_mul_lt_mul_left h3 (by positivity)

/-- the room for the arc (9) (TD §6.1: `δ⁺ − δ⁻ ≤ A + 2v ≤ .9837`, `N₀·.0163 − 8 > 4lR`) -/
lemma k5a41_room {m g N₀ l R : ℕ} {Δ₀ D₁ a₁ a₂ : ℤ} {cA cB : ℚ} (hm : 0 < m) (hg : 1 ≤ g) (hmN : m = g * N₀)
    (ha₁ : a₁ = ((m + 1) * max 0 (D₁ - Δ₀)) / ((m : ℤ) ^ 2 * g) + 1)
    (ha₂ : a₂ = ((m + 1) * max 0 (Δ₀ + D₁)) / ((m : ℤ) ^ 2 * g) + 1)
    (hD₁0 : 0 ≤ D₁) (hD₁b : (D₁ : ℚ) ≤ cB * (m : ℚ) ^ 2)
    (hΔ₀b : |(Δ₀ : ℚ)| < cA * (m : ℚ) ^ 2) (sK : cA + 2 * cB ≤ 9837 / 10000)
    (sc : (N₀ : ℚ) * (163 / 10000) - 8 > 4 * l * R) :
    a₁ + 2 * l * R ≤ N₀ - 1 - a₂ := by
  have hm0 : (0 : ℤ) < m := by exact_mod_cast hm
  have hT0 : (0 : ℤ) < (m : ℤ) ^ 2 * g := by positivity
  have e1 := Int.ediv_mul_le ((m + 1) * max 0 (D₁ - Δ₀)) hT0.ne'
  have e2 := Int.ediv_mul_le ((m + 1) * max 0 (Δ₀ + D₁)) hT0.ne'
  have hsum : max 0 (D₁ - Δ₀) + max 0 (Δ₀ + D₁) ≤ 2 * D₁ + |Δ₀| := by
    rcases le_total 0 Δ₀ with h | h
    · rw [abs_of_nonneg h]
      have : max 0 (D₁ - Δ₀) ≤ D₁ := max_le hD₁0 (by linarith)
      have : max 0 (Δ₀ + D₁) ≤ Δ₀ + D₁ := max_le (by linarith) le_rfl
      linarith
    · rw [abs_of_nonpos h]
      have : max 0 (D₁ - Δ₀) ≤ D₁ - Δ₀ := max_le (by linarith) le_rfl
      have : max 0 (Δ₀ + D₁) ≤ D₁ := max_le hD₁0 (by linarith)
      linarith
  have hmul : ((m : ℤ) + 1) * (max 0 (D₁ - Δ₀) + max 0 (Δ₀ + D₁)) ≤ ((m : ℤ) + 1) * (2 * D₁ + |Δ₀|) :=
    mul_le_mul_of_nonneg_left hsum (by omega)
  have h1 : (a₁ - 1) * ((m : ℤ) ^ 2 * g) + (a₂ - 1) * ((m : ℤ) ^ 2 * g) ≤ ((m : ℤ) + 1) * (2 * D₁ + |Δ₀|) := by
    rw [ha₁, ha₂]; simp only [add_sub_cancel_right]; linarith
  have hq1 : ((a₁ : ℚ) - 1) * ((m : ℚ) ^ 2 * g) + ((a₂ : ℚ) - 1) * ((m : ℚ) ^ 2 * g) ≤
      ((m : ℚ) + 1) * (2 * D₁ + |(Δ₀ : ℚ)|) := by
    have := (Int.cast_le (R := ℚ)).mpr h1
    push_cast at this
    linarith
  have hm' : (0 : ℚ) < m := by exact_mod_cast hm
  have hg' : (1 : ℚ) ≤ g := by exact_mod_cast hg
  have hmq : (m : ℚ) = g * N₀ := by exact_mod_cast hmN
  have hK : (cA + 2 * cB) * (m : ℚ) ^ 2 ≤ 9837 / 10000 * (m : ℚ) ^ 2 :=
    mul_le_mul_of_nonneg_right sK (by positivity)
  have hb1 : ((m : ℚ) + 1) * (2 * D₁ + |(Δ₀ : ℚ)|) < ((m : ℚ) + 1) * (9837 / 10000 * (m : ℚ) ^ 2) :=
    mul_lt_mul_of_pos_left (by linarith) (by linarith)
  have hb2 : (((a₁ : ℚ) - 1) + ((a₂ : ℚ) - 1)) * g * (m : ℚ) ^ 2 <
      (9837 / 10000 * ((m : ℚ) + 1)) * (m : ℚ) ^ 2 := by linarith
  have hb3 := lt_of_mul_lt_mul_right hb2 (by positivity)
  have hb4 : ((((a₁ : ℚ) - 1) + ((a₂ : ℚ) - 1)) - 9837 / 10000 * N₀ - 9837 / 10000) * g < 0 := by
    rw [hmq] at hb3; linarith
  have hb5 : (((a₁ : ℚ) - 1) + ((a₂ : ℚ) - 1)) - 9837 / 10000 * N₀ - 9837 / 10000 < 0 := by
    by_contra hc; push Not at hc
    have := mul_nonneg hc (by linarith : (0 : ℚ) ≤ g)
    linarith
  have hlR : (0 : ℚ) ≤ l * R := by positivity
  have hN0q : (0 : ℚ) ≤ N₀ := by positivity
  have : ((a₁ + 2 * l * R : ℤ) : ℚ) ≤ ((N₀ - 1 - a₂ : ℤ) : ℚ) := by
    push_cast; linarith
  exact_mod_cast this

set_option maxHeartbeats 1000000 in
/-- the match for one solution `(j, h)`: the rounding rule (8) with the lift of the arc (9) (model `k5a_match`
with the step `Y`) -/
lemma k5a41_match {m x Y g c N₀ l P q lam : ℕ} {ε c₀ ρ σ ξ U V cq u₀ z' k₀ C Z H t Δ₀ D₁ a₁ a₂ j h p₀ : ℤ}
    (hm : 0 < m) (hgN : (g : ℤ) * N₀ = m) (hg0 : (0 : ℤ) < g) (hN0 : (0 : ℤ) < N₀) (hNZ : (N₀ : ℤ) = l * P)
    (hρ0 : 0 ≤ ρ) (hρg : ρ < g) (hσ1 : 1 ≤ σ) (hσN : σ ≤ (N₀ : ℤ) - 1)
    (hsq : square m x ε (p₀ + l * h) = g * ((c₀ + (p₀ + l * h) * (Y : ℤ)) % N₀) + ρ +
      if σ ≤ (c₀ + (p₀ + l * h) * (Y : ℤ)) % N₀ then 1 else 0)
    (hx3 : (x : ℤ) ^ 3 = g * c * Z) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hQj : c * Z * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) + c * H * lam * j + C =
      ξ + l * (U * (j * (j - 1) / 2) + V * j + cq))
    (hu₀l : (l : ℤ) * u₀ = c₀ + p₀ * (Y : ℤ) - ξ)
    (hPd1 : (P : ℤ) ∣ U * (j * (j - 1) / 2) + V * j + cq - (u₀ + h * (Y : ℤ)))
    (hPd2 : (P : ℤ) ∣ z' - (u₀ + h * (Y : ℤ)))
    (hw1 : σ + a₁ ≤ ξ + l * z') (hw2 : ξ + l * z' ≤ σ + N₀ - 1 - a₂) (ha₁1 : 1 ≤ a₁) (ha₂1 : 1 ≤ a₂)
    (ha₁ : a₁ = ((m + 1) * max 0 (D₁ - Δ₀)) / ((m : ℤ) ^ 2 * g) + 1)
    (ha₂ : a₂ = ((m + 1) * max 0 (Δ₀ + D₁)) / ((m : ℤ) ^ 2 * g) + 1)
    (hΔb : |(Δ₀ + m * g * c * t * lam * j) - Δ₀| ≤ D₁)
    (hΔ₀ : Δ₀ = m * (g * c * Z) * k₀ + g * c * Z - m ^ 2 * g * C - m ^ 2 * (ρ + 1) + m * g * σ) :
    digit m (phase m x (k₀ + (q : ℤ) * (lam : ℤ) * j) / ((m : ℕ) : ℝ)) = square m x ε (p₀ + (l : ℤ) * h) := by
  have hm0 : (0 : ℤ) < m := by exact_mod_cast hm
  obtain ⟨w, hwd⟩ : ∃ w : ℤ, w = ξ + l * z' := ⟨_, rfl⟩
  rw [← hwd] at hw1 hw2
  obtain ⟨Q, hQdef⟩ : ∃ Q : ℤ, Q = c * Z * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) +
      c * H * lam * j + C := ⟨_, rfl⟩
  have hQw : (N₀ : ℤ) ∣ Q - w := by
    obtain ⟨a1, ha1⟩ := hPd1
    obtain ⟨a2, ha2⟩ := hPd2
    refine ⟨a1 - a2, ?_⟩
    rw [hQdef, hQj, hwd, hNZ]
    linear_combination (l : ℤ) * ha1 - (l : ℤ) * ha2
  have hpw : (N₀ : ℤ) ∣ (c₀ + (p₀ + l * h) * (Y : ℤ)) - w := by
    obtain ⟨a2, ha2⟩ := hPd2
    refine ⟨-a2, ?_⟩
    rw [hwd, hNZ]
    linear_combination -hu₀l - (l : ℤ) * ha2
  obtain ⟨z, hz⟩ : ∃ z : ℤ, z = Q % N₀ := ⟨_, rfl⟩
  have hz0 : 0 ≤ z := by rw [hz]; exact Int.emod_nonneg _ hN0.ne'
  have hzN : z < N₀ := by rw [hz]; exact Int.emod_lt_of_pos _ hN0
  have hpz : (c₀ + (p₀ + l * h) * (Y : ℤ)) % N₀ = z := by
    rw [hz]
    have h1 : (c₀ + (p₀ + l * h) * (Y : ℤ)) ≡ w [ZMOD N₀] := (Int.modEq_iff_dvd.mpr (by
      have := dvd_neg.mpr hpw; rwa [neg_sub] at this))
    have h2 : Q ≡ w [ZMOD N₀] := (Int.modEq_iff_dvd.mpr (by
      have := dvd_neg.mpr hQw; rwa [neg_sub] at this))
    exact h1.trans h2.symm
  have hQz := Int.emod_add_mul_ediv Q N₀
  rw [← hz] at hQz
  -- the lift of `z` is `w`
  have hwlift : w = z + if σ ≤ z then 0 else (N₀ : ℤ) := by
    obtain ⟨b1, hb1⟩ := hQw
    have hwz : w - z = N₀ * (Q / N₀ - b1) := by linarith
    obtain ⟨kk, hkk'⟩ : ∃ kk : ℤ, kk = Q / N₀ - b1 := ⟨_, rfl⟩
    rw [← hkk'] at hwz
    have hk1 : kk ≤ 1 := by
      by_contra hc; push Not at hc
      have : (N₀ : ℤ) * 2 ≤ N₀ * kk := mul_le_mul_of_nonneg_left (by omega) hN0.le
      linarith
    have hk2 : 0 ≤ kk := by
      by_contra hc; push Not at hc
      have : (N₀ : ℤ) * kk ≤ N₀ * (-1) := mul_le_mul_of_nonneg_left (by omega) hN0.le
      linarith
    rcases (show kk = 0 ∨ kk = 1 by omega) with h0 | h1
    · rw [h0, mul_zero] at hwz
      rw [if_pos (by linarith)]; linarith
    · rw [h1, mul_one] at hwz
      rw [if_neg (by linarith)]; linarith
  -- the rounding step
  have hTN : (m : ℤ) ^ 2 * g * N₀ = (m : ℤ) ^ 3 := by rw [mul_assoc, hgN]; ring
  obtain ⟨hlow, hhigh⟩ := k5a_arcAB hm0 (by positivity) hTN hΔb (w := w) (σ := σ)
    (by rw [← ha₁]; linarith) (by rw [← ha₂]; linarith)
  obtain ⟨hA0, hA1⟩ := k5a_A hm0 hgN hg0 hρ0 hρg hσ1 hσN hwlift hlow hhigh
  have hG : (m : ℤ) ^ 3 ∣ (x : ℤ) ^ 3 * F12S.C70.poly m (k₀ + q * lam * j) -
      ((m : ℤ) ^ 2 * (g * z + ρ + 1) - m * g * σ + (Δ₀ + m * g * c * t * lam * j)) := by
    refine ⟨Q / N₀, ?_⟩
    unfold F12S.C70.poly
    rw [hΔ₀, ← hTN]
    linear_combination ((m : ℤ) ^ 2 * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) +
      m * (k₀ + q * lam * j) + 1) * hx3 + (m * g * c * lam * j : ℤ) * hrel - (m : ℤ) ^ 2 * g * hQdef -
      (m : ℤ) ^ 2 * g * hQz
  have hcube := k5a_round hm0 hgN hg0 hz0 hzN hρ0 hρg hG hA0 hA1
  rw [e4_cube_eq hm, hcube, hsq, hpz]

end F12S.R15
