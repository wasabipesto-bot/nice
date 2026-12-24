lemma l15_cop {P x : ℕ} (hP : P.Prime) (hod : ¬ Even x) (hPx : ¬ P ∣ x) : Nat.Coprime (8 * P) x := by
  have h2 : Nat.Coprime 2 x :=
    (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (fun h => hod (even_iff_two_dvd.mpr h))
  have h4 : Nat.Coprime 8 x := by simpa using Nat.Coprime.pow_left 3 h2
  exact Nat.coprime_mul_iff_left.mpr ⟨h4, (Nat.Prime.coprime_iff_not_dvd hP).mpr hPx⟩

lemma l15_U_gen {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hcop : Nat.Coprime (8 * P) x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * (8 * P) - 1) (hPh : ¬ P ∣ h) :
    ‖Ucube (8 * P) x T k₀ h‖ ≤ (if Even h then 1 / √2 else 1) * √((8 * P : ℕ) : ℝ) / T := by
  have hP2 := hP.two_le
  have L := lemma8 (m := 8 * P) (x := x) (T := T) (by omega) hx1 hT k₀ hh1 hh2
  dsimp only at L
  obtain ⟨-, L2, -, -⟩ := L
  set g := Nat.gcd (8 * P) h with hg
  have hgpos : 0 < g := Nat.gcd_pos_of_pos_left _ (by omega)
  have hPg : ¬ P ∣ g := fun hd => hPh (hd.trans (Nat.gcd_dvd_right _ _))
  have hg4 : g ∣ 8 := by
    have hc : Nat.Coprime g P := (Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hP).mpr hPg))
    exact hc.dvd_of_dvd_mul_right (Nat.gcd_dvd_left _ _)
  have hgle : g ≤ 8 := Nat.le_of_dvd (by norm_num) hg4
  set ℓ := 8 * P / g with hℓ
  have hℓg : ℓ * g = 8 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have he : Nat.gcd ℓ (x ^ 3) = 1 := by
    have : Nat.Coprime (8 * P) (x ^ 3) := Nat.Coprime.pow_right 3 hcop
    exact Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left _ _)) this
  rw [he, Nat.div_one] at L2
  have hTℓ : T ≤ ℓ := by
    have : P * g ≤ ℓ * g := by rw [hℓg]; nlinarith
    exact hTP.trans (Nat.le_of_mul_le_mul_right this hgpos)
  have hU := L2 hTℓ
  have hm0 : (0 : ℝ) ≤ ((8 * P : ℕ) : ℝ) := Nat.cast_nonneg _
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  refine hU.trans ?_
  split_ifs with hev
  · have h2g : 2 ∣ g := Nat.dvd_gcd (Dvd.intro (4 * P) (by ring)) (even_iff_two_dvd.mp hev)
    have hg2 : 2 ≤ g := Nat.le_of_dvd hgpos h2g
    have hle : ℓ * 2 ≤ 8 * P := by rw [← hℓg]; exact Nat.mul_le_mul_left _ hg2
    have hle' : (ℓ : ℝ) * 2 ≤ ((8 * P : ℕ) : ℝ) := by exact_mod_cast hle
    have hs2 : 0 < √(2 : ℝ) := by positivity
    have key : √(ℓ : ℝ) ≤ 1 / √2 * √((8 * P : ℕ) : ℝ) := by
      rw [div_mul_eq_mul_div, one_mul, le_div_iff₀ hs2, ← Real.sqrt_mul (Nat.cast_nonneg _)]
      exact Real.sqrt_le_sqrt hle'
    rw [div_le_div_iff_of_pos_right hT0]; exact key
  · have hle : ℓ ≤ 8 * P := Nat.div_le_self _ _
    rw [one_mul, div_le_div_iff_of_pos_right hT0]
    exact Real.sqrt_le_sqrt (by exact_mod_cast hle)

lemma l15_U_jP {P x T : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 1 ≤ T)
    (k₀ : ℤ) {A τ : ℤ} (hτ1 : |τ| ≤ 300) (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ)
    (j : ℕ) (hj1 : 1 ≤ j) (hj15 : j ≤ 15) (hj8 : j ≠ 8) :
    ‖Ucube (8 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤ 128 / (T : ℝ) ^ 2 := by
  have hP0 : 0 < P := hP.pos
  have hjP : j * P ≤ 15 * P := Nat.mul_le_mul_right P hj15
  have hjP1 : P ≤ j * P := Nat.le_mul_of_pos_left P hj1
  have L := lemma8 (m := 8 * P) (x := x) (T := T) (by omega) hx1 hT k₀ (h := j * P) (by omega)
    (by omega)
  dsimp only at L
  obtain ⟨-, -, L3, -⟩ := L
  have hg : Nat.gcd (8 * P) (j * P) = Nat.gcd 8 j * P := Nat.gcd_mul_right 8 P j
  have hd : Nat.gcd 8 j = 1 ∨ Nat.gcd 8 j = 2 ∨ Nat.gcd 8 j = 4 := by
    interval_cases j <;> first | exact absurd rfl hj8 | decide
  have hℓ : 8 * P / Nat.gcd (8 * P) (j * P) = 8 / Nat.gcd 8 j := by
    rw [hg]; exact Nat.mul_div_mul_right 8 _ hP0
  have hp : j * P / Nat.gcd (8 * P) (j * P) = j / Nat.gcd 8 j := by
    rw [hg]; exact Nat.mul_div_mul_right j _ hP0
  have he : Nat.gcd (8 / Nat.gcd 8 j) (x ^ 3) = 1 := by
    have h8 : Nat.Coprime 8 (x ^ 3) := by
      have : Nat.Coprime 2 x :=
        (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (fun h => hod (even_iff_two_dvd.mpr h))
      exact Nat.Coprime.pow_right 3 (by simpa using Nat.Coprime.pow_left 3 this)
    exact Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left 8 j)) h8
  rw [hℓ, hp, he, Nat.div_one] at L3
  have hr2 : (8 / Nat.gcd 8 j) % 2 = 0 := by rcases hd with h | h | h <;> rw [h]
  rw [if_pos hr2] at L3
  set p := j / Nat.gcd 8 j with hpdef
  set r := 8 / Nat.gcd 8 j with hrdef
  have hr1 : 1 ≤ r ∧ r ≤ 8 := by rcases hd with h | h | h <;> rw [hrdef, h] <;> norm_num
  have hp15 : p ≤ 15 := (Nat.div_le_self _ _).trans hj15
  -- θ ≥ 1/4
  set y : ℝ := (p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((8 * P : ℕ) : ℝ)) + 1 / 2 with hy
  have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hy' : y = ((p : ℤ) * A : ℤ) + 1 / 2 + (p : ℝ) * τ / (8 * P) := by
    have : ((x : ℝ) ^ 3) = 8 * P * A + τ := by exact_mod_cast hrel
    rw [hy, this]; push_cast; field_simp; ring
  have hδ : |(p : ℝ) * τ / (8 * P)| ≤ 1 / 4 := by
    rw [abs_div, abs_mul, abs_of_nonneg (by positivity : (0:ℝ) ≤ p), abs_of_pos (by positivity : (0:ℝ) < 8 * P),
      div_le_iff₀ (by positivity)]
    have : ((p : ℝ)) ≤ 15 := by exact_mod_cast hp15
    have : |(τ : ℝ)| ≤ 300 := by exact_mod_cast hτ1
    nlinarith [abs_nonneg (τ : ℝ)]
  have hθ1 := o3_round_far _ hy' hδ
  have hθ2 : |y - round y| ≤ 1 / 2 := abs_sub_round y
  have hU := L3 (by linarith)
  have hsin := o3_sin_sq_half hθ1 hθ2
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  have hrr : (r : ℝ) ^ (3 / 2 : ℝ) ≤ 64 := by
    have h1 : (1 : ℝ) ≤ r := by exact_mod_cast hr1.1
    have h8 : (r : ℝ) ≤ 8 := by exact_mod_cast hr1.2
    calc (r : ℝ) ^ (3 / 2 : ℝ) ≤ (r : ℝ) ^ (2 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le h1 (by norm_num)
      _ = (r : ℝ) ^ 2 := Real.rpow_two _
      _ ≤ 64 := by nlinarith
  refine hU.trans ?_
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hT2 : 0 < (T : ℝ) ^ 2 := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hsin hT2.le]

lemma l15_U_m {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hT : 1 ≤ T) (k₀ : ℤ) {A τ : ℤ}
    (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ) :
    ‖Ucube (8 * P) x T k₀ ((8 * P : ℕ) : ℤ)‖ = DT T ((τ : ℝ) / (8 * P)) := by
  have hP2 := hP.two_le
  have L := lemma8 (m := 8 * P) (x := x) (T := T) (by omega) hx1 hT k₀ (h := 8 * P) (by omega) (by omega)
  dsimp only at L
  obtain ⟨-, -, -, L4⟩ := L
  rw [Nat.gcd_self, Nat.div_self (by omega), Nat.gcd_one_left, Nat.div_one] at L4
  rw [L4 rfl]
  have hP0 : (0 : ℝ) < P := by exact_mod_cast hP.pos
  have : ((8 * P : ℕ) : ℝ) * (x : ℝ) ^ 3 / ((8 * P : ℕ) : ℝ) ^ 2 = (A : ℝ) + (τ : ℝ) / (8 * P) := by
    have hx : ((x : ℝ) ^ 3) = 8 * P * A + τ := by exact_mod_cast hrel
    rw [hx]; push_cast; field_simp
  rw [this, o3_DT_periodic]

/-- the splitting of the frequency sum of X1 for `m = 4P` -/
lemma l15_split {P : ℕ} (hP : 1 ≤ P) (f g : ℤ → ℝ) (hf0 : ∀ h, 0 ≤ f h) (hg0 : ∀ h, 0 ≤ g h) (c ε : ℝ) (hε : 0 ≤ ε)
    (hA : ∀ h : ℤ, h ≠ 0 → |h| < 16 * P → ¬ (P : ℤ) ∣ h → f h ≤ g h)
    (hB : ∀ h : ℤ, h ≠ 0 → |h| < 16 * P → (P : ℤ) ∣ h → h ≠ 8 * P → h ≠ -(8 * P) → f h ≤ ε)
    (hC : f (8 * P) + f (-(8 * P)) ≤ c) :
    ∑ h ∈ (Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0), f h ≤
      ∑ h ∈ (Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0), g h +
        c + 31 * ε := by
  set s := (Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0) with hs
  have hmem : ∀ h ∈ s, h ≠ 0 ∧ |h| < 16 * P := by
    intro h hh
    simp only [hs, Finset.mem_filter, Finset.mem_Ioo] at hh
    refine ⟨hh.2, ?_⟩
    rw [abs_lt]; push_cast at hh; constructor <;> linarith [hh.1.1, hh.1.2]
  rw [← Finset.sum_filter_add_sum_filter_not s (fun h => (P : ℤ) ∣ h)]
  have h1 : ∑ h ∈ s.filter (fun h => ¬ (P : ℤ) ∣ h), f h ≤ ∑ h ∈ s, g h := by
    refine (Finset.sum_le_sum (fun h hh => ?_)).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) (fun h _ _ => hg0 h))
    rw [Finset.mem_filter] at hh
    exact hA h (hmem h hh.1).1 (hmem h hh.1).2 hh.2
  set D := s.filter (fun h => (P : ℤ) ∣ h) with hD
  rw [← Finset.sum_filter_add_sum_filter_not D (fun h : ℤ => h = 8 * (P : ℤ) ∨ h = -(8 * (P : ℤ)))]
  have h2 : ∑ h ∈ D.filter (fun h : ℤ => h = 8 * (P : ℤ) ∨ h = -(8 * (P : ℤ))), f h ≤ c := by
    have hsub : D.filter (fun h : ℤ => h = 8 * (P : ℤ) ∨ h = -(8 * (P : ℤ))) ⊆ {8 * (P : ℤ), -(8 * (P : ℤ))} := by
      intro h hh; rw [Finset.mem_filter] at hh
      rcases hh.2 with e | e <;> simp [e]
    refine (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun h _ _ => hf0 h)).trans ?_
    have hne : 8 * (P : ℤ) ≠ -(8 * (P : ℤ)) := by
      have : (1:ℤ) ≤ P := by exact_mod_cast hP
      omega
    rw [Finset.sum_pair hne]; exact hC
  have h3 : ∑ h ∈ D.filter (fun h : ℤ => ¬ (h = 8 * (P : ℤ) ∨ h = -(8 * (P : ℤ)))), f h ≤ 31 * ε := by
    set D' := D.filter (fun h : ℤ => ¬ (h = 8 * (P : ℤ) ∨ h = -(8 * (P : ℤ))))
    have hsub : D' ⊆ (Finset.Icc (-15 : ℤ) 15).image (fun k : ℤ => k * (P : ℤ)) := by
      intro h hh
      simp only [D', hD, Finset.mem_filter] at hh
      obtain ⟨⟨hs', ⟨k, hk⟩⟩, _⟩ := hh
      obtain ⟨_, hlt⟩ := hmem h hs'
      rw [Finset.mem_image]
      refine ⟨k, ?_, by rw [hk]; ring⟩
      rw [Finset.mem_Icc]
      have hP' : (1 : ℤ) ≤ P := by exact_mod_cast hP
      rw [hk, abs_lt] at hlt
      constructor <;> nlinarith
    have hcard : D'.card ≤ 31 := by
      calc D'.card ≤ ((Finset.Icc (-15 : ℤ) 15).image (fun k : ℤ => k * (P : ℤ))).card := Finset.card_le_card hsub
        _ ≤ (Finset.Icc (-15 : ℤ) 15).card := Finset.card_image_le
        _ = 31 := by rfl
    have hle : ∀ h ∈ D', f h ≤ ε := by
      intro h hh
      simp only [D', hD, Finset.mem_filter, not_or] at hh
      exact hB h (hmem h hh.1.1).1 (hmem h hh.1.1).2 hh.1.2 hh.2.1 hh.2.2
    calc ∑ h ∈ D', f h ≤ D'.card • ε := Finset.sum_le_card_nsmul _ _ _ hle
      _ = (D'.card : ℝ) * ε := nsmul_eq_mul _ _
      _ ≤ 31 * ε := by
        apply mul_le_mul_of_nonneg_right _ hε
        exact_mod_cast hcard
  linarith

lemma l15_Px {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {A τ : ℤ} (hτ : Odd τ) (hτ1 : |τ| ≤ 300)
    (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ) : ¬ P ∣ x := by
  intro hd
  have h1 : (P : ℤ) ∣ (x : ℤ) ^ 3 := (Int.natCast_dvd_natCast.mpr hd).trans (dvd_pow_self _ (by norm_num))
  have h2 : (P : ℤ) ∣ τ := by
    have : τ = (x : ℤ) ^ 3 - P * (8 * A) := by rw [hrel]; ring
    rw [this]; exact dvd_sub h1 (dvd_mul_right _ _)
  have h3 := Int.eq_zero_of_abs_lt_dvd h2 (by
    have : (300 : ℤ) < P := by have : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
                               linarith
    linarith)
  rw [h3] at hτ
  rcases hτ with ⟨k, hk⟩; omega

/-- `|U(h)| ≤ γ(h)√m/T` for every `h ≠ 0`, `|h| < 2m`, `P ∤ h` -/
lemma l15_UA {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hcop : Nat.Coprime (8 * P) x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ : ℤ) (h : ℤ) (h0 : h ≠ 0) (hlt : |h| < 16 * P) (hPh : ¬ (P : ℤ) ∣ h) :
    ‖Ucube (8 * P) x T k₀ h‖ ≤ (if Even h then 1 / √2 else 1) * √((8 * P : ℕ) : ℝ) / T := by
  set n := h.natAbs with hn
  have hn1 : 1 ≤ n := by omega
  have hn2 : n ≤ 2 * (8 * P) - 1 := by
    have : (n : ℤ) = |h| := Int.natCast_natAbs h
    omega
  have hPn : ¬ P ∣ n := fun hd => hPh (Int.natCast_dvd.mpr hd)
  have hU := l15_U_gen hP hx1 hcop hT hTP k₀ hn1 hn2 hPn
  have hev : Even h ↔ Even n := Int.natAbs_even.symm
  rcases Int.natAbs_eq h with e | e
  · rw [e, ← hn]; simp only [hev] at *; convert hU using 2; simp [Int.even_coe_nat]
  · rw [e, ← hn, o3_U_neg]
    have : Even (-(n : ℤ)) ↔ Even n := by rw [even_neg]; exact Int.even_coe_nat n
    rw [if_congr this rfl rfl]; exact hU

/-- `|U(h)| ≤ 128/T²` at the frequencies `h = ±jP`, `1 ≤ j ≤ 15`, `j ≠ 8` -/
lemma l15_UB {P x T : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 1 ≤ T)
    (k₀ : ℤ) {A τ : ℤ} (hτ1 : |τ| ≤ 300) (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ)
    (h : ℤ) (h0 : h ≠ 0) (hlt : |h| < 16 * P) (hPh : (P : ℤ) ∣ h) (h4 : h ≠ 8 * P) (h4' : h ≠ -(8 * P)) :
    ‖Ucube (8 * P) x T k₀ h‖ ≤ 128 / (T : ℝ) ^ 2 := by
  obtain ⟨k, hk⟩ := hPh
  have hP1 : (1 : ℤ) ≤ P := by exact_mod_cast hP.one_lt.le
  have hk7 : |k| ≤ 15 := by
    rw [hk, abs_mul, abs_of_pos (by linarith : (0:ℤ) < P)] at hlt
    by_contra hc; push Not at hc
    nlinarith
  have hk0 : k ≠ 0 := by rintro rfl; simp at hk; exact h0 hk
  have hk4 : k ≠ 8 := by rintro rfl; exact h4 (by rw [hk]; ring)
  have hk4' : k ≠ -8 := by rintro rfl; exact h4' (by rw [hk]; ring)
  set j := k.natAbs with hj
  have hjv : 1 ≤ j ∧ j ≤ 15 ∧ j ≠ 8 := by
    have : (j : ℤ) = |k| := Int.natCast_natAbs k
    omega
  have hU := l15_U_jP hP hP2 hx1 hod hT k₀ hτ1 hrel j hjv.1 hjv.2.1 hjv.2.2
  rcases Int.natAbs_eq k with e | e
  · rw [hk, e, ← hj, show (P : ℤ) * (j : ℤ) = ((j * P : ℕ) : ℤ) by push_cast; ring]; exact hU
  · rw [hk, e, ← hj, show (P : ℤ) * -(j : ℤ) = -((j * P : ℕ) : ℤ) by push_cast; ring, o3_U_neg]; exact hU

/-- FB §5, first step: with the median weights, `|τ| ≥ 17` contradicts X1 -/
lemma l15_tau15 {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hod : ¬ Even x)
    {A τ : ℤ} (hτ : Odd τ) (hτ1 : |τ| ≤ 300) (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ)
    {E : ℕ} {ε A' lo hi : ℤ} (W : Window (8 * P) x E ε A' lo hi) (hε : ε = 1 ∨ ε = -1)
    {T : ℕ} (hT : 1 ≤ T) (hTP : T ≤ P) (hTb : 10 * (8 * P + 1) < 267 * T)
    {k₀ a₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) (hA : A' ≤ a₀ - T + 1)
    (hA' : a₀ + T - 1 ≤ A' + E - 5) : |τ| ≤ 15 := by
  by_contra hbig
  push Not at hbig
  have h17 : 17 ≤ |τ| := by
    obtain ⟨k, hk⟩ := hτ
    rw [hk] at hbig ⊢
    rcases lt_abs.mp hbig with h | h
    · rw [le_abs]; left; omega
    · rw [le_abs]; right; omega
  have hm : 2 ≤ 8 * P := by omega
  have hP1 : 1 ≤ P := by omega
  have hPx := l15_Px hP hP2 hτ hτ1 hrel
  have hcop := l15_cop hP hod hPx
  obtain ⟨S, v, hSr, hv0, hv1, hmass⟩ := median_mass hm hx1 hxm hε W hT hA hA'
  have C := cert1 hm W hT hlo hhi S (fun a ha => ⟨by linarith [(hSr a ha).1], by linarith [(hSr a ha).2]⟩)
    v hv0 hv1.le
  rw [hv1] at C
  set b : ℝ := ((8 * P : ℕ) : ℝ) + 1 with hb
  set R : ℝ := √((8 * P : ℕ) : ℝ) with hR
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  have hVle : ∀ h, ‖Vsq (8 * P) x ε S v h‖ ≤ 1 := fun h => (x1_norm_V ε S v hv0 h).trans hv1.le
  set D := DT T ((τ : ℝ) / (8 * P)) with hD
  have hsplit := l15_split hP1
    (fun h => Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖)
    (fun h => R / T * (Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v h‖))
    (fun h => by positivity [x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))])
    (fun h => by positivity [x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))])
    (2 * Fmin ((((8 * P : ℕ) : ℝ)) / (((8 * P : ℕ) : ℝ) + 1)) * D) (64 / (T : ℝ) ^ 2) (by positivity)
    (fun h h0 hlt hPh => by
      have hU := l15_UA hP hx1 hcop hT hTP k₀ h h0 hlt hPh
      have hγ : (if Even h then 1 / √2 else 1) ≤ (1 : ℝ) := by
        split_ifs
        · rw [div_le_one (by positivity)]; exact Real.one_le_sqrt.mpr (by norm_num)
        · exact le_rfl
      have hU' : ‖Ucube (8 * P) x T k₀ h‖ ≤ R / T := by
        refine hU.trans ?_
        rw [mul_div_assoc]
        have : 0 ≤ R / T := by positivity
        nlinarith
      have hF := x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
      calc Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
          ≤ Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (R / T) * ‖Vsq (8 * P) x ε S v h‖ := by gcongr
        _ = _ := by ring)
    (fun h h0 hlt hPh h4 h4' => by
      have hU := l15_UB hP hP2 hx1 hod hT k₀ hτ1 hrel h h0 hlt hPh h4 h4'
      have hF := o3_Fmin_le_half ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
      have hF0 := x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
      calc Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
          ≤ (1 / 2) * (128 / (T : ℝ) ^ 2) * 1 := by
            apply mul_le_mul (mul_le_mul hF hU (norm_nonneg _) (by norm_num)) (hVle h) (norm_nonneg _)
              (by positivity)
        _ = 64 / (T : ℝ) ^ 2 := by ring)
    (by
      have hUm := l15_U_m hP hx1 hT k₀ hrel
      have e1 : (8 * (P : ℤ)) = ((8 * P : ℕ) : ℤ) := by push_cast; ring
      rw [e1, o3_U_neg, hUm]
      have hneg : ((-((8 * P : ℕ) : ℤ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) =
          -((((8 * P : ℕ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) := by push_cast; ring
      rw [hneg, x1_Fmin_neg, show ((((8 * P : ℕ) : ℤ) : ℝ)) = (((8 * P : ℕ) : ℝ)) by push_cast; rfl]
      have hD0 : 0 ≤ D := by
        rw [hD]; unfold DT; split_ifs <;> positivity
      have hF0 := x1_Fmin_nonneg ((((8 * P : ℕ) : ℝ)) / (((8 * P : ℕ) : ℝ) + 1))
      have a1 := mul_le_mul_of_nonneg_left (hVle ((8 * P : ℕ) : ℤ)) (mul_nonneg hF0 hD0)
      have a2 := mul_le_mul_of_nonneg_left (hVle (-((8 * P : ℕ) : ℤ))) (mul_nonneg hF0 hD0)
      nlinarith)
  -- the mass of the median weights
  have hg : ∑ h ∈ (Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0),
      R / T * (Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v h‖) ≤ R / T * (2 * b / T) := by
    rw [← Finset.mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    refine (o3_sum_le_tsum (8 * P) (fun h => ‖Vsq (8 * P) x ε S v h‖) (fun h => norm_nonneg _) _).trans ?_
    exact hmass
  -- numbers
  have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hm16 : (16000000 : ℝ) ≤ ((8 * P : ℕ) : ℝ) := by push_cast; linarith
  have hR2 : R ^ 2 = ((8 * P : ℕ) : ℝ) := Real.sq_sqrt (Nat.cast_nonneg _)
  have hR4 : 4000 ≤ R := by
    rw [hR, show (4000 : ℝ) = √(16000000) by
      rw [show (16000000 : ℝ) = 4000 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt hm16
  have hTb' : 10 * b < 267 * T := by rw [hb]; exact_mod_cast hTb
  have hmed := o3_num_med hR4 (by rw [hR2, hb]; linarith) hTb' hT0
  have hDle : D ≤ 1 / 4 := by
    have hs := l15_num_tau (T := T) (b := b) (τ := (τ : ℝ)) (m := ((8 * P : ℕ) : ℝ)) hm16 (by rw [hb]; linarith) hTb'
      (by exact_mod_cast h17) (by exact_mod_cast hτ1)
    have hsne : Real.sin (π * ((τ : ℝ) / ((8 * P : ℕ) : ℝ))) ≠ 0 := by
      intro h0; rw [h0, abs_zero, mul_zero] at hs; linarith
    have := o3_DT_le T hsne
    have e : ((τ : ℝ) / (8 * P)) = (τ : ℝ) / ((8 * P : ℕ) : ℝ) := by push_cast; ring
    rw [hD, e]
    refine this.trans ?_
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    have : 4 ≤ ((T : ℝ) * |Real.sin (π * ((τ : ℝ) / ((8 * P : ℕ) : ℝ)))|) ^ 2 := by nlinarith
    rw [mul_pow, sq_abs] at this
    linarith
  have hFm := o3_F_mb (m := 8 * P) (by omega)
  have hTT : (100000 : ℝ) ≤ T := by nlinarith
  have hb16 : (16000000 : ℝ) ≤ b := by rw [hb]; linarith
  have hD0 : 0 ≤ D := by rw [hD]; unfold DT; split_ifs <;> positivity
  have hRT : R / T * (2 * b / T) = 2 * (R * b / T ^ 2) := by field_simp
  have h1b : 2 / b ≤ 2 / 16000000 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) hb16
  have hT2 : 64 / (T : ℝ) ^ 2 ≤ 64 / 10 ^ 10 := by
    apply div_le_div_of_nonneg_left (by norm_num) (by norm_num); nlinarith
  have hb3 : 8 / b ^ 3 ≤ 8 / 16000000 ^ 3 := by
    apply div_le_div_of_nonneg_left (by norm_num) (by norm_num)
    exact pow_le_pow_left₀ (by norm_num) hb16 3
  have hFD : 2 * Fmin ((((8 * P : ℕ) : ℝ)) / (((8 * P : ℕ) : ℝ) + 1)) * D ≤ 2 * ((1 + 2 / 16000000) / 4) * (1 / 4) := by
    have hF0 := x1_Fmin_nonneg ((((8 * P : ℕ) : ℝ)) / (((8 * P : ℕ) : ℝ) + 1))
    have : Fmin ((((8 * P : ℕ) : ℝ)) / (((8 * P : ℕ) : ℝ) + 1)) ≤ (1 + 2 / 16000000) / 4 := by
      refine hFm.trans ?_; rw [← hb]; linarith
    have := mul_le_mul this hDle hD0 (by norm_num)
    linarith
  rw [← hb] at hsplit hg hFD
  linarith

/-- FB §5's separation: unless `x ∈ {1, m − 1}`, `|i·s − n·m| ≥ 181` for `1 ≤ |i| ≤ 35` -/
lemma l15_sep {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hod : ¬ Even x)
    {A τ : ℤ} (hτ : Odd τ) (hτ15 : |τ| ≤ 15) (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ)
    (hx' : x ≠ 1 ∧ x ≠ 8 * P - 1) (i : ℤ) (hi1 : 1 ≤ |i|) (hi35 : |i| ≤ 35) (n : ℤ) :
    181 ≤ |i * ((x ^ 2 % (8 * P) : ℕ) : ℤ) - n * ((8 * P : ℕ) : ℤ)| := by
  by_contra hcon
  push Not at hcon
  set m : ℤ := ((8 * P : ℕ) : ℤ) with hm
  set s : ℤ := ((x ^ 2 % (8 * P) : ℕ) : ℤ) with hs
  set ν : ℤ := i * s - n * m with hν
  have hmP : m = 8 * (P : ℤ) := by rw [hm]; push_cast; ring
  have hm16 : (16000000 : ℤ) ≤ m := by rw [hmP]; have : (2000000:ℤ) ≤ P := by exact_mod_cast hP2
                                       linarith
  have hν180 : |ν| ≤ 180 := by omega
  -- ν ≡ i x² (mod m)
  have hq : (x : ℤ) ^ 2 = m * (((x ^ 2 / (8 * P) : ℕ) : ℤ)) + s := by
    rw [hm, hs]; exact_mod_cast (Nat.div_add_mod (x ^ 2) (8 * P)).symm
  have hν1 : ν ≡ i * (x : ℤ) ^ 2 [ZMOD m] := by
    apply Int.modEq_iff_dvd.mpr
    refine ⟨i * ((x ^ 2 / (8 * P) : ℕ) : ℤ) + n, ?_⟩
    rw [hq, hν]; ring
  have hX : (x : ℤ) ^ 3 ≡ τ [ZMOD m] := by
    apply Int.modEq_iff_dvd.mpr
    exact ⟨-A, by rw [hrel, hmP]; ring⟩
  have hν3 : ν ^ 3 ≡ i ^ 3 * τ ^ 2 [ZMOD m] := by
    have h1 := hν1.pow 3
    have h2 : (i * (x : ℤ) ^ 2) ^ 3 = i ^ 3 * ((x : ℤ) ^ 3) ^ 2 := by ring
    rw [h2] at h1
    exact h1.trans ((hX.pow 2).mul_left _)
  have hτ0 : τ ≠ 0 := by rintro rfl; rcases hτ with ⟨k, hk⟩; omega
  have hi0 : i ≠ 0 := by rintro rfl; simp at hi1
  -- equality in ℤ
  have hbound : |ν ^ 3 - i ^ 3 * τ ^ 2| < m := by
    have a1 : |ν ^ 3| ≤ 180 ^ 3 := by
      rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hν180 3
    have a2 : |i ^ 3 * τ ^ 2| ≤ 35 ^ 3 * 15 ^ 2 := by
      rw [abs_mul, abs_pow, abs_pow]
      exact mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) hi35 3) (pow_le_pow_left₀ (abs_nonneg _) hτ15 2)
        (by positivity) (by positivity)
    have := abs_sub (ν ^ 3) (i ^ 3 * τ ^ 2)
    have : (180 : ℤ) ^ 3 + 35 ^ 3 * 15 ^ 2 < 16000000 := by norm_num
    linarith
  have heq : ν ^ 3 = i ^ 3 * τ ^ 2 := by
    have := Int.eq_zero_of_abs_lt_dvd (Int.ModEq.dvd hν3.symm) hbound
    linarith
  -- |τ| = 1
  have hτ1 : τ.natAbs = 1 := by
    apply o3_cube_one (w := ν.natAbs) (a := i.natAbs) (Int.natAbs_ne_zero.mpr hi0)
      (Int.natAbs_ne_zero.mpr hτ0)
    · rw [Int.natAbs_even]; exact Int.not_even_iff_odd.mpr hτ
    · have h := hτ15; rw [abs_le] at h; omega
    · have := congrArg Int.natAbs heq
      simpa [Int.natAbs_pow, Int.natAbs_mul] using this
  have hτsq : τ ^ 2 = 1 := by
    have : τ = 1 ∨ τ = -1 := by omega
    rcases this with h | h <;> rw [h] <;> norm_num
  rw [hτsq, mul_one] at heq
  have hνi : ν = i := (Odd.strictMono_pow (by decide : Odd 3)).injective heq
  -- s ≡ 1 (mod P), s ≡ 1 (mod 8), so s = 1
  have hdiv : (P : ℤ) ∣ i * (s - 1) := by
    refine ⟨n * 8, ?_⟩
    have e : i * (s - 1) = ν - i + n * m := by rw [hν]; ring
    rw [e, hνi, hmP]; ring
  have hPi : ¬ (P : ℤ) ∣ i := by
    intro h
    have := Int.eq_zero_of_abs_lt_dvd h (by
      have : (35 : ℤ) < P := by have : (2000000:ℤ) ≤ P := by exact_mod_cast hP2
                                linarith
      linarith)
    exact hi0 this
  have hPs : (P : ℤ) ∣ s - 1 :=
    ((Nat.prime_iff_prime_int.mp hP).dvd_or_dvd hdiv).resolve_left hPi
  have h8s : (8 : ℤ) ∣ s - 1 := by
    obtain ⟨k, hk⟩ : ∃ k, x = 2 * k + 1 := by
      rcases Nat.even_or_odd x with h | h
      · exact absurd h hod
      · obtain ⟨k, hk⟩ := h; exact ⟨k, hk⟩
    have hs8 : (x ^ 2 % (8 * P)) % 8 = 1 := by
      rw [Nat.mod_mod_of_dvd _ (Dvd.intro P rfl), hk]
      rcases Nat.even_or_odd k with ⟨j, hj⟩ | ⟨j, hj⟩
      · rw [hj, show (2 * (j + j) + 1) ^ 2 = 8 * (2 * (j * j) + j) + 1 by ring]; omega
      · rw [hj, show (2 * (2 * j + 1) + 1) ^ 2 = 8 * (2 * (j * j) + 3 * j + 1) + 1 by ring]; omega
    rw [hs]
    have : ((x ^ 2 % (8 * P) : ℕ) : ℤ) % 8 = 1 := by exact_mod_cast hs8
    omega
  have hcop : IsCoprime (8 : ℤ) (P : ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one]
    have h2P : Nat.Coprime 2 P := (Nat.coprime_primes Nat.prime_two hP).mpr (by
      intro h; rw [← h] at hP2; omega)
    have : Nat.Coprime 8 P := by
      have := Nat.Coprime.pow_left 3 h2P; simpa using this
    simpa [Int.gcd] using this
  have hms : m ∣ s - 1 := by rw [hmP]; exact hcop.mul_dvd h8s hPs
  have hs1 : s = 1 := by
    have h0 : 0 ≤ s := by rw [hs]; positivity
    have hlt : s < m := by
      rw [hs, hm]; exact_mod_cast Nat.mod_lt _ (by omega)
    have := Int.eq_zero_of_abs_lt_dvd hms (by rw [abs_lt]; constructor <;> linarith)
    linarith
  -- x ≡ τ (mod m)
  have hxx : (x : ℤ) ≡ τ [ZMOD m] := by
    have h1 : (x : ℤ) ^ 3 = (x : ℤ) + m * ((x : ℤ) * ((x ^ 2 / (8 * P) : ℕ) : ℤ)) := by
      have : (x : ℤ) ^ 3 = (x : ℤ) * (x : ℤ) ^ 2 := by ring
      rw [this, hq, hs1]; ring
    have h2 : (x : ℤ) ≡ (x : ℤ) ^ 3 [ZMOD m] := by
      apply Int.modEq_iff_dvd.mpr; exact ⟨(x : ℤ) * ((x ^ 2 / (8 * P) : ℕ) : ℤ), by rw [h1]; ring⟩
    exact h2.trans hX
  have hxr : (1 : ℤ) ≤ x ∧ (x : ℤ) < m := by
    constructor
    · exact_mod_cast hx1
    · rw [hm]; exact_mod_cast hxm
  have hτ' : τ = 1 ∨ τ = -1 := by omega
  rcases hτ' with h | h
  · rw [h] at hxx
    have := Int.eq_zero_of_abs_lt_dvd (Int.ModEq.dvd hxx.symm) (by rw [abs_lt]; constructor <;> linarith)
    have : x = 1 := by omega
    exact hx'.1 this
  · rw [h] at hxx
    have hd : m ∣ (x : ℤ) + 1 - m := by
      have := Int.ModEq.dvd hxx.symm
      have h3 : (x : ℤ) - -1 = (x : ℤ) + 1 - m + m := by ring
      rw [h3] at this
      exact (dvd_add_left (dvd_refl m)).mp this
    have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> linarith)
    have : x = 8 * P - 1 := by rw [hmP] at this; omega
    exact hx'.2 this

/-- the median step: `|τ| ≥ 17` makes `T·|sin(πτ/m)| ≥ 2` -/
lemma l15_num_tau {T m b τ : ℝ} (hm : 16000000 ≤ m) (hmb : m < b) (hT : 10 * b < 267 * T)
    (hτ1 : 17 ≤ |τ|) (hτ2 : |τ| ≤ 300) : 2 ≤ T * |Real.sin (π * (τ / m))| := by
  have hpi1 := Real.pi_gt_d6
  have hpi2 := Real.pi_lt_d6
  have hm0 : 0 < m := by linarith
  set y := π * |τ| / m with hy
  have hy0 : 0 < y := by rw [hy]; have : 0 < |τ| := by linarith
                         positivity
  have hy1 : y ≤ 1 / 1000 := by
    rw [hy, div_le_iff₀ hm0]; nlinarith
  have hs := o3_num_sin hy0 hy1
  have hsy : 0 < Real.sin y := by nlinarith
  have habs : |Real.sin (π * (τ / m))| = Real.sin y := by
    rcases le_or_gt 0 τ with h | h
    · rw [show π * (τ / m) = y by rw [hy, abs_of_nonneg h]; ring, abs_of_pos hsy]
    · rw [show π * (τ / m) = -y by rw [hy, abs_of_neg h]; ring, Real.sin_neg, abs_neg, abs_of_pos hsy]
  rw [habs]
  have hTy : 2.0002 ≤ T * y := by
    rw [hy]
    have hT0 : 0 < T := by nlinarith
    have : T * (π * |τ| / m) = (T / m) * (π * |τ|) := by ring
    rw [this]
    have hTm : 10 / 267 ≤ T / m := by
      rw [div_le_div_iff₀ (by norm_num) hm0]; nlinarith
    have hpt : 17 * 3.141592 ≤ π * |τ| := by nlinarith
    have := mul_le_mul hTm hpt (by norm_num) (by positivity)
    nlinarith
  have hT0 : 0 < T := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hs hT0.le]

set_option maxHeartbeats 1600000 in
/-- FB §5, the sine weights: case II is impossible for `x ∉ {1, m − 1}` once `|τ| ≤ 15` -/
lemma l15_final {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hod : ¬ Even x)
    {A τ : ℤ} (hτ : Odd τ) (hτ1 : |τ| ≤ 300) (hτ15 : |τ| ≤ 15) (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ)
    (hx' : x ≠ 1 ∧ x ≠ 8 * P - 1)
    {E : ℕ} {ε A' lo hi : ℤ} (W : Window (8 * P) x E ε A' lo hi) (hε : ε = 1 ∨ ε = -1)
    {T : ℕ} (hT : 1 ≤ T) (hTP : T ≤ P) (hTb : 10 * (8 * P + 1) < 267 * T)
    {k₀ a₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) (hA : A' ≤ a₀ - T + 1)
    (hA' : a₀ + T - 1 ≤ A' + E - 5) : False := by
  have hm : 2 ≤ 8 * P := by omega
  have hP1 : 1 ≤ P := by omega
  have hPx := l15_Px hP hP2 hτ hτ1 hrel
  have hcop := l15_cop hP hod hPx
  obtain ⟨A₀, ℓ, hprog⟩ := sq_prog hm hx1 hxm hε
  set S : Finset ℤ := Finset.Icc (a₀ - T + 1) (a₀ + T - 1) with hS
  set v : ℤ → ℝ := fun a => wT T (a - a₀) *
    Real.sin (π * ((((ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ)))
    with hv
  have hv0 : ∀ a, 0 ≤ v a := by
    intro a
    have hw : 0 ≤ wT T (a - a₀) := by unfold wT; positivity
    have hm0 : (0 : ℝ) < ((8 * P : ℕ) : ℝ) := by positivity
    have hr0 : (0 : ℤ) ≤ (ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) :=
      Int.emod_nonneg _ (by omega)
    have hr1 : (ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) < ((8 * P : ℕ) : ℤ) :=
      Int.emod_lt_of_pos _ (by omega)
    have hr0' : (0 : ℝ) ≤ (((ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) := by
      exact_mod_cast hr0
    have hr1' : (((ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) ≤ ((8 * P : ℕ) : ℝ) := by
      have := hr1.le; exact_mod_cast this
    apply mul_nonneg hw
    apply Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
    rw [mul_div_assoc']; rw [div_le_iff₀ hm0]; nlinarith [Real.pi_pos]
  have hV1 : ∑ a ∈ S, v a ≤ 1 := by
    rw [← o3_wsum_shift hT a₀]
    refine Finset.sum_le_sum (fun a _ => ?_)
    have hw : 0 ≤ wT T (a - a₀) := by unfold wT; positivity
    have := Real.sin_le_one (π * ((((ℓ + a * ((x ^ 2 % (8 * P) : ℕ) : ℤ)) % ((8 * P : ℕ) : ℤ) : ℤ) : ℝ) /
      ((8 * P : ℕ) : ℝ)))
    simp only [hv]; nlinarith
  have C := cert1 hm W hT hlo hhi S (fun a ha => by
    simp only [hS, Finset.mem_Icc] at ha; constructor <;> linarith) v hv0 hV1
  -- X4b at h = 0 and h = m, X4 everywhere, X5b
  have X0 := sq_expand hm hx1 hxm hε hprog hT a₀ false 0
  have Xm := sq_expand hm hx1 hxm hε hprog hT a₀ false ((8 * P : ℕ) : ℤ)
  have X4 := fun h => sq_weight hm hx1 hxm hε hprog hT a₀ false h
  simp only [Bool.false_eq_true, ↓reduceIte] at X0 Xm X4
  rw [← hS, ← hv] at X0 Xm X4
  -- constants
  have hm362 : 362 ≤ 8 * P := by omega
  have hPr : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hm16 : (16000000 : ℝ) ≤ ((8 * P : ℕ) : ℝ) := by push_cast; linarith
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  set D : ℝ := 1 / ((T : ℝ) ^ 2 * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ)) ^ 2) with hD
  have hD0 : 0 ≤ D := by positivity
  have hsep : ∀ i : ℤ, 1 ≤ |i| → |i| ≤ 35 → ∀ n : ℤ,
      181 ≤ |i * ((x ^ 2 % (8 * P) : ℕ) : ℤ) - n * ((8 * P : ℕ) : ℤ)| :=
    fun i h1 h2 n => l15_sep hP hP2 hx1 hxm hod hτ hτ15 hrel hx' i h1 h2 n
  have hVle : ∀ h, ‖Vsq (8 * P) x ε S v h‖ ≤ 1 := fun h => (x1_norm_V ε S v hv0 h).trans hV1
  -- V(0) ≥ 2/π − 1.29 D − (2/π)/69
  set H0 : ℤ → ℝ := fun i => if i = 0 then 0 else
    ‖cSin ((i : ℝ) - 0)‖ * (if |i| ≤ 35 then D else 1) with hH0
  have hH0n : ∀ i, 0 ≤ H0 i := by
    intro i; simp only [hH0]; split_ifs <;> positivity
  have T0 := o3_three (t := 0) (by norm_num) H0 hH0n hD0 (B0 := 0)
    (by simp [hH0])
    (fun i h1 h2 => by
      have hi0 : i ≠ 0 := by intro h; rw [h] at h1; simp at h1
      simp only [hH0, if_neg hi0, if_pos h2]; rw [mul_comm])
    (fun i h36 => by
      have hi0 : i ≠ 0 := by intro h; rw [h] at h36; simp at h36
      have hi35 : ¬ |i| ≤ 35 := by omega
      simp only [hH0, if_neg hi0, if_neg hi35, mul_one]
      exact o3_c_tail (by norm_num) i h36)
  have hV0 : 2 / π - D * 1.29 - 2 / π / 69 ≤ ∑ a ∈ S, v a := by
    have hn := o3_norm_hasSum_sub X0 H0 (fun i hi => by
      beta_reduce
      rw [norm_mul]
      have e : ((i : ℝ) - ((0 : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) = (i : ℝ) - 0 := by simp
      rw [e]
      simp only [hH0, if_neg hi]
      apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
      split_ifs with h35
      · exact o3_inner_le hm362 hT ℓ a₀ _ i 0 (dvd_zero _) (hsep i (by
          rcases le_or_gt 1 |i| with h | h
          · exact h
          · exfalso; exact absurd (Int.one_le_abs hi) (not_le.mpr h)) h35)
      · exact o3_inner_le_one (by omega) hT ℓ a₀ _ i 0 (dvd_zero _)) (hH0n 0) T0.1
    have hf0 : (cSin (((0 : ℤ) : ℝ) - ((0 : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) *
        ∑ κ ∈ Finset.Ioo (-(T : ℤ)) T, (wT T κ : ℂ) * eX (((0 - 0 : ℤ) : ℝ) *
          ((ℓ + (a₀ + κ) * ((x ^ 2 % (8 * P) : ℕ) : ℤ) : ℤ) : ℝ) / ((8 * P : ℕ) : ℝ))) = ((2 / π : ℝ) : ℂ) := by
      simp only [Int.cast_zero, zero_div, sub_zero, sub_self, zero_mul, x1_eX_zero, mul_one]
      rw [o3_c_zero, ← Complex.ofReal_sum, x1_wsum hT, Complex.ofReal_one, mul_one]
    have he0 : eX (((0 : ℤ) : ℝ) * (A₀ : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) = 1 := by
      simp only [Int.cast_zero, zero_mul, zero_div, x1_eX_zero]
    beta_reduce at hn
    rw [hf0, he0, one_mul, o3_Vsq_zero, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at hn
    have := (abs_le.mp (hn.trans T0.2)).1
    linarith
  -- |V(m)| ≤ |c(−m/b)| + 1.29 D + (2/π)/69
  set t : ℝ := (((8 * P : ℕ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) with ht
  have ht1 : |t| ≤ 1 := by
    rw [ht, abs_of_nonneg (by positivity), div_le_one (by positivity)]; push_cast; linarith
  set H1 : ℤ → ℝ := fun i => ‖cSin ((i : ℝ) - t)‖ * (if i ≠ 0 ∧ |i| ≤ 35 then D else 1) with hH1
  have hH1n : ∀ i, 0 ≤ H1 i := by intro i; simp only [hH1]; split_ifs <;> positivity
  have T1 := o3_three ht1 H1 hH1n hD0 (B0 := ‖cSin (((0 : ℤ) : ℝ) - t)‖)
    (by simp only [hH1, ne_eq, not_true_eq_false, false_and, if_false, mul_one]; exact le_rfl)
    (fun i h1 h2 => by
      have hi0 : i ≠ 0 := by intro h; rw [h] at h1; simp at h1
      simp only [hH1, if_pos (And.intro hi0 h2)]; rw [mul_comm])
    (fun i h36 => by
      have hi35 : ¬ (i ≠ 0 ∧ |i| ≤ 35) := by omega
      simp only [hH1, if_neg hi35, mul_one]
      exact o3_c_tail ht1 i h36)
  have hVm : ‖Vsq (8 * P) x ε S v ((8 * P : ℕ) : ℤ)‖ ≤ ‖cSin (((0 : ℤ) : ℝ) - t)‖ + D * 1.29 + 2 / π / 69 := by
    have hn := o3_norm_hasSum Xm H1 (fun i => by
      beta_reduce
      rw [norm_mul]
      simp only [hH1]
      apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
      split_ifs with h35
      · exact o3_inner_le hm362 hT ℓ a₀ _ i _ (dvd_refl _) (hsep i (by
          rcases le_or_gt 1 |i| with h | h
          · exact h
          · exfalso; exact absurd (Int.one_le_abs h35.1) (not_le.mpr h)) h35.2)
      · exact o3_inner_le_one (by omega) hT ℓ a₀ _ i _ (dvd_refl _)) T1.1
    rw [norm_mul, x1_norm_eX, one_mul] at hn
    exact hn.trans T1.2
  have hcm := o3_c_mb (m := 8 * P) (by omega)
  -- the majorant (X4) and its mass (X5b)
  set Maj : ℤ → ℝ := fun h => ∑' i : ℤ, ‖cSin ((i : ℝ) - (h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))‖ *
    DT T (((h : ℝ) - i) * ((x ^ 2 % (8 * P) : ℕ) : ℝ) / ((8 * P : ℕ) : ℝ)) with hMaj
  have hMaj0 : ∀ h, 0 ≤ Maj h := fun h => tsum_nonneg (fun i => mul_nonneg (norm_nonneg _) (o3_DT_nonneg _ _))
  have hscop : Nat.Coprime (x ^ 2 % (8 * P)) (8 * P) := by
    unfold Nat.Coprime; rw [← Nat.gcd_rec]; exact Nat.Coprime.pow_right 2 hcop
  have X5 := sq_mass_par (m := 8 * P) hm (by exact ⟨2 * P, by ring⟩) hT (by omega) hscop cSin 1.29
    (fun t => o3_hL (m := 8 * P) (by omega) t)
  set R : ℝ := √((8 * P : ℕ) : ℝ) with hR
  set γ : ℤ → ℝ := fun h => if Even h then 1 / √2 else 1 with hγ
  have hγ0 : ∀ h, 0 ≤ γ h := by intro h; simp only [hγ]; split_ifs <;> positivity
  have hX5 : ∑' h : ℤ, Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (γ h * Maj h) ≤
      (1 + 1 / √2) / 2 * 1.29 * ((8 * P : ℕ) : ℝ) / T := by
    refine le_of_eq_of_le (tsum_congr (fun h => ?_)) X5
    simp only [hγ, hMaj]; ring
  have hsplit := l15_split hP1
    (fun h => Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖)
    (fun h => R / T * (Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (γ h * Maj h)))
    (fun h => by positivity [x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))])
    (fun h => by
      have := x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
      have := hγ0 h; have := hMaj0 h; positivity)
    (2 * Fmin ((((8 * P : ℕ) : ℝ)) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Vsq (8 * P) x ε S v ((8 * P : ℕ) : ℤ)‖)
    (64 / (T : ℝ) ^ 2) (by positivity)
    (fun h h0 hlt hPh => by
      have hU := l15_UA hP hx1 hcop hT hTP k₀ h h0 hlt hPh
      have hF := x1_Fmin_nonneg ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
      have hV := X4 h
      calc Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
          ≤ Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ((if Even h then 1 / √2 else 1) * R / T) * Maj h := by
            gcongr
        _ = _ := by simp only [hγ]; ring)
    (fun h h0 hlt hPh h4 h4' => by
      have hU := l15_UB hP hP2 hx1 hod hT k₀ hτ1 hrel h h0 hlt hPh h4 h4'
      have hF := o3_Fmin_le_half ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1))
      calc Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * ‖Ucube (8 * P) x T k₀ h‖ * ‖Vsq (8 * P) x ε S v h‖
          ≤ (1 / 2) * (128 / (T : ℝ) ^ 2) * 1 := by
            apply mul_le_mul (mul_le_mul hF hU (norm_nonneg _) (by norm_num)) (hVle h) (norm_nonneg _)
              (by positivity)
        _ = 64 / (T : ℝ) ^ 2 := by ring)
    (by
      have e1 : (8 * (P : ℤ)) = ((8 * P : ℕ) : ℤ) := by push_cast; ring
      rw [e1]
      have hneg : ((-((8 * P : ℕ) : ℤ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1) =
          -((((8 * P : ℕ) : ℤ) : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) := by push_cast; ring
      rw [hneg, x1_Fmin_neg, o3_V_neg, show ((((8 * P : ℕ) : ℤ) : ℝ)) = (((8 * P : ℕ) : ℝ)) by push_cast; rfl]
      have hF0 := x1_Fmin_nonneg ((((8 * P : ℕ) : ℝ)) / (((8 * P : ℕ) : ℝ) + 1))
      have u1 := x1_norm_U (m := 8 * P) (x := x) hT k₀ ((8 * P : ℕ) : ℤ)
      have u2 := x1_norm_U (m := 8 * P) (x := x) hT k₀ (-((8 * P : ℕ) : ℤ))
      have hVn := norm_nonneg (Vsq (8 * P) x ε S v ((8 * P : ℕ) : ℤ))
      have a1 := mul_le_mul_of_nonneg_left u1 hF0
      have a2 := mul_le_mul_of_nonneg_left u2 hF0
      have b1 := mul_le_mul_of_nonneg_right a1 hVn
      have b2 := mul_le_mul_of_nonneg_right a2 hVn
      linarith)
  have hg : ∑ h ∈ (Finset.Ioo (-2 * ((8 * P : ℕ) : ℤ)) (2 * ((8 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0),
      R / T * (Fmin ((h : ℝ) / (((8 * P : ℕ) : ℝ) + 1)) * (γ h * Maj h)) ≤
      R / T * ((1 + 1 / √2) / 2 * 1.29 * ((8 * P : ℕ) : ℝ) / T) := by
    rw [← Finset.mul_sum]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact (o3_sum_le_tsum (8 * P) (fun h => γ h * Maj h) (fun h => mul_nonneg (hγ0 h) (hMaj0 h)) _).trans hX5
  -- the numbers
  have hR2 : R ^ 2 = ((8 * P : ℕ) : ℝ) := Real.sq_sqrt (Nat.cast_nonneg _)
  have hR4 : 4000 ≤ R := by
    rw [hR, show (4000 : ℝ) = √(16000000) by
      rw [show (16000000 : ℝ) = 4000 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt hm16
  set b : ℝ := ((8 * P : ℕ) : ℝ) + 1 with hb
  have hTb' : 10 * b < 267 * T := by rw [hb]; exact_mod_cast hTb
  have hmed := o3_num_med hR4 (by rw [hR2, hb]; linarith) hTb' hT0
  have hQ : R * ((8 * P : ℕ) : ℝ) / (T : ℝ) ^ 2 ≤ 0.17825 := by
    refine le_trans ?_ hmed
    apply div_le_div_of_nonneg_right _ (by positivity)
    apply mul_le_mul_of_nonneg_left (by rw [hb]; linarith) (by positivity)
  have hDle : D ≤ 0.00221 := by
    have hs := o3_num_D (T := T) (b := b) hm16 (by rw [hb]; linarith) hTb'
    have hpos : 0 < (T : ℝ) * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ)) := by linarith
    have hsq : (21.29 : ℝ) ^ 2 ≤ ((T : ℝ) * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ))) ^ 2 :=
      pow_le_pow_left₀ (by norm_num) hs 2
    have e : (T : ℝ) ^ 2 * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ)) ^ 2 =
        ((T : ℝ) * Real.sin (π * 181 / ((8 * P : ℕ) : ℝ))) ^ 2 := by ring
    rw [hD, e, div_le_iff₀ (pow_pos hpos 2)]
    linarith
  have hFm := o3_F_mb (m := 8 * P) (by omega)
  have hF2 : 2 * Fmin ((((8 * P : ℕ) : ℝ)) / b) ≤ 1 / 2 + 1 / b := by
    rw [← hb] at hFm; rw [show 2 / b = 2 * (1 / b) by ring] at hFm; linarith
  have hb16 : (16000000 : ℝ) ≤ b := by rw [hb]; linarith
  have hTT : (100000 : ℝ) ≤ T := by linarith
  have hgeq : R / T * ((1 + 1 / √2) / 2 * 1.29 * ((8 * P : ℕ) : ℝ) / T) =
      (1 + 1 / √2) / 2 * 1.29 * (R * ((8 * P : ℕ) : ℝ) / (T : ℝ) ^ 2) := by
    field_simp
  rw [hgeq] at hg
  exact o3_num_final hD0 hDle hcm hb16 hTT (by positivity) hQ hF2
    (by have := x1_Fmin_nonneg ((((8 * P : ℕ) : ℝ)) / b); positivity) hV0 (norm_nonneg _) hVm
    (by linarith)

