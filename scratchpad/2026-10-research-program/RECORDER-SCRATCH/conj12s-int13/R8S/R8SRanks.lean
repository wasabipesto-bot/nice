import R8STest

/-!
# Round 8, leg S3: rank four and the block and central estimates of divisor-ranks §1 (1) (`R8SRanks`)

Discharges builder A's hypothesis `S3Est w h p c a` (defined in `R8STest`) for every trapezoid pair with
`0 < h`, `0 < c`, `0 ≤ p ≤ 1` and every `a` (`s3est`), generic in the weights. Text: divisor-ranks §1, "Rank
lemma" (`rank_three` of round 6, `rank_four` here) and "Weighted estimate" (central block `1 ≤ |l| ≤ 40`, outer
blocks `40 + 80i < ±l ≤ 120 + 80i`; ranks one and two at the non-small rate `A·(l² + n²)^{1/4}`, rank three at `V`,
ranks four on at `U`), with the series at the finite upper values of `R8SDefs` (`CU`, `b0U`, `b1U`, `b2`, `uU`).
-/

namespace F12S.R8.S

open Real Finset F12S F12S.R6 Lumen.Address

/-! ## Rank four (divisor-ranks §1; contributed `Lumen.Ranks.rankFour`, re-proved here) -/

/-- four divisors of `Z`, each dividing its own letter, divide `Z` times the six differences (expansion of the
Vandermonde product along the column of ones) -/
theorem quad_dvd (Z g₁ g₂ g₃ g₄ y₁ y₂ y₃ y₄ : ℤ) (h₁ : g₁ ∣ Z) (h₂ : g₂ ∣ Z) (h₃ : g₃ ∣ Z) (h₄ : g₄ ∣ Z)
    (e₁ : g₁ ∣ y₁) (e₂ : g₂ ∣ y₂) (e₃ : g₃ ∣ y₃) (e₄ : g₄ ∣ y₄) :
    g₁ * g₂ * g₃ * g₄ ∣
      Z * ((y₂ - y₁) * (y₃ - y₁) * (y₄ - y₁) * (y₃ - y₂) * (y₄ - y₂) * (y₄ - y₃)) := by
  have he : Z * ((y₂ - y₁) * (y₃ - y₁) * (y₄ - y₁) * (y₃ - y₂) * (y₄ - y₂) * (y₄ - y₃)) =
      Z * y₂ * y₃ * y₄ * ((y₃ - y₂) * (y₄ - y₂) * (y₄ - y₃)) -
        y₁ * Z * y₃ * y₄ * ((y₃ - y₁) * (y₄ - y₁) * (y₄ - y₃)) +
        y₁ * y₂ * Z * y₄ * ((y₂ - y₁) * (y₄ - y₁) * (y₄ - y₂)) -
        y₁ * y₂ * y₃ * Z * ((y₂ - y₁) * (y₃ - y₁) * (y₃ - y₂)) := by ring
  rw [he]
  refine dvd_sub (dvd_add (dvd_sub ?_ ?_) ?_) ?_
  · exact Dvd.dvd.mul_right (mul_dvd_mul (mul_dvd_mul (mul_dvd_mul h₁ e₂) e₃) e₄) _
  · exact Dvd.dvd.mul_right (mul_dvd_mul (mul_dvd_mul (mul_dvd_mul e₁ h₂) e₃) e₄) _
  · exact Dvd.dvd.mul_right (mul_dvd_mul (mul_dvd_mul (mul_dvd_mul e₁ e₂) h₃) e₄) _
  · exact Dvd.dvd.mul_right (mul_dvd_mul (mul_dvd_mul (mul_dvd_mul e₁ e₂) e₃) h₄) _

/-- rank four: `27·G₁G₂G₃G₄ ≤ Z·B⁶` for four increasing letters within `B` -/
theorem rank_four {Z : ℕ} (hZ : 0 < Z) (y₁ y₂ y₃ y₄ B : ℤ) (h12 : y₁ < y₂) (h23 : y₂ < y₃) (h34 : y₃ < y₄)
    (hB : y₄ - y₁ ≤ B) :
    27 * ((Int.gcd (Z : ℤ) y₁ : ℤ) * Int.gcd (Z : ℤ) y₂ * Int.gcd (Z : ℤ) y₃ * Int.gcd (Z : ℤ) y₄) ≤
      (Z : ℤ) * B ^ 6 := by
  have hd := quad_dvd (Z : ℤ) _ _ _ _ y₁ y₂ y₃ y₄ (Int.gcd_dvd_left _ _) (Int.gcd_dvd_left _ _)
    (Int.gcd_dvd_left _ _) (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _) (Int.gcd_dvd_right _ _)
    (Int.gcd_dvd_right _ _) (Int.gcd_dvd_right _ _)
  have hZ' : (0 : ℤ) < Z := by exact_mod_cast hZ
  set d₁ := y₂ - y₁ with hd₁
  set d₂ := y₃ - y₂ with hd₂
  set d₃ := y₄ - y₃ with hd₃
  have p₁ : 0 < d₁ := by omega
  have p₂ : 0 < d₂ := by omega
  have p₃ : 0 < d₃ := by omega
  have hP : (y₂ - y₁) * (y₃ - y₁) * (y₄ - y₁) * (y₃ - y₂) * (y₄ - y₂) * (y₄ - y₃) =
      (d₁ * d₂ * d₃) * ((d₁ + d₂) * (d₁ + d₂ + d₃) * (d₂ + d₃)) := by
    simp only [hd₁, hd₂, hd₃]; ring
  rw [hP] at hd
  have hPpos : 0 < (d₁ * d₂ * d₃) * ((d₁ + d₂) * (d₁ + d₂ + d₃) * (d₂ + d₃)) := by positivity
  have hle := Int.le_of_dvd (mul_pos hZ' hPpos) hd
  set D := d₁ + d₂ + d₃ with hD
  have hDB : D ≤ B := by omega
  have hD0 : 0 < D := by omega
  have hamgm : 27 * (d₁ * d₂ * d₃) ≤ D ^ 3 := by
    nlinarith [mul_nonneg hD0.le (sq_nonneg (d₁ - d₂)), mul_nonneg hD0.le (sq_nonneg (d₂ - d₃)),
      mul_nonneg hD0.le (sq_nonneg (d₃ - d₁)), mul_nonneg p₁.le (sq_nonneg (d₂ - d₃)),
      mul_nonneg p₂.le (sq_nonneg (d₃ - d₁)), mul_nonneg p₃.le (sq_nonneg (d₁ - d₂))]
  have h2 : (d₁ + d₂) * D * (d₂ + d₃) ≤ D ^ 3 := by
    have a1 : d₁ + d₂ ≤ D := by omega
    have a2 : d₂ + d₃ ≤ D := by omega
    calc (d₁ + d₂) * D * (d₂ + d₃) ≤ D * D * D :=
          mul_le_mul (mul_le_mul a1 le_rfl hD0.le hD0.le) a2 (by omega) (by positivity)
      _ = D ^ 3 := by ring
  have h3 : 27 * ((d₁ * d₂ * d₃) * ((d₁ + d₂) * D * (d₂ + d₃))) ≤ D ^ 6 := by
    have := mul_le_mul hamgm h2 (by positivity) (by positivity)
    calc 27 * ((d₁ * d₂ * d₃) * ((d₁ + d₂) * D * (d₂ + d₃)))
        = (27 * (d₁ * d₂ * d₃)) * ((d₁ + d₂) * D * (d₂ + d₃)) := by ring
      _ ≤ D ^ 3 * D ^ 3 := this
      _ = D ^ 6 := by ring
  have h6 : D ^ 6 ≤ B ^ 6 := pow_le_pow_left₀ hD0.le hDB 6
  have hle' := mul_le_mul_of_nonneg_left hle (by norm_num : (0 : ℤ) ≤ 27)
  calc 27 * ((Int.gcd (Z : ℤ) y₁ : ℤ) * Int.gcd (Z : ℤ) y₂ * Int.gcd (Z : ℤ) y₃ * Int.gcd (Z : ℤ) y₄)
      ≤ 27 * ((Z : ℤ) * ((d₁ * d₂ * d₃) * ((d₁ + d₂) * D * (d₂ + d₃)))) := hle'
    _ = (Z : ℤ) * (27 * ((d₁ * d₂ * d₃) * ((d₁ + d₂) * D * (d₂ + d₃)))) := by ring
    _ ≤ (Z : ℤ) * B ^ 6 := mul_le_mul_of_nonneg_left (h3.trans h6) hZ'.le

/-! ## A large cost forces a large gcd -/

/-- the cost of a mixed mode `(l, n)`: `min(1/√r, A·(l² + n²)^{1/4})` -/
noncomputable def kap (Z : ℕ) (R : ℤ) (a : ℝ) (l n : ℤ) : ℝ :=
  min (1 / Real.sqrt (rN Z R l n)) (cA a * ((l : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4))

lemma gcd_gt {Z : ℕ} (hZ : 0 < Z) (R l n : ℤ) {t : ℝ} (ht : 0 ≤ t) (h : t < 1 / Real.sqrt (rN Z R l n)) :
    (Z : ℝ) * t ^ 2 < (Int.gcd (Z : ℤ) (l + n * R) : ℝ) := by
  have hGZ : Int.gcd (Z : ℤ) (l + n * R) ∣ Z := Int.ofNat_dvd.mp (Int.gcd_dvd_left _ _)
  have hG0 : 0 < Int.gcd (Z : ℤ) (l + n * R) :=
    Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hZ.ne')
  have hZr : (0 : ℝ) < Z := by exact_mod_cast hZ
  have hGr : (0 : ℝ) < (Int.gcd (Z : ℤ) (l + n * R) : ℝ) := by exact_mod_cast hG0
  have hr : (rN Z R l n : ℝ) = Z / (Int.gcd (Z : ℤ) (l + n * R) : ℝ) := by
    unfold rN; rw [Nat.cast_div hGZ hGr.ne']
  have hrpos : (0 : ℝ) < rN Z R l n := by rw [hr]; positivity
  have h2 : t ^ 2 < (1 / Real.sqrt (rN Z R l n)) ^ 2 := pow_lt_pow_left₀ h ht two_ne_zero
  rw [div_pow, one_pow, Real.sq_sqrt hrpos.le, hr, one_div_div, lt_div_iff₀ hZr] at h2
  linarith

lemma cV_nonneg (a : ℝ) : 0 ≤ cV a := by unfold cV; positivity

lemma cV_pow6 {a : ℝ} (ha : 0 ≤ a) : cV a ^ 6 = a ^ 2 * 80 ^ 3 / 4 := by
  unfold cV
  rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]
  norm_num

lemma cW_nonneg {a : ℝ} (ha : 0 ≤ a) : 0 ≤ (a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8) := by positivity

lemma cW_pow8 {a : ℝ} (ha : 0 ≤ a) : ((a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8)) ^ 8 = a ^ 3 * 80 ^ 6 / 27 := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]
  norm_num

/-- three letters of one block cannot all cost more than `V` -/
lemma no_three {Z : ℕ} (hZ : 0 < Z) (R n : ℤ) {a : ℝ} (ha : 1 / (Z : ℝ) ≤ a) {x₁ x₂ x₃ : ℤ}
    (h12 : x₁ < x₂) (h23 : x₂ < x₃) (hd : x₃ - x₁ ≤ 80)
    (h₁ : cV a < 1 / Real.sqrt (rN Z R x₁ n)) (h₂ : cV a < 1 / Real.sqrt (rN Z R x₂ n))
    (h₃ : cV a < 1 / Real.sqrt (rN Z R x₃ n)) : False := by
  have hZr : (0 : ℝ) < Z := by exact_mod_cast hZ
  have ha0 : 0 < a := lt_of_lt_of_le (by positivity) ha
  have hV0 := cV_nonneg a
  have g₁ := gcd_gt hZ R x₁ n hV0 h₁
  have g₂ := gcd_gt hZ R x₂ n hV0 h₂
  have g₃ := gcd_gt hZ R x₃ n hV0 h₃
  have hr := rank_three hZ (x₁ + n * R) (x₂ + n * R) (x₃ + n * R) 80 (by omega) (by omega) (by omega)
  have hrR : 4 * ((Int.gcd (Z : ℤ) (x₁ + n * R) : ℝ) * (Int.gcd (Z : ℤ) (x₂ + n * R) : ℝ) *
      (Int.gcd (Z : ℤ) (x₃ + n * R) : ℝ)) ≤ (Z : ℝ) * 80 ^ 3 := by exact_mod_cast hr
  have hz : 0 ≤ (Z : ℝ) * cV a ^ 2 := by positivity
  have hp : ((Z : ℝ) * cV a ^ 2) ^ 3 < (Int.gcd (Z : ℤ) (x₁ + n * R) : ℝ) *
      (Int.gcd (Z : ℤ) (x₂ + n * R) : ℝ) * (Int.gcd (Z : ℤ) (x₃ + n * R) : ℝ) := by
    calc ((Z : ℝ) * cV a ^ 2) ^ 3 = ((Z : ℝ) * cV a ^ 2) * ((Z : ℝ) * cV a ^ 2) * ((Z : ℝ) * cV a ^ 2) := by
          ring
      _ < _ := mul_lt_mul'' (mul_lt_mul'' g₁ g₂ hz hz) g₃ (by positivity) hz
  have haZ : 1 ≤ a * Z := by rwa [div_le_iff₀ hZr] at ha
  have haZ2 : 1 ≤ (a * Z) ^ 2 := one_le_pow₀ haZ
  have he : 4 * ((Z : ℝ) * cV a ^ 2) ^ 3 = (Z : ℝ) * 80 ^ 3 * (a * Z) ^ 2 := by
    have : ((Z : ℝ) * cV a ^ 2) ^ 3 = (Z : ℝ) ^ 3 * cV a ^ 6 := by ring
    rw [this, cV_pow6 ha0.le]; ring
  have hge : (Z : ℝ) * 80 ^ 3 ≤ (Z : ℝ) * 80 ^ 3 * (a * Z) ^ 2 := by
    nlinarith [mul_le_mul_of_nonneg_left haZ2 (by positivity : (0 : ℝ) ≤ (Z : ℝ) * 80 ^ 3)]
  linarith

/-- four letters of one block cannot all cost more than `(a³L⁶/27)^{1/8}` -/
lemma no_four {Z : ℕ} (hZ : 0 < Z) (R n : ℤ) {a : ℝ} (ha : 1 / (Z : ℝ) ≤ a) {x₁ x₂ x₃ x₄ : ℤ}
    (h12 : x₁ < x₂) (h23 : x₂ < x₃) (h34 : x₃ < x₄) (hd : x₄ - x₁ ≤ 80)
    (h₁ : (a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8) < 1 / Real.sqrt (rN Z R x₁ n))
    (h₂ : (a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8) < 1 / Real.sqrt (rN Z R x₂ n))
    (h₃ : (a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8) < 1 / Real.sqrt (rN Z R x₃ n))
    (h₄ : (a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8) < 1 / Real.sqrt (rN Z R x₄ n)) : False := by
  have hZr : (0 : ℝ) < Z := by exact_mod_cast hZ
  have ha0 : 0 < a := lt_of_lt_of_le (by positivity) ha
  set W := (a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8) with hW
  have hW0 : 0 ≤ W := cW_nonneg ha0.le
  have g₁ := gcd_gt hZ R x₁ n hW0 h₁
  have g₂ := gcd_gt hZ R x₂ n hW0 h₂
  have g₃ := gcd_gt hZ R x₃ n hW0 h₃
  have g₄ := gcd_gt hZ R x₄ n hW0 h₄
  have hr := rank_four hZ (x₁ + n * R) (x₂ + n * R) (x₃ + n * R) (x₄ + n * R) 80 (by omega) (by omega)
    (by omega) (by omega)
  have hrR : 27 * ((Int.gcd (Z : ℤ) (x₁ + n * R) : ℝ) * (Int.gcd (Z : ℤ) (x₂ + n * R) : ℝ) *
      (Int.gcd (Z : ℤ) (x₃ + n * R) : ℝ) * (Int.gcd (Z : ℤ) (x₄ + n * R) : ℝ)) ≤ (Z : ℝ) * 80 ^ 6 := by
    exact_mod_cast hr
  have hz : 0 ≤ (Z : ℝ) * W ^ 2 := by positivity
  have hp : ((Z : ℝ) * W ^ 2) ^ 4 < (Int.gcd (Z : ℤ) (x₁ + n * R) : ℝ) * (Int.gcd (Z : ℤ) (x₂ + n * R) : ℝ) *
      (Int.gcd (Z : ℤ) (x₃ + n * R) : ℝ) * (Int.gcd (Z : ℤ) (x₄ + n * R) : ℝ) := by
    calc ((Z : ℝ) * W ^ 2) ^ 4 =
        ((Z : ℝ) * W ^ 2) * ((Z : ℝ) * W ^ 2) * ((Z : ℝ) * W ^ 2) * ((Z : ℝ) * W ^ 2) := by ring
      _ < _ := mul_lt_mul'' (mul_lt_mul'' (mul_lt_mul'' g₁ g₂ hz hz) g₃ (by positivity) hz) g₄
          (by positivity) hz
  have haZ : 1 ≤ a * Z := by rwa [div_le_iff₀ hZr] at ha
  have haZ3 : 1 ≤ (a * Z) ^ 3 := one_le_pow₀ haZ
  have he : 27 * ((Z : ℝ) * W ^ 2) ^ 4 = (Z : ℝ) * 80 ^ 6 * (a * Z) ^ 3 := by
    have : ((Z : ℝ) * W ^ 2) ^ 4 = (Z : ℝ) ^ 4 * W ^ 8 := by ring
    rw [this, hW, cW_pow8 ha0.le]; ring
  have hge : (Z : ℝ) * 80 ^ 6 ≤ (Z : ℝ) * 80 ^ 6 * (a * Z) ^ 3 := by
    nlinarith [mul_le_mul_of_nonneg_left haZ3 (by positivity : (0 : ℝ) ≤ (Z : ℝ) * 80 ^ 6)]
  linarith

/-! ## Ranks in a block -/

lemma step_min (H : Finset ℤ) (k : ℕ) (h : k + 1 ≤ H.card) :
    ∃ x ∈ H, k ≤ (H.erase x).card ∧ ∀ y ∈ H.erase x, x < y := by
  have hne : H.Nonempty := card_pos.1 (by omega)
  refine ⟨H.min' hne, min'_mem _ _, ?_, ?_⟩
  · rw [card_erase_of_mem (min'_mem _ _)]; omega
  · intro y hy
    exact lt_of_le_of_ne (min'_le _ _ (mem_of_mem_erase hy)) (fun e => (mem_erase.1 hy).1 e.symm)

lemma three_lt (H : Finset ℤ) (h : 3 ≤ H.card) :
    ∃ x₁ ∈ H, ∃ x₂ ∈ H, ∃ x₃ ∈ H, x₁ < x₂ ∧ x₂ < x₃ := by
  obtain ⟨x₁, m₁, c₁, l₁⟩ := step_min H 2 h
  obtain ⟨x₂, m₂, c₂, l₂⟩ := step_min (H.erase x₁) 1 c₁
  obtain ⟨x₃, m₃, -, -⟩ := step_min ((H.erase x₁).erase x₂) 0 c₂
  exact ⟨x₁, m₁, x₂, mem_of_mem_erase m₂, x₃, mem_of_mem_erase (mem_of_mem_erase m₃), l₁ x₂ m₂,
    l₂ x₃ m₃⟩

lemma four_lt (H : Finset ℤ) (h : 4 ≤ H.card) :
    ∃ x₁ ∈ H, ∃ x₂ ∈ H, ∃ x₃ ∈ H, ∃ x₄ ∈ H, x₁ < x₂ ∧ x₂ < x₃ ∧ x₃ < x₄ := by
  obtain ⟨x₁, m₁, c₁, l₁⟩ := step_min H 3 h
  obtain ⟨x₂, m₂, c₂, l₂⟩ := step_min (H.erase x₁) 2 c₁
  obtain ⟨x₃, m₃, c₃, l₃⟩ := step_min ((H.erase x₁).erase x₂) 1 c₂
  obtain ⟨x₄, m₄, -, -⟩ := step_min (((H.erase x₁).erase x₂).erase x₃) 0 c₃
  exact ⟨x₁, m₁, x₂, mem_of_mem_erase m₂, x₃, mem_of_mem_erase (mem_of_mem_erase m₃), x₄,
    mem_of_mem_erase (mem_of_mem_erase (mem_of_mem_erase m₄)), l₁ x₂ m₂, l₂ x₃ m₃, l₃ x₄ m₄⟩

/-- rank three onward: at most two letters of a block cost more than `V` -/
lemma card_V {Z : ℕ} (hZ : 0 < Z) (R n : ℤ) {a : ℝ} (ha : 1 / (Z : ℝ) ≤ a) (T : Finset ℤ)
    (hT : ∀ l ∈ T, ∀ l' ∈ T, l' - l ≤ 80) : (T.filter (fun l => cV a < kap Z R a l n)).card ≤ 2 := by
  by_contra hc
  obtain ⟨x₁, m₁, x₂, m₂, x₃, m₃, h12, h23⟩ := three_lt (T.filter (fun l => cV a < kap Z R a l n)) (by omega)
  rw [mem_filter] at m₁ m₂ m₃
  exact no_three hZ R n ha h12 h23 (hT _ m₁.1 _ m₃.1) (m₁.2.trans_le (min_le_left _ _))
    (m₂.2.trans_le (min_le_left _ _)) (m₃.2.trans_le (min_le_left _ _))

/-- rank four onward: at most three letters of a block cost more than `U` -/
lemma card_U {Z : ℕ} (hZ : 0 < Z) (R n : ℤ) {a : ℝ} (ha : 1 / (Z : ℝ) ≤ a) (T : Finset ℤ)
    (hT : ∀ l ∈ T, ∀ l' ∈ T, l' - l ≤ 80) : (T.filter (fun l => cU a < kap Z R a l n)).card ≤ 3 := by
  by_contra hc
  obtain ⟨x₁, m₁, x₂, m₂, x₃, m₃, x₄, m₄, h12, h23, h34⟩ :=
    four_lt (T.filter (fun l => cU a < kap Z R a l n)) (by omega)
  rw [mem_filter] at m₁ m₂ m₃ m₄
  have k₁ := m₁.2.trans_le (min_le_left _ _)
  have k₂ := m₂.2.trans_le (min_le_left _ _)
  have k₃ := m₃.2.trans_le (min_le_left _ _)
  have k₄ := m₄.2.trans_le (min_le_left _ _)
  unfold cU at k₁ k₂ k₃ k₄
  by_cases hVW : cV a ≤ (a ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8)
  · rw [min_eq_left hVW] at k₁ k₂ k₃
    exact no_three hZ R n ha h12 h23 (by have := hT _ m₁.1 _ m₃.1; omega) k₁ k₂ k₃
  · rw [min_eq_right (le_of_lt (not_le.1 hVW))] at k₁ k₂ k₃ k₄
    exact no_four hZ R n ha h12 h23 h34 (hT _ m₁.1 _ m₄.1) k₁ k₂ k₃ k₄

/-- the block estimate: ranks one and two at `M` each, rank three at `U + (V − U)`, the rest at `U` -/
lemma block_sum (T : Finset ℤ) (y κ : ℤ → ℝ) {M Y U V : ℝ} (hy : ∀ l ∈ T, 0 ≤ y l)
    (hM : ∀ l ∈ T, y l * κ l ≤ M) (hY : ∀ l ∈ T, y l ≤ Y) (hY0 : 0 ≤ Y) (hM0 : 0 ≤ M) (hUV : U ≤ V)
    (hU0 : 0 ≤ U) (h3 : (T.filter (fun l => V < κ l)).card ≤ 2)
    (h4 : (T.filter (fun l => U < κ l)).card ≤ 3) :
    ∑ l ∈ T, y l * κ l ≤ 2 * M + U * ∑ l ∈ T, y l + (V - U) * Y := by
  set H := T.filter (fun l => U < κ l) with hHdef
  have hsplit : ∑ l ∈ T, y l * κ l = U * ∑ l ∈ T, y l + ∑ l ∈ T, (y l * κ l - U * y l) := by
    rw [mul_sum, ← sum_add_distrib]; exact sum_congr rfl (fun l _ => by ring)
  have hH : ∑ l ∈ T, (y l * κ l - U * y l) ≤ ∑ l ∈ H, (y l * κ l - U * y l) := by
    rw [hHdef, sum_filter]
    refine sum_le_sum (fun l hl => ?_)
    split_ifs with h
    · exact le_rfl
    · push Not at h
      nlinarith [hy l hl]
  have hHM : ∀ l ∈ H, y l * κ l - U * y l ≤ M := fun l hl => by
    have hl' := (mem_filter.1 hl).1
    nlinarith [hM l hl', hy l hl']
  have hHV : ∀ l ∈ H, κ l ≤ V → y l * κ l - U * y l ≤ (V - U) * Y := fun l hl hk => by
    have hl' := (mem_filter.1 hl).1
    have e1 : y l * κ l - U * y l ≤ y l * (V - U) := by nlinarith [hy l hl']
    have e2 : y l * (V - U) ≤ Y * (V - U) := mul_le_mul_of_nonneg_right (hY l hl') (by linarith)
    linarith
  have hS : ∑ l ∈ H, (y l * κ l - U * y l) ≤ 2 * M + (V - U) * Y := by
    have hVY : 0 ≤ (V - U) * Y := mul_nonneg (by linarith) hY0
    by_cases hc : H.card ≤ 2
    · have := sum_le_card_nsmul H _ M hHM
      rw [nsmul_eq_mul] at this
      have : (H.card : ℝ) * M ≤ 2 * M := mul_le_mul_of_nonneg_right (by exact_mod_cast hc) hM0
      linarith
    · have hc3 : H.card = 3 := by omega
      have hex : ∃ l₀ ∈ H, κ l₀ ≤ V := by
        by_contra hne
        push Not at hne
        have hsub : H ⊆ T.filter (fun l => V < κ l) :=
          fun l hl => mem_filter.2 ⟨(mem_filter.1 hl).1, hne l hl⟩
        have := card_le_card hsub
        omega
      obtain ⟨l₀, hl₀, hk⟩ := hex
      rw [← add_sum_erase H _ hl₀]
      have hcard : (H.erase l₀).card = 2 := by rw [card_erase_of_mem hl₀]; omega
      have e1 := hHV l₀ hl₀ hk
      have e2 := sum_le_card_nsmul (H.erase l₀) _ M (fun l hl => hHM l (mem_of_mem_erase hl))
      rw [hcard, nsmul_eq_mul] at e2
      push_cast at e2
      linarith
  linarith

/-! ## The blocks of the cell index `l` -/

/-- block index: `0` for the central block `|l| ≤ 40`, `±(i + 1)` for `40 + 80i < ±l ≤ 120 + 80i` -/
def bkey (l : ℤ) : ℤ :=
  if -40 ≤ l ∧ l ≤ 40 then 0 else if 0 < l then (l - 41) / 80 + 1 else -((-l - 41) / 80 + 1)

lemma bkey_diam {l l' : ℤ} (h : bkey l = bkey l') : l' - l ≤ 80 := by
  unfold bkey at h; split_ifs at h <;> omega

lemma bkey_zero {l : ℤ} : bkey l = 0 ↔ (-40 ≤ l ∧ l ≤ 40) := by
  unfold bkey; split_ifs <;> omega

lemma bkey_out {l : ℤ} (hl : ¬(-40 ≤ l ∧ l ≤ 40)) :
    1 ≤ (bkey l).natAbs ∧ ∃ r : ℕ, r < 80 ∧ l.natAbs = 40 + 80 * ((bkey l).natAbs - 1) + r + 1 := by
  unfold bkey
  rw [if_neg hl]
  split_ifs with hp
  · exact ⟨by omega, ((l - 41) % 80).toNat, by omega, by omega⟩
  · exact ⟨by omega, ((-l - 41) % 80).toNat, by omega, by omega⟩

/-! ## The cell weights `y_l = |P̂(l)|` -/

lemma y_eq_xc {p c : ℝ} (hc : 0 < c) {l : ℤ} (hl : l ≠ 0) : |coef p c l| = xc p c l.natAbs := by
  obtain ⟨N, rfl | rfl⟩ := Int.eq_nat_or_neg l
  · rw [Int.natAbs_natCast, xc_eq p c hc (by omega)]
  · rw [Int.natAbs_neg, Int.natAbs_natCast, coef_neg, xc_eq p c hc (by omega)]

lemma y_le_inv {p c : ℝ} (hc : 0 < c) {l : ℤ} (hl : l ≠ 0) : |coef p c l| ≤ 1 / (π * |(l : ℝ)|) := by
  have hL : 0 < |(l : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hl)
  have hden : 0 < π ^ 2 * c * (l : ℝ) ^ 2 := by positivity
  unfold coef
  rw [if_neg hl, abs_div, abs_of_pos hden, abs_mul]
  have h1 : |Real.sin (π * p * l)| ≤ 1 := abs_sin_le_one _
  have h2 : |Real.sin (π * c * l)| ≤ π * c * |(l : ℝ)| := by
    have := Real.abs_sin_le_abs (x := π * c * l)
    rwa [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_pos hc] at this
  have h3 : |Real.sin (π * p * l)| * |Real.sin (π * c * l)| ≤ π * c * |(l : ℝ)| :=
    calc _ ≤ 1 * (π * c * |(l : ℝ)|) := mul_le_mul h1 h2 (abs_nonneg _) zero_le_one
      _ = _ := one_mul _
  rw [div_le_div_iff₀ hden (by positivity)]
  have hl2 : (l : ℝ) ^ 2 = |(l : ℝ)| ^ 2 := (sq_abs _).symm
  rw [hl2]
  have := mul_le_mul_of_nonneg_right h3 (by positivity : (0 : ℝ) ≤ π * |(l : ℝ)|)
  nlinarith [this]

lemma abs_sin_pl_le {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (l : ℤ) :
    |Real.sin (π * p * l)| ≤ π * min p (1 - p) * |(l : ℝ)| := by
  have e1 : |Real.sin (π * p * l)| ≤ π * p * |(l : ℝ)| := by
    have := Real.abs_sin_le_abs (x := π * p * l)
    rwa [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_nonneg hp0] at this
  have e2 : |Real.sin (π * p * l)| ≤ π * (1 - p) * |(l : ℝ)| := by
    have hs : Real.sin (π * p * l) = Real.sin ((l : ℝ) * π - π * (1 - p) * l) := by congr 1; ring
    rw [hs, Real.sin_int_mul_pi_sub, abs_neg, abs_mul, abs_neg_one_zpow, one_mul]
    have := Real.abs_sin_le_abs (x := π * (1 - p) * l)
    rwa [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_nonneg (by linarith : (0 : ℝ) ≤ 1 - p)] at this
  rcases min_choice p (1 - p) with h | h <;> rw [h] <;> assumption

lemma y_le_min {p c : ℝ} (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) {l : ℤ} (hl : l ≠ 0) :
    |coef p c l| ≤ min p (1 - p) := by
  have hL : 0 < |(l : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hl)
  have hden : 0 < π ^ 2 * c * (l : ℝ) ^ 2 := by positivity
  have hm0 : 0 ≤ min p (1 - p) := le_min hp0 (by linarith)
  unfold coef
  rw [if_neg hl, abs_div, abs_of_pos hden, abs_mul]
  have h1 := abs_sin_pl_le hp0 hp1 l
  have h2 : |Real.sin (π * c * l)| ≤ π * c * |(l : ℝ)| := by
    have := Real.abs_sin_le_abs (x := π * c * l)
    rwa [abs_mul, abs_mul, abs_of_pos pi_pos, abs_of_pos hc] at this
  have h3 := mul_le_mul h1 h2 (abs_nonneg _) (by positivity)
  rw [div_le_iff₀ hden]
  have hl2 : (l : ℝ) ^ 2 = |(l : ℝ)| ^ 2 := (sq_abs _).symm
  rw [hl2]
  nlinarith [h3]

/-! ## Fourth roots -/

lemma rp4 {x : ℝ} (hx : 0 ≤ x) : (x ^ ((1 : ℝ) / 4)) ^ 4 = x := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hx]; norm_num

lemma le_of_pow4 {X Y : ℝ} (hY : 0 ≤ Y) (h : X ^ 4 ≤ Y ^ 4) : X ≤ Y := by
  by_contra hlt
  push Not at hlt
  have := pow_lt_pow_left₀ hlt hY (by norm_num : (4 : ℕ) ≠ 0)
  linarith

lemma sfun_le (l n : ℤ) :
    ((l : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4) ≤ Real.sqrt |(l : ℝ)| + Real.sqrt |(n : ℝ)| := by
  have h0 : (0 : ℝ) ≤ (l : ℝ) ^ 2 + (n : ℝ) ^ 2 := by positivity
  refine le_of_pow4 (by positivity) ?_
  rw [rp4 h0]
  have ha := Real.sq_sqrt (abs_nonneg (l : ℝ))
  have hb := Real.sq_sqrt (abs_nonneg (n : ℝ))
  have hA := Real.sqrt_nonneg |(l : ℝ)|
  have hB := Real.sqrt_nonneg |(n : ℝ)|
  set A := Real.sqrt |(l : ℝ)|
  set B := Real.sqrt |(n : ℝ)|
  have hl2 : (l : ℝ) ^ 2 = |(l : ℝ)| ^ 2 := (sq_abs _).symm
  have hn2 : (n : ℝ) ^ 2 = |(n : ℝ)| ^ 2 := (sq_abs _).symm
  rw [hl2, hn2, ← ha, ← hb]
  nlinarith [mul_nonneg hA hB, mul_nonneg (mul_nonneg hA hB) (mul_nonneg hA hB), pow_nonneg hA 3,
    pow_nonneg hB 3, mul_nonneg (pow_nonneg hA 3) hB, mul_nonneg hA (pow_nonneg hB 3)]

/-! ## The block values -/

/-- the central value of `max y_l (l² + n²)^{1/4}` at address index `n`: `zc` up to `|n| = 4096`, the bound
`min(p, 1 − p)·√|n|·(1 + 40²/4096²)` beyond -/
noncomputable def Cc (p c : ℝ) (n : ℤ) : ℝ :=
  if n.natAbs ≤ 4096 then zc p c n.natAbs else min p (1 - p) * Real.sqrt |(n : ℝ)| * (1 + 40 ^ 2 / 4096 ^ 2)

noncomputable def tau0 (c : ℝ) (j : ℕ) : ℝ := 1 / (80 * π ^ 2 * c * (80 * (j : ℝ) - 79))
noncomputable def tau1 (c : ℝ) (j : ℕ) : ℝ := 1 / (40 * π ^ 2 * c * Real.sqrt (80 * (j : ℝ) - 79))

/-- an upper value of `max y_l` on the outer block `j ≥ 1` (`40 + 80(j−1) < l ≤ 120 + 80(j−1)`) -/
noncomputable def Yb0 (p c : ℝ) (j : ℕ) : ℝ :=
  if j = 0 then 0 else if j ≤ 50 then
    (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num)) (fun l => xc p c (40 + 80 * (j - 1) + l + 1))
  else tau0 c j - tau0 c (j + 1)

/-- an upper value of `max √l·y_l` on the outer block `j ≥ 1` -/
noncomputable def Yb1 (p c : ℝ) (j : ℕ) : ℝ :=
  if j = 0 then 0 else if j ≤ 50 then
    (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => √((40 + 80 * (j - 1) + l + 1 : ℕ) : ℝ) * xc p c (40 + 80 * (j - 1) + l + 1))
  else tau1 c j - tau1 c (j + 1)

lemma tau0_sub {c : ℝ} (hc : 0 < c) {j : ℕ} (hj : 1 ≤ j) :
    tau0 c j - tau0 c (j + 1) = 1 / (π ^ 2 * c * ((80 * (j : ℝ) - 79) * (80 * (j : ℝ) + 1))) := by
  have hj' : (1 : ℝ) ≤ j := by exact_mod_cast hj
  have a1 : (80 * (j : ℝ) - 79) ≠ 0 := by linarith
  have a2 : (80 * (j : ℝ) + 1) ≠ 0 := by linarith
  have hp : π ≠ 0 := pi_pos.ne'
  have hc' : c ≠ 0 := hc.ne'
  unfold tau0
  push_cast
  have a3 : (80 * ((j : ℝ) + 1) - 79) = 80 * (j : ℝ) + 1 := by ring
  rw [a3]
  field_simp
  ring

lemma tau1_sub {c : ℝ} (hc : 0 < c) {j : ℕ} :
    tau1 c j - tau1 c (j + 1) =
      (1 / Real.sqrt (80 * (j : ℝ) - 79) - 1 / Real.sqrt (80 * (j : ℝ) + 1)) / (40 * π ^ 2 * c) := by
  unfold tau1
  push_cast
  have a3 : (80 * ((j : ℝ) + 1) - 79) = 80 * (j : ℝ) + 1 := by ring
  rw [a3]
  have hk : (0 : ℝ) < 40 * π ^ 2 * c := by positivity
  rw [sub_div, div_div, div_div]
  ring_nf

/-- telescoping on a finite set of indices -/
lemma tele_le (τ f : ℕ → ℝ) (i₀ : ℕ) (hτ : ∀ i, i₀ ≤ i → τ (i + 1) ≤ τ i) (hτ0 : ∀ i, i₀ ≤ i → 0 ≤ τ i)
    (hf : ∀ i, i₀ ≤ i → f i ≤ τ i - τ (i + 1)) (J : Finset ℕ) (hJ : ∀ i ∈ J, i₀ ≤ i) :
    ∑ i ∈ J, f i ≤ τ i₀ := by
  have htel : ∀ N, i₀ ≤ N → ∑ k ∈ Ico i₀ N, (τ k - τ (k + 1)) = τ i₀ - τ N := by
    intro N hN
    induction N, hN using Nat.le_induction with
    | base => simp
    | succ N hN ih => rw [sum_Ico_succ_top hN, ih]; ring
  set N := i₀ + J.sup id + 1 with hNdef
  have hsub : J ⊆ Ico i₀ N := fun i hi => by
    have := le_sup (f := id) hi
    rw [mem_Ico]; simp only [id] at this; exact ⟨hJ i hi, by omega⟩
  calc ∑ i ∈ J, f i ≤ ∑ i ∈ J, (τ i - τ (i + 1)) := sum_le_sum (fun i hi => hf i (hJ i hi))
    _ ≤ ∑ k ∈ Ico i₀ N, (τ k - τ (k + 1)) :=
        sum_le_sum_of_subset_of_nonneg hsub (fun i hi _ => by
          have := hτ i (mem_Ico.1 hi).1; linarith)
    _ = τ i₀ - τ N := htel N (by omega)
    _ ≤ τ i₀ := by have := hτ0 N (by omega); linarith

lemma xcN_nonneg {p c : ℝ} (hc : 0 < c) (n : ℕ) : 0 ≤ xc p c n := xc_nonneg p c hc n

lemma sup80_nonneg (g : ℕ → ℝ) (hg : ∀ l, 0 ≤ g l) :
    0 ≤ (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num)) g :=
  le_sup'_of_le g (mem_range.2 (by norm_num : 0 < 80)) (hg 0)

lemma tau0_pos {c : ℝ} (hc : 0 < c) {j : ℕ} (hj : 1 ≤ j) : 0 < tau0 c j := by
  have hj' : (1 : ℝ) ≤ j := by exact_mod_cast hj
  unfold tau0
  have : 0 < 80 * (j : ℝ) - 79 := by linarith
  positivity

lemma tau1_pos {c : ℝ} (hc : 0 < c) {j : ℕ} (hj : 1 ≤ j) : 0 < tau1 c j := by
  have hj' : (1 : ℝ) ≤ j := by exact_mod_cast hj
  unfold tau1
  have : 0 < 80 * (j : ℝ) - 79 := by linarith
  have : 0 < Real.sqrt (80 * (j : ℝ) - 79) := Real.sqrt_pos.2 this
  positivity

lemma tau0_anti {c : ℝ} (hc : 0 < c) {j : ℕ} (hj : 1 ≤ j) : tau0 c (j + 1) ≤ tau0 c j := by
  have := tau0_sub hc hj
  have hj' : (1 : ℝ) ≤ j := by exact_mod_cast hj
  have : 0 ≤ 1 / (π ^ 2 * c * ((80 * (j : ℝ) - 79) * (80 * (j : ℝ) + 1))) := by
    have : 0 < 80 * (j : ℝ) - 79 := by linarith
    positivity
  linarith

lemma tau1_anti {c : ℝ} (hc : 0 < c) {j : ℕ} (hj : 1 ≤ j) : tau1 c (j + 1) ≤ tau1 c j := by
  have hj' : (1 : ℝ) ≤ j := by exact_mod_cast hj
  have h1 : 0 < 80 * (j : ℝ) - 79 := by linarith
  have hs : Real.sqrt (80 * (j : ℝ) - 79) ≤ Real.sqrt (80 * ((j + 1 : ℕ) : ℝ) - 79) :=
    Real.sqrt_le_sqrt (by push_cast; linarith)
  unfold tau1
  apply one_div_le_one_div_of_le (by positivity)
  exact mul_le_mul_of_nonneg_left hs (by positivity)

lemma Yb0_nonneg {p c : ℝ} (hc : 0 < c) (j : ℕ) : 0 ≤ Yb0 p c j := by
  unfold Yb0
  split_ifs with h0 h50
  · exact le_rfl
  · exact sup80_nonneg _ (fun l => xc_nonneg p c hc _)
  · have := tau0_anti hc (j := j) (by omega); linarith

lemma Yb1_nonneg {p c : ℝ} (hc : 0 < c) (j : ℕ) : 0 ≤ Yb1 p c j := by
  unfold Yb1
  split_ifs with h0 h50
  · exact le_rfl
  · exact sup80_nonneg _ (fun l => mul_nonneg (Real.sqrt_nonneg _) (xc_nonneg p c hc _))
  · have := tau1_anti hc (j := j) (by omega); linarith

/-- the sum of the block values over any finite set of blocks is at most `b₀` -/
lemma Yb0_sum {p c : ℝ} (hc : 0 < c) (J : Finset ℕ) : ∑ j ∈ J, Yb0 p c j ≤ b0U p c := by
  rw [← sum_filter_add_sum_filter_not J (fun j => j ≤ 50)]
  have e1 : ∑ j ∈ J.filter (fun j => j ≤ 50), Yb0 p c j ≤ ∑ j ∈ range 51, Yb0 p c j :=
    sum_le_sum_of_subset_of_nonneg (fun j hj => mem_range.2 (by have := (mem_filter.1 hj).2; omega))
      (fun j _ _ => Yb0_nonneg hc j)
  have e2 : ∑ j ∈ range 51, Yb0 p c j =
      ∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
        (fun l => xc p c (40 + 80 * b + l + 1)) := by
    rw [show (51 : ℕ) = 50 + 1 from rfl, sum_range_succ']
    have : Yb0 p c 0 = 0 := by unfold Yb0; simp
    rw [this, add_zero]
    refine sum_congr rfl (fun b hb => ?_)
    have hb' := mem_range.1 hb
    unfold Yb0
    rw [if_neg (by omega), if_pos (by omega)]
    simp only [Nat.add_sub_cancel]
  have e3 : ∑ j ∈ J.filter (fun j => ¬ j ≤ 50), Yb0 p c j ≤ tau0 c 51 :=
    tele_le (tau0 c) (Yb0 p c) 51 (fun i hi => tau0_anti hc (by omega))
      (fun i hi => (tau0_pos hc (by omega)).le)
      (fun i hi => by unfold Yb0; rw [if_neg (by omega), if_neg (by omega)])
      _ (fun i hi => by have := (mem_filter.1 hi).2; omega)
  have e4 : tau0 c 51 ≤ (1 + 4040 / 80) / (π ^ 2 * c * 4040 ^ 2) := by
    unfold tau0
    have hX : 0 < π ^ 2 * c := by positivity
    rw [div_le_div_iff₀ (by norm_num; positivity) (by positivity)]
    push_cast
    nlinarith [hX]
  unfold b0U
  linarith

/-- `1/(m√m) ≤ (1/√(m − 40) − 1/√(m + 40))/40` for `m ≥ 41` -/
lemma key_ineq {m : ℝ} (hm : 41 ≤ m) :
    1 / (m * Real.sqrt m) ≤ (1 / Real.sqrt (m - 40) - 1 / Real.sqrt (m + 40)) / 40 := by
  have h1 : 0 < m - 40 := by linarith
  set α := Real.sqrt (m - 40) with hα
  set β := Real.sqrt (m + 40) with hβ
  set γ := Real.sqrt m with hγ
  have hα0 : 0 < α := Real.sqrt_pos.2 h1
  have hβ0 : 0 < β := Real.sqrt_pos.2 (by linarith)
  have hγ0 : 0 < γ := Real.sqrt_pos.2 (by linarith)
  have hα2 : α ^ 2 = m - 40 := Real.sq_sqrt h1.le
  have hβ2 : β ^ 2 = m + 40 := Real.sq_sqrt (by linarith)
  have hγ2 : γ ^ 2 = m := Real.sq_sqrt (by linarith)
  have hab : α * β ≤ m := by
    by_contra hc
    push Not at hc
    have : m * m < (α * β) * (α * β) := mul_lt_mul'' hc hc (by linarith) (by linarith)
    nlinarith
  have hsum : α + β ≤ 2 * γ := by
    by_contra hc
    push Not at hc
    have : (2 * γ) * (2 * γ) < (α + β) * (α + β) := mul_lt_mul'' hc hc (by positivity) (by positivity)
    nlinarith
  have hdiff : (β - α) * (α + β) = 80 := by nlinarith
  rw [div_sub_div _ _ hα0.ne' hβ0.ne', div_div, div_le_div_iff₀ (by positivity) (by positivity)]
  -- 1·(α·β·40) ≤ (1·β − α·1)·(m·γ)
  have hm0 : 0 < m := by linarith
  have key : 40 * (α * β) * (α + β) ≤ (β - α) * (α + β) * (m * γ) := by
    rw [hdiff]
    have : α * β * (α + β) ≤ m * (2 * γ) :=
      mul_le_mul hab hsum (by positivity) hm0.le
    nlinarith
  have hpos : 0 < α + β := by positivity
  have : 40 * (α * β) ≤ (β - α) * (m * γ) := by
    by_contra hc
    push Not at hc
    have := mul_lt_mul_of_pos_right hc hpos
    nlinarith
  nlinarith

lemma Yb1_sum {p c : ℝ} (hc : 0 < c) (J : Finset ℕ) : ∑ j ∈ J, Yb1 p c j ≤ b1U p c := by
  rw [← sum_filter_add_sum_filter_not J (fun j => j ≤ 50)]
  have e1 : ∑ j ∈ J.filter (fun j => j ≤ 50), Yb1 p c j ≤ ∑ j ∈ range 51, Yb1 p c j :=
    sum_le_sum_of_subset_of_nonneg (fun j hj => mem_range.2 (by have := (mem_filter.1 hj).2; omega))
      (fun j _ _ => Yb1_nonneg hc j)
  have e2 : ∑ j ∈ range 51, Yb1 p c j =
      ∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
        (fun l => √((40 + 80 * b + l + 1 : ℕ) : ℝ) * xc p c (40 + 80 * b + l + 1)) := by
    rw [show (51 : ℕ) = 50 + 1 from rfl, sum_range_succ']
    have : Yb1 p c 0 = 0 := by unfold Yb1; simp
    rw [this, add_zero]
    refine sum_congr rfl (fun b hb => ?_)
    have hb' := mem_range.1 hb
    unfold Yb1
    rw [if_neg (by omega), if_pos (by omega)]
    simp only [Nat.add_sub_cancel]
  have e3 : ∑ j ∈ J.filter (fun j => ¬ j ≤ 50), Yb1 p c j ≤ tau1 c 51 :=
    tele_le (tau1 c) (Yb1 p c) 51 (fun i hi => tau1_anti hc (by omega))
      (fun i hi => (tau1_pos hc (by omega)).le)
      (fun i hi => by unfold Yb1; rw [if_neg (by omega), if_neg (by omega)])
      _ (fun i hi => by have := (mem_filter.1 hi).2; omega)
  have e4 : tau1 c 51 ≤ (1 + 2 * 4040 / 80) / (π ^ 2 * c * 4040 * 63) := by
    unfold tau1
    have hX : 0 < π ^ 2 * c := by positivity
    rw [show (80 * ((51 : ℕ) : ℝ) - 79) = 4001 by norm_num]
    have hs : (63 : ℝ) ≤ Real.sqrt 4001 := by
      rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
    have hs0 : 0 < Real.sqrt 4001 := by linarith
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have hk := mul_le_mul_of_nonneg_left hs hX.le
    set σ := Real.sqrt 4001
    nlinarith [hk]
  unfold b1U
  linarith

/-! ## Weights on the blocks -/

lemma natAbs_cast_le {l : ℤ} : ((l.natAbs : ℕ) : ℝ) = |(l : ℝ)| := natAbs_real l

/-- central block: `y_l ≤ b₂` -/
lemma cen_y {p c : ℝ} (hc : 0 < c) {l : ℤ} (hl : l ≠ 0) (hb : -40 ≤ l ∧ l ≤ 40) : |coef p c l| ≤ b2 p c := by
  rw [y_eq_xc hc hl]
  unfold b2
  have h1 : l.natAbs - 1 < 40 := by omega
  have h2 : l.natAbs - 1 + 1 = l.natAbs := by omega
  calc xc p c l.natAbs = xc p c (l.natAbs - 1 + 1) := by rw [h2]
    _ ≤ _ := le_sup' (fun i => xc p c (i + 1)) (mem_range.2 h1)

/-- central block: `y_l·(l² + n²)^{1/4} ≤ Cc n` -/
lemma cen_ys {p c : ℝ} (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) {l n : ℤ} (hl : l ≠ 0)
    (hb : -40 ≤ l ∧ l ≤ 40) :
    |coef p c l| * ((l : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4) ≤ Cc p c n := by
  have hs0 : (0 : ℝ) ≤ (l : ℝ) ^ 2 + (n : ℝ) ^ 2 := by positivity
  set s := ((l : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4) with hsdef
  have hsnn : 0 ≤ s := by positivity
  have hs4 : s ^ 4 = (l : ℝ) ^ 2 + (n : ℝ) ^ 2 := rp4 hs0
  have hl2 : (l : ℝ) ^ 2 = ((l.natAbs : ℕ) : ℝ) ^ 2 := (natAbs_sq_real l).symm
  have hn2 : (n : ℝ) ^ 2 = ((n.natAbs : ℕ) : ℝ) ^ 2 := (natAbs_sq_real n).symm
  unfold Cc
  split_ifs with hN
  · unfold zc
    by_cases h24 : l.natAbs ≤ 24
    · have hmem : l.natAbs ∈ range 26 := mem_range.2 (by omega)
      refine le_trans ?_ (le_sup' (fun i : ℕ => (((i : ℝ) ^ 2 + ((n.natAbs : ℕ) : ℝ) ^ 2)) ^ ((1 : ℝ) / 4) *
        yy p c i) hmem)
      have hyy : yy p c l.natAbs = xc p c l.natAbs := by
        unfold yy; rw [if_neg (by omega), if_pos h24]
      rw [hyy, ← y_eq_xc hc hl, ← hl2, ← hn2]
      exact le_of_eq (mul_comm _ _)
    · have hmem : (25 : ℕ) ∈ range 26 := mem_range.2 (by norm_num)
      refine le_trans ?_ (le_sup' (fun i : ℕ => (((i : ℝ) ^ 2 + ((n.natAbs : ℕ) : ℝ) ^ 2)) ^ ((1 : ℝ) / 4) *
        yy p c i) hmem)
      have hyy : yy p c 25 = 1 / (25 * π) := by unfold yy; norm_num
      simp only [hyy]
      rw [← hn2]
      set L : ℝ := |(l : ℝ)| with hLdef
      have hL25 : (25 : ℝ) ≤ L := by
        rw [hLdef, ← natAbs_real]; exact_mod_cast (by omega : 25 ≤ l.natAbs)
      have hLsq : (l : ℝ) ^ 2 = L ^ 2 := (sq_abs _).symm
      have hy := y_le_inv (p := p) hc hl
      rw [← hLdef] at hy
      set s25 := (((25 : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4) with hs25
      have h25_0 : (0 : ℝ) ≤ ((25 : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2 := by positivity
      have hs25nn : 0 ≤ s25 := by positivity
      have hs25_4 : s25 ^ 4 = 625 + (n : ℝ) ^ 2 := by rw [hs25, rp4 h25_0]; norm_num
      -- 25·s ≤ L·s25
      have hcmp : 25 * s ≤ L * s25 := by
        refine le_of_pow4 (by positivity) ?_
        rw [mul_pow, mul_pow, hs4, hs25_4, hLsq]
        have hL2 : (625 : ℝ) ≤ L ^ 2 := by nlinarith
        have hL4 : (25 : ℝ) ^ 4 ≤ L ^ 4 := pow_le_pow_left₀ (by norm_num) hL25 4
        have hn0 : 0 ≤ (n : ℝ) ^ 2 := sq_nonneg _
        nlinarith [mul_le_mul_of_nonneg_right hL4 hn0, mul_le_mul_of_nonneg_left hL2 (sq_nonneg L)]
      have hLpos : 0 < L := by linarith
      calc |coef p c l| * s ≤ 1 / (π * L) * s := mul_le_mul_of_nonneg_right hy hsnn
        _ = (25 * s) / (25 * π * L) := by field_simp
        _ ≤ (L * s25) / (25 * π * L) := div_le_div_of_nonneg_right hcmp (by positivity)
        _ = s25 * (1 / (25 * π)) := by field_simp
  · push Not at hN
    have hy := y_le_min hc hp0 hp1 hl (p := p)
    have hm0 : 0 ≤ min p (1 - p) := le_min hp0 (by linarith)
    have hN' : (4097 : ℝ) ≤ |(n : ℝ)| := by rw [← natAbs_real]; exact_mod_cast hN
    have hl40 : (l : ℝ) ^ 2 ≤ 1600 := by
      have : |(l : ℝ)| ≤ 40 := by rw [← natAbs_real]; exact_mod_cast (by omega : l.natAbs ≤ 40)
      nlinarith [sq_abs (l : ℝ), abs_nonneg (l : ℝ)]
    have hsq := Real.sq_sqrt (abs_nonneg (n : ℝ))
    have hsqnn := Real.sqrt_nonneg |(n : ℝ)|
    have hsle : s ≤ Real.sqrt |(n : ℝ)| * (1 + 40 ^ 2 / 4096 ^ 2) := by
      refine le_of_pow4 (by positivity) ?_
      rw [hs4, mul_pow]
      have e : Real.sqrt |(n : ℝ)| ^ 4 = (n : ℝ) ^ 2 := by
        rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, hsq, sq_abs]
      rw [e]
      have hn2' : (4097 : ℝ) ^ 2 ≤ (n : ℝ) ^ 2 := by nlinarith [sq_abs (n : ℝ)]
      have hε : (1 : ℝ) + 40 ^ 2 / 4096 ^ 2 ≤ (1 + 40 ^ 2 / 4096 ^ 2) ^ 4 :=
        le_self_pow₀ (by norm_num) (by norm_num)
      have : (l : ℝ) ^ 2 + (n : ℝ) ^ 2 ≤ (n : ℝ) ^ 2 * (1 + 40 ^ 2 / 4096 ^ 2) := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_left hε (sq_nonneg (n : ℝ))]
    calc |coef p c l| * s ≤ min p (1 - p) * (Real.sqrt |(n : ℝ)| * (1 + 40 ^ 2 / 4096 ^ 2)) :=
          mul_le_mul hy hsle hsnn hm0
      _ = _ := by ring

/-- outer block `j = |key| ≥ 1`: `y_l ≤ Yb0 j` and `√|l|·y_l ≤ Yb1 j` -/
lemma out_y {p c : ℝ} (hc : 0 < c) {l : ℤ} (hb : ¬(-40 ≤ l ∧ l ≤ 40)) :
    |coef p c l| ≤ Yb0 p c (bkey l).natAbs ∧
      Real.sqrt |(l : ℝ)| * |coef p c l| ≤ Yb1 p c (bkey l).natAbs := by
  obtain ⟨hj1, r, hr, hL⟩ := bkey_out hb
  have hl : l ≠ 0 := by omega
  set j := (bkey l).natAbs with hjdef
  rw [y_eq_xc hc hl]
  have hsq : Real.sqrt |(l : ℝ)| = Real.sqrt ((l.natAbs : ℕ) : ℝ) := by rw [natAbs_real]
  rw [hsq]
  by_cases h50 : j ≤ 50
  · unfold Yb0 Yb1
    rw [if_neg (by omega), if_pos h50, if_neg (by omega), if_pos h50]
    have hmem : r ∈ range 80 := mem_range.2 hr
    constructor
    · rw [hL]; exact le_sup' (fun l' => xc p c (40 + 80 * (j - 1) + l' + 1)) hmem
    · rw [hL]
      exact le_sup' (fun l' => √((40 + 80 * (j - 1) + l' + 1 : ℕ) : ℝ) * xc p c (40 + 80 * (j - 1) + l' + 1))
        hmem
  · unfold Yb0 Yb1
    rw [if_neg (by omega), if_neg h50, if_neg (by omega), if_neg h50, tau0_sub hc hj1, tau1_sub hc]
    set L : ℝ := ((l.natAbs : ℕ) : ℝ) with hLdef
    have hjr : (80 : ℝ) * j - 39 ≤ L := by
      have : 80 * j ≤ l.natAbs + 39 := by omega
      have : (80 : ℝ) * j ≤ L + 39 := by rw [hLdef]; exact_mod_cast this
      linarith
    have hj51 : (51 : ℝ) ≤ j := by exact_mod_cast (by omega : 51 ≤ j)
    have hLpos : 0 < L := by linarith
    have hxc : xc p c l.natAbs ≤ 1 / (π ^ 2 * c * L ^ 2) := by
      rw [← y_eq_xc hc hl]
      have := coef_abs_le (w := p) hc hl
      rwa [← natAbs_sq_real l] at this
    have hX : 0 < π ^ 2 * c := by positivity
    have hA : 0 < 80 * (j : ℝ) - 79 := by linarith
    constructor
    · refine hxc.trans (one_div_le_one_div_of_le (by positivity) ?_)
      apply mul_le_mul_of_nonneg_left _ hX.le
      nlinarith
    · -- √L·y ≤ √L/(π²cL²) = 1/(π²c·L√L) ≤ 1/(π²c·m√m), m = 80j − 39
      set m : ℝ := 80 * (j : ℝ) - 39 with hm
      have hm41 : 41 ≤ m := by linarith
      have hki := key_ineq hm41
      have e1 : m - 40 = 80 * (j : ℝ) - 79 := by ring
      have e2 : m + 40 = 80 * (j : ℝ) + 1 := by ring
      rw [e1, e2] at hki
      have hσ := Real.sqrt_nonneg L
      have hσ2 : Real.sqrt L ^ 2 = L := Real.sq_sqrt hLpos.le
      have hσpos : 0 < Real.sqrt L := Real.sqrt_pos.2 hLpos
      have hμ : Real.sqrt m ≤ Real.sqrt L := Real.sqrt_le_sqrt hjr
      have hμpos : 0 < Real.sqrt m := Real.sqrt_pos.2 (by linarith)
      have s1 : Real.sqrt L * xc p c l.natAbs ≤ Real.sqrt L * (1 / (π ^ 2 * c * L ^ 2)) :=
        mul_le_mul_of_nonneg_left hxc hσ
      have s2 : Real.sqrt L * (1 / (π ^ 2 * c * L ^ 2)) = 1 / (π ^ 2 * c) * (1 / (L * Real.sqrt L)) := by
        rw [mul_one_div, one_div_mul_one_div, div_eq_div_iff (by positivity) (by positivity)]
        linear_combination (π ^ 2 * c * L) * Real.mul_self_sqrt hLpos.le
      have s3 : 1 / (L * Real.sqrt L) ≤ 1 / (m * Real.sqrt m) :=
        one_div_le_one_div_of_le (by positivity) (mul_le_mul hjr hμ hμpos.le hLpos.le)
      calc Real.sqrt L * xc p c l.natAbs ≤ 1 / (π ^ 2 * c) * (1 / (L * Real.sqrt L)) := s1.trans s2.le
        _ ≤ 1 / (π ^ 2 * c) * ((1 / Real.sqrt (80 * (j : ℝ) - 79) - 1 / Real.sqrt (80 * (j : ℝ) + 1)) / 40) :=
            mul_le_mul_of_nonneg_left (s3.trans hki) (by positivity)
        _ = _ := by ring

/-! ## Summing the blocks at one address index `n` -/

/-- the block value of `max y_l·(l² + n²)^{1/4}` (rank one and two) for block `k` -/
noncomputable def Mb (p c : ℝ) (n k : ℤ) : ℝ :=
  if k = 0 then Cc p c n else Yb1 p c k.natAbs + Real.sqrt |(n : ℝ)| * Yb0 p c k.natAbs

/-- the block value of `max y_l` (rank three) for block `k` -/
noncomputable def Ybk (p c : ℝ) (k : ℤ) : ℝ := if k = 0 then b2 p c else Yb0 p c k.natAbs

lemma b2_nonneg {p c : ℝ} (hc : 0 < c) : 0 ≤ b2 p c := by
  unfold b2
  exact le_trans (xc_nonneg p c hc _) (le_sup' (fun l => xc p c (l + 1)) (mem_range.2 (by norm_num : 0 < 40)))

lemma Cc_nonneg {p c : ℝ} (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (n : ℤ) : 0 ≤ Cc p c n := by
  unfold Cc
  split_ifs
  · exact zc_nonneg p c hc _
  · exact mul_nonneg (mul_nonneg (le_min hp0 (by linarith)) (Real.sqrt_nonneg _)) (by norm_num)

lemma Mb_nonneg {p c : ℝ} (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (n k : ℤ) : 0 ≤ Mb p c n k := by
  unfold Mb
  split_ifs
  · exact Cc_nonneg hc hp0 hp1 n
  · exact add_nonneg (Yb1_nonneg hc _) (mul_nonneg (Real.sqrt_nonneg _) (Yb0_nonneg hc _))

lemma Ybk_nonneg {p c : ℝ} (hc : 0 < c) (k : ℤ) : 0 ≤ Ybk p c k := by
  unfold Ybk
  split_ifs
  · exact b2_nonneg hc
  · exact Yb0_nonneg hc _

/-- every cell `l ≠ 0` lies below the values of its block -/
lemma blk_bounds {p c : ℝ} (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) {l : ℤ} (hl : l ≠ 0) (n : ℤ) :
    |coef p c l| ≤ Ybk p c (bkey l) ∧
      |coef p c l| * ((l : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4) ≤ Mb p c n (bkey l) := by
  unfold Ybk Mb
  by_cases hb : -40 ≤ l ∧ l ≤ 40
  · rw [if_pos (bkey_zero.2 hb), if_pos (bkey_zero.2 hb)]
    exact ⟨cen_y hc hl hb, cen_ys hc hp0 hp1 hl hb⟩
  · have hk : bkey l ≠ 0 := fun h => hb (bkey_zero.1 h)
    rw [if_neg hk, if_neg hk]
    obtain ⟨h1, h2⟩ := out_y (p := p) hc hb
    refine ⟨h1, ?_⟩
    have hs := sfun_le l n
    calc |coef p c l| * ((l : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4)
        ≤ |coef p c l| * (Real.sqrt |(l : ℝ)| + Real.sqrt |(n : ℝ)|) :=
          mul_le_mul_of_nonneg_left hs (abs_nonneg _)
      _ = Real.sqrt |(l : ℝ)| * |coef p c l| + Real.sqrt |(n : ℝ)| * |coef p c l| := by ring
      _ ≤ _ := add_le_add h2 (mul_le_mul_of_nonneg_left h1 (Real.sqrt_nonneg _))

lemma sum_natAbs_le (S : Finset ℤ) (g : ℕ → ℝ) (hg : ∀ j, 0 ≤ g j) :
    ∑ k ∈ S, g k.natAbs ≤ 2 * ∑ j ∈ S.image Int.natAbs, g j := by
  rw [sum_comp, mul_sum]
  refine sum_le_sum (fun j _ => ?_)
  rw [nsmul_eq_mul]
  have hc : (S.filter (fun k => k.natAbs = j)).card ≤ 2 := by
    calc (S.filter (fun k => k.natAbs = j)).card ≤ ({(j : ℤ), -(j : ℤ)} : Finset ℤ).card :=
          card_le_card (fun k hk => by
            have := (mem_filter.1 hk).2
            simp only [mem_insert, mem_singleton]
            omega)
      _ ≤ 2 := card_le_two
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast hc) (hg j)

lemma sum_ite0_le (K : Finset ℤ) {v : ℝ} (hv : 0 ≤ v) : ∑ k ∈ K, (if k = 0 then v else 0) ≤ v := by
  rw [sum_ite_eq']
  split_ifs
  · exact le_rfl
  · exact hv

lemma Ybk_sum {p c : ℝ} (hc : 0 < c) (K : Finset ℤ) : ∑ k ∈ K, Ybk p c k ≤ b2 p c + 2 * b0U p c := by
  have e : ∀ k, Ybk p c k = (if k = 0 then b2 p c else 0) + Yb0 p c k.natAbs := by
    intro k
    unfold Ybk
    by_cases h : k = 0
    · subst h
      have : Yb0 p c 0 = 0 := by unfold Yb0; simp
      simp [this]
    · simp [h]
  rw [sum_congr rfl (fun k _ => e k), sum_add_distrib]
  have h1 := sum_ite0_le K (b2_nonneg (p := p) hc)
  have h2 := sum_natAbs_le K (Yb0 p c) (Yb0_nonneg hc)
  have h3 := Yb0_sum hc (K.image Int.natAbs) (p := p)
  linarith

lemma Mb_sum {p c : ℝ} (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (n : ℤ) (K : Finset ℤ) :
    ∑ k ∈ K, Mb p c n k ≤ Cc p c n + 2 * (b1U p c + Real.sqrt |(n : ℝ)| * b0U p c) := by
  have e : ∀ k, Mb p c n k = (if k = 0 then Cc p c n else 0) + Yb1 p c k.natAbs +
      Real.sqrt |(n : ℝ)| * Yb0 p c k.natAbs := by
    intro k
    unfold Mb
    by_cases h : k = 0
    · subst h
      have h0 : Yb0 p c 0 = 0 := by unfold Yb0; simp
      have h1 : Yb1 p c 0 = 0 := by unfold Yb1; simp
      simp [h0, h1]
    · simp [h]
  rw [sum_congr rfl (fun k _ => e k), sum_add_distrib, sum_add_distrib, ← mul_sum]
  have h1 := sum_ite0_le K (Cc_nonneg hc hp0 hp1 n)
  have h2 := sum_natAbs_le K (Yb1 p c) (Yb1_nonneg hc)
  have h3 := Yb1_sum hc (K.image Int.natAbs) (p := p)
  have h4 := sum_natAbs_le K (Yb0 p c) (Yb0_nonneg hc)
  have h5 := Yb0_sum hc (K.image Int.natAbs) (p := p)
  have h6 : Real.sqrt |(n : ℝ)| * ∑ k ∈ K, Yb0 p c k.natAbs ≤ Real.sqrt |(n : ℝ)| * (2 * b0U p c) :=
    mul_le_mul_of_nonneg_left (by linarith) (Real.sqrt_nonneg _)
  nlinarith

/-- finite sums of the weights are below the finite upper values -/
lemma fin_u {a h : ℝ} (hh : 0 < h) (S : Finset ℤ) :
    ∑ n ∈ S, (if n = 0 then 0 else |coef a h n|) ≤ uU a h := by
  have hs : Summable (fun n : ℤ => if n = 0 then 0 else |coef a h n|) :=
    Summable.of_nonneg_of_le (fun n => by split_ifs <;> [exact le_rfl; exact abs_nonneg _])
      (fun n => by split_ifs <;> [exact abs_nonneg _; exact le_rfl]) (coef_summable hh)
  exact (hs.sum_le_tsum S (fun n _ => by split_ifs <;> [exact le_rfl; exact abs_nonneg _])).trans
    (u_le_uU hh)

lemma fin_u1 {a h : ℝ} (hh : 0 < h) (S : Finset ℤ) :
    ∑ n ∈ S, (if n = 0 then 0 else Real.sqrt |(n : ℝ)| * |coef a h n|) ≤ u1U a h := by
  have hs : Summable (fun n : ℤ => if n = 0 then 0 else Real.sqrt |(n : ℝ)| * |coef a h n|) :=
    Summable.of_nonneg_of_le (fun n => by split_ifs <;> positivity)
      (fun n => by split_ifs <;> [positivity; exact le_rfl]) (sqrt_coef_summable hh)
  exact (hs.sum_le_tsum S (fun n _ => by split_ifs <;> positivity)).trans (u1_le_u1U hh)

lemma fin_tail {a h : ℝ} (hh : 0 < h) (S : Finset ℤ) :
    ∑ n ∈ S, (if ((4096 : ℕ) : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef a h n| else 0) ≤
      4 / (π ^ 2 * h * 64) := by
  have hs : Summable (fun n : ℤ => if ((4096 : ℕ) : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef a h n| else 0) :=
    Summable.of_nonneg_of_le (fun n => by split_ifs <;> positivity)
      (fun n => by split_ifs <;> [exact le_rfl; positivity]) (sqrt_coef_summable hh)
  have ht := (coef_tails (w := a) hh 4096 (by norm_num)).2
  rw [sqrt4096] at ht
  exact (hs.sum_le_tsum S (fun n _ => by split_ifs <;> positivity)).trans ht

lemma fin_CU {w h p c : ℝ} (hh : 0 < h) (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (S : Finset ℤ) :
    ∑ n ∈ S, (if n = 0 then 0 else |coef w h n| * Cc p c n) ≤ CU w h p c := by
  set g : ℕ → ℝ := fun j => if 1 ≤ j ∧ j ≤ 4096 then xc w h j * zc p c j else 0 with hg
  set K0 : ℝ := min p (1 - p) * (1 + 40 ^ 2 / 4096 ^ 2) with hK0
  have hK0nn : 0 ≤ K0 := mul_nonneg (le_min hp0 (by linarith)) (by norm_num)
  have hg0 : ∀ j, 0 ≤ g j := fun j => by
    simp only [hg]; split_ifs
    · exact mul_nonneg (xc_nonneg w h hh _) (zc_nonneg p c hc _)
    · exact le_rfl
  have e : ∀ n : ℤ, (if n = 0 then 0 else |coef w h n| * Cc p c n) =
      g n.natAbs + K0 * (if ((4096 : ℕ) : ℤ) < |n| then Real.sqrt |(n : ℝ)| * |coef w h n| else 0) := by
    intro n
    have habs : |n| = (n.natAbs : ℤ) := Int.abs_eq_natAbs n
    by_cases hn : n = 0
    · subst hn; simp [hg]
    · rw [if_neg hn]
      unfold Cc
      by_cases hN : n.natAbs ≤ 4096
      · rw [if_pos hN, if_neg (by rw [habs]; omega), mul_zero, add_zero]
        simp only [hg]
        rw [if_pos ⟨by omega, hN⟩, y_eq_xc hh hn]
      · rw [if_neg hN, if_pos (by rw [habs]; omega)]
        simp only [hg]
        rw [if_neg (by omega), zero_add, hK0]
        ring
  rw [sum_congr rfl (fun n _ => e n), sum_add_distrib, ← mul_sum]
  have h1 := sum_natAbs_le S g hg0
  have h2 : ∑ j ∈ S.image Int.natAbs, g j ≤ ∑ j ∈ range 4097, g j := by
    rw [← sum_filter_of_ne (p := fun j => j < 4097) (fun j _ hj => by
      by_contra hlt
      apply hj
      simp only [hg]
      rw [if_neg (by omega)])]
    exact sum_le_sum_of_subset_of_nonneg (fun j hj => mem_range.2 (mem_filter.1 hj).2)
      (fun j _ _ => hg0 j)
  have h3 : ∑ j ∈ range 4097, g j = ∑ k ∈ range 4096, xc w h (k + 1) * zc p c (k + 1) := by
    rw [show (4097 : ℕ) = 4096 + 1 from rfl, sum_range_succ']
    have : g 0 = 0 := by simp [hg]
    rw [this, add_zero]
    refine sum_congr rfl (fun k hk => ?_)
    have := mem_range.1 hk
    simp only [hg]
    rw [if_pos ⟨by omega, by omega⟩]
  have h4 := fin_tail (a := w) hh S
  have h5 := mul_le_mul_of_nonneg_left h4 hK0nn
  have h6 : K0 * (4 / (π ^ 2 * h * 64)) = 4 / (π ^ 2 * h * 64) * min p (1 - p) * (1 + 40 ^ 2 / 4096 ^ 2) := by
    rw [hK0]; ring
  unfold CU
  linarith [h1, h2, h3, h5, h6]

/-- the mixed modes at one address index `n ≠ 0`, summed over any finite set of cells -/
lemma inner_le {Z : ℕ} (hZ : 0 < Z) (R : ℤ) {a : ℝ} (ha : 1 / (Z : ℝ) ≤ a) {p c : ℝ} (hc : 0 < c)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (n : ℤ) (S : Finset ℤ) :
    ∑ l ∈ S, (if l ≠ 0 then |coef p c l| * kap Z R a l n else 0) ≤
      2 * cA a * (Cc p c n + 2 * (b1U p c + Real.sqrt |(n : ℝ)| * b0U p c)) + cU a * uU p c +
        (cV a - cU a) * (b2 p c + 2 * b0U p c) := by
  have hZr : (0 : ℝ) < Z := by exact_mod_cast hZ
  have ha0 : 0 < a := lt_of_lt_of_le (by positivity) ha
  have hA0 : 0 ≤ cA a := by unfold cA; positivity
  have hU0 : 0 ≤ cU a := le_min (cV_nonneg a) (cW_nonneg ha0.le)
  have hUV : cU a ≤ cV a := min_le_left _ _
  have hfib1 := (sum_fiberwise_of_maps_to (fun l (hl : l ∈ S) => mem_image_of_mem bkey hl)
    (fun l => if l ≠ 0 then |coef p c l| * kap Z R a l n else 0)).symm
  have hfib2 := sum_fiberwise_of_maps_to (fun l (hl : l ∈ S) => mem_image_of_mem bkey hl)
    (fun l => if l ≠ 0 then |coef p c l| else 0)
  beta_reduce at hfib1 hfib2
  have hblk : ∀ k ∈ S.image bkey,
      ∑ l ∈ S.filter (fun l => bkey l = k), (if l ≠ 0 then |coef p c l| * kap Z R a l n else 0) ≤
        2 * (cA a * Mb p c n k) +
          cU a * ∑ l ∈ S.filter (fun l => bkey l = k), (if l ≠ 0 then |coef p c l| else 0) +
          (cV a - cU a) * Ybk p c k := by
    intro k _
    rw [← sum_filter, ← sum_filter]
    have hdiam : ∀ l ∈ (S.filter (fun l => bkey l = k)).filter (fun l => l ≠ 0),
        ∀ l' ∈ (S.filter (fun l => bkey l = k)).filter (fun l => l ≠ 0), l' - l ≤ 80 :=
      fun l hl l' hl' => bkey_diam (by
        rw [(mem_filter.1 (mem_filter.1 hl).1).2, (mem_filter.1 (mem_filter.1 hl').1).2])
    refine block_sum _ (fun l => |coef p c l|) (fun l => kap Z R a l n) (fun l _ => abs_nonneg _)
      ?_ ?_ (Ybk_nonneg hc k) (mul_nonneg hA0 (Mb_nonneg hc hp0 hp1 n k)) hUV hU0
      (card_V hZ R n ha _ hdiam) (card_U hZ R n ha _ hdiam)
    · intro l hl
      have hl0 := (mem_filter.1 hl).2
      have hk := (mem_filter.1 (mem_filter.1 hl).1).2
      have hb := (blk_bounds hc hp0 hp1 hl0 n).2
      rw [hk] at hb
      have hkap : kap Z R a l n ≤ cA a * ((l : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4) := min_le_right _ _
      calc |coef p c l| * kap Z R a l n
          ≤ |coef p c l| * (cA a * ((l : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4)) :=
            mul_le_mul_of_nonneg_left hkap (abs_nonneg _)
        _ = cA a * (|coef p c l| * ((l : ℝ) ^ 2 + (n : ℝ) ^ 2) ^ ((1 : ℝ) / 4)) := by ring
        _ ≤ cA a * Mb p c n k := mul_le_mul_of_nonneg_left hb hA0
    · intro l hl
      have hl0 := (mem_filter.1 hl).2
      have hk := (mem_filter.1 (mem_filter.1 hl).1).2
      have hb := (blk_bounds hc hp0 hp1 hl0 n).1
      rwa [hk] at hb
  have hsum := sum_le_sum hblk
  have hdist : ∑ k ∈ S.image bkey, (2 * (cA a * Mb p c n k) +
        cU a * ∑ l ∈ S.filter (fun l => bkey l = k), (if l ≠ 0 then |coef p c l| else 0) +
        (cV a - cU a) * Ybk p c k) =
      2 * cA a * ∑ k ∈ S.image bkey, Mb p c n k +
        cU a * ∑ k ∈ S.image bkey, ∑ l ∈ S.filter (fun l => bkey l = k), (if l ≠ 0 then |coef p c l| else 0) +
        (cV a - cU a) * ∑ k ∈ S.image bkey, Ybk p c k := by
    rw [sum_add_distrib, sum_add_distrib]
    simp only [← mul_sum]
    ring
  have h1 := Mb_sum hc hp0 hp1 n (S.image bkey)
  have h2 := Ybk_sum hc (S.image bkey) (p := p)
  have h3 : ∑ l ∈ S, (if l ≠ 0 then |coef p c l| else 0) ≤ uU p c := by
    have := fin_u (a := p) hc S
    refine le_trans (le_of_eq (sum_congr rfl (fun l _ => ?_))) this
    by_cases hl : l = 0 <;> simp [hl]
  have g1 := mul_le_mul_of_nonneg_left h1 hA0
  have g2 := mul_le_mul_of_nonneg_left h3 hU0
  have g3 := mul_le_mul_of_nonneg_left h2 (by linarith : (0 : ℝ) ≤ cV a - cU a)
  rw [hfib2] at hdist
  linarith [hfib1, hsum, hdist, g1, g2, g3]

/-- the outer sum over the address index `n` -/
lemma fin_outer {w h p c a : ℝ} (hh : 0 < h) (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (ha0 : 0 ≤ a)
    (S : Finset ℤ) :
    ∑ n ∈ S, (if n = 0 then 0 else |coef w h n| *
        (2 * cA a * (Cc p c n + 2 * (b1U p c + Real.sqrt |(n : ℝ)| * b0U p c)) + cU a * uU p c +
          (cV a - cU a) * (b2 p c + 2 * b0U p c))) ≤
      2 * cA a * (CU w h p c + 2 * (b0U p c * u1U w h + b1U p c * uU w h)) + cU a * uU w h * uU p c +
        (cV a - cU a) * uU w h * (b2 p c + 2 * b0U p c) := by
  have hA0 : 0 ≤ cA a := by unfold cA; positivity
  have hU0 : 0 ≤ cU a := le_min (cV_nonneg a) (cW_nonneg ha0)
  have hUV : cU a ≤ cV a := min_le_left _ _
  set K' := cU a * uU p c + (cV a - cU a) * (b2 p c + 2 * b0U p c) with hK'
  have hK'0 : 0 ≤ K' := add_nonneg (mul_nonneg hU0 (uU_nonneg p c hc))
    (mul_nonneg (by linarith) (add_nonneg (b2_nonneg hc) (by have := b0U_nonneg p c hc; linarith)))
  have e : ∀ n : ℤ, (if n = 0 then 0 else |coef w h n| *
        (2 * cA a * (Cc p c n + 2 * (b1U p c + Real.sqrt |(n : ℝ)| * b0U p c)) + cU a * uU p c +
          (cV a - cU a) * (b2 p c + 2 * b0U p c))) =
      2 * cA a * (if n = 0 then 0 else |coef w h n| * Cc p c n) +
        4 * cA a * b1U p c * (if n = 0 then 0 else |coef w h n|) +
        4 * cA a * b0U p c * (if n = 0 then 0 else Real.sqrt |(n : ℝ)| * |coef w h n|) +
        K' * (if n = 0 then 0 else |coef w h n|) := by
    intro n
    by_cases hn : n = 0
    · simp [hn]
    · simp only [hn, if_false, hK']
      ring
  rw [sum_congr rfl (fun n _ => e n), sum_add_distrib, sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum,
    ← mul_sum, ← mul_sum]
  have g1 := mul_le_mul_of_nonneg_left (fin_CU (w := w) hh hc hp0 hp1 S) (by positivity : (0 : ℝ) ≤ 2 * cA a)
  have g2 := mul_le_mul_of_nonneg_left (fin_u (a := w) hh S)
    (by have := b1U_nonneg p c hc; positivity : (0 : ℝ) ≤ 4 * cA a * b1U p c)
  have g3 := mul_le_mul_of_nonneg_left (fin_u1 (a := w) hh S)
    (by have := b0U_nonneg p c hc; positivity : (0 : ℝ) ≤ 4 * cA a * b0U p c)
  have g4 := mul_le_mul_of_nonneg_left (fin_u (a := w) hh S) hK'0
  have : 2 * cA a * CU w h p c + 4 * cA a * b1U p c * uU w h + 4 * cA a * b0U p c * u1U w h + K' * uU w h =
      2 * cA a * (CU w h p c + 2 * (b0U p c * u1U w h + b1U p c * uU w h)) + cU a * uU w h * uU p c +
        (cV a - cU a) * uU w h * (b2 p c + 2 * b0U p c) := by rw [hK']; ring
  linarith

/-! ## S3: the block and central estimates of (1) -/

/-- **S3** (divisor-ranks §1 (1), rank lemma and weighted estimate): `S3Est` holds for every pair of trapezoids
with `0 < h`, `0 < c`, `0 ≤ p ≤ 1`, and every `a` -/
theorem s3est {w h p c a : ℝ} (hh : 0 < h) (hc : 0 < c) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : S3Est w h p c a := by
  intro Z R hZ _ ha
  have hZr : (0 : ℝ) < Z := by exact_mod_cast hZ
  have ha0 : 0 < a := lt_of_lt_of_le (by positivity) ha
  set F : ℤ × ℤ → ℝ := fun ij => if ij.1 ≠ 0 ∧ ij.2 ≠ 0 then
    |coef w h ij.2| * |coef p c ij.1| * kap Z R a ij.1 ij.2 else 0 with hFdef
  have hkap : ∀ l n, 0 ≤ kap Z R a l n := fun l n => le_min (by positivity) (by unfold cA; positivity)
  have hF0 : 0 ≤ F := by
    intro ij
    show (0 : ℝ) ≤ F ij
    simp only [hFdef]
    split_ifs
    · exact mul_nonneg (mul_nonneg (abs_nonneg _) (abs_nonneg _)) (hkap _ _)
    · exact le_rfl
  have hfin : ∀ s : Finset (ℤ × ℤ), ∑ ij ∈ s, F ij ≤
      2 * cA a * (CU w h p c + 2 * (b0U p c * u1U w h + b1U p c * uU w h)) + cU a * uU w h * uU p c +
        (cV a - cU a) * uU w h * (b2 p c + 2 * b0U p c) := by
    intro s
    have hsub : s ⊆ s.image Prod.fst ×ˢ s.image Prod.snd :=
      fun ij hij => mem_product.2 ⟨mem_image_of_mem _ hij, mem_image_of_mem _ hij⟩
    calc ∑ ij ∈ s, F ij ≤ ∑ ij ∈ s.image Prod.fst ×ˢ s.image Prod.snd, F ij :=
          sum_le_sum_of_subset_of_nonneg hsub (fun ij _ _ => hF0 ij)
      _ = ∑ n ∈ s.image Prod.snd, ∑ l ∈ s.image Prod.fst, F (l, n) := sum_product_right _ _ _
      _ ≤ ∑ n ∈ s.image Prod.snd, (if n = 0 then 0 else |coef w h n| *
            (2 * cA a * (Cc p c n + 2 * (b1U p c + Real.sqrt |(n : ℝ)| * b0U p c)) + cU a * uU p c +
              (cV a - cU a) * (b2 p c + 2 * b0U p c))) := by
          refine sum_le_sum (fun n _ => ?_)
          by_cases hn : n = 0
          · subst hn; simp [hFdef]
          · rw [if_neg hn]
            have e : ∑ l ∈ s.image Prod.fst, F (l, n) =
                |coef w h n| * ∑ l ∈ s.image Prod.fst, (if l ≠ 0 then |coef p c l| * kap Z R a l n else 0) := by
              rw [mul_sum]
              refine sum_congr rfl (fun l _ => ?_)
              by_cases hl : l = 0
              · subst hl; simp [hFdef]
              · simp only [hFdef]
                rw [if_pos ⟨hl, hn⟩, if_pos hl]
                ring
            rw [e]
            exact mul_le_mul_of_nonneg_left (inner_le hZ R ha hc hp0 hp1 n _) (abs_nonneg _)
      _ ≤ _ := fin_outer hh hc hp0 hp1 ha0.le _
  exact ⟨summable_of_sum_le hF0 hfin, Real.tsum_le_of_sum_le hF0 hfin⟩

/-- the instance that `test_sep'` (`R8STest`) takes as `hS3`, under T1's own hypotheses on the trapezoids -/
theorem s3est_row {w h p c : ℝ} (Qp : ℕ) (hh : 0 < h) (hc : 0 < c) (hcp : c ≤ p) (hp1 : p + c < 1) :
    S3Est w h p c (7 * Qp ^ 2 / M55) :=
  s3est hh hc (by linarith) (by linarith)

/-- T1 with `hS3` discharged: builder A's `test_sep'` without its rule-3 hypothesis, i.e. the frozen `test_sep`
plus `2 < f·M55` (A's rule-5 change) and nothing else -/
theorem test_sep_full {m x E : ℕ} {ε A : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hE : 8 ≤ E) (hEm : E ≤ m)
    (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ) (hF : ∀ k : ℤ, F k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ)
    (hX : Int.gcd X m = 7)
    {q Qp T : ℕ} (hq1 : 1 ≤ q) (hqQ : q ≤ Qp) (hQp : Qp ≤ 80) (k₀ : ℤ) (hT : 1 ≤ T)
    (t : ℤ → ℝ) (κ₀ κ₁ d₀ : ℝ) (ht : ∀ j : ℤ, t j = κ₀ + κ₁ * j) (htd : ∀ j : ℤ, |j| < T → |t j| ≤ d₀)
    (hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ, F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J)
    (hwin : CrossWin m x E ε A F (k₀ - q * ((T : ℤ) - 1)) (k₀ + q * ((T : ℤ) - 1)))
    {w h p c f : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
    (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m) (hplat : d₀ + 2 * gN m x / M55 ≤ p - c)
    (hf : 0 < f) (hfT : f * m - 1 ≤ T)
    (hfM : 2 < f * M55) :
    ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
      u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧ b1 ≤ b1U p c ∧
      w - p ≤ Err 7 Qp 7 w p c f u u1 v v1 C b0 b1 :=
  test_sep' hm hx1 hxm hg hε hE hEm F X β γ hF hX hq1 hqQ hQp k₀ hT t κ₀ κ₁ d₀ ht htd hcong hwin hh hhw hc hcp
    hw1 hp1 harc hplat hf hfT hfM (s3est_row Qp hh hc hcp hp1)

end F12S.R8.S
