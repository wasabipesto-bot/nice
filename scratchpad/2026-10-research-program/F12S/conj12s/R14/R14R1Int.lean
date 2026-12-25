import R12R1Int
import R14Defs

/-!
# Round 14, leg R1 (`R14R1Int`): TD §2: the integer reflection test

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- `m = 4·d·D·2^k` for the three rows of round 14 (`D = Dint14 d`), under `5 ≤ i` -/
theorem r1_pow14 {i m d : ℕ} (hi5 : 5 ≤ i) (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 3) :
    ∃ k : ℕ, m = 4 * d * Dint14 d * 2 ^ k := by
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 5 := ⟨i - 5, by omega⟩
  subst hm
  rcases hd with rfl | rfl | rfl
  · exact ⟨j + 1, by rw [show Dint14 1 = 12 from rfl]; ring⟩
  · exact ⟨j, by rw [show Dint14 8 = 3 from rfl]; ring⟩
  · exact ⟨j + 2, by rw [show Dint14 3 = 2 from rfl]; ring⟩

/-- R1 `refl_int41` (TD §2, the integer test): round 12's `refl_int` for `m = 3·2^i` with `D = 12, 3, 2`
(`m = 4·d·D·2^k` with `k = i − 4, i − 5, i − 3`; its proof uses the exponent only through this and `m ≥ 10`).
Stated for every `i ≥ 5`, any linear coefficient `c₁` with `d | c₁` and `η = ±1`: round 15 uses it too.
`hsize` is `7.1·d·|t|·q·D² ≤ m`, `hroom` is `M/4 + 4qD ≤ E − 6` -/
theorem refl_int41 {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi5 : 5 ≤ i) (hm : m = 3 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 3) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint14 d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint14 d) + 4 * q * Dint14 d + 6 ≤ E41 m) : False := by
  obtain ⟨W, rfl⟩ := hlin
  subst hX
  obtain ⟨k, hmk⟩ := r1_pow14 hi5 hm hd
  have hD : 2 ≤ Dint14 d := by
    rcases hd with rfl | rfl | rfl <;> decide
  have hd1 : 1 ≤ d := by omega
  obtain ⟨D, hDdef⟩ : ∃ D : ℕ, Dint14 d = D := ⟨_, rfl⟩
  rw [hDdef] at hsize hroom hmk hD
  have hD2 : 2 ≤ D := hD
  have hP4 : m / (4 * d * D) = 2 ^ k := by
    rw [hmk]; exact Nat.mul_div_cancel_left _ (Nat.mul_pos (Nat.mul_pos (by norm_num) (by omega)) (by omega))
  rw [hP4] at hroom
  have hmP : (m : ℤ) = 4 * d * D * 2 ^ k := by exact_mod_cast hmk
  -- `q ≥ 2`
  have hq1 : 1 ≤ q := by
    by_contra hc
    have hq0 : q = 0 := by omega
    subst hq0
    have : t = 4 * (-((d : ℤ) * D * 2 ^ k * H)) := by
      rw [hmP] at hrel; push_cast at hrel; linear_combination -hrel
    omega
  have hq2 : 2 ≤ q := by
    obtain ⟨r, hr⟩ := hq
    omega
  have hQ4 : (4 : ℤ) ≤ (q : ℤ) * D := by
    have := Nat.mul_le_mul hq2 hD2
    exact_mod_cast this
  -- the centre
  have he : (η * H + (q : ℤ) * W) % 2 = 1 := by
    obtain ⟨r, hr⟩ := hq
    have hqW : (q : ℤ) * W = 2 * ((r : ℤ) * W) := by rw [hr]; push_cast; ring
    rw [hqW]
    generalize (r : ℤ) * W = V
    obtain ⟨s, hs⟩ := hH
    rcases hη with rfl | rfl <;> omega
  obtain ⟨z, hz1, hz2, h', hh'⟩ := r1_centre k ht he (lo + 2 * ((q : ℤ) * D))
  have hroomZ : (2 : ℤ) ^ k + 4 * ((q : ℤ) * D) + 6 ≤ (E41 m : ℤ) := by
    have : ((2 ^ k + 4 * q * D + 6 : ℕ) : ℤ) ≤ (E41 m : ℤ) := by exact_mod_cast hroom
    push_cast at this; linarith
  -- the four positions
  have p1 : lo ≤ z - 2 * ((q : ℤ) * D) := by linarith
  have p2 : z + 2 * ((q : ℤ) * D) ≤ hi := by linarith
  have hne : ∀ j : ℤ, (j = 1 ∨ j = 2) →
      digit m (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z + j * ((q : ℤ) * D)) / m) ≠
        digit m (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - j * ((q : ℤ) * D)) / m) := by
    intro j hj heq
    have := hcinj _ _ (by rcases hj with rfl | rfl <;> linarith) (by rcases hj with rfl | rfl <;> linarith)
      (by rcases hj with rfl | rfl <;> linarith) (by rcases hj with rfl | rfl <;> linarith) heq
    rcases hj with rfl | rfl <;> linarith
  -- the reals
  have hm10 : 10 ≤ m := by
    have : 4 ≤ 2 ^ i := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) (show 2 ≤ i by omega))
    rw [hm]; linarith
  have hm10R : (10 : ℝ) ≤ m := by exact_mod_cast hm10
  have hm0 : (m : ℝ) ≠ 0 := (show (0 : ℝ) < m by linarith).ne'
  have hmi : (m : ℝ) * (m : ℝ)⁻¹ = 1 := mul_inv_cancel₀ hm0
  have hy1 := r1_diff (d := d) (D := D) (W := W) (η := η) hm0 c₀ hmP hrel hh' 1
  have hy2 := r1_diff (d := d) (D := D) (W := W) (η := η) hm0 c₀ hmP hrel hh' 2
  have hgap := r1_gap (d := d) (D := D) (W := W) (η := η) hm0 c₀ hmP hrel hh'
  push_cast at hgap
  have f₁ : ¬ (0 ≤ Int.fract (((m : ℝ) + 1) *
        Int.fract (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 1 * ((q : ℤ) * D)) / m)) +
        ((m : ℝ) + 1) * (2 * (η : ℝ) * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹) ∧
      Int.fract (((m : ℝ) + 1) *
        Int.fract (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 1 * ((q : ℤ) * D)) / m)) +
        ((m : ℝ) + 1) * (2 * (η : ℝ) * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹) < 1) := by
    rintro ⟨a, b⟩
    exact hne 1 (Or.inl rfl) (r1_keep m _ _ _ (1 * d * D * H * (2 * z - 1) + 1 * h')
      (by rw [hy1]; push_cast; ring) a b)
  have f₂ : ¬ (0 ≤ Int.fract (((m : ℝ) + 1) *
        Int.fract (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 2 * ((q : ℤ) * D)) / m)) +
        2 * (((m : ℝ) + 1) * (2 * (η : ℝ) * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) ∧
      Int.fract (((m : ℝ) + 1) *
        Int.fract (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 2 * ((q : ℤ) * D)) / m)) +
        2 * (((m : ℝ) + 1) * (2 * (η : ℝ) * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) < 1) := by
    rintro ⟨a, b⟩
    rw [show ∀ u : ℝ, 2 * (u * (2 * (η : ℝ) * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) =
      u * (2 * (2 * (η : ℝ) * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) from
        fun u => by ring] at a b
    exact hne 2 (Or.inr rfl) (r1_keep m _ _ _ (2 * d * D * H * (2 * z - 1) + 2 * h')
      (by rw [hy2]; push_cast; ring) a b)
  have hn : 2 * (Int.fract (((m : ℝ) + 1) *
        Int.fract (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 1 * ((q : ℤ) * D)) / m)) -
      Int.fract (((m : ℝ) + 1) *
        Int.fract (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 2 * ((q : ℤ) * D)) / m))) -
      (-3 * (d : ℝ) * (t : ℝ) * (q : ℝ) * (D : ℝ) * (D : ℝ) * (m : ℝ)⁻¹ +
        2 * (η : ℝ) * (D : ℝ) * (d : ℝ) * (t : ℝ) * ((m : ℝ) + 1) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹) =
      (((m + 1 : ℤ) * (d * H * D * (2 * z - 3 * (q * D) - 1) + h') - 3 * d * t * q * D * D -
        2 * (m + 1 : ℤ) * (⌊Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 1 * ((q : ℤ) * D)) / m⌋ -
          ⌊Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 2 * ((q : ℤ) * D)) / m⌋) -
        2 * (⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 1 * ((q : ℤ) * D)) / m)⌋ -
          ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 2 * ((q : ℤ) * D)) / m)⌋)
        : ℤ) : ℝ) := by
    rw [r1_fr, r1_fr]
    generalize Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 1 * ((q : ℤ) * D)) = F₁ at hgap ⊢
    generalize Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 2 * ((q : ℤ) * D)) = F₂ at hgap ⊢
    push_cast
    simp only [div_eq_mul_inv]
    linear_combination ((m : ℝ) + 1) * (m : ℝ)⁻¹ * hgap +
      (((m : ℝ) + 1) * ((d : ℝ) * H * D * (2 * z - 3 * (q * D) - 1) + h') - 3 * (d : ℝ) * t * q * D * D) * hmi
  have hηR : (η : ℝ) = 1 ∨ (η : ℝ) = -1 := by
    rcases hη with h | h
    · left; rw [h]; norm_num
    · right; rw [h]; norm_num
  have hQR : (4 : ℝ) ≤ (q : ℝ) * D := by exact_mod_cast hQ4
  have hsizeR : 71 * (d : ℝ) * |(t : ℝ)| * q * (D : ℝ) ^ 2 ≤ 10 * (m : ℝ) := by
    have h2 : ((71 * (d : ℤ) * |t| * q * (D : ℤ) ^ 2 : ℤ) : ℝ) ≤ ((10 * (m : ℤ) : ℤ) : ℝ) :=
      Int.cast_le.mpr hsize
    push_cast at h2
    linarith
  obtain ⟨hb1, hb2⟩ := r1_bounds (m := (m : ℝ)) (D := (D : ℝ)) (d := (d : ℝ)) (q := (q : ℝ)) (t := (t : ℝ))
    (η := (η : ℝ)) hm10R (Nat.cast_nonneg _) (Nat.cast_nonneg _) hQR hηR hsizeR
  exact r1_contra (Int.fract_nonneg _) (Int.fract_lt_one _) (Int.fract_nonneg _) (Int.fract_lt_one _)
    f₁ f₂ hb1 hb2 _ hn

end F12S.R14
