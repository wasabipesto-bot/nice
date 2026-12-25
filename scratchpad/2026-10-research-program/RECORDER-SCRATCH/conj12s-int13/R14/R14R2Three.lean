import R14R1Int
import R13R2Three

/-!
# Round 14, leg R2 (`R14R2Three`): TD §4.2: three centres

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- `m = 4·d·D·2^k` (`D = Dint14 d`) and `d·P² = 2^i·2^e` (`P = 2^k`) for the rows `d = 1, 8`, `i ≥ 23`:
`k = i − 4`, `e = i − 8` (`d = 1`); `k = i − 5`, `e = i − 7` (`d = 8`) -/
theorem r2_pow14 {i m d : ℕ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8) :
    ∃ k e : ℕ, m = 4 * d * Dint14 d * 2 ^ k ∧ d * (2 ^ k) ^ 2 = 2 ^ i * 2 ^ e := by
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 10 := ⟨i - 10, by omega⟩
  subst hm
  rcases hd with rfl | rfl
  · exact ⟨j + 6, j + 2, by rw [show Dint14 1 = 12 from rfl]; ring, by ring⟩
  · exact ⟨j + 5, j + 3, by rw [show Dint14 8 = 3 from rfl]; ring, by ring⟩

/-- three remainders in `[0, 1)`, each with `u + c ∉ [0, 1)`, and `6|c| < 1`: then `3(u₀ − 2u₁ + u₂)` is not a
nonzero integer -/
theorem r2_core14 {u0 u1 u2 c : ℝ} (a0 : 0 ≤ u0) (b0 : u0 < 1) (a1 : 0 ≤ u1) (b1 : u1 < 1) (a2 : 0 ≤ u2)
    (b2 : u2 < 1) (hc : -1 < 6 * c ∧ 6 * c < 1)
    (f0 : ¬ (0 ≤ u0 + c ∧ u0 + c < 1)) (f1 : ¬ (0 ≤ u1 + c ∧ u1 + c < 1))
    (f2 : ¬ (0 ≤ u2 + c ∧ u2 + c < 1)) (w : ℤ) (hw : 3 * (u0 - 2 * u1 + u2) = w) (hw0 : w ≠ 0) :
    False := by
  have key : -1 < (w : ℝ) ∧ (w : ℝ) < 1 := by
    rcases le_or_gt 0 c with hc0 | hc0
    · have e0 : 1 ≤ u0 + c := by
        by_contra h; exact f0 ⟨by linarith, not_le.mp h⟩
      have e1 : 1 ≤ u1 + c := by
        by_contra h; exact f1 ⟨by linarith, not_le.mp h⟩
      have e2 : 1 ≤ u2 + c := by
        by_contra h; exact f2 ⟨by linarith, not_le.mp h⟩
      constructor <;> linarith
    · have e0 : u0 + c < 0 := by
        by_contra h; exact f0 ⟨not_lt.mp h, by linarith⟩
      have e1 : u1 + c < 0 := by
        by_contra h; exact f1 ⟨not_lt.mp h, by linarith⟩
      have e2 : u2 + c < 0 := by
        by_contra h; exact f2 ⟨not_lt.mp h, by linarith⟩
      constructor <;> linarith
  have k1 : -1 < w := by exact_mod_cast key.1
  have k2 : w < 1 := by exact_mod_cast key.2
  omega

/-- the second difference of three phases at the step `P`, times `3·b/m` -/
theorem r2_sec14 {m d : ℕ} (Z : ℤ) (c₀ : ℝ) (z s P : ℤ) :
    3 * (((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - s) / m) - 2 * (((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + P - s) / m)) +
      ((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * P - s) / m)) =
    3 * ((m : ℝ) + 1) * ((d : ℝ) * Z * (P : ℝ) ^ 2) / m := by
  simp only [Fq]
  push_cast
  ring

/-- R2 `three_centres14` (TD §4.2, "At d = 1, 8"): three centres `z`, `z + P`, `z + 2P` (`P = m/(4dD)`) with
their pairs at `±qD`; without a collision the second difference of the three left phases is within `2ε` of an
integer, `ε = 2·b·d·D·|t|/m²`, while `X·P²/m = Z·m/(16dD²)` has exact denominator three. `hsize` is `2ε < 1/3`;
`hroom` is `3P + 2qD ≤ E − 6` -/
theorem three_centres14 {i m d q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi23 : 23 ≤ i)
    (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8) (hX : X = (d : ℤ) * Z) (h3 : ¬ (3 : ℤ) ∣ Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 12 * ((m : ℤ) + 1) * d * Dint14 d * |t| < (m : ℤ) ^ 2)
    (hroom : 3 * (m / (4 * d * Dint14 d)) + 2 * q * Dint14 d + 6 ≤ E41 m) : False := by
  subst hX
  obtain ⟨k, e, hmk, hde⟩ := r2_pow14 hi23 hm hd
  obtain ⟨D, hDdef⟩ : ∃ D : ℕ, Dint14 d = D := ⟨_, rfl⟩
  rw [hDdef] at hsize hroom hmk
  have hd1 : 1 ≤ d := by rcases hd with rfl | rfl <;> norm_num
  have hD1 : 1 ≤ D := by rw [← hDdef]; rcases hd with rfl | rfl <;> decide
  have hP : m / (4 * d * D) = 2 ^ k := by
    rw [hmk]; exact Nat.mul_div_cancel_left _ (Nat.mul_pos (Nat.mul_pos (by norm_num) (by omega)) (by omega))
  rw [hP] at hroom
  have hmP : (m : ℤ) = 4 * d * D * 2 ^ k := by exact_mod_cast hmk
  have hq1 : 1 ≤ q := by
    by_contra hc
    have hq0 : q = 0 := by omega
    subst hq0
    have : t = 4 * (-((d : ℤ) * D * 2 ^ k * H)) := by
      rw [hmP] at hrel; push_cast at hrel; linear_combination -hrel
    omega
  have he : H % 2 = 1 := by
    obtain ⟨s, hs⟩ := hH
    omega
  obtain ⟨z, hz1, hz2, h', hh'⟩ := r1_centre k ht he (lo + (q : ℤ) * D)
  obtain ⟨t2, ht2⟩ : ∃ t2 : ℤ, t = 2 * t2 := ⟨t / 2, by omega⟩
  have hroomZ : 3 * (2 : ℤ) ^ k + 2 * ((q : ℤ) * D) + 6 ≤ (E41 m : ℤ) := by
    have : ((3 * 2 ^ k + 2 * q * D + 6 : ℕ) : ℤ) ≤ (E41 m : ℤ) := by exact_mod_cast hroom
    push_cast at this; linarith
  have hqD1 : 1 ≤ (q : ℤ) * D := by
    have := Nat.mul_le_mul hq1 hD1
    exact_mod_cast this
  have hm0 : (0 : ℝ) < m := by
    have : 0 < m := by rw [hm]; positivity
    exact_mod_cast this
  have hP0 : (0 : ℤ) < 2 ^ k := by positivity
  have hz0 : t * (2 * z - 1) + 2 * (1 * H + (q : ℤ) * 0) = 4 * 2 ^ k * h' := by
    linear_combination hh'
  have hz1' : t * (2 * (z + 2 ^ k) - 1) + 2 * (1 * H + (q : ℤ) * 0) =
      4 * 2 ^ k * (h' + t2) := by
    linear_combination hh' + (2 * 2 ^ k) * ht2
  have hz2' : t * (2 * (z + 2 * 2 ^ k) - 1) + 2 * (1 * H + (q : ℤ) * 0) =
      4 * 2 ^ k * (h' + 2 * t2) := by
    linear_combination hh' + (4 * 2 ^ k) * ht2
  have f0 := r2_pair (k := k) hm0.ne' hmP hrel hz0 hqD1 hcinj (by linarith) (by linarith)
  have f1 := r2_pair (k := k) hm0.ne' hmP hrel hz1' hqD1 hcinj (by linarith) (by linarith)
  have f2 := r2_pair (k := k) hm0.ne' hmP hrel hz2' hqD1 hcinj (by linarith) (by linarith)
  -- the size: `6|c| < 1`
  have hsR : 12 * ((m : ℝ) + 1) * d * D * |(t : ℝ)| < (m : ℝ) ^ 2 := by
    have := (Int.cast_lt (R := ℝ)).mpr hsize
    push_cast at this
    exact this
  have hc : -1 < 6 * (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) ∧ 6 * (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) < 1 := by
    have ee : 6 * (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) = 12 * ((m : ℝ) + 1) * d * D * t / (m : ℝ) ^ 2 := by
      field_simp; ring
    have hpos : 0 ≤ 12 * ((m : ℝ) + 1) * d * D := by positivity
    have k1 : 12 * ((m : ℝ) + 1) * d * D * t ≤ 12 * ((m : ℝ) + 1) * d * D * |(t : ℝ)| :=
      mul_le_mul_of_nonneg_left (le_abs_self _) hpos
    have k2 : -(12 * ((m : ℝ) + 1) * d * D * |(t : ℝ)|) ≤ 12 * ((m : ℝ) + 1) * d * D * t := by
      have := mul_le_mul_of_nonneg_left (neg_abs_le (t : ℝ)) hpos
      linarith
    have hm2 : (0 : ℝ) < (m : ℝ) ^ 2 := by positivity
    rw [ee]
    constructor
    · rw [lt_div_iff₀ hm2]; linarith
    · rw [div_lt_iff₀ hm2]; linarith
  -- the identity of R2: `3·b·X·P²/m = b·Z·2^e`, the denominator three
  have hmR : (m : ℝ) = 3 * 2 ^ i := by rw [hm]; push_cast; ring
  have hdeR : (d : ℝ) * ((2 : ℝ) ^ k) ^ 2 = 2 ^ i * 2 ^ e := by exact_mod_cast hde
  have hval : 3 * ((m : ℝ) + 1) * ((d : ℝ) * Z * (((2 ^ k : ℤ)) : ℝ) ^ 2) / m =
      ((m : ℝ) + 1) * Z * 2 ^ e := by
    rw [div_eq_iff hm0.ne']
    push_cast
    linear_combination (3 * ((m : ℝ) + 1) * (Z : ℝ)) * hdeR - (((m : ℝ) + 1) * (Z : ℝ) * 2 ^ e) * hmR
  have hw : 3 * (Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)) - 2 * Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m)) + Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m))) = (((((m : ℤ) + 1) * Z * 2 ^ e - 3 * ((m : ℤ) + 1) * (⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m⌋ - 2 * ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m⌋ + ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m⌋) - 3 * (⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)⌋ - 2 * ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m)⌋ + ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m)⌋)) : ℤ) : ℝ) := by
    rw [r1_fr, r1_fr, r1_fr]
    have hs2 := (r2_sec14 (m := m) (d := d) Z c₀ z ((q : ℤ) * D) (2 ^ k)).trans hval
    push_cast at hs2 ⊢
    linear_combination hs2
  have hw0 : (((m : ℤ) + 1) * Z * 2 ^ e - 3 * ((m : ℤ) + 1) * (⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m⌋ - 2 * ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m⌋ + ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m⌋) - 3 * (⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)⌋ - 2 * ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m)⌋ + ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m)⌋)) ≠ 0 := by
    intro h0
    have h3' : (3 : ℤ) ∣ ((m : ℤ) + 1) * Z * 2 ^ e :=
      ⟨((m : ℤ) + 1) * (⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m⌋ - 2 * ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m⌋ + ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m⌋) + (⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)⌋ - 2 * ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m)⌋ + ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m)⌋), by linear_combination h0⟩
    rcases Int.prime_three.dvd_or_dvd h3' with h | h
    · rcases Int.prime_three.dvd_or_dvd h with h' | h'
      · have hm3 : (3 : ℤ) ∣ (m : ℤ) := ⟨2 ^ i, by rw [hm]; push_cast; ring⟩
        omega
      · exact h3 h'
    · have := Int.prime_three.dvd_of_dvd_pow h
      omega
  exact r2_core14 (Int.fract_nonneg _) (Int.fract_lt_one _) (Int.fract_nonneg _) (Int.fract_lt_one _)
    (Int.fract_nonneg _) (Int.fract_lt_one _) hc f0 f1 f2 _ hw hw0

end F12S.R14
