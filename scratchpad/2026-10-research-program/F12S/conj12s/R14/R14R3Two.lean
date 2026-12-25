import R14R2Three
import R13R3Two

/-!
# Round 14, leg R3 (`R14R3Two`): TD §4.2: two centres, TD (6)

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- the first difference of two phases at the distance `P = 2^k`, times `16·b/m`, for `d = 3`, `m = 24·2^k`:
`bZ(2(z − s) + P − 1) + 2Z + 2Z/m` -/
theorem r3_sec14 {m d k : ℕ} (hmR : (m : ℝ) = 24 * 2 ^ k) (hdR : (d : ℝ) = 3) (Z : ℤ) (c₀ : ℝ) (z s : ℤ) :
    16 * (((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - s) / m) - ((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - s) / m)) =
      ((m : ℝ) + 1) * Z * (2 * ((z : ℝ) - s) + 2 ^ k - 1) + 2 * Z + 2 * Z / m := by
  simp only [Fq]
  push_cast
  rw [hdR, hmR]
  field_simp
  ring

/-- R3 `two_centres14` (TD §4.2, "At d = 3", TD (6)): two centres `z`, `z + P` (`P = m/24`) with their pairs
at `±2q` (`D = 2`); without a collision `2Z = mH′ + t′`, `H′` odd, `t′ ≡ 2 (mod 4)`,
`|t′| < 16mε = 192·b·|t|/m`. `hroom` is `2P + 2qD ≤ E − 6` -/
theorem two_centres14 {i m q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i)
    (hX : X = 3 * Z) (hZ : Odd Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hroom : 2 * (m / 24) + 4 * q + 6 ≤ E41 m) :
    ∃ H' t' : ℤ, Odd H' ∧ t' % 4 = 2 ∧ 2 * Z = (m : ℤ) * H' + t' ∧
      (m : ℤ) * |t'| < 192 * ((m : ℤ) + 1) * |t| := by
  obtain ⟨d, hd3⟩ : ∃ d : ℕ, d = 3 := ⟨3, rfl⟩
  obtain ⟨D, hD2⟩ : ∃ D : ℕ, D = 2 := ⟨2, rfl⟩
  have hXd : X = (d : ℤ) * Z := by rw [hX, hd3]; norm_num
  subst hXd
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 4 := ⟨i - 4, by omega⟩
  obtain ⟨k, hk⟩ : ∃ k, k = j + 1 := ⟨_, rfl⟩
  have hmk : m = 4 * d * D * 2 ^ k := by rw [hm, hd3, hD2, hk]; ring
  have hP : m / 24 = 2 ^ k := by
    rw [hmk, hd3, hD2, show 4 * 3 * 2 * 2 ^ k = 24 * 2 ^ k by ring]
    exact Nat.mul_div_cancel_left _ (by norm_num)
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
  have hroomZ : 2 * (2 : ℤ) ^ k + 4 * q + 6 ≤ (E41 m : ℤ) := by exact_mod_cast hroom
  have hqD : (q : ℤ) * D = 2 * q := by rw [hD2]; push_cast; ring
  have hm0 : (0 : ℝ) < m := by
    have : 0 < m := by rw [hm]; positivity
    exact_mod_cast this
  have hP0 : (0 : ℤ) < 2 ^ k := by positivity
  have hz0 : t * (2 * z - 1) + 2 * (1 * H + (q : ℤ) * 0) = 4 * 2 ^ k * h' := by
    linear_combination hh'
  have hz1' : t * (2 * (z + 2 ^ k) - 1) + 2 * (1 * H + (q : ℤ) * 0) = 4 * 2 ^ k * (h' + t2) := by
    linear_combination hh' + (2 * 2 ^ k) * ht2
  have hqD1 : 1 ≤ (q : ℤ) * D := by rw [hqD]; omega
  have f0 := r2_pair (k := k) hm0.ne' hmP hrel hz0 hqD1 hcinj (by linarith) (by linarith)
  have f2 := r2_pair (k := k) hm0.ne' hmP hrel hz1' hqD1 hcinj (by linarith) (by linarith)
  have hδ := r3_core (Int.fract_nonneg _) (Int.fract_lt_one _) (Int.fract_nonneg _) (Int.fract_lt_one _) f0 f2
  -- the relation
  have hdR : (d : ℝ) = 3 := by rw [hd3]; norm_num
  have hDR : (D : ℝ) = 2 := by rw [hD2]; norm_num
  have hmR : (m : ℝ) = 24 * 2 ^ k := by rw [hmk, hd3, hD2]; push_cast; ring
  have hmi : (m : ℝ) * (m : ℝ)⁻¹ = 1 := mul_inv_cancel₀ hm0.ne'
  obtain ⟨O, hO⟩ : ∃ O : ℤ, O = ((m : ℤ) + 1) * Z * (2 * (z - (q : ℤ) * D) + 2 ^ k - 1) - 16 * (((m : ℤ) + 1) * (⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m⌋ - ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m⌋) + (⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m)⌋ - ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)⌋)) := ⟨_, rfl⟩
  have hu16 : 16 * (Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m)) - Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m))) = (O : ℝ) + 2 * Z + 2 * Z / m := by
    rw [hO, r1_fr, r1_fr]
    have hs := r3_sec14 (m := m) (d := d) hmR hdR Z c₀ z ((q : ℤ) * D)
    push_cast at hs ⊢
    linear_combination hs
  have hOodd : O % 2 = 1 := by
    have h1 : Odd ((m : ℤ) + 1) := ⟨12 * 2 ^ k, by rw [hmP, hd3, hD2]; push_cast; ring⟩
    have hke : (2 : ℤ) ^ k = 2 * 2 ^ j := by rw [hk, pow_succ]; ring
    have h2 : Odd (2 * (z - (q : ℤ) * D) + 2 ^ k - 1) := ⟨(z - (q : ℤ) * D) + 2 ^ j - 1, by rw [hke]; ring⟩
    obtain ⟨r, hr⟩ := (h1.mul hZ).mul h2
    rw [hO]
    omega
  obtain ⟨t', ht'⟩ : ∃ t' : ℤ, t' = 2 * Z + m * (O + 2 * Z) := ⟨_, rfl⟩
  have ht'R : ((t' : ℤ) : ℝ) = 16 * m * (Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 ^ k - (q : ℤ) * D) / m)) - Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m))) := by
    rw [ht']
    push_cast
    linear_combination (-(m : ℝ)) * hu16 - 2 * (Z : ℝ) * hmi
  refine ⟨-(O + 2 * Z), t', ?_, ?_, ?_, ?_⟩
  · rw [Int.odd_iff]
    omega
  · have h4 : (m : ℤ) * (O + 2 * Z) = 4 * (6 * 2 ^ k * (O + 2 * Z)) := by
      rw [hmP, hd3, hD2]; push_cast; ring
    obtain ⟨s, hs⟩ := hZ
    omega
  · rw [ht']; ring
  · have hcm : |((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)| * (m : ℝ) ^ 2 = 12 * ((m : ℝ) + 1) * |(t : ℝ)| := by
      have e : (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) * (m : ℝ) ^ 2 = 12 * ((m : ℝ) + 1) * t := by
        rw [hDR, hdR]; field_simp; ring
      rw [show |((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)| * (m : ℝ) ^ 2 = |(((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) * (m : ℝ) ^ 2| by
        rw [abs_mul (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) ((m : ℝ) ^ 2), abs_of_nonneg (sq_nonneg (m : ℝ))], e,
        abs_mul (12 * ((m : ℝ) + 1)) (t : ℝ),
        abs_of_pos (by positivity : (0 : ℝ) < 12 * ((m : ℝ) + 1))]
    have key : (m : ℝ) * |((t' : ℤ) : ℝ)| < 192 * ((m : ℝ) + 1) * |(t : ℝ)| := by
      rw [ht'R, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 16 * m)]
      have := mul_lt_mul_of_pos_left hδ (by positivity : (0 : ℝ) < 16 * m * m)
      nlinarith
    exact_mod_cast key

end F12S.R14
