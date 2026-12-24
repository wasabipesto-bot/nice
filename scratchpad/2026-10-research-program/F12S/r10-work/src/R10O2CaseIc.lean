import R10O2CaseIa
import R10O2CaseIb

/-!
# Round 10, leg L13, part c: the square weights `sin²` in case I (`R10O2CaseIc`)

Text: cofactor-four (F) §3.1, four-bridge (FB) §§3–4.
* `o2_V0`: `V(0) ≥ (1 − D_T(s/m))/2` (from `sin² = (1 − cos 2π·)/2` and the Fejér sum);
* `o2_DT_far`, `o2_Dnum`: `D_T(z) ≤ 1/(T sin πδ)²` at distance `δ` from `ℤ`, and `≤ 72.34/B²` at `δ = B/m`;
* `o2_V_far`: `|V(h)| ≤ 1.13·D + .0101` when `D_T((h − i)s/m) ≤ D` for `|i| ≤ 5` (X4, `o2_unscaled`, tails);
* `o2_U_par`: `|U(h)| ≤ γ(h)·√m/T` at `P ∤ h` (`γ = 1/√2` on even `h`; XII5 Lemma 8 with `r ≤ m/2`);
* `o2_part1par`, `o2_part2`: the two halves of the cost in X1 (as D's `o1_part1`, `o1_part2`).
-/

namespace F12S.R10

open Real Finset F12S WeylTop

lemma o2_ee_conj (t : ℝ) : starRingEnd ℂ (ee t) = ee (-t) := by
  have h := ee_mul_conj 0 t
  rw [show ee 0 = 1 by simpa using ee_intCast 0, one_mul, zero_sub] at h
  exact h

lemma o2_V_neg (m x : ℕ) (ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (h : ℤ) :
    ‖Vsq m x ε S v (-h)‖ = ‖Vsq m x ε S v h‖ := by
  have e : Vsq m x ε S v (-h) = starRingEnd ℂ (Vsq m x ε S v h) := by
    unfold Vsq
    rw [map_sum]
    refine sum_congr rfl (fun a _ => ?_)
    rw [map_mul, Complex.conj_ofReal, x4_eX, x4_eX, o2_ee_conj]
    congr 2; push_cast; ring
  rw [e, Complex.norm_conj]

lemma o2_wsum (T : ℕ) (hT : 1 ≤ T) (a₀ : ℤ) :
    ∑ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1), wT T (a - a₀) = 1 := by
  have h := x4_fejer_shift T hT a₀ 0
  have he : ee 0 = 1 := by simpa using ee_intCast 0
  have hD : DT T 0 = 1 := by unfold DT; simp
  simp only [zero_mul, he, mul_one, one_mul, hD] at h
  exact_mod_cast h

/-- `V(0) ≥ (1 − D_T(s/m))/2` for the weights `w_T(a − a₀)·sin²(πℓ_a/m)` -/
lemma o2_V0 (m : ℕ) (hm : 1 ≤ m) (ℓ : ℤ) (s : ℕ) (T : ℕ) (hT : 1 ≤ T) (a₀ : ℤ) :
    (1 - DT T ((s : ℝ) / m)) / 2 ≤ ∑ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1),
      wT T (a - a₀) * Real.sin (π * ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m)) ^ 2 := by
  have hm0 : (m : ℝ) ≠ 0 := by have : (0 : ℝ) < m := by exact_mod_cast hm
                               exact this.ne'
  have hsin : ∀ y : ℝ, Real.sin (π * y) ^ 2 = 1 / 2 - (ee y).re / 2 := by
    intro y
    have h1 : (ee y).re = Real.cos (2 * (π * y)) := by
      rw [ee_eq, mul_comm, Complex.exp_ofReal_mul_I_re]; ring_nf
    rw [h1, Real.sin_sq, Real.cos_sq]; ring
  have hper : ∀ a : ℤ, ee ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m) =
      ee ((ℓ : ℝ) / m) * ee ((s : ℝ) / m * a) := by
    intro a
    rw [Int.emod_def, ← ee_add]
    have e : (((ℓ + a * (s : ℤ) - (m : ℤ) * ((ℓ + a * (s : ℤ)) / (m : ℤ)) : ℤ) : ℝ) / m) =
        (ℓ : ℝ) / m + (s : ℝ) / m * a + ((-((ℓ + a * (s : ℤ)) / (m : ℤ)) : ℤ) : ℝ) := by
      push_cast; field_simp; ring
    rw [e, ee_add, ee_intCast, mul_one]
  have hc : ∑ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1),
      (wT T (a - a₀) : ℂ) * ee ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m) =
      ee ((ℓ : ℝ) / m) * (ee ((s : ℝ) / m * a₀) * (DT T ((s : ℝ) / m) : ℂ)) := by
    rw [← x4_fejer_shift T hT a₀ ((s : ℝ) / m), mul_sum]
    refine sum_congr rfl (fun a _ => ?_)
    rw [hper]; ring
  have hle : (∑ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1),
      (wT T (a - a₀) : ℂ) * ee ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m)).re ≤ DT T ((s : ℝ) / m) := by
    rw [hc]
    refine (Complex.re_le_norm _).trans (le_of_eq ?_)
    rw [norm_mul, norm_mul, norm_ee, norm_ee, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (x4_DT_nonneg _ _)]
    ring
  rw [Complex.re_sum] at hle
  simp only [Complex.re_ofReal_mul] at hle
  have hw := o2_wsum T hT a₀
  calc (1 - DT T ((s : ℝ) / m)) / 2
      ≤ 1 / 2 * ∑ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1), wT T (a - a₀) -
        1 / 2 * ∑ a ∈ Finset.Icc (a₀ - T + 1) (a₀ + T - 1),
          wT T (a - a₀) * (ee ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m)).re := by
        rw [hw]; linarith
    _ = _ := by
        rw [mul_sum, mul_sum, ← sum_sub_distrib]
        refine sum_congr rfl (fun a _ => ?_)
        rw [hsin]; ring

lemma o2_DT_far (T : ℕ) (hT : 1 ≤ T) (z δ : ℝ) (hδ0 : 0 < δ) (hδ1 : δ ≤ 1 / 2)
    (hz : δ ≤ |z - round z|) : DT T z ≤ 1 / ((T : ℝ) * Real.sin (π * δ)) ^ 2 := by
  set w := z - round z with hw
  have hw1 : |w| ≤ 1 / 2 := abs_sub_round z
  have hpi := Real.pi_pos
  have hsw : |Real.sin (π * z)| = Real.sin (π * |w|) := by
    rw [← o2_sin_shift (round z) z, show π * ((round z : ℝ) - z) = -(π * w) by rw [hw]; ring,
      Real.sin_neg, abs_neg]
    rcases le_or_gt 0 w with h | h
    · rw [abs_of_nonneg h, abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (by positivity)
        (by nlinarith [abs_of_nonneg h]))]
    · rw [abs_of_neg h, abs_of_neg (Real.sin_neg_of_neg_of_neg_pi_lt (by nlinarith) (by nlinarith [abs_of_neg h])),
        ← Real.sin_neg, neg_mul_eq_mul_neg]
  have hsδ : 0 < Real.sin (π * δ) := Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith)
  have hmono : Real.sin (π * δ) ≤ |Real.sin (π * z)| := by
    rw [hsw]
    exact Real.sin_le_sin_of_le_of_le_pi_div_two (by nlinarith) (by nlinarith) (by nlinarith)
  have hne : Real.sin (π * z) ≠ 0 := by
    intro h; rw [h, abs_zero] at hmono; linarith
  have hTr : (1 : ℝ) ≤ T := by exact_mod_cast hT
  unfold DT
  rw [if_neg hne, div_pow, mul_pow, mul_pow, div_le_div_iff₀ (by positivity) (by positivity)]
  have h1 : Real.sin (π * T * z) ^ 2 ≤ 1 := Real.sin_sq_le_one _
  have h2 : Real.sin (π * δ) ^ 2 ≤ Real.sin (π * z) ^ 2 := by
    rw [← sq_abs (Real.sin (π * z))]; exact pow_le_pow_left₀ hsδ.le hmono 2
  have h3 : 0 ≤ (T : ℝ) ^ 2 := by positivity
  nlinarith [mul_le_mul h1 (mul_le_mul_of_nonneg_left h2 h3) (by positivity) zero_le_one]

lemma o2_Dnum {P T : ℕ} (hP4 : 4000000 ≤ P) (hTb : 10 * (4 * P + 1) ≤ 267 * T) (B : ℝ) (hB1 : 1 ≤ B)
    (hB : B ≤ 100) :
    1 / ((T : ℝ) * Real.sin (π * (B / ((4 * P : ℕ) : ℝ)))) ^ 2 ≤ 7234 / 100 / B ^ 2 := by
  have hPR : (4000000 : ℝ) ≤ P := by exact_mod_cast hP4
  have hm : ((4 * P : ℕ) : ℝ) = 4 * P := by push_cast; ring
  have hTm : (10 : ℝ) * (4 * P) ≤ 267 * T := by
    have : ((10 * (4 * P + 1) : ℕ) : ℝ) ≤ ((267 * T : ℕ) : ℝ) := by exact_mod_cast hTb
    push_cast at this; linarith
  rw [hm]
  set x := π * (B / (4 * P)) with hx
  have hp1 := Real.pi_gt_d4
  have hp2 := Real.pi_le_four
  have hx0 : 0 < x := by positivity
  have hx1 : x ≤ 1 / 40000 := by
    rw [hx, mul_div_assoc', div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have hsx : x * (1 - 1 / 1000000000) ≤ Real.sin x := by
    have := Real.sin_ge_sub_cube hx0.le
    nlinarith [mul_le_mul hx1 hx1 hx0.le (by norm_num)]
  have hTx : 31415 / 10000 * B * (10 / 267) ≤ (T : ℝ) * x := by
    have e : (T : ℝ) * x = π * B * (T / (4 * P)) := by rw [hx]; field_simp
    rw [e]
    have hTm' : (10 : ℝ) / 267 ≤ T / (4 * P) := by
      rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
    have : 31415 / 10000 * B ≤ π * B := by nlinarith
    exact mul_le_mul this hTm' (by norm_num) (by positivity)
  have hT0 : (0 : ℝ) ≤ T := Nat.cast_nonneg T
  have hk : 11765 / 100000 * B ≤ (T : ℝ) * Real.sin x := by
    have := mul_le_mul_of_nonneg_left hsx hT0
    nlinarith
  rw [div_le_div_iff₀ (by nlinarith) (by positivity)]
  have hk2 := pow_le_pow_left₀ (by positivity) hk 2
  nlinarith

/-- X4 with the separation: `|V(h)| ≤ 1.13·D + .0101` -/
lemma o2_V_far {m x : ℕ} (hm : 16000000 ≤ m) {ε A₀ ℓ : ℤ} {s : ℕ}
    (hprog : ∀ a : ℤ, Lumen.Address.square m x ε a ≡ A₀ + (ℓ + a * (s : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    {T : ℕ} (hT : 1 ≤ T) (a₀ h : ℤ) (hy0 : 0 ≤ (h : ℝ) / ((m : ℝ) + 1)) (hy1 : (h : ℝ) / ((m : ℝ) + 1) ≤ 7 / 4)
    (Dm : ℝ) (hDm0 : 0 ≤ Dm) (hD : ∀ i : ℤ, |i| ≤ 5 → DT T (((h : ℝ) - i) * s / m) ≤ Dm) :
    ‖Vsq m x ε (Finset.Icc (a₀ - T + 1) (a₀ + T - 1))
      (fun a => wT T (a - a₀) * Real.sin (π * ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m)) ^ 2) h‖ ≤
      113 / 100 * Dm + 101 / 10000 := by
  have hX4 := x4_weight_gen (by omega : 1 ≤ m) hprog hT a₀ h (fun t => Real.sin (π * t) ^ 2) (by fun_prop)
    (by simp) (by simp) cSin2
    (fun u => by
      rw [cSin2]
      exact intervalIntegral.integral_congr (fun t _ => by push_cast; ring))
    (x4_summ cSin2 x4_cSin2_bound)
  refine hX4.trans ?_
  set y := (h : ℝ) / ((m : ℝ) + 1) with hy
  set g : ℤ → ℝ := fun i => ‖cSin2 ((i : ℝ) - y)‖ * DT T (((h : ℝ) - i) * s / m) with hg
  have hg0 : ∀ i, 0 ≤ g i := fun i => mul_nonneg (norm_nonneg _) (x4_DT_nonneg _ _)
  have hD1 : ∀ i, g i ≤ ‖cSin2 ((i : ℝ) - y)‖ := fun i =>
    mul_le_of_le_one_right (norm_nonneg _) (x4_DT_le_one T hT _)
  refine tsum_le_of_sum_le' (by positivity) (fun F => ?_)
  have e1 : ∑ i ∈ F.filter (fun i => |i| ≤ 5), g i + ∑ i ∈ F.filter (fun i => ¬ |i| ≤ 5), g i = ∑ i ∈ F, g i :=
    sum_filter_add_sum_filter_not _ _ _
  have e2 : ∑ i ∈ (F.filter (fun i => ¬ |i| ≤ 5)).filter (fun i => 6 ≤ i), g i +
      ∑ i ∈ (F.filter (fun i => ¬ |i| ≤ 5)).filter (fun i => ¬ 6 ≤ i), g i =
      ∑ i ∈ F.filter (fun i => ¬ |i| ≤ 5), g i := sum_filter_add_sum_filter_not _ _ _
  have hM : ∑ i ∈ F.filter (fun i => |i| ≤ 5), g i ≤ 113 / 100 * Dm := by
    calc ∑ i ∈ F.filter (fun i => |i| ≤ 5), g i
        ≤ ∑ i ∈ F.filter (fun i => |i| ≤ 5), ‖cSin2 ((i : ℝ) - y)‖ * Dm := by
          refine sum_le_sum (fun i hi => ?_)
          exact mul_le_mul_of_nonneg_left (hD i (mem_filter.mp hi).2) (norm_nonneg _)
      _ = Dm * ∑ i ∈ F.filter (fun i => |i| ≤ 5), ‖cSin2 ((i : ℝ) - y)‖ := by
          rw [mul_sum]; exact sum_congr rfl (fun i _ => mul_comm _ _)
      _ ≤ Dm * (113 / 100) := mul_le_mul_of_nonneg_left (o2_unscaled y _) hDm0
      _ = _ := by ring
  have hR : ∑ i ∈ (F.filter (fun i => ¬ |i| ≤ 5)).filter (fun i => 6 ≤ i), g i ≤ 19 / 100 / (2 * (17 / 4 - 1) * (17 / 4)) := by
    refine (sum_le_sum (fun i _ => hD1 i)).trans ?_
    have h := o2_tail 1 y (by norm_num) le_rfl 6 (17 / 4) (by norm_num) (by push_cast; linarith)
      ((F.filter (fun i => ¬ |i| ≤ 5)).filter (fun i => 6 ≤ i)) (fun u hu => (mem_filter.mp hu).2)
    simpa only [one_mul] using h
  have hL : ∑ i ∈ (F.filter (fun i => ¬ |i| ≤ 5)).filter (fun i => ¬ 6 ≤ i), g i ≤ 19 / 100 / (2 * (6 - 1) * 6) := by
    refine (sum_le_sum (fun i _ => hD1 i)).trans ?_
    have h := o2_tail_neg 1 y (by norm_num) le_rfl (-6) 6 (by norm_num) (by push_cast; linarith)
      ((F.filter (fun i => ¬ |i| ≤ 5)).filter (fun i => ¬ 6 ≤ i)) (fun u hu => by
        simp only [mem_filter] at hu
        have := hu.1.2
        rw [abs_le] at this
        omega)
    simpa only [one_mul] using h
  have : (19 : ℝ) / 100 / (2 * (17 / 4 - 1) * (17 / 4)) + 19 / 100 / (2 * (6 - 1) * 6) ≤ 101 / 10000 := by
    norm_num
  linarith

/-- `|U(h)| ≤ γ(h)·√m/T` at `P ∤ h` -/
lemma o2_U_par {P x T : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hx : ¬ P ∣ x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ h : ℤ) (h0 : h ≠ 0) (hlo : -2 * ((4 * P : ℕ) : ℤ) < h) (hhi : h < 2 * ((4 * P : ℕ) : ℤ))
    (hPh : ¬ (P : ℤ) ∣ h) :
    ‖Ucube (4 * P) x T k₀ h‖ ≤ (if Even h then 1 / √2 else 1) * (√((4 * P : ℕ) : ℝ) / T) := by
  have key : ∀ n : ℕ, 1 ≤ n → n ≤ 2 * (4 * P) - 1 → ¬ P ∣ n →
      ‖Ucube (4 * P) x T k₀ n‖ ≤ (if Even n then 1 / √2 else 1) * (√((4 * P : ℕ) : ℝ) / T) := by
    intro n hn1 hn2 hPn
    obtain ⟨-, L2, -, -⟩ := lemma8 (m := 4 * P) (x := x) (T := T) (by omega) hx1 hT k₀ hn1 hn2
    obtain ⟨hr1, hr2⟩ := o1_r_bounds (n := n) hP hx hPn
    refine (L2 (hTP.trans hr1)).trans ?_
    split_ifs with he
    · have hg2 : 2 ≤ Nat.gcd (4 * P) n := by
        have h2 : 2 ∣ Nat.gcd (4 * P) n := Nat.dvd_gcd ⟨2 * P, by ring⟩ (even_iff_two_dvd.mp he)
        exact Nat.le_of_dvd (Nat.gcd_pos_of_pos_left _ (by omega)) h2
      have hr3 : 4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) ≤ 2 * P := by
        calc _ ≤ 4 * P / Nat.gcd (4 * P) n := Nat.div_le_self _ _
          _ ≤ 4 * P / 2 := Nat.div_le_div_left hg2 (by norm_num)
          _ = 2 * P := by omega
      have hr3' : ((4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) : ℕ) : ℝ) ≤
          ((2 * P : ℕ) : ℝ) := by exact_mod_cast hr3
      have hsq : √((4 * P : ℕ) : ℝ) = √2 * √((2 * P : ℕ) : ℝ) := by
        rw [← Real.sqrt_mul (by norm_num)]; congr 1; push_cast; ring
      rw [hsq]
      have h2pos : (0 : ℝ) < √2 := by positivity
      calc √((4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) : ℕ) : ℝ) / T
          ≤ √((2 * P : ℕ) : ℝ) / T := by gcongr
        _ = 1 / √2 * (√2 * √((2 * P : ℕ) : ℝ) / T) := by field_simp
    · rw [one_mul]
      have hr2' : ((4 * P / Nat.gcd (4 * P) n / Nat.gcd (4 * P / Nat.gcd (4 * P) n) (x ^ 3) : ℕ) : ℝ) ≤
          ((4 * P : ℕ) : ℝ) := by exact_mod_cast hr2
      gcongr
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg h
  · have := key n (by omega) (by push_cast at hhi; omega) (fun hd => hPh (Int.natCast_dvd_natCast.mpr hd))
    simpa only [Int.even_coe_nat] using this
  · rw [o1_U_norm_neg]
    have := key n (by omega) (by push_cast at hlo; omega)
      (fun hd => hPh (Int.dvd_neg.mpr (Int.natCast_dvd_natCast.mpr hd)))
    simpa only [even_neg, Int.even_coe_nat] using this

/-- the cost at `P ∤ h` with the parity weight -/
lemma o2_part1par {P x T : ℕ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hx : ¬ P ∣ x) (hT : 1 ≤ T)
    (hTP : T ≤ P) (k₀ ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (M : ℤ → ℝ) (hM0 : ∀ h, 0 ≤ M h)
    (hVM : ∀ h, ‖Vsq (4 * P) x ε S v h‖ ≤ M h) {C : ℝ}
    (hmass : ∑' h : ℤ, Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * (if Even h then 1 / √2 else 1) * M h ≤ C)
    (H : Finset ℤ) (hH : ∀ h ∈ H, h ≠ 0 ∧ -2 * ((4 * P : ℕ) : ℤ) < h ∧ h < 2 * ((4 * P : ℕ) : ℤ)) :
    ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h),
        Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
      ≤ √((4 * P : ℕ) : ℝ) / T * C := by
  have hγ0 : ∀ h : ℤ, 0 ≤ (if Even h then 1 / √2 else (1 : ℝ)) := fun h => by split_ifs <;> positivity
  have hsum : Summable (fun h : ℤ => Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
      (if Even h then 1 / √2 else 1) * M h) := by
    apply summable_of_ne_finset_zero
      (s := Finset.Icc (-(2 * ((4 * P : ℕ) : ℤ) + 2)) (2 * ((4 * P : ℕ) : ℤ) + 2))
    intro h hh
    have hz : 2 * ((4 * P : ℕ) : ℤ) + 2 < |h| := by
      rw [Finset.mem_Icc, not_and_or, not_le, not_le] at hh
      rw [lt_abs]
      rcases hh with h1 | h1
      · right; linarith
      · left; exact h1
    have hzR : 2 * ((4 * P : ℕ) : ℝ) + 2 < |(h : ℝ)| := by exact_mod_cast hz
    have hb : (0 : ℝ) < ((4 * P : ℕ) : ℝ) + 1 := by positivity
    rw [o1_F_zero, zero_mul, zero_mul]
    rw [abs_div, abs_of_pos hb, lt_div_iff₀ hb]
    linarith
  have hT0 : (0 : ℝ) ≤ √((4 * P : ℕ) : ℝ) / T := by positivity
  calc _ ≤ ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h), √((4 * P : ℕ) : ℝ) / T *
          (Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * (if Even h then 1 / √2 else 1) * M h) := by
        apply sum_le_sum
        intro h hh
        rw [mem_filter] at hh
        obtain ⟨h0, hlo, hhi⟩ := hH h hh.1
        have hU := o2_U_par hP hP4 hx1 hx hT hTP k₀ h h0 hlo hhi hh.2
        have hF := o1_F_nonneg ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1))
        have hV := hVM h
        have hVn := norm_nonneg (Vsq (4 * P) x ε S v h)
        have hUn := norm_nonneg (Ucube (4 * P) x T k₀ h)
        calc Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
            ≤ Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
                ((if Even h then 1 / √2 else 1) * (√((4 * P : ℕ) : ℝ) / T)) * M h :=
              mul_le_mul (mul_le_mul_of_nonneg_left hU hF) hV hVn (mul_nonneg hF (mul_nonneg (hγ0 h) hT0))
          _ = _ := by ring
    _ = √((4 * P : ℕ) : ℝ) / T * ∑ h ∈ H.filter (fun h => ¬ (P : ℤ) ∣ h),
          Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * (if Even h then 1 / √2 else 1) * M h := by rw [mul_sum]
    _ ≤ √((4 * P : ℕ) : ℝ) / T * ∑' h : ℤ, Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) *
          (if Even h then 1 / √2 else 1) * M h := by
        apply mul_le_mul_of_nonneg_left _ hT0
        exact hsum.sum_le_tsum _ (fun i _ => mul_nonneg (mul_nonneg (o1_F_nonneg _) (hγ0 i)) (hM0 i))
    _ ≤ √((4 * P : ℕ) : ℝ) / T * C := mul_le_mul_of_nonneg_left hmass hT0

/-- the cost at `h = ±jP` with per-frequency bounds `β` -/
lemma o2_part2 {P x T : ℕ} (hP4 : 4000000 ≤ P) (k₀ ε : ℤ) (S : Finset ℤ) (v : ℤ → ℝ) (β : ℤ → ℝ)
    (hβ : ∀ j ∈ o1_J, ‖Ucube (4 * P) x T k₀ (j * (P : ℤ))‖ * ‖Vsq (4 * P) x ε S v (j * (P : ℤ))‖ ≤ β j)
    (H : Finset ℤ) (hH : ∀ h ∈ H, h ≠ 0 ∧ -2 * ((4 * P : ℕ) : ℤ) < h ∧ h < 2 * ((4 * P : ℕ) : ℤ)) :
    ∑ h ∈ H.filter (fun h => (P : ℤ) ∣ h),
        Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * ‖Ucube (4 * P) x T k₀ h‖ * ‖Vsq (4 * P) x ε S v h‖
      ≤ ∑ j ∈ o1_J, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * β j := by
  have hP0 : (0 : ℤ) < P := by exact_mod_cast (show 0 < P by omega)
  have hJ : ∀ h ∈ H.filter (fun h => (P : ℤ) ∣ h), ∃ j ∈ o1_J, j * (P : ℤ) = h := by
    intro h hh
    rw [mem_filter] at hh
    obtain ⟨h0, hlo, hhi⟩ := hH h hh.1
    obtain ⟨c, rfl⟩ := hh.2
    push_cast at hlo hhi
    have hc0 : c ≠ 0 := by rintro rfl; simp at h0
    have hc1 : -8 < c := by
      by_contra hc; push_neg at hc; nlinarith
    have hc2 : c < 8 := by
      by_contra hc; push_neg at hc; nlinarith
    refine ⟨c, ?_, by ring⟩
    simp only [o1_J, Finset.mem_insert, Finset.mem_singleton]
    omega
  have hsub : H.filter (fun h => (P : ℤ) ∣ h) ⊆ o1_J.image (fun j => j * (P : ℤ)) := by
    intro h hh
    obtain ⟨j, hj, rfl⟩ := hJ h hh
    exact Finset.mem_image_of_mem _ hj
  have hinj : Set.InjOn (fun j : ℤ => j * (P : ℤ)) o1_J := by
    intro a _ b _ hab
    exact mul_right_cancel₀ hP0.ne' hab
  have hβ0 : ∀ j ∈ o1_J, 0 ≤ β j := fun j hj =>
    (mul_nonneg (norm_nonneg _) (norm_nonneg _)).trans (hβ j hj)
  calc _ ≤ ∑ h ∈ H.filter (fun h => (P : ℤ) ∣ h),
          Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * β (h / (P : ℤ)) := by
        apply sum_le_sum
        intro h hh
        obtain ⟨j, hj, rfl⟩ := hJ h hh
        rw [Int.mul_ediv_cancel _ hP0.ne', mul_assoc]
        exact mul_le_mul_of_nonneg_left (hβ j hj) (o1_F_nonneg _)
    _ ≤ ∑ h ∈ o1_J.image (fun j => j * (P : ℤ)), Fmin ((h : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * β (h / (P : ℤ)) := by
        apply sum_le_sum_of_subset_of_nonneg hsub
        intro h hh _
        rw [Finset.mem_image] at hh
        obtain ⟨j, hj, rfl⟩ := hh
        rw [Int.mul_ediv_cancel _ hP0.ne']
        exact mul_nonneg (o1_F_nonneg _) (hβ0 j hj)
    _ = ∑ j ∈ o1_J, Fmin (((j * (P : ℤ) : ℤ) : ℝ) / (((4 * P : ℕ) : ℝ) + 1)) * β (j * (P : ℤ) / (P : ℤ)) :=
        Finset.sum_image hinj
    _ = _ := by
        refine sum_congr rfl (fun j _ => ?_)
        rw [Int.mul_ediv_cancel _ hP0.ne']

end F12S.R10
