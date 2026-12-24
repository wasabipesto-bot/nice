import R12Defs

/-!
# Round 12, leg L6: R1 `refl_int` (ND §2, the integer test)

The text (`contrib/lumen/nine-dyadic/PROOF.md` §2). `qZ = mH + t` with `q` even, `H` odd, `t ≡ 2 (mod 4)`;
`D = 9` for `d = 1, 8` and `D = 2` for `d = 9`; `M = m/(dD) = 4·2^k`. A centre `z` with
`t(2z − 1) + 2(ηH + qW) ≡ 0 (mod M)` exists in every `M/4` consecutive integers (`r1_centre`). Then
* `F(z + jqD) − F(z − jqD) = m·N + 2ηjDdt/m` (`r1_diff`), so a pair without collision forces the left value's
  in-block remainder `u_j` to within `b·2ηjDdt/m²` of the end of its block (`r1_keep`);
* `2(F(z − qD) − F(z − 2qD)) = m·K + (−3dtqD² + 2ηDdt/m)` (`r1_gap`), so `2(u₁ − u₂) ≡ γ (mod 1)` with
  `4|Δ| ≤ |γ| ≤ 1/2` (`r1_contra`: the two remainders would be too close).
The sizes `7.1·d·|t|·q·D² ≤ m` and `M/4 + 4qD + 6 ≤ E` give the bounds and the room for the four positions.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- `m = 4·d·D·2^k` for the three rows -/
theorem r1_pow {i m d : ℕ} (hi58 : 58 ≤ i) (hm : m = 9 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 9) :
    ∃ k : ℕ, m = 4 * d * Dint d * 2 ^ k := by
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 5 := ⟨i - 5, by omega⟩
  subst hm
  rcases hd with rfl | rfl | rfl
  · exact ⟨j + 3, by rw [show Dint 1 = 9 from rfl]; ring⟩
  · exact ⟨j, by rw [show Dint 8 = 9 from rfl]; ring⟩
  · exact ⟨j + 2, by rw [show Dint 9 = 2 from rfl]; ring⟩

/-- a centre of the congruence (2) in every `2^k` consecutive integers -/
theorem r1_centre (k : ℕ) {t e : ℤ} (ht : t % 4 = 2) (he : e % 2 = 1) (L : ℤ) :
    ∃ z : ℤ, L ≤ z ∧ z ≤ L + 2 ^ k - 1 ∧ (4 * 2 ^ k : ℤ) ∣ t * (2 * z - 1) + 2 * e := by
  obtain ⟨t', ht', ht'o⟩ : ∃ t' : ℤ, t = 2 * t' ∧ t' % 2 = 1 := ⟨t / 2, by omega, by omega⟩
  obtain ⟨g, hg⟩ : ∃ g : ℤ, t' - e = 2 * g := ⟨(t' - e) / 2, by omega⟩
  have hc2 : IsCoprime t' 2 := ⟨1, -(t' / 2), by omega⟩
  have hck : IsCoprime t' ((2 : ℤ) ^ k) := hc2.pow_right
  obtain ⟨A, B, hAB⟩ := hck
  have hP : (0 : ℤ) < 2 ^ k := by positivity
  have hr := Int.emod_def (g * A - L) (2 ^ k)
  have hr0 := Int.emod_nonneg (g * A - L) hP.ne'
  have hr1 := Int.emod_lt_of_pos (g * A - L) hP
  refine ⟨L + (g * A - L) % 2 ^ k, by linarith, by linarith,
    ⟨-g * B - t' * ((g * A - L) / 2 ^ k), ?_⟩⟩
  linear_combination (2 * (L + (g * A - L) % 2 ^ k) - 1) * ht' + 4 * t' * hr + 4 * g * hAB - 2 * hg

/-- if the in-block remainder moved by `b·δ` stays in its block, the label does not change -/
theorem r1_keep (m : ℕ) (y y' δ : ℝ) (N : ℤ) (h : y' = y + N + δ)
    (h0 : 0 ≤ Int.fract (((m : ℝ) + 1) * Int.fract y) + ((m : ℝ) + 1) * δ)
    (h1 : Int.fract (((m : ℝ) + 1) * Int.fract y) + ((m : ℝ) + 1) * δ < 1) :
    digit m y' = digit m y := by
  have hb : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hw0 : 0 ≤ Int.fract y := Int.fract_nonneg y
  have hw1 : Int.fract y < 1 := Int.fract_lt_one y
  have hf : Int.fract (((m : ℝ) + 1) * Int.fract y) =
      ((m : ℝ) + 1) * Int.fract y - ⌊((m : ℝ) + 1) * Int.fract y⌋ := (Int.self_sub_floor _).symm
  rw [hf] at h0 h1
  have hD0n : (0 : ℝ) ≤ ⌊((m : ℝ) + 1) * Int.fract y⌋ := by
    have : 0 ≤ ⌊((m : ℝ) + 1) * Int.fract y⌋ := Int.floor_nonneg.mpr (by positivity)
    exact_mod_cast this
  have hD0m : ((⌊((m : ℝ) + 1) * Int.fract y⌋ : ℤ) : ℝ) + 1 ≤ (m : ℝ) + 1 := by
    have h2 : ⌊((m : ℝ) + 1) * Int.fract y⌋ < (m : ℤ) + 1 := by
      apply Int.floor_lt.mpr
      push_cast
      nlinarith
    have h3 : ⌊((m : ℝ) + 1) * Int.fract y⌋ + 1 ≤ (m : ℤ) + 1 := by omega
    exact_mod_cast h3
  have hlo : 0 ≤ Int.fract y + δ := by
    by_contra hc
    push Not at hc
    have : ((m : ℝ) + 1) * (Int.fract y + δ) < 0 := mul_neg_of_pos_of_neg hb hc
    nlinarith
  have hhi : Int.fract y + δ < 1 := by
    by_contra hc
    push Not at hc
    have : ((m : ℝ) + 1) * 1 ≤ ((m : ℝ) + 1) * (Int.fract y + δ) := mul_le_mul_of_nonneg_left hc hb.le
    nlinarith
  have hfr : Int.fract y' = Int.fract y + δ := by
    rw [Int.fract_eq_iff]
    refine ⟨hlo, hhi, ⌊y⌋ + N, ?_⟩
    rw [h]
    have := Int.self_sub_floor y
    push_cast
    linarith
  unfold Lumen.Address.digit
  rw [hfr, Int.floor_eq_iff]
  constructor <;> nlinarith

/-- the two in-block remainders cannot be both near the block end and `γ` apart modulo `1/2` -/
theorem r1_contra {u₁ u₂ Δ γ : ℝ} (h₁ : 0 ≤ u₁) (h₁' : u₁ < 1) (h₂ : 0 ≤ u₂) (h₂' : u₂ < 1)
    (f₁ : ¬ (0 ≤ u₁ + Δ ∧ u₁ + Δ < 1)) (f₂ : ¬ (0 ≤ u₂ + 2 * Δ ∧ u₂ + 2 * Δ < 1))
    (hγ : 4 * |Δ| ≤ |γ|) (hγ' : |γ| ≤ 1 / 2) (n : ℤ) (hn : 2 * (u₁ - u₂) - γ = n) : False := by
  have hd : -(2 * |Δ|) < u₁ - u₂ ∧ u₁ - u₂ < 2 * |Δ| := by
    rcases lt_trichotomy Δ 0 with hΔ | hΔ | hΔ
    · rw [abs_of_neg hΔ]
      have a1 : u₁ + Δ < 0 := by
        by_contra hc; push Not at hc; exact f₁ ⟨hc, by linarith⟩
      have a2 : u₂ + 2 * Δ < 0 := by
        by_contra hc; push Not at hc; exact f₂ ⟨hc, by linarith⟩
      constructor <;> linarith
    · subst hΔ
      exact absurd ⟨by linarith, by linarith⟩ f₁
    · rw [abs_of_pos hΔ]
      have a1 : 1 ≤ u₁ + Δ := by
        by_contra hc; push Not at hc; exact f₁ ⟨by linarith, hc⟩
      have a2 : 1 ≤ u₂ + 2 * Δ := by
        by_contra hc; push Not at hc; exact f₂ ⟨by linarith, hc⟩
      constructor <;> linarith
  have g1 := le_abs_self γ
  have g2 := neg_abs_le γ
  have hn1 : (n : ℝ) < 1 := by rw [← hn]; linarith
  have hn2 : (-1 : ℝ) < n := by rw [← hn]; linarith
  have hn0 : n = 0 := by
    have a : n < 1 := by exact_mod_cast hn1
    have b : -1 < n := by exact_mod_cast hn2
    omega
  rw [hn0, Int.cast_zero] at hn
  rcases abs_cases γ with ⟨hc, -⟩ | ⟨hc, -⟩ <;> linarith

/-- `F(z + jqD) − F(z − jqD) = m·N + 2ηjDdt/m`, divided by `m` -/
theorem r1_diff {m d D q k : ℕ} (hm : (m : ℝ) ≠ 0) {Z W H t η z h' : ℤ} (c₀ : ℝ)
    (hmP : (m : ℤ) = 4 * d * D * 2 ^ k) (hrel : (q : ℤ) * Z = m * H + t)
    (hz : t * (2 * z - 1) + 2 * (η * H + q * W) = 4 * 2 ^ k * h') (j : ℤ) :
    Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z + j * ((q : ℤ) * D)) / m =
      Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - j * ((q : ℤ) * D)) / m +
        ((j * d * D * H * (2 * z - 1) + j * h' : ℤ) : ℝ) +
        2 * (η : ℝ) * (j : ℝ) * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ * (m : ℝ)⁻¹ := by
  have hrelR : (q : ℝ) * Z = m * H + t := by exact_mod_cast hrel
  have hzR : (t : ℝ) * (2 * z - 1) + 2 * (η * H + q * W) = 4 * 2 ^ k * h' := by exact_mod_cast hz
  have hmR : (m : ℝ) = 4 * d * D * 2 ^ k := by exact_mod_cast hmP
  have hmi : (m : ℝ) * (m : ℝ)⁻¹ = 1 := mul_inv_cancel₀ hm
  have key : Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z + j * ((q : ℤ) * D)) -
      Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - j * ((q : ℤ) * D)) =
      m * ((j * d * D * H * (2 * z - 1) + j * h' : ℤ) : ℝ) +
        2 * (η : ℝ) * (j : ℝ) * (D : ℝ) * (d : ℝ) * (t : ℝ) * (m : ℝ)⁻¹ := by
    simp only [Fq, div_eq_mul_inv]
    push_cast
    linear_combination ((j : ℝ) * d * D * (2 * z - 1 + 2 * η * (m : ℝ)⁻¹)) * hrelR +
      ((j : ℝ) * d * D) * hzR + (2 * (η : ℝ) * j * d * D * H) * hmi + (-((j : ℝ) * h')) * hmR
  simp only [div_eq_mul_inv]
  linear_combination (m : ℝ)⁻¹ * key + ((j * d * D * H * (2 * z - 1) + j * h' : ℤ) : ℝ) * hmi

/-- `2(F(z − qD) − F(z − 2qD)) = m·K + (−3dtqD² + 2ηDdt/m)` -/
theorem r1_gap {m d D q k : ℕ} (hm : (m : ℝ) ≠ 0) {Z W H t η z h' : ℤ} (c₀ : ℝ)
    (hmP : (m : ℤ) = 4 * d * D * 2 ^ k) (hrel : (q : ℤ) * Z = m * H + t)
    (hz : t * (2 * z - 1) + 2 * (η * H + q * W) = 4 * 2 ^ k * h') :
    2 * (Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 1 * ((q : ℤ) * D)) -
      Fq m ((d : ℤ) * Z) ((d : ℤ) * W) η c₀ (z - 2 * ((q : ℤ) * D))) =
      m * ((d * H * D * (2 * z - 3 * (q * D) - 1) + h' : ℤ) : ℝ) -
        3 * (d : ℝ) * t * q * D * D + 2 * (η : ℝ) * D * d * t * (m : ℝ)⁻¹ := by
  have hrelR : (q : ℝ) * Z = m * H + t := by exact_mod_cast hrel
  have hzR : (t : ℝ) * (2 * z - 1) + 2 * (η * H + q * W) = 4 * 2 ^ k * h' := by exact_mod_cast hz
  have hmR : (m : ℝ) = 4 * d * D * 2 ^ k := by exact_mod_cast hmP
  have hmi : (m : ℝ) * (m : ℝ)⁻¹ = 1 := mul_inv_cancel₀ hm
  simp only [Fq, div_eq_mul_inv]
  push_cast
  linear_combination ((d : ℝ) * D * (2 * z - 3 * (q * D) - 1 + 2 * η * (m : ℝ)⁻¹)) * hrelR +
    ((d : ℝ) * D) * hzR + (2 * (η : ℝ) * d * D * H) * hmi + (-(h' : ℝ)) * hmR

/-- the remainder of the block of `(m + 1)·{y}` -/
theorem r1_fr (m : ℕ) (y : ℝ) :
    Int.fract (((m : ℝ) + 1) * Int.fract y) =
      ((m : ℝ) + 1) * (y - ⌊y⌋) - ⌊((m : ℝ) + 1) * Int.fract y⌋ := by
  rw [← Int.self_sub_floor y]
  exact (Int.self_sub_floor _).symm

/-- the scalar facts of the integer test: `4|Δ| ≤ |γ| ≤ 1/2` -/
theorem r1_bounds {m D d q t η : ℝ} (hm10 : 10 ≤ m) (hD : 0 ≤ D) (hd : 0 ≤ d) (hQ : 4 ≤ q * D)
    (hη : η = 1 ∨ η = -1) (hsize : 71 * d * |t| * q * D ^ 2 ≤ 10 * m) :
    4 * |(m + 1) * (2 * η * D * d * t * m⁻¹ * m⁻¹)| ≤
        |-3 * d * t * q * D * D * m⁻¹ + 2 * η * D * d * t * (m + 1) * m⁻¹ * m⁻¹| ∧
      |-3 * d * t * q * D * D * m⁻¹ + 2 * η * D * d * t * (m + 1) * m⁻¹ * m⁻¹| ≤ 1 / 2 := by
  have hm0 : (0 : ℝ) < m := by linarith
  have hmi : m * m⁻¹ = 1 := mul_inv_cancel₀ hm0.ne'
  have hmi0 : (0 : ℝ) < m⁻¹ := inv_pos.2 hm0
  have hmi1 : m⁻¹ ≤ 1 / 10 := by
    have := mul_le_mul_of_nonneg_right hm10 hmi0.le
    linarith
  have he1 : (m + 1) * m⁻¹ = 1 + m⁻¹ := by linear_combination hmi
  have hΔ : (m + 1) * (2 * η * D * d * t * m⁻¹ * m⁻¹) =
      (D * d * t * m⁻¹) * (2 * η * ((m + 1) * m⁻¹)) := by ring
  have hγ : -3 * d * t * q * D * D * m⁻¹ + 2 * η * D * d * t * (m + 1) * m⁻¹ * m⁻¹ =
      (D * d * t * m⁻¹) * (-3 * (q * D) + 2 * η * ((m + 1) * m⁻¹)) := by ring
  have hτ : |D * d * t * m⁻¹| = D * d * |t| * m⁻¹ := by
    rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg hD, abs_of_nonneg hd, abs_of_pos hmi0]
  have hA0 : 0 ≤ D * d * |t| := by positivity
  have hbig : D * d * |t| * (3 * (q * D) + 2 * (1 + m⁻¹)) ≤ m / 2 := by
    have h1 := mul_nonneg hA0 (sub_nonneg.2 hQ)
    have h2 := mul_nonneg hA0 (show (0 : ℝ) ≤ 1 / 10 - m⁻¹ by linarith)
    linarith
  have h3 := mul_le_mul_of_nonneg_right hbig hmi0.le
  have hτ0 : 0 ≤ D * d * |t| * m⁻¹ := by positivity
  have hp : 0 ≤ D * d * |t| * m⁻¹ * (1 + m⁻¹) := by positivity
  rw [hΔ, hγ, abs_mul (D * d * t * m⁻¹), abs_mul (D * d * t * m⁻¹), hτ, he1]
  rcases hη with rfl | rfl
  · rw [abs_of_pos (by linarith : (0 : ℝ) < 2 * 1 * (1 + m⁻¹)),
      abs_of_neg (by linarith : -3 * (q * D) + 2 * 1 * (1 + m⁻¹) < 0)]
    have h4 := mul_le_mul_of_nonneg_left
      (show 8 * (1 + m⁻¹) ≤ -(-3 * (q * D) + 2 * 1 * (1 + m⁻¹)) by linarith) hτ0
    constructor <;> linarith
  · rw [abs_of_neg (by linarith : 2 * -1 * (1 + m⁻¹) < (0 : ℝ)),
      abs_of_neg (by linarith : -3 * (q * D) + 2 * -1 * (1 + m⁻¹) < 0)]
    have h4 := mul_le_mul_of_nonneg_left
      (show 8 * (1 + m⁻¹) ≤ -(-3 * (q * D) + 2 * -1 * (1 + m⁻¹)) by linarith) hτ0
    constructor <;> linarith

/-- R1 `refl_int` (ND §2, integer test): `qZ = mH + t` with `q` even, `H` odd, `t ≡ 2 (mod 4)`,
`7.1·d·|t|·q·D² ≤ m` and `M/4 + 4qD ≤ E − 6` (`M = m/(dD)`) makes a cube digit repeat -/
theorem refl_int {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi58 : 58 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 9) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint d) + 4 * q * Dint d + 6 ≤ E39 m) : False := by
  obtain ⟨W, rfl⟩ := hlin
  subst hX
  obtain ⟨k, hmk⟩ := r1_pow hi58 hm hd
  have hD : Dint d = 2 ∨ Dint d = 9 := by
    rcases hd with rfl | rfl | rfl
    · exact Or.inr rfl
    · exact Or.inr rfl
    · exact Or.inl rfl
  have hd1 : 1 ≤ d := by omega
  obtain ⟨D, hDdef⟩ : ∃ D : ℕ, Dint d = D := ⟨_, rfl⟩
  rw [hDdef] at hsize hroom hmk hD
  have hD2 : 2 ≤ D := by omega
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
  have hroomZ : (2 : ℤ) ^ k + 4 * ((q : ℤ) * D) + 6 ≤ (E39 m : ℤ) := by
    have : ((2 ^ k + 4 * q * D + 6 : ℕ) : ℤ) ≤ (E39 m : ℤ) := by exact_mod_cast hroom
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
    have : 2 ≤ 2 ^ i := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) (show 1 ≤ i by omega))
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

end F12S.R12
