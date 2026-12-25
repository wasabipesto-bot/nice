import R13R1Int

/-!
# Round 13, leg R2: `three_centres` (NB §3, "When d = 1 or 8")

`D = 9`, `m = 36·d·P`, `P = 2^k` (`r1_pow13`). Round 12's `r1_centre` gives a centre `z` of NB (5) in the first
`P` positions after `lo + 9q`; `z + P` and `z + 2P` are centres too (`2tP ≡ 0 mod 4P`). At each centre round 12's
`r1_diff` and `r1_keep` turn "no collision of the pair `±9q`" into: the in-block remainder `u` of the left
position does not stay in its block when moved by `c = b·18dt/m²` (`r2_pair`). The second difference of the three
left phases is `X·P²`, and `9·b·X·P²/m = b·Z·2^(k−2)` (`r2_sec`); `b = m + 1`, `Z` and `2` are prime to three,
so `9(u₀ − 2u₁ + u₂)` is a nonzero integer, while the three remainders lie in one interval of length `|c|` and
`18|c| < 1` (`hsize`): `r2_core`. Helpers carry the prefix `r2_` (round 12's `r2_label`, `r2_centre`, `r2_size`
are other names and are not redefined). Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof
from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- three remainders in `[0, 1)`, each with `u + c ∉ [0, 1)`, and `18|c| < 1`: then `9(u₀ − 2u₁ + u₂)` is not a
nonzero integer -/
theorem r2_core {u0 u1 u2 c : ℝ} (a0 : 0 ≤ u0) (b0 : u0 < 1) (a1 : 0 ≤ u1) (b1 : u1 < 1) (a2 : 0 ≤ u2)
    (b2 : u2 < 1) (hc : -1 < 18 * c ∧ 18 * c < 1)
    (f0 : ¬ (0 ≤ u0 + c ∧ u0 + c < 1)) (f1 : ¬ (0 ≤ u1 + c ∧ u1 + c < 1))
    (f2 : ¬ (0 ≤ u2 + c ∧ u2 + c < 1)) (w : ℤ) (hw : 9 * (u0 - 2 * u1 + u2) = w) (hw0 : w ≠ 0) :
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

/-- one centre: if the pair `z ± qD` does not collide, the left remainder leaves its block when moved by `c` -/
theorem r2_pair {m d D q k : ℕ} (hm0 : (m : ℝ) ≠ 0) {Z H t z h' : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hmP : (m : ℤ) = 4 * d * D * 2 ^ k) (hrel : (q : ℤ) * Z = m * H + t)
    (hz : t * (2 * z - 1) + 2 * (1 * H + (q : ℤ) * 0) = 4 * 2 ^ k * h')
    (hqD : 1 ≤ (q : ℤ) * D)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m ((d : ℤ) * Z) 0 1 c₀ k / m) = digit m (Fq m ((d : ℤ) * Z) 0 1 c₀ k' / m) → k = k')
    (p1 : lo ≤ z - (q : ℤ) * D) (p2 : z + (q : ℤ) * D ≤ hi) :
    ¬ (0 ≤ Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)) + ((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹) ∧ Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)) + ((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹) < 1) := by
  rintro ⟨a, b⟩
  have hy := r1_diff (d := d) (D := D) (W := 0) (η := 1) hm0 c₀ hmP hrel hz 1
  simp only [mul_zero, one_mul] at hy
  have heq := r1_keep m (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m) (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + (q : ℤ) * D) / m)
    (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹) (d * D * H * (2 * z - 1) + h')
    (by rw [hy]; push_cast; ring) a b
  have := hcinj _ _ (by linarith) p2 p1 (by linarith) heq
  linarith

/-- the second difference of three phases at the step `P`, times `9·b/m` -/
theorem r2_sec {m d : ℕ} (Z : ℤ) (c₀ : ℝ) (z s P : ℤ) :
    9 * (((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - s) / m) - 2 * (((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + P - s) / m)) +
      ((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * P - s) / m)) =
    9 * ((m : ℝ) + 1) * ((d : ℝ) * Z * (P : ℝ) ^ 2) / m := by
  simp only [Fq]
  push_cast
  ring

/-- R2 `three_centres` (NB §3, "When d = 1 or 8") -/
theorem three_centres {i m d q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8) (hX : X = (d : ℤ) * Z) (h3 : ¬ (3 : ℤ) ∣ Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 324 * ((m : ℤ) + 1) * d * |t| < (m : ℤ) ^ 2)
    (hroom : 3 * (m / (36 * d)) + 18 * q + 6 ≤ E39 m) : False := by
  subst hX
  obtain ⟨D, hD9⟩ : ∃ D : ℕ, D = 9 := ⟨9, rfl⟩
  have hDd : Dint d = D := by
    rw [hD9]
    rcases hd with rfl | rfl <;> rfl
  have hd1 : 1 ≤ d := by rcases hd with rfl | rfl <;> norm_num
  have hd8 : d ≤ 8 := by rcases hd with rfl | rfl <;> norm_num
  obtain ⟨k, hmk⟩ := r1_pow13 (d := d) (by omega : 5 ≤ i) hm (by omega)
  rw [hDd] at hmk
  have hP : m / (36 * d) = 2 ^ k := by
    rw [hmk, hD9, show 4 * d * 9 * 2 ^ k = 36 * d * 2 ^ k by ring]
    exact Nat.mul_div_cancel_left _ (by omega)
  rw [hP] at hroom
  have hbig : 9 * 2 ^ 21 ≤ m := by
    rw [hm]; exact Nat.mul_le_mul_left 9 (Nat.pow_le_pow_right (by norm_num) hi21)
  have hk2 : 2 ≤ k := by
    by_contra hc
    have h1 : 2 ^ k ≤ 2 ^ 1 := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h2 : m ≤ 4 * 8 * 9 * 2 ^ 1 := by
      rw [hmk, hD9]
      exact Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul_left 4 hd8) le_rfl) h1
    omega
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
  have hmP : (m : ℤ) = 4 * d * D * 2 ^ (j + 2) := by exact_mod_cast hmk
  have hq1 : 1 ≤ q := by
    by_contra hc
    have hq0 : q = 0 := by omega
    subst hq0
    have : t = 4 * (-((d : ℤ) * D * 2 ^ (j + 2) * H)) := by
      rw [hmP] at hrel; push_cast at hrel; linear_combination -hrel
    omega
  have he : H % 2 = 1 := by
    obtain ⟨s, hs⟩ := hH
    omega
  obtain ⟨z, hz1, hz2, h', hh'⟩ := r1_centre (j + 2) ht he (lo + (q : ℤ) * D)
  obtain ⟨t2, ht2⟩ : ∃ t2 : ℤ, t = 2 * t2 := ⟨t / 2, by omega⟩
  have hroomZ : 3 * (2 : ℤ) ^ (j + 2) + 18 * q + 6 ≤ (E39 m : ℤ) := by exact_mod_cast hroom
  have hqD : (q : ℤ) * D = 9 * q := by rw [hD9]; push_cast; ring
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by omega)
  have hP0 : (0 : ℤ) < 2 ^ (j + 2) := by positivity
  have hz0 : t * (2 * z - 1) + 2 * (1 * H + (q : ℤ) * 0) = 4 * 2 ^ (j + 2) * h' := by
    linear_combination hh'
  have hz1' : t * (2 * (z + 2 ^ (j + 2)) - 1) + 2 * (1 * H + (q : ℤ) * 0) =
      4 * 2 ^ (j + 2) * (h' + t2) := by
    linear_combination hh' + (2 * 2 ^ (j + 2)) * ht2
  have hz2' : t * (2 * (z + 2 * 2 ^ (j + 2)) - 1) + 2 * (1 * H + (q : ℤ) * 0) =
      4 * 2 ^ (j + 2) * (h' + 2 * t2) := by
    linear_combination hh' + (4 * 2 ^ (j + 2)) * ht2
  have hqD1 : 1 ≤ (q : ℤ) * D := by rw [hqD]; omega
  have f0 := r2_pair (k := j + 2) hm0.ne' hmP hrel hz0 hqD1 hcinj (by linarith) (by linarith)
  have f1 := r2_pair (k := j + 2) hm0.ne' hmP hrel hz1' hqD1 hcinj (by linarith) (by linarith)
  have f2 := r2_pair (k := j + 2) hm0.ne' hmP hrel hz2' hqD1 hcinj (by linarith) (by linarith)
  -- the size: `18|c| < 1`
  have hDR : (D : ℝ) = 9 := by rw [hD9]; norm_num
  have hsR : 324 * ((m : ℝ) + 1) * d * |(t : ℝ)| < (m : ℝ) ^ 2 := by
    have := (Int.cast_lt (R := ℝ)).mpr hsize
    push_cast at this
    exact this
  have hc : -1 < 18 * (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) ∧ 18 * (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) < 1 := by
    have e : 18 * (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) = 324 * ((m : ℝ) + 1) * d * t / (m : ℝ) ^ 2 := by
      rw [hDR]; field_simp; ring
    have hpos : 0 ≤ 324 * ((m : ℝ) + 1) * d := by positivity
    have k1 : 324 * ((m : ℝ) + 1) * d * t ≤ 324 * ((m : ℝ) + 1) * d * |(t : ℝ)| :=
      mul_le_mul_of_nonneg_left (le_abs_self _) hpos
    have k2 : -(324 * ((m : ℝ) + 1) * d * |(t : ℝ)|) ≤ 324 * ((m : ℝ) + 1) * d * t := by
      have := mul_le_mul_of_nonneg_left (neg_abs_le (t : ℝ)) hpos
      linarith
    have hm2 : (0 : ℝ) < (m : ℝ) ^ 2 := by positivity
    rw [e]
    constructor
    · rw [lt_div_iff₀ hm2]; linarith
    · rw [div_lt_iff₀ hm2]; linarith
  -- the relation: `9(u₀ − 2u₁ + u₂)` is the integer `W`
  have hmR : (m : ℝ) = 36 * d * 2 ^ (j + 2) := by
    rw [hmk, hD9]; push_cast; ring
  have hdR : (d : ℝ) ≠ 0 := by exact_mod_cast (show d ≠ 0 by omega)
  have hval : 9 * ((m : ℝ) + 1) * ((d : ℝ) * Z * (((2 ^ (j + 2) : ℤ)) : ℝ) ^ 2) / m =
      ((m : ℝ) + 1) * Z * 2 ^ j := by
    rw [hmR]; push_cast; field_simp; ring
  have hw : 9 * (Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)) - 2 * Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ (j + 2) - (q : ℤ) * D) / m)) + Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ (j + 2) - (q : ℤ) * D) / m))) = (((((m : ℤ) + 1) * Z * 2 ^ j - 9 * ((m : ℤ) + 1) * (⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m⌋ - 2 * ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ (j + 2) - (q : ℤ) * D) / m⌋ + ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ (j + 2) - (q : ℤ) * D) / m⌋) - 9 * (⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)⌋ - 2 * ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ (j + 2) - (q : ℤ) * D) / m)⌋ + ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ (j + 2) - (q : ℤ) * D) / m)⌋)) : ℤ) : ℝ) := by
    rw [r1_fr, r1_fr, r1_fr]
    have hs2 := (r2_sec (m := m) (d := d) Z c₀ z ((q : ℤ) * D) (2 ^ (j + 2))).trans hval
    push_cast at hs2 ⊢
    linear_combination hs2
  have hw0 : (((m : ℤ) + 1) * Z * 2 ^ j - 9 * ((m : ℤ) + 1) * (⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m⌋ - 2 * ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ (j + 2) - (q : ℤ) * D) / m⌋ + ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ (j + 2) - (q : ℤ) * D) / m⌋) - 9 * (⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)⌋ - 2 * ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ (j + 2) - (q : ℤ) * D) / m)⌋ + ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ (j + 2) - (q : ℤ) * D) / m)⌋)) ≠ 0 := by
    intro h0
    have h3' : (3 : ℤ) ∣ ((m : ℤ) + 1) * Z * 2 ^ j :=
      ⟨3 * ((m : ℤ) + 1) * (⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m⌋ - 2 * ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ (j + 2) - (q : ℤ) * D) / m⌋ + ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ (j + 2) - (q : ℤ) * D) / m⌋) + 3 * (⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)⌋ - 2 * ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ (j + 2) - (q : ℤ) * D) / m)⌋ + ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ (j + 2) - (q : ℤ) * D) / m)⌋), by linear_combination h0⟩
    rcases Int.prime_three.dvd_or_dvd h3' with h | h
    · rcases Int.prime_three.dvd_or_dvd h with h' | h'
      · have hm3 : (3 : ℤ) ∣ (m : ℤ) := ⟨3 * 2 ^ i, by rw [hm]; push_cast; ring⟩
        omega
      · exact h3 h'
    · have := Int.prime_three.dvd_of_dvd_pow h
      omega
  exact r2_core (Int.fract_nonneg _) (Int.fract_lt_one _) (Int.fract_nonneg _) (Int.fract_lt_one _)
    (Int.fract_nonneg _) (Int.fract_lt_one _) hc f0 f1 f2 _ hw hw0

end F12S.R13
