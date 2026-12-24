import R10O3Fej
import R10X3Gauss

/-!
# Round 10, leg L14, part 5 (`R10O3U`): the cube averages `U(h)` for `m = 4P`, odd `x`, `P ∤ x` (X3)

* `P ∤ h`: `|U(h)| ≤ γ(h)·√m/T`, `γ = 1/√2` (even `h`), `1` (odd `h`) (XII5 Lemma 8 (i), `r = m/gcd(m,h) ≥ P`);
* `h = jP`, `j ∈ {1,2,3,5,6,7}`: `|U| ≤ 32/T²` (Lemma 8 (ii), `θ ≥ 1/4`);
* `h = m`: `|U| = D_T(τ/m)` (`r = 1`); `|U(−h)| = |U(h)|`; and the splitting of the frequency sum.
-/

namespace F12S.R10

open Real Finset

lemma o3_U_neg (m x T : ℕ) (k₀ h : ℤ) : ‖Ucube m x T k₀ (-h)‖ = ‖Ucube m x T k₀ h‖ := by
  have : Ucube m x T k₀ (-h) = starRingEnd ℂ (Ucube m x T k₀ h) := by
    unfold Ucube
    rw [map_sum]
    refine Finset.sum_congr rfl (fun κ _ => ?_)
    rw [map_mul, Complex.conj_ofReal]
    congr 1
    unfold eX
    rw [← Complex.exp_conj]
    congr 1
    simp only [map_mul, map_ofNat, Complex.conj_ofReal, Complex.conj_I]
    push_cast; ring
  rw [this, Complex.norm_conj]

lemma o3_cop {P x : ℕ} (hP : P.Prime) (hod : ¬ Even x) (hPx : ¬ P ∣ x) : Nat.Coprime (4 * P) x := by
  have h2 : Nat.Coprime 2 x :=
    (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (fun h => hod (even_iff_two_dvd.mpr h))
  have h4 : Nat.Coprime 4 x := by simpa using Nat.Coprime.pow_left 2 h2
  exact Nat.coprime_mul_iff_left.mpr ⟨h4, (Nat.Prime.coprime_iff_not_dvd hP).mpr hPx⟩

lemma o3_U_gen {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hcop : Nat.Coprime (4 * P) x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ : ℤ) {h : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * (4 * P) - 1) (hPh : ¬ P ∣ h) :
    ‖Ucube (4 * P) x T k₀ h‖ ≤ (if Even h then 1 / √2 else 1) * √((4 * P : ℕ) : ℝ) / T := by
  have hP2 := hP.two_le
  have L := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT k₀ hh1 hh2
  dsimp only at L
  obtain ⟨-, L2, -, -⟩ := L
  set g := Nat.gcd (4 * P) h with hg
  have hgpos : 0 < g := Nat.gcd_pos_of_pos_left _ (by omega)
  have hPg : ¬ P ∣ g := fun hd => hPh (hd.trans (Nat.gcd_dvd_right _ _))
  have hg4 : g ∣ 4 := by
    have hc : Nat.Coprime g P := (Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hP).mpr hPg))
    exact hc.dvd_of_dvd_mul_right (Nat.gcd_dvd_left _ _)
  have hgle : g ≤ 4 := Nat.le_of_dvd (by norm_num) hg4
  set ℓ := 4 * P / g with hℓ
  have hℓg : ℓ * g = 4 * P := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have he : Nat.gcd ℓ (x ^ 3) = 1 := by
    have : Nat.Coprime (4 * P) (x ^ 3) := Nat.Coprime.pow_right 3 hcop
    exact Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left _ _)) this
  rw [he, Nat.div_one] at L2
  have hTℓ : T ≤ ℓ := by
    have : P * g ≤ ℓ * g := by rw [hℓg]; nlinarith
    exact hTP.trans (Nat.le_of_mul_le_mul_right this hgpos)
  have hU := L2 hTℓ
  have hm0 : (0 : ℝ) ≤ ((4 * P : ℕ) : ℝ) := Nat.cast_nonneg _
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  refine hU.trans ?_
  split_ifs with hev
  · have h2g : 2 ∣ g := Nat.dvd_gcd (Dvd.intro (2 * P) (by ring)) (even_iff_two_dvd.mp hev)
    have hg2 : 2 ≤ g := Nat.le_of_dvd hgpos h2g
    have hle : ℓ * 2 ≤ 4 * P := by rw [← hℓg]; exact Nat.mul_le_mul_left _ hg2
    have hle' : (ℓ : ℝ) * 2 ≤ ((4 * P : ℕ) : ℝ) := by exact_mod_cast hle
    have hs2 : 0 < √(2 : ℝ) := by positivity
    have key : √(ℓ : ℝ) ≤ 1 / √2 * √((4 * P : ℕ) : ℝ) := by
      rw [div_mul_eq_mul_div, one_mul, le_div_iff₀ hs2, ← Real.sqrt_mul (Nat.cast_nonneg _)]
      exact Real.sqrt_le_sqrt hle'
    rw [div_le_div_iff_of_pos_right hT0]; exact key
  · have hle : ℓ ≤ 4 * P := Nat.div_le_self _ _
    rw [one_mul, div_le_div_iff_of_pos_right hT0]
    exact Real.sqrt_le_sqrt (by exact_mod_cast hle)

lemma o3_round_far {y δ : ℝ} (K : ℤ) (hy : y = K + 1 / 2 + δ) (hδ : |δ| ≤ 1 / 4) :
    1 / 4 ≤ |y - round y| := by
  set k := round y
  have hδ' := abs_le.mp hδ
  rcases le_or_gt k K with h | h
  · have : (k : ℝ) ≤ K := by exact_mod_cast h
    rw [le_abs]; left; linarith
  · have : (K : ℝ) + 1 ≤ k := by exact_mod_cast h
    rw [le_abs]; right; linarith

lemma o3_sin_sq_half {θ : ℝ} (h1 : 1 / 4 ≤ θ) (h2 : θ ≤ 1 / 2) : 1 / 2 ≤ Real.sin (π * θ) ^ 2 := by
  have hpi := Real.pi_pos
  have hs : Real.sin (π / 4) ≤ Real.sin (π * θ) :=
    Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by nlinarith) (by nlinarith)
  rw [Real.sin_pi_div_four] at hs
  have h0 : 0 ≤ √2 / 2 := by positivity
  have hsq : (√2 / 2) ^ 2 = 1 / 2 := by rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  nlinarith

lemma o3_U_jP {P x T : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hod : ¬ Even x) (hT : 1 ≤ T)
    (k₀ : ℤ) {A τ : ℤ} (hτ1 : |τ| ≤ 121) (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ)
    (j : ℕ) (hj : j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 5 ∨ j = 6 ∨ j = 7) :
    ‖Ucube (4 * P) x T k₀ ((j * P : ℕ) : ℤ)‖ ≤ 32 / (T : ℝ) ^ 2 := by
  have hP0 : 0 < P := hP.pos
  have hj1 : 1 ≤ j := by omega
  have hj7 : j ≤ 7 := by omega
  have hjP : j * P ≤ 7 * P := Nat.mul_le_mul_right P hj7
  have hjP1 : P ≤ j * P := Nat.le_mul_of_pos_left P hj1
  have L := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT k₀ (h := j * P) (by omega)
    (by omega)
  dsimp only at L
  obtain ⟨-, -, L3, -⟩ := L
  have hg : Nat.gcd (4 * P) (j * P) = Nat.gcd 4 j * P := Nat.gcd_mul_right 4 P j
  have hd : Nat.gcd 4 j = 1 ∨ Nat.gcd 4 j = 2 := by
    rcases hj with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  have hdpos : 0 < Nat.gcd 4 j := Nat.gcd_pos_of_pos_left _ (by norm_num)
  have hℓ : 4 * P / Nat.gcd (4 * P) (j * P) = 4 / Nat.gcd 4 j := by
    rw [hg]; exact Nat.mul_div_mul_right 4 _ hP0
  have hp : j * P / Nat.gcd (4 * P) (j * P) = j / Nat.gcd 4 j := by
    rw [hg]; exact Nat.mul_div_mul_right j _ hP0
  have he : Nat.gcd (4 / Nat.gcd 4 j) (x ^ 3) = 1 := by
    have h4 : Nat.Coprime 4 (x ^ 3) := by
      have : Nat.Coprime 2 x :=
        (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (fun h => hod (even_iff_two_dvd.mpr h))
      exact Nat.Coprime.pow_right 3 (by simpa using Nat.Coprime.pow_left 2 this)
    exact Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left 4 j)) h4
  rw [hℓ, hp, he, Nat.div_one] at L3
  have hr2 : (4 / Nat.gcd 4 j) % 2 = 0 := by rcases hd with h | h <;> rw [h]
  rw [if_pos hr2] at L3
  set p := j / Nat.gcd 4 j with hpdef
  set r := 4 / Nat.gcd 4 j with hrdef
  have hr1 : 1 ≤ r ∧ r ≤ 4 := by rcases hd with h | h <;> rw [hrdef, h] <;> norm_num
  have hp7 : p ≤ 7 := (Nat.div_le_self _ _).trans hj7
  -- θ ≥ 1/4
  set y : ℝ := (p : ℝ) * (x : ℝ) ^ 3 / (((1 : ℕ) : ℝ) * ((4 * P : ℕ) : ℝ)) + 1 / 2 with hy
  have hPr : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hy' : y = ((p : ℤ) * A : ℤ) + 1 / 2 + (p : ℝ) * τ / (4 * P) := by
    have : ((x : ℝ) ^ 3) = 4 * P * A + τ := by exact_mod_cast hrel
    rw [hy, this]; push_cast; field_simp; ring
  have hδ : |(p : ℝ) * τ / (4 * P)| ≤ 1 / 4 := by
    rw [abs_div, abs_mul, abs_of_nonneg (by positivity : (0:ℝ) ≤ p), abs_of_pos (by positivity : (0:ℝ) < 4 * P),
      div_le_iff₀ (by positivity)]
    have : ((p : ℝ)) ≤ 7 := by exact_mod_cast hp7
    have : |(τ : ℝ)| ≤ 121 := by exact_mod_cast hτ1
    nlinarith [abs_nonneg (τ : ℝ)]
  have hθ1 := o3_round_far _ hy' hδ
  have hθ2 : |y - round y| ≤ 1 / 2 := abs_sub_round y
  have hU := L3 (by linarith)
  have hsin := o3_sin_sq_half hθ1 hθ2
  have hT0 : (0 : ℝ) < T := by exact_mod_cast hT
  have hrr : (r : ℝ) ^ (3 / 2 : ℝ) ≤ 16 := by
    have h1 : (1 : ℝ) ≤ r := by exact_mod_cast hr1.1
    have h4 : (r : ℝ) ≤ 4 := by exact_mod_cast hr1.2
    calc (r : ℝ) ^ (3 / 2 : ℝ) ≤ (r : ℝ) ^ (2 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le h1 (by norm_num)
      _ = (r : ℝ) ^ 2 := Real.rpow_two _
      _ ≤ 16 := by nlinarith
  refine hU.trans ?_
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hT2 : 0 < (T : ℝ) ^ 2 := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hsin hT2.le]

lemma o3_DT_periodic (T : ℕ) (A : ℤ) (z : ℝ) : DT T ((A : ℝ) + z) = DT T z := by
  unfold DT
  have h1 : |Real.sin (π * ((A : ℝ) + z))| = |Real.sin (π * z)| := by
    rw [show π * ((A : ℝ) + z) = (A : ℝ) * π + π * z by ring, o3_abs_sin_int]
  have h2 : |Real.sin (π * T * ((A : ℝ) + z))| = |Real.sin (π * T * z)| := by
    rw [show π * T * ((A : ℝ) + z) = ((A * T : ℤ) : ℝ) * π + π * T * z by push_cast; ring, o3_abs_sin_int]
  have hz : Real.sin (π * ((A : ℝ) + z)) = 0 ↔ Real.sin (π * z) = 0 := by
    rw [← abs_eq_zero, h1, abs_eq_zero]
  by_cases h0 : Real.sin (π * z) = 0
  · rw [if_pos (hz.mpr h0), if_pos h0]
  · rw [if_neg (fun h => h0 (hz.mp h)), if_neg h0, div_pow, div_pow, ← sq_abs, h2, sq_abs, mul_pow,
      mul_pow, ← sq_abs (Real.sin (π * ((A : ℝ) + z))), h1, sq_abs]

lemma o3_DT_le (T : ℕ) {z : ℝ} (hs : Real.sin (π * z) ≠ 0) : DT T z ≤ 1 / ((T : ℝ) ^ 2 * Real.sin (π * z) ^ 2) := by
  unfold DT
  rw [if_neg hs, div_pow, mul_pow]
  exact div_le_div_of_nonneg_right (Real.sin_sq_le_one _) (by positivity)

lemma o3_U_m {P x T : ℕ} (hP : P.Prime) (hx1 : 1 ≤ x) (hT : 1 ≤ T) (k₀ : ℤ) {A τ : ℤ}
    (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ) :
    ‖Ucube (4 * P) x T k₀ ((4 * P : ℕ) : ℤ)‖ = DT T ((τ : ℝ) / (4 * P)) := by
  have hP2 := hP.two_le
  have L := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT k₀ (h := 4 * P) (by omega) (by omega)
  dsimp only at L
  obtain ⟨-, -, -, L4⟩ := L
  rw [Nat.gcd_self, Nat.div_self (by omega), Nat.gcd_one_left, Nat.div_one] at L4
  rw [L4 rfl]
  have hP0 : (0 : ℝ) < P := by exact_mod_cast hP.pos
  have : ((4 * P : ℕ) : ℝ) * (x : ℝ) ^ 3 / ((4 * P : ℕ) : ℝ) ^ 2 = (A : ℝ) + (τ : ℝ) / (4 * P) := by
    have hx : ((x : ℝ) ^ 3) = 4 * P * A + τ := by exact_mod_cast hrel
    rw [hx]; push_cast; field_simp
  rw [this, o3_DT_periodic]

/-- the splitting of the frequency sum of X1 for `m = 4P` -/
lemma o3_split {P : ℕ} (hP : 1 ≤ P) (f g : ℤ → ℝ) (hf0 : ∀ h, 0 ≤ f h) (hg0 : ∀ h, 0 ≤ g h) (c ε : ℝ) (hε : 0 ≤ ε)
    (hA : ∀ h : ℤ, h ≠ 0 → |h| < 8 * P → ¬ (P : ℤ) ∣ h → f h ≤ g h)
    (hB : ∀ h : ℤ, h ≠ 0 → |h| < 8 * P → (P : ℤ) ∣ h → h ≠ 4 * P → h ≠ -(4 * P) → f h ≤ ε)
    (hC : f (4 * P) + f (-(4 * P)) ≤ c) :
    ∑ h ∈ (Finset.Ioo (-2 * ((4 * P : ℕ) : ℤ)) (2 * ((4 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0), f h ≤
      ∑ h ∈ (Finset.Ioo (-2 * ((4 * P : ℕ) : ℤ)) (2 * ((4 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0), g h +
        c + 15 * ε := by
  set s := (Finset.Ioo (-2 * ((4 * P : ℕ) : ℤ)) (2 * ((4 * P : ℕ) : ℤ))).filter (fun h => h ≠ 0) with hs
  have hmem : ∀ h ∈ s, h ≠ 0 ∧ |h| < 8 * P := by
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
  rw [← Finset.sum_filter_add_sum_filter_not D (fun h : ℤ => h = 4 * (P : ℤ) ∨ h = -(4 * (P : ℤ)))]
  have h2 : ∑ h ∈ D.filter (fun h : ℤ => h = 4 * (P : ℤ) ∨ h = -(4 * (P : ℤ))), f h ≤ c := by
    have hsub : D.filter (fun h : ℤ => h = 4 * (P : ℤ) ∨ h = -(4 * (P : ℤ))) ⊆ {4 * (P : ℤ), -(4 * (P : ℤ))} := by
      intro h hh; rw [Finset.mem_filter] at hh
      rcases hh.2 with e | e <;> simp [e]
    refine (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun h _ _ => hf0 h)).trans ?_
    have hne : 4 * (P : ℤ) ≠ -(4 * (P : ℤ)) := by
      have : (1:ℤ) ≤ P := by exact_mod_cast hP
      omega
    rw [Finset.sum_pair hne]; exact hC
  have h3 : ∑ h ∈ D.filter (fun h : ℤ => ¬ (h = 4 * (P : ℤ) ∨ h = -(4 * (P : ℤ)))), f h ≤ 15 * ε := by
    set D' := D.filter (fun h : ℤ => ¬ (h = 4 * (P : ℤ) ∨ h = -(4 * (P : ℤ))))
    have hsub : D' ⊆ (Finset.Icc (-7 : ℤ) 7).image (fun k : ℤ => k * (P : ℤ)) := by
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
    have hcard : D'.card ≤ 15 := by
      calc D'.card ≤ ((Finset.Icc (-7 : ℤ) 7).image (fun k : ℤ => k * (P : ℤ))).card := Finset.card_le_card hsub
        _ ≤ (Finset.Icc (-7 : ℤ) 7).card := Finset.card_image_le
        _ = 15 := by rfl
    have hle : ∀ h ∈ D', f h ≤ ε := by
      intro h hh
      simp only [D', hD, Finset.mem_filter, not_or] at hh
      exact hB h (hmem h hh.1.1).1 (hmem h hh.1.1).2 hh.1.2 hh.2.1 hh.2.2
    calc ∑ h ∈ D', f h ≤ D'.card • ε := Finset.sum_le_card_nsmul _ _ _ hle
      _ = (D'.card : ℝ) * ε := nsmul_eq_mul _ _
      _ ≤ 15 * ε := by
        apply mul_le_mul_of_nonneg_right _ hε
        exact_mod_cast hcard
  linarith

end F12S.R10
