import R8SMiddle

/-!
# Round 8, leg S11: S8 `stage_pair` (heavy-seven §4 "Both gcds seven") (`R8SPair`)

Both digits with `g = 7` and both runs at least `⌈.085m⌉`, `m = 7·2^i`:
1. S6 for both ends (`7m ∣ x³ ∓ 49`) and `16 ∣ m` give `a + c = m` (equal signs: `m ∣ a − c`; opposite: `m ∣ a + c`);
2. the first middle segment has the cube `X = Σ_{f>v} Y_f = 3ac² − 2c³ ≡ 5a³ ≡ ±245 (mod 7m)`, so
   `gcd(X, m) = 7`, `m ∤ X`; all `Y_f` are multiples of `7`;
3. W2 `middle_runs`: the high square of `a` misses the middle cube labels `⌊b{Fmid k/m}⌋`; `Fmid` is quadratic with
   binomial coefficient `X`; modulo `7` its residue moves by `∓245/m` per step, so a point `k₀` of the segment has a
   residue in `[0, 245/m)`, and along `k₀ + j`, `|j| < T`, the lift is affine with `|t| ≤ 245·T/m`;
4. T1 `test_sep` (row 6) gives `w − p ≤ Err`; the row says `Err < w − p`.

T1 and S6 are explicit hypotheses (`hT1`, `hS6`, brief rule 3): `hT1` has the type of builder A's announced
`test_sep'` (the frozen T1 plus `2 < f·M55`), `hS6` the frozen type of S6. `⌈85m/1000⌉` is written as
`cdiv (85 * m) 1000` (the sketch's `E85`, which no shared file defines yet); the two are equal by `rfl`.
-/

set_option linter.unusedVariables false

namespace F12S.R8.S

open Real Finset F12S Lumen.Address Niceness F12S.Next.C0

local notation "PC" => Polynomial.C
local notation "PX" => (Polynomial.X : Polynomial ℤ)

/-! ## Arithmetic of two `g = 7` digits -/

theorem pair_seven_dvd {i x : ℕ} (hg : gN (7 * 2 ^ i) x = 7) : 7 ∣ x := by
  have h : 7 ∣ x ^ 2 := by
    have := Nat.gcd_dvd_right (7 * 2 ^ i) (x ^ 2)
    unfold gN at hg; rw [hg] at this; exact this
  exact (Nat.prime_seven).dvd_of_dvd_pow h

theorem pair_odd {i x : ℕ} (hi : 2 ≤ i) (hg : gN (7 * 2 ^ i) x = 7) : Odd x := by
  rcases Nat.even_or_odd x with h | h
  · exfalso
    obtain ⟨y, rfl⟩ := h
    have h4 : 4 ∣ 7 * 2 ^ i := by
      have : 4 ∣ 2 ^ i := by
        have := pow_dvd_pow 2 hi
        simpa using this
      exact Dvd.dvd.mul_left this 7
    have h4' : 4 ∣ (y + y) ^ 2 := ⟨y ^ 2, by ring⟩
    have := Nat.dvd_gcd h4 h4'
    unfold gN at hg; rw [hg] at this; omega
  · exact h

theorem pair_coprime_odd (i : ℕ) {n : ℤ} (h : Odd n) : IsCoprime ((2 : ℤ) ^ i) n := by
  obtain ⟨k, rfl⟩ := h
  exact IsCoprime.pow_left ⟨-k, 1, by ring⟩

/-- equal signs are impossible, opposite signs give `a + c = m` -/
theorem pair_sum {i a c : ℕ} (hi : 2 ≤ i) (ha1 : 1 ≤ a) (ham : a < 7 * 2 ^ i) (hc1 : 1 ≤ c) (hcm : c < 7 * 2 ^ i)
    (hac : a ≠ c) (hga : gN (7 * 2 ^ i) a = 7) (hgc : gN (7 * 2 ^ i) c = 7)
    (hA : (7 * 7 * 2 ^ i : ℤ) ∣ (a : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (a : ℤ) ^ 3 + 49)
    (hC : (7 * 7 * 2 ^ i : ℤ) ∣ (c : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (c : ℤ) ^ 3 + 49) :
    a + c = 7 * 2 ^ i := by
  obtain ⟨a7, ha7⟩ := pair_seven_dvd hga
  obtain ⟨c7, hc7⟩ := pair_seven_dvd hgc
  obtain ⟨p, hp⟩ := pair_odd hi hga
  obtain ⟨q, hq⟩ := pair_odd hi hgc
  have hP : IsCoprime ((2 : ℤ) ^ i) 7 := pair_coprime_odd i ⟨3, by norm_num⟩
  have hoddP : Odd ((a : ℤ) ^ 2 + a * c + (c : ℤ) ^ 2) := by
    refine ⟨2 * p ^ 2 + 2 * p * q + 2 * q ^ 2 + 3 * p + 3 * q + 1, ?_⟩
    have ha' : (a : ℤ) = 2 * p + 1 := by exact_mod_cast hp
    have hc' : (c : ℤ) = 2 * q + 1 := by exact_mod_cast hq
    rw [ha', hc']; ring
  have hoddM : Odd ((a : ℤ) ^ 2 - a * c + (c : ℤ) ^ 2) := by
    refine ⟨2 * p ^ 2 - 2 * p * q + 2 * q ^ 2 + p + q, ?_⟩
    have ha' : (a : ℤ) = 2 * p + 1 := by exact_mod_cast hp
    have hc' : (c : ℤ) = 2 * q + 1 := by exact_mod_cast hq
    rw [ha', hc']; ring
  have h7a : (7 : ℤ) ∣ a := ⟨a7, by exact_mod_cast ha7⟩
  have h7c : (7 : ℤ) ∣ c := ⟨c7, by exact_mod_cast hc7⟩
  have hPdvd : ∀ y : ℤ, (7 * 7 * 2 ^ i : ℤ) ∣ y → (2 : ℤ) ^ i ∣ y :=
    fun y h => (Dvd.intro_left _ (by ring : (49 : ℤ) * 2 ^ i = 7 * 7 * 2 ^ i)).trans h
  -- equal signs
  have heq : ∀ y : ℤ, (7 * 7 * 2 ^ i : ℤ) ∣ (a : ℤ) ^ 3 - y → (7 * 7 * 2 ^ i : ℤ) ∣ (c : ℤ) ^ 3 - y → False := by
    intro y h1 h2
    have h3 := hPdvd _ (dvd_sub h1 h2)
    have e : (a : ℤ) ^ 3 - y - ((c : ℤ) ^ 3 - y) = ((a : ℤ) - c) * ((a : ℤ) ^ 2 + a * c + (c : ℤ) ^ 2) := by ring
    rw [e] at h3
    have h4 : (2 : ℤ) ^ i ∣ (a : ℤ) - c := (pair_coprime_odd i hoddP).dvd_of_dvd_mul_right h3
    have h5 : (7 : ℤ) * 2 ^ i ∣ (a : ℤ) - c := (hP.symm).mul_dvd (dvd_sub h7a h7c) h4
    have h6 : (a : ℤ) - c = 0 := by
      apply Int.eq_zero_of_abs_lt_dvd h5
      have : (a : ℤ) < 7 * 2 ^ i := by exact_mod_cast ham
      have : (c : ℤ) < 7 * 2 ^ i := by exact_mod_cast hcm
      rw [abs_lt]; constructor <;> linarith [(Nat.cast_nonneg a : (0 : ℤ) ≤ a), (Nat.cast_nonneg c : (0 : ℤ) ≤ c)]
    exact hac (by exact_mod_cast (sub_eq_zero.mp h6))
  -- opposite signs
  have hopp : ∀ y : ℤ, (7 * 7 * 2 ^ i : ℤ) ∣ (a : ℤ) ^ 3 - y → (7 * 7 * 2 ^ i : ℤ) ∣ (c : ℤ) ^ 3 + y →
      a + c = 7 * 2 ^ i := by
    intro y h1 h2
    have h3 := hPdvd _ (dvd_add h1 h2)
    have e : (a : ℤ) ^ 3 - y + ((c : ℤ) ^ 3 + y) = ((a : ℤ) + c) * ((a : ℤ) ^ 2 - a * c + (c : ℤ) ^ 2) := by ring
    rw [e] at h3
    have h4 : (2 : ℤ) ^ i ∣ (a : ℤ) + c := (pair_coprime_odd i hoddM).dvd_of_dvd_mul_right h3
    obtain ⟨k, hk⟩ := (hP.symm).mul_dvd (dvd_add h7a h7c) h4
    have hpos : (0 : ℤ) < 2 ^ i := by positivity
    have ha' : (a : ℤ) < 7 * 2 ^ i := by exact_mod_cast ham
    have hc' : (c : ℤ) < 7 * 2 ^ i := by exact_mod_cast hcm
    have ha1' : (1 : ℤ) ≤ a := by exact_mod_cast ha1
    have hk1 : 0 < k := by
      by_contra h
      have : 7 * 2 ^ i * k ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) (by omega)
      linarith [(Nat.cast_nonneg c : (0 : ℤ) ≤ c)]
    have hk2 : k < 2 := by
      by_contra h
      have : 7 * 2 ^ i * 2 ≤ 7 * 2 ^ i * k := mul_le_mul_of_nonneg_left (by omega) (by positivity)
      linarith
    have : k = 1 := by omega
    rw [this, mul_one] at hk
    exact_mod_cast hk
  rcases hA with hA | hA <;> rcases hC with hC | hC
  · exact (heq 49 hA hC).elim
  · exact hopp 49 hA hC
  · have hA' : (7 * 7 * 2 ^ i : ℤ) ∣ (a : ℤ) ^ 3 - (-49) := by simpa using hA
    have hC' : (7 * 7 * 2 ^ i : ℤ) ∣ (c : ℤ) ^ 3 + (-49) := by simpa [sub_eq_add_neg] using hC
    exact hopp (-49) hA' hC'
  · have hA' : (7 * 7 * 2 ^ i : ℤ) ∣ (a : ℤ) ^ 3 - (-49) := by simpa using hA
    have hC' : (7 * 7 * 2 ^ i : ℤ) ∣ (c : ℤ) ^ 3 - (-49) := by simpa using hC
    exact (heq (-49) hA' hC').elim

/-! ## The middle cube `X` -/

/-- `X = Σ_{f>v} Y_f = 3ac² − 2c³` -/
theorem pair_X_eq {a c u v : ℕ} (hw : 1 ≤ min u v) :
    ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f =
      3 * (a : ℤ) * (c : ℤ) ^ 2 - 2 * (c : ℤ) ^ 3 := by
  set w := min u v with hw'
  obtain ⟨p, hp⟩ : ∃ p, v = w + p := ⟨v - w, by omega⟩
  obtain ⟨q, hq⟩ : ∃ q, u = w + q := ⟨u - w, by omega⟩
  set Pz : Polynomial ℤ := (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v - PC (c : ℤ)) ^ 3 with hPz
  set Plow : Polynomial ℤ := PC (-(c : ℤ) ^ 3) + PC (3 * (c : ℤ) ^ 2 * ((c : ℤ) - a)) * PX ^ v with hPlow
  have hsplit : Pz = Plow + PX ^ (v + w) * midG a c w p q := mid_poly_split (a : ℤ) (c : ℤ) hp hq
  have hcoefLow : ∀ f, f ≤ v → Pz.coeff f = Plow.coeff f := by
    intro f hf
    rw [hsplit, Polynomial.coeff_add, Polynomial.coeff_X_pow_mul', if_neg (by omega), add_zero]
  have hbase : (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v - PC (c : ℤ)).natDegree ≤ u + v := by
    refine (Polynomial.natDegree_sub_le _ _).trans (max_le ((Polynomial.natDegree_add_le _ _).trans
      (max_le (Polynomial.natDegree_C_mul_X_pow_le _ _) ((Polynomial.natDegree_C_mul_X_pow_le _ _).trans
        (by omega)))) (by simp))
  have hdeg : Pz.natDegree < 3 * (u + v) + 1 := by
    have h3 : Pz.natDegree ≤ 3 * (PC (a : ℤ) * PX ^ (u + v) + PC ((c : ℤ) - a) * PX ^ v -
        PC (c : ℤ)).natDegree := Polynomial.natDegree_pow_le
    omega
  have hdegL : Plow.natDegree < v + 1 := by
    have : Plow.natDegree ≤ v := (Polynomial.natDegree_add_le _ _).trans
      (max_le (by simp) (Polynomial.natDegree_C_mul_X_pow_le _ _))
    omega
  have hS : (Finset.range (3 * (u + v) + 1)).filter (fun f => ¬ v < f) = Finset.range (v + 1) := by
    ext f; simp only [mem_filter, mem_range]; omega
  have e1 := Polynomial.eval_eq_sum_range' hdeg (1 : ℤ)
  have e2 := Polynomial.eval_eq_sum_range' hdegL (1 : ℤ)
  rw [← Finset.sum_filter_add_sum_filter_not (Finset.range (3 * (u + v) + 1)) (fun f => v < f), hS] at e1
  have h0 : Pz.eval 1 = 0 := by
    simp only [hPz, Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_sub, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_X, one_pow]
    ring
  have hL : Plow.eval 1 = -(c : ℤ) ^ 3 + 3 * (c : ℤ) ^ 2 * ((c : ℤ) - a) := by simp [hPlow]
  have hlow : ∑ f ∈ Finset.range (v + 1), Pz.coeff f * 1 ^ f = ∑ f ∈ Finset.range (v + 1), Plow.coeff f * 1 ^ f :=
    Finset.sum_congr rfl (fun f hf => by rw [hcoefLow f (by simp at hf; omega)])
  rw [hlow, ← e2, h0, hL] at e1
  have : ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f =
      ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), Pz.coeff f * 1 ^ f := by
    apply Finset.sum_congr rfl; intro f _; rw [one_pow, mul_one]; rfl
  rw [this]
  linarith

/-- all coefficients are multiples of `7` when `7 ∣ a`, `7 ∣ c` -/
theorem pair_coeff_dvd {a c u v : ℕ} (ha : 7 ∣ a) (hc : 7 ∣ c) (f : ℕ) : (7 : ℤ) ∣ cubeCoef a c u v f := by
  obtain ⟨a1, rfl⟩ := ha
  obtain ⟨c1, rfl⟩ := hc
  have e : (PC (((7 * a1 : ℕ)) : ℤ) * PX ^ (u + v) + PC ((((7 * c1 : ℕ)) : ℤ) - ((7 * a1 : ℕ) : ℤ)) * PX ^ v -
      PC (((7 * c1 : ℕ)) : ℤ)) ^ 3 =
      PC 343 * (PC (a1 : ℤ) * PX ^ (u + v) + PC ((c1 : ℤ) - a1) * PX ^ v - PC (c1 : ℤ)) ^ 3 := by
    push_cast
    simp only [map_mul, map_sub, map_ofNat]
    ring
  unfold cubeCoef
  rw [e, Polynomial.coeff_C_mul]
  exact ⟨49 * _, by ring⟩

/-! ## `Fmid` as a quadratic, and its integer part -/

/-- `Fmid k = X/m² + (W − (k + 1)X)/m + Q(k)` with an integer `Q(k)` -/
theorem pair_Fmid_int (m a c u v : ℕ) (k : ℤ) :
    Fmid m a c u v k =
      (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f) : ℤ) : ℝ) / (m : ℝ) ^ 2 +
      ((((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), (f : ℤ) * cubeCoef a c u v f) : ℤ) : ℝ) -
        ((k : ℝ) + 1) * (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f) : ℤ) : ℝ))
        / m +
      (Int.cast (∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
        (cubeCoef a c u v f * ((((f : ℤ) - k - 1) * ((f : ℤ) - k - 1 - 1)) / 2))) : ℝ) := by
  simp only [Fmid, Int.cast_sum, Int.cast_mul, Int.cast_natCast]
  congr 1
  apply Finset.sum_congr rfl
  intro f _
  rw [Int.cast_div (Int.even_mul_pred_self _).two_dvd (by norm_num)]
  push_cast
  ring

/-- `Fmid` is quadratic in `k` with binomial coefficient `X` -/
theorem pair_Fmid_quad (m a c u v : ℕ) (k : ℤ) :
    Fmid m a c u v k =
      (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f) : ℤ) : ℝ) *
          ((k : ℝ) * ((k : ℝ) - 1) / 2) +
        (-(((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f) : ℤ) : ℝ) / m -
          ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), (cubeCoef a c u v f : ℝ) * ((f : ℝ) - 2)) *
          (k : ℝ) +
        ((((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f) : ℤ) : ℝ) /
            (m : ℝ) ^ 2 +
          ((((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), (f : ℤ) * cubeCoef a c u v f) : ℤ) : ℝ) -
            (((∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f) : ℤ) : ℝ)) / m +
          ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f),
            (cubeCoef a c u v f : ℝ) * (((f : ℝ) - 1) * ((f : ℝ) - 2) / 2)) := by
  set fs := (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f) with hfs
  have hsum : ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) * (((f : ℝ) - k - 1) * ((f : ℝ) - k - 2) / 2) =
      (∑ f ∈ fs, (cubeCoef a c u v f : ℝ)) * ((k : ℝ) * ((k : ℝ) - 1) / 2) -
        (∑ f ∈ fs, (cubeCoef a c u v f : ℝ) * ((f : ℝ) - 2)) * (k : ℝ) +
        ∑ f ∈ fs, (cubeCoef a c u v f : ℝ) * (((f : ℝ) - 1) * ((f : ℝ) - 2) / 2) := by
    rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl; intro f _; ring
  simp only [Fmid]
  rw [hsum]
  push_cast
  ring

/-! ## S8 against explicit T1 and S6 -/

set_option maxHeartbeats 1000000 in
/-- S8 with T1 (builder A's `test_sep'`: the frozen T1 plus `2 < f·M55`) and S6 (frozen) as explicit hypotheses -/
theorem stage_pair_H
    (hT1 : ∀ {m x E : ℕ} {ε A : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
      (hg : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hE : 8 ≤ E) (hEm : E ≤ m)
      (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ) (hF : ∀ k : ℤ, F k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ)
      (hX : Int.gcd X m = 7)
      {q Qp T : ℕ} (hq1 : 1 ≤ q) (hqQ : q ≤ Qp) (hQp : Qp ≤ 80) (k₀ : ℤ) (hT : 1 ≤ T)
      (t : ℤ → ℝ) (κ₀ κ₁ d₀ : ℝ) (ht : ∀ j : ℤ, t j = κ₀ + κ₁ * j) (htd : ∀ j : ℤ, |j| < T → |t j| ≤ d₀)
      (hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ, F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J)
      (hwin : CrossWin m x E ε A F (k₀ - q * ((T : ℤ) - 1)) (k₀ + q * ((T : ℤ) - 1)))
      {w h p c f : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
      (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m) (hplat : d₀ + 2 * gN m x / M55 ≤ p - c)
      (hf : 0 < f) (hfT : f * m - 1 ≤ T) (hfM : 2 < f * M55),
      ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
        u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧
        b1 ≤ b1U p c ∧ w - p ≤ Err 7 Qp 7 w p c f u u1 v v1 C b0 b1)
    (hS6 : ∀ {rows : List Row55} (hL : Ledger55 rows) {i x : ℕ} (hi : 41 ≤ i)
      (hx1 : 1 ≤ x) (hxm : x < 7 * 2 ^ i) (hg : gN (7 * 2 ^ i) x = 7)
      (hend : KGe (7 * 2 ^ i + 1) x (cdiv (85 * (7 * 2 ^ i)) 1000) ∨
        JGe (7 * 2 ^ i + 1) x (cdiv (85 * (7 * 2 ^ i)) 1000)),
      ((7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 + 49) ∧
        ¬ KGe (7 * 2 ^ i + 1) x (cdiv (115 * (7 * 2 ^ i)) 1000) ∧
        ¬ JGe (7 * 2 ^ i + 1) x (cdiv (115 * (7 * 2 ^ i)) 1000))
    {rows : List Row55} (hL : Ledger55 rows) {i n u v a c : ℕ} (hi : 41 ≤ i)
    (hd : Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (7 * 2 ^ i + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < 7 * 2 ^ i) (hc1 : 1 ≤ c) (hcm : c < 7 * 2 ^ i)
    (hga : gN (7 * 2 ^ i) a = 7) (hgc : gN (7 * 2 ^ i) c = 7)
    (hu : cdiv (85 * (7 * 2 ^ i)) 1000 ≤ u) (hv : cdiv (85 * (7 * 2 ^ i)) 1000 ≤ v) : False := by
  -- the base
  have h2i : (2 : ℕ) ^ 41 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hi
  set m := 7 * 2 ^ i with hmdef
  have hmbig : 9000000000000 ≤ m := by rw [hmdef]; omega
  set E := cdiv (85 * m) 1000 with hEdef
  have hE1 : 85 * m ≤ 1000 * E := by rw [hEdef]; unfold cdiv; omega
  have hE2 : 1000 * E ≤ 85 * m + 999 := by rw [hEdef]; unfold cdiv; omega
  have hE8 : 8 ≤ E := by omega
  have hEm : E ≤ m := by omega
  -- C12.0: the two ends, then S6 on both
  obtain ⟨_, hJ, hK⟩ := Next.c12_0_holds (m + 1) n u v a c (by omega) (by omega) (by omega) hac (by omega)
    (by omega) (by omega) hd hN
  have hKa : KGe (m + 1) a E := by
    rcases hK with h | ⟨u', hu', h2, h3⟩
    · left; omega
    · right; exact ⟨u', by omega, h2, h3⟩
  have hJc : JGe (m + 1) c E := by
    obtain ⟨v', hv', h2, h3⟩ := hJ
    exact ⟨v', by omega, h2, h3⟩
  have hA := (hS6 hL hi ha1 ham hga (Or.inl hKa)).1
  have hC := (hS6 hL hi hc1 hcm hgc (Or.inr hJc)).1
  have hsum : a + c = m := pair_sum (by omega) ha1 ham hc1 hcm hac hga hgc hA hC
  -- the cube of the middle segment
  have hw1 : 1 ≤ min u v := le_min (by omega) (by omega)
  set fs := (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f) with hfs
  set Xz : ℤ := ∑ f ∈ fs, cubeCoef a c u v f with hXz
  set Wz : ℤ := ∑ f ∈ fs, (f : ℤ) * cubeCoef a c u v f with hWz
  have hXv : Xz = 3 * (a : ℤ) * (c : ℤ) ^ 2 - 2 * (c : ℤ) ^ 3 := pair_X_eq hw1
  obtain ⟨a7, ha7⟩ := pair_seven_dvd hga
  have hc7 := pair_seven_dvd hgc
  have hmZ : (m : ℤ) = 7 * 2 ^ i := by rw [hmdef]; push_cast; ring
  have hcZ : (c : ℤ) = m - a := by
    have : ((a + c : ℕ) : ℤ) = (m : ℤ) := by rw [hsum]
    push_cast at this; linarith
  obtain ⟨s, K, hs, hXK⟩ : ∃ s K : ℤ, (s = 1 ∨ s = -1) ∧ Xz = 245 * s + 7 * m * K := by
    have hX5 : Xz - 5 * (a : ℤ) ^ 3 = 7 * m * (9 * a7 * m - 12 * a7 * a - 2 * 2 ^ i * m) := by
      rw [hXv, hcZ, hmZ]
      have : (a : ℤ) = 7 * a7 := by exact_mod_cast ha7
      rw [this]; ring
    rcases hA with ⟨j, hj⟩ | ⟨j, hj⟩
    · refine ⟨1, 9 * a7 * m - 12 * a7 * a - 2 * 2 ^ i * m + 5 * j, Or.inl rfl, ?_⟩
      have : (7 * 7 * 2 ^ i : ℤ) = 7 * m := by rw [hmZ]; ring
      rw [this] at hj
      linear_combination hX5 + 5 * hj
    · refine ⟨-1, 9 * a7 * m - 12 * a7 * a - 2 * 2 ^ i * m + 5 * j, Or.inr rfl, ?_⟩
      have : (7 * 7 * 2 ^ i : ℤ) = 7 * m := by rw [hmZ]; ring
      rw [this] at hj
      linear_combination hX5 + 5 * hj
  have hm0 : (0 : ℤ) < m := by rw [hmZ]; positivity
  have hmR : (9000000000000 : ℝ) ≤ m := by exact_mod_cast hmbig
  have hmpos : (0 : ℝ) < m := by linarith
  -- `m ∤ X`, `gcd(X, m) = 7`
  have hmX : ¬ (m : ℤ) ∣ Xz := by
    intro h
    have h245 : (m : ℤ) ∣ 245 * s := by
      have : 245 * s = Xz - m * (7 * K) := by rw [hXK]; ring
      rw [this]; exact dvd_sub h (dvd_mul_right _ _)
    have hs' : |245 * s| = 245 := by rcases hs with rfl | rfl <;> norm_num
    have := Int.le_of_dvd (by rcases hs with rfl | rfl <;> norm_num) ((dvd_abs _ _).mpr h245)
    rw [hs'] at this
    have : (9000000000000 : ℤ) ≤ m := by exact_mod_cast hmbig
    omega
  have hgcdX : Int.gcd Xz m = 7 := by
    have e2 : (m : ℤ) = 7 * 2 ^ i := hmZ
    have e1 : Xz = 7 * (35 * s + 7 * 2 ^ i * K) := by rw [hXK, e2]; ring
    have hpow : (2 : ℤ) ^ i = 2 * 2 ^ (i - 1) := by
      rw [← pow_succ']; congr 1; omega
    have hodd : Odd (35 * s + 7 * 2 ^ i * K) := by
      rcases hs with rfl | rfl
      · exact ⟨17 + 7 * 2 ^ (i - 1) * K, by rw [hpow]; ring⟩
      · exact ⟨-18 + 7 * 2 ^ (i - 1) * K, by rw [hpow]; ring⟩
    have hcop : Int.gcd (35 * s + 7 * 2 ^ i * K) (2 ^ i) = 1 :=
      Int.isCoprime_iff_gcd_eq_one.mp (pair_coprime_odd i hodd).symm
    rw [e1, e2, Int.gcd_mul_left, hcop]; rfl
  -- row 6
  obtain ⟨r, hr, htag, hQp, hfr, hwr, hhr, hpr, hcr, hlhs⟩ :=
    hL.complete (6, 1, 2 / 100000, 50 / 100, 9 / 100, 43 / 100, 5 / 100) (by simp [table55])
  simp only at htag hQp hfr hwr hhr hpr hcr hlhs
  rw [if_neg (by norm_num)] at hlhs
  obtain ⟨o1, o2, o3, o4, o5, o6, o7, o8, hRow⟩ := hL.rows_ok r hr
  have hfR : (r.f : ℝ) = 2 / 100000 := by rw [hfr]; push_cast; norm_num
  have hwR : (r.w : ℝ) = 1 / 2 := by rw [hwr]; push_cast; norm_num
  have hhR : (r.h : ℝ) = 9 / 100 := by rw [hhr]; push_cast; norm_num
  have hpR : (r.p : ℝ) = 43 / 100 := by rw [hpr]; push_cast; norm_num
  have hcR : (r.c : ℝ) = 5 / 100 := by rw [hcr]; push_cast; norm_num
  -- the progression
  set T : ℕ := Nat.ceil ((r.f : ℝ) * m) with hTdef
  have hT1' : (r.f : ℝ) * m ≤ T := Nat.le_ceil _
  have hT2' : (T : ℝ) < (r.f : ℝ) * m + 1 := Nat.ceil_lt_add_one (by rw [hfR]; positivity)
  have hTpos : 1 ≤ T := by
    have : (1 : ℝ) ≤ T := by rw [hfR] at hT1'; nlinarith
    exact_mod_cast this
  set δ : ℝ := 245 / m with hδ
  have hδpos : 0 < δ := by positivity
  set klo : ℤ := (v : ℤ) + 4 + T with hklo
  set φ : ℤ → ℝ := fun k => (Xz : ℝ) / (m : ℝ) ^ 2 + ((Wz : ℝ) - (a : ℝ) ^ 2) / m - 245 * s * ((k : ℝ) + 1) / m
    with hφ
  obtain ⟨N, r0, hr00, hr07, hNr⟩ : ∃ (N : ℤ) (r0 : ℝ), 0 ≤ r0 ∧ r0 ≤ 7 ∧ φ klo - 7 * N = s * r0 := by
    rcases hs with rfl | rfl
    · refine ⟨⌊φ klo / 7⌋, φ klo - 7 * ⌊φ klo / 7⌋, ?_, ?_, by push_cast; ring⟩
      · have := Int.floor_le (φ klo / 7); linarith
      · have := Int.lt_floor_add_one (φ klo / 7); linarith
    · refine ⟨⌈φ klo / 7⌉, 7 * ⌈φ klo / 7⌉ - φ klo, ?_, ?_, by push_cast; ring⟩
      · have := Int.le_ceil (φ klo / 7); linarith
      · have := Int.ceil_lt_add_one (φ klo / 7); linarith
  set jst : ℕ := Nat.floor (r0 / δ) with hjst
  have hj1 : (jst : ℝ) ≤ r0 / δ := Nat.floor_le (by positivity)
  have hj2 : r0 / δ < (jst : ℝ) + 1 := Nat.lt_floor_add_one _
  have hj1' : δ * jst ≤ r0 := by rw [le_div_iff₀ hδpos] at hj1; linarith
  have hj2' : r0 < δ * ((jst : ℝ) + 1) := by rw [div_lt_iff₀ hδpos] at hj2; linarith
  have hjm : (jst : ℝ) ≤ m / 35 := by
    have : r0 / δ ≤ 7 / δ := div_le_div_of_nonneg_right hr07 hδpos.le
    have e : 7 / δ = m / 35 := by rw [hδ]; field_simp; ring
    linarith
  set k₀ : ℤ := klo + jst with hk₀
  set κ₀ : ℝ := s * (r0 - δ * jst) with hκ₀
  set κ₁ : ℝ := -(s * δ) with hκ₁
  set d₀ : ℝ := δ * T with hd₀
  have hsR : (s : ℝ) = 1 ∨ (s : ℝ) = -1 := by rcases hs with rfl | rfl <;> norm_num
  have hs2 : (s : ℝ) ^ 2 = 1 := by rcases hsR with h | h <;> rw [h] <;> norm_num
  -- the lift and the congruence
  have hφaff : ∀ j : ℤ, φ (k₀ + j) - 7 * N = κ₀ + κ₁ * j := by
    intro j
    have e : φ (k₀ + j) = φ klo - s * δ * ((jst : ℝ) + j) := by
      simp only [hφ, hk₀, hδ]; push_cast; ring
    rw [e, hκ₀, hκ₁]
    have : φ klo = 7 * N + s * r0 := by linarith
    rw [this]; ring
  have htd : ∀ j : ℤ, |j| < T → |κ₀ + κ₁ * j| ≤ d₀ := by
    intro j hj
    have hjT : |(j : ℝ)| ≤ (T : ℝ) - 1 := by
      have : |j| ≤ (T : ℤ) - 1 := by omega
      have : ((|j| : ℤ) : ℝ) ≤ (((T : ℤ) - 1 : ℤ) : ℝ) := by exact_mod_cast this
      push_cast at this; exact this
    have habs0 : |κ₀| ≤ δ := by
      rw [hκ₀, abs_mul]
      have : |(s : ℝ)| = 1 := by rcases hsR with h | h <;> rw [h] <;> norm_num
      rw [this, one_mul, abs_le]; constructor <;> linarith
    have habs1 : |κ₁ * j| ≤ δ * ((T : ℝ) - 1) := by
      rw [hκ₁, abs_mul, abs_neg, abs_mul]
      have : |(s : ℝ)| = 1 := by rcases hsR with h | h <;> rw [h] <;> norm_num
      rw [this, one_mul, abs_of_pos hδpos]
      exact mul_le_mul_of_nonneg_left hjT hδpos.le
    calc |κ₀ + κ₁ * j| ≤ |κ₀| + |κ₁ * j| := abs_add_le _ _
      _ ≤ δ + δ * ((T : ℝ) - 1) := add_le_add habs0 habs1
      _ = d₀ := by rw [hd₀]; ring
  have h7Q : ∀ k : ℤ, (7 : ℤ) ∣ ∑ f ∈ fs, (cubeCoef a c u v f * ((((f : ℤ) - k - 1) * ((f : ℤ) - k - 1 - 1)) / 2)) :=
    fun k => Finset.dvd_sum (fun f _ => Dvd.dvd.mul_right (pair_coeff_dvd ⟨a7, ha7⟩ hc7 f) _)
  have hg7 : (gN m a : ℝ) = 7 := by rw [hga]; norm_num
  have hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ,
      Fmid m a c u v (k₀ + (1 : ℕ) * j) - (1 : ℤ) * (a : ℝ) ^ 2 / m - (κ₀ + κ₁ * j) = (gN m a : ℝ) * J := by
    intro j _
    obtain ⟨Qq, hQq⟩ := h7Q (k₀ + j)
    refine ⟨N - K * (k₀ + j + 1) + Qq, ?_⟩
    rw [← hφaff j, hg7, Nat.cast_one, one_mul, pair_Fmid_int]
    simp only [← hfs, ← hXz, ← hWz]
    rw [hQq]
    simp only [hφ]
    rw [hXK]
    push_cast
    field_simp
    ring
  -- the window
  have hjE : jst + 2 * T + 4 ≤ E := by
    have hER : (85 : ℝ) * m ≤ 1000 * E := by exact_mod_cast hE1
    have : ((jst + 2 * T + 4 : ℕ) : ℝ) ≤ E := by
      push_cast
      rw [hfR] at hT2'
      linarith only [hjm, hT2', hER, hmR]
    exact_mod_cast this
  have hW := middle_runs (by omega) hd hN hac ha1 ham hc1 hcm hE8 hu hv hmX
  have hwin : CrossWin m a E 1 1 (Fmid m a c u v) (k₀ - ((1 : ℕ) : ℤ) * ((T : ℤ) - 1))
      (k₀ + ((1 : ℕ) : ℤ) * ((T : ℤ) - 1)) := by
    intro j k hj1 hj2 hk1 hk2
    have hmin : E ≤ min u v := le_min hu hv
    exact hW j k hj1 hj2 (by push_cast at hk1; omega) (by push_cast at hk2; omega)
  -- T1 and row 6
  have harc : (r.w : ℝ) + r.h ≤ ((E : ℝ) - 5) * gN m a / m := by
    rw [hg7, hwR, hhR, le_div_iff₀ hmpos]
    have hER : (85 : ℝ) * m ≤ 1000 * E := by exact_mod_cast hE1
    linarith only [hER, hmR]
  have hplat : d₀ + 2 * gN m a / M55 ≤ (r.p : ℝ) - r.c := by
    rw [hg7, hpR, hcR, hd₀, hδ, M55]
    rw [hfR] at hT2'
    have z1 : 245 / (m : ℝ) * T ≤ 245 / m * (2 / 100000 * m + 1) :=
      mul_le_mul_of_nonneg_left hT2'.le (by positivity)
    have z2 : 245 / (m : ℝ) * (2 / 100000 * m + 1) = 245 * 2 / 100000 + 245 / m := by field_simp
    have z3 : 245 / (m : ℝ) ≤ 245 / 9000000000000 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hmR
    linarith only [z1, z2, z3]
  obtain ⟨u', u1, v', v1, C, b0, b1, p1, p2, p3, p4, p5, p6, p7, q1, q2, q3, q4, q5, q6, q7, hle⟩ :=
    hT1 (m := m) (x := a) (E := E) (ε := 1) (A := 1) hmbig ha1 ham (Or.inr (Or.inr hga)) (Or.inl rfl) hE8 hEm
      (Fmid m a c u v) Xz _ _ (pair_Fmid_quad m a c u v) hgcdX (q := 1) (Qp := r.Qp) (T := T)
      le_rfl (by rw [hQp]) (by rw [hQp]; norm_num) k₀ hTpos (fun j => κ₀ + κ₁ * j) κ₀ κ₁ d₀
      (fun j => rfl) htd hcong hwin
      (w := r.w) (h := r.h) (p := r.p) (c := r.c) (f := r.f)
      (by exact_mod_cast o1) (by exact_mod_cast o2) (by exact_mod_cast o3) (by exact_mod_cast o4)
      (by exact_mod_cast o5) (by exact_mod_cast o6) harc hplat (by exact_mod_cast o7) (by linarith)
      (by rw [M55]; exact_mod_cast o8)
  have hlt := hRow u' u1 v' v1 C b0 b1 p1 p2 p3 p4 p5 p6 p7 q1 q2 q3 q4 q5 q6 q7
  rw [hlhs] at hlt
  push_cast at hlt
  linarith

end F12S.R8.S
