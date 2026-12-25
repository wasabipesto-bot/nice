import R13R2Three

/-!
# Round 13, leg R3: `two_centres` (NB §3, "When d = 9", NB (6))

`d = 9`, `D = 1`, `m = 36·P`, `P = 2^k`. Round 12's `r1_centre` gives a centre `z` of NB (5) in the first `P`
positions after `lo + q`; `z + 2P` is a centre too. Leg R2's `r2_pair` (general in `d`, `D`) at the two centres
turns "no collision" into: both left remainders leave their blocks when moved by `c = b·18t/m²`, so they differ by
less than `|c|` (`r3_core`). With `J = 2P = m/18`: `4·b/m·(F(k + J) − F(k)) = bZ(2k + J − 1) + 2Z + 2Z/m`
(`r3_sec`), so `4(u₂ − u₀) = O + 2Z + 2Z/m` with `O` odd, and `t′ = 4m(u₂ − u₀) = 2Z + m(O + 2Z)`,
`H′ = −(O + 2Z)`. Helpers carry the prefix `r3_`. Part of `F12S/conj12s/`, a Lean check of the assembly of a
written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- two remainders in `[0, 1)`, each with `u + c ∉ [0, 1)`, differ by less than `|c|` -/
theorem r3_core {u0 u2 c : ℝ} (a0 : 0 ≤ u0) (b0 : u0 < 1) (a2 : 0 ≤ u2) (b2 : u2 < 1)
    (f0 : ¬ (0 ≤ u0 + c ∧ u0 + c < 1)) (f2 : ¬ (0 ≤ u2 + c ∧ u2 + c < 1)) : |u2 - u0| < |c| := by
  rcases le_or_gt 0 c with hc0 | hc0
  · have e0 : 1 ≤ u0 + c := by
      by_contra h; exact f0 ⟨by linarith, not_le.mp h⟩
    have e2 : 1 ≤ u2 + c := by
      by_contra h; exact f2 ⟨by linarith, not_le.mp h⟩
    rw [abs_of_nonneg hc0, abs_lt]
    constructor <;> linarith
  · have e0 : u0 + c < 0 := by
      by_contra h; exact f0 ⟨not_lt.mp h, by linarith⟩
    have e2 : u2 + c < 0 := by
      by_contra h; exact f2 ⟨not_lt.mp h, by linarith⟩
    rw [abs_of_neg hc0, abs_lt]
    constructor <;> linarith

/-- the first difference of two phases at the distance `J = 2·2^k`, times `4·b/m`, for `d = 9`, `m = 36·2^k` -/
theorem r3_sec {m d k : ℕ} (hmR : (m : ℝ) = 36 * 2 ^ k) (hdR : (d : ℝ) = 9) (Z : ℤ) (c₀ : ℝ) (z s : ℤ) :
    4 * (((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - s) / m) - ((m : ℝ) + 1) * (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - s) / m)) =
      ((m : ℝ) + 1) * Z * (2 * ((z : ℝ) - s) + 2 * 2 ^ k - 1) + 2 * Z + 2 * Z / m := by
  simp only [Fq]
  push_cast
  rw [hdR, hmR]
  field_simp
  ring

/-- R3 `two_centres` (NB §3, "When d = 9", NB (6)) -/
theorem two_centres {i m q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i)
    (hX : X = 9 * Z) (hZ : Odd Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hroom : 3 * (m / 36) + 2 * q + 6 ≤ E39 m) :
    ∃ H' t' : ℤ, Odd H' ∧ t' % 4 = 2 ∧ 2 * Z = (m : ℤ) * H' + t' ∧
      (m : ℤ) * |t'| < 72 * ((m : ℤ) + 1) * |t| := by
  obtain ⟨d, hd9⟩ : ∃ d : ℕ, d = 9 := ⟨9, rfl⟩
  obtain ⟨D, hD1⟩ : ∃ D : ℕ, D = 1 := ⟨1, rfl⟩
  have hXd : X = (d : ℤ) * Z := by rw [hX, hd9]; norm_num
  subst hXd
  obtain ⟨k, rfl⟩ : ∃ k, i = k + 2 := ⟨i - 2, by omega⟩
  have hmk : m = 4 * d * D * 2 ^ k := by rw [hm, hd9, hD1]; ring
  have hP : m / 36 = 2 ^ k := by
    rw [hm, show 9 * 2 ^ (k + 2) = 36 * 2 ^ k by ring]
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
  have hroomZ : 3 * (2 : ℤ) ^ k + 2 * q + 6 ≤ (E39 m : ℤ) := by exact_mod_cast hroom
  have hqD : (q : ℤ) * D = q := by rw [hD1]; push_cast; ring
  have hm0 : (0 : ℝ) < m := by
    have : 0 < m := by rw [hm]; positivity
    exact_mod_cast this
  have hP0 : (0 : ℤ) < 2 ^ k := by positivity
  have hz0 : t * (2 * z - 1) + 2 * (1 * H + (q : ℤ) * 0) = 4 * 2 ^ k * h' := by
    linear_combination hh'
  have hz2' : t * (2 * (z + 2 * 2 ^ k) - 1) + 2 * (1 * H + (q : ℤ) * 0) = 4 * 2 ^ k * (h' + 2 * t2) := by
    linear_combination hh' + (4 * 2 ^ k) * ht2
  have hqD1 : 1 ≤ (q : ℤ) * D := by rw [hqD]; omega
  have f0 := r2_pair (k := k) hm0.ne' hmP hrel hz0 hqD1 hcinj (by linarith) (by linarith)
  have f2 := r2_pair (k := k) hm0.ne' hmP hrel hz2' hqD1 hcinj (by linarith) (by linarith)
  have hδ := r3_core (Int.fract_nonneg _) (Int.fract_lt_one _) (Int.fract_nonneg _) (Int.fract_lt_one _) f0 f2
  -- the relation
  have hdR : (d : ℝ) = 9 := by rw [hd9]; norm_num
  have hDR : (D : ℝ) = 1 := by rw [hD1]; norm_num
  have hmR : (m : ℝ) = 36 * 2 ^ k := by rw [hm]; push_cast; ring
  have hmi : (m : ℝ) * (m : ℝ)⁻¹ = 1 := mul_inv_cancel₀ hm0.ne'
  obtain ⟨O, hO⟩ : ∃ O : ℤ, O = ((m : ℤ) + 1) * Z * (2 * (z - (q : ℤ) * D) + 2 * 2 ^ k - 1) - 4 * (((m : ℤ) + 1) * (⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m⌋ - ⌊Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m⌋) + (⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m)⌋ - ⌊((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m)⌋)) := ⟨_, rfl⟩
  have hu4 : 4 * (Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m)) - Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m))) = (O : ℝ) + 2 * Z + 2 * Z / m := by
    rw [hO, r1_fr, r1_fr]
    have hs := r3_sec (m := m) (d := d) hmR hdR Z c₀ z ((q : ℤ) * D)
    push_cast at hs ⊢
    linear_combination hs
  have hOodd : O % 2 = 1 := by
    have h1 : Odd ((m : ℤ) + 1) := ⟨18 * 2 ^ k, by rw [hmP, hd9, hD1]; push_cast; ring⟩
    have h2 : Odd (2 * (z - (q : ℤ) * D) + 2 * 2 ^ k - 1) := ⟨(z - (q : ℤ) * D) + 2 ^ k - 1, by ring⟩
    obtain ⟨r, hr⟩ := (h1.mul hZ).mul h2
    rw [hO]
    omega
  obtain ⟨t', ht'⟩ : ∃ t' : ℤ, t' = 2 * Z + m * (O + 2 * Z) := ⟨_, rfl⟩
  have ht'R : ((t' : ℤ) : ℝ) = 4 * m * (Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z + 2 * 2 ^ k - (q : ℤ) * D) / m)) - Int.fract (((m : ℝ) + 1) * Int.fract (Fq m ((d : ℤ) * Z) 0 1 c₀ (z - (q : ℤ) * D) / m))) := by
    rw [ht']
    push_cast
    linear_combination (-(m : ℝ)) * hu4 - 2 * (Z : ℝ) * hmi
  refine ⟨-(O + 2 * Z), t', ?_, ?_, ?_, ?_⟩
  · rw [Int.odd_iff]
    omega
  · have h4 : (m : ℤ) * (O + 2 * Z) = 4 * (9 * 2 ^ k * (O + 2 * Z)) := by
      rw [hmP, hd9, hD1]; push_cast; ring
    obtain ⟨s, hs⟩ := hZ
    omega
  · rw [ht']; ring
  · have hcm : |((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)| * (m : ℝ) ^ 2 = 18 * ((m : ℝ) + 1) * |(t : ℝ)| := by
      have e : (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) * (m : ℝ) ^ 2 = 18 * ((m : ℝ) + 1) * t := by
        rw [hDR, hdR]; field_simp; ring
      rw [show |((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)| * (m : ℝ) ^ 2 = |(((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) * (m : ℝ) ^ 2| by
        rw [abs_mul (((m : ℝ) + 1) * (2 * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹)) ((m : ℝ) ^ 2), abs_of_nonneg (sq_nonneg (m : ℝ))], e,
        abs_mul (18 * ((m : ℝ) + 1)) (t : ℝ),
        abs_of_pos (by positivity : (0 : ℝ) < 18 * ((m : ℝ) + 1))]
    have key : (m : ℝ) * |((t' : ℤ) : ℝ)| < 72 * ((m : ℝ) + 1) * |(t : ℝ)| := by
      rw [ht'R, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 4 * m)]
      have := mul_lt_mul_of_pos_left hδ (by positivity : (0 : ℝ) < 4 * m * m)
      nlinarith
    exact_mod_cast key

end F12S.R13
