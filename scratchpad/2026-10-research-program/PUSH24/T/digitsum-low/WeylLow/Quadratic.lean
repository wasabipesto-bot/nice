import WeylTop.Main
import WeylLow.Vinogradov2

/-!
# Theorem A′ for `d = 2` (BLUEPRINT-T §1.4; stage S2, milestone W2)

`quad_main` is the main case `M ≥ 2⁸δ⁻³` with the joint bound `Q·‖Qγ₂‖ ≤ 2⁶δ⁻⁴M⁻²`;
`invTop_two` adds the small case (`WeylTop.small_case 2 3 2 13 4`). `claim_R` is (ii),
`sum_inv_sqrt_le` the elementary sum of (iii). Sub-lemmas (W2): `quad_vdc` (1), in the form
`w_h·‖βh‖ ≤ 1/2` (no division, so `‖βh‖ = 0` needs no case); `off_class_le` (i) through
`off_point`, `fiber_card_le`, `sum_inv_reflect`, `sum_inv_Ico_le`; `on_class_le` (iii) through
`on_point`. The class sum (i) is bounded with `1/min(ρ, q−ρ) ≤ 1/ρ + 1/(q−ρ)` and `H_{q−1}`, which
gives `ln 4M` instead of `ln 2M`; Claim R holds with `ln 4M` (`claim_R4`), and `claim_R` as stated
follows from it.
-/

open Finset WeylTop

namespace WeylLow

/-- `1/√(J+1) ≤ 2(√(J+1) − √J)`. -/
theorem inv_sqrt_succ_le (J : ℕ) :
    1 / Real.sqrt ((J : ℝ) + 1) ≤ 2 * (Real.sqrt ((J : ℝ) + 1) - Real.sqrt J) := by
  have hb : 0 < Real.sqrt ((J : ℝ) + 1) := Real.sqrt_pos.2 (by positivity)
  have ha0 : 0 ≤ Real.sqrt (J : ℝ) := Real.sqrt_nonneg _
  have ha2 : Real.sqrt (J : ℝ) ^ 2 = J := Real.sq_sqrt (by positivity)
  have hb2 : Real.sqrt ((J : ℝ) + 1) ^ 2 = J + 1 := Real.sq_sqrt (by positivity)
  rw [div_le_iff₀ hb]
  nlinarith [sq_nonneg (Real.sqrt ((J : ℝ) + 1) - Real.sqrt J)]

/-- `Σ_{j=1}^{J} 1/√j ≤ 2√J` (BLUEPRINT-T §1.4 (iii)). -/
theorem sum_inv_sqrt_le (J : ℕ) :
    ∑ j ∈ Icc 1 J, 1 / Real.sqrt j ≤ 2 * Real.sqrt J := by
  induction J with
  | zero => simp
  | succ J ih =>
    rw [Finset.sum_Icc_succ_top (by omega)]
    have := inv_sqrt_succ_le J
    push_cast
    linarith

/-- Claim R with `ln 4M` (a strengthening of `claim_R`, used by `quad_main`). -/
theorem claim_R4 (M δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hM : 2 ^ 8 * δ⁻¹ ^ 3 ≤ M) :
    M + 40 / 3 * M * (1 + Real.log (4 * M)) ≤ δ ^ 2 * M ^ 2 / 2 := by
  set u : ℝ := δ⁻¹ with hu
  have hu1 : 1 ≤ u := (one_le_inv₀ hδ).2 hδ1
  have hu0 : 0 < u := by linarith
  set t : ℝ := M / (2 ^ 8 * u ^ 3) with ht
  have hden : 0 < (2 : ℝ) ^ 8 * u ^ 3 := by positivity
  have ht1 : 1 ≤ t := by rw [ht, le_div_iff₀ hden]; linarith
  have ht0 : 0 < t := by linarith
  have hMt : M = 2 ^ 8 * u ^ 3 * t := by rw [ht]; field_simp
  have hM0 : 0 < M := by rw [hMt]; positivity
  have hlog : Real.log (4 * M) = 10 * Real.log 2 + 3 * Real.log u + Real.log t := by
    rw [hMt, show (4 : ℝ) * (2 ^ 8 * u ^ 3 * t) = 2 ^ 10 * u ^ 3 * t by ring,
      Real.log_mul (by positivity) ht0.ne', Real.log_mul (by positivity) (by positivity),
      Real.log_pow, Real.log_pow]
    push_cast; ring
  have hl2 := Real.log_two_lt_d9
  have hlu := Real.log_le_sub_one_of_pos hu0
  have hlt := Real.log_le_sub_one_of_pos ht0
  have hδu : δ = u⁻¹ := by rw [hu, inv_inv]
  have hδ2M : δ ^ 2 * M = 2 ^ 8 * u * t := by
    rw [hMt, hδu]; field_simp
  -- divide by M
  have key : 1 + 40 / 3 * (1 + Real.log (4 * M)) ≤ δ ^ 2 * M / 2 := by
    rw [hlog, hδ2M]
    have h1 : 0 ≤ (u - 1) * (t - 1) := mul_nonneg (by linarith) (by linarith)
    norm_num at hl2 ⊢
    nlinarith
  have : M * (1 + 40 / 3 * (1 + Real.log (4 * M))) ≤ M * (δ ^ 2 * M / 2) :=
    mul_le_mul_of_nonneg_left key hM0.le
  nlinarith

/-- Claim R (BLUEPRINT-T §1.4 (ii)). -/
theorem claim_R (M δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hM : 2 ^ 8 * δ⁻¹ ^ 3 ≤ M) :
    M + 40 / 3 * M * (1 + Real.log (2 * M)) ≤ δ ^ 2 * M ^ 2 / 2 := by
  have hu1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  have hM0 : 0 < M := lt_of_lt_of_le (by positivity) hM
  have hl : Real.log (2 * M) ≤ Real.log (4 * M) :=
    Real.log_le_log (by positivity) (by linarith)
  have := claim_R4 M δ hδ hδ1 hM
  have : 40 / 3 * M * (1 + Real.log (2 * M)) ≤ 40 / 3 * M * (1 + Real.log (4 * M)) := by
    gcongr
  linarith

/-! ## `distInt`: two lower bounds -/

/-- `‖x‖ = |x|` for `|x| ≤ 1/2` (only `≥` is needed). -/
theorem abs_le_distInt (x : ℝ) (hx : |x| ≤ 1 / 2) : |x| ≤ distInt x := by
  unfold distInt
  set k := round x
  rcases lt_trichotomy k 0 with h | h | h
  · have hk : (k : ℝ) ≤ -1 := by exact_mod_cast (show k ≤ -1 by omega)
    rw [abs_le] at hx
    rw [abs_of_pos (by linarith : (0 : ℝ) < x - k)]
    calc |x| ≤ 1 / 2 := by rw [abs_le]; exact hx
      _ ≤ x - k := by linarith
  · rw [h]; simp
  · have hk : (1 : ℝ) ≤ k := by exact_mod_cast (show 1 ≤ k by omega)
    rw [abs_le] at hx
    rw [abs_of_neg (by linarith : x - k < 0)]
    calc |x| ≤ 1 / 2 := by rw [abs_le]; exact hx
      _ ≤ -(x - k) := by linarith

/-- `‖x + y‖ ≥ ‖x‖ − |y|`. -/
theorem distInt_add_ge (x y : ℝ) : distInt x - |y| ≤ distInt (x + y) := by
  have h1 := distInt_le x (round (x + y))
  have h2 : |x - round (x + y)| ≤ |x + y - round (x + y)| + |y| := by
    calc |x - round (x + y)| = |(x + y - round (x + y)) + -y| := by ring_nf
      _ ≤ |x + y - round (x + y)| + |-y| := abs_add_le _ _
      _ = _ := by rw [abs_neg]
  have : distInt (x + y) = |x + y - round (x + y)| := rfl
  linarith

/-- For an integer `m` and `q ≥ 1`, with `r = m mod q`: `min(r, q − r) ≤ |m − qk|` for every
integer `k`. -/
theorem min_emod_le (m q k : ℤ) (hq : 0 < q) :
    min (m % q) (q - m % q) ≤ |m - q * k| := by
  have h0 := Int.emod_nonneg m hq.ne'
  have h1 := Int.emod_lt_of_pos m hq
  have hd : m = m % q + q * (m / q) := (Int.emod_add_mul_ediv m q).symm
  set r := m % q
  set n := m / q
  rcases le_or_gt k n with h | h
  · have : 0 ≤ q * (n - k) := mul_nonneg hq.le (by omega)
    rw [abs_of_nonneg (by nlinarith)]
    exact (min_le_left _ _).trans (by nlinarith)
  · have : q * (n - k) ≤ -q := by nlinarith
    rw [abs_of_neg (by nlinarith)]
    exact (min_le_right _ _).trans (by nlinarith)

/-- `‖m/q‖ ≥ min(r, q − r)/q`, `r = m mod q`. -/
theorem min_emod_le_distInt (m : ℤ) (q : ℕ) (hq : 1 ≤ q) :
    ((min (m % q) (q - m % q) : ℤ) : ℝ) / q ≤ distInt ((m : ℝ) / q) := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  have := min_emod_le m q (round ((m : ℝ) / q)) (by exact_mod_cast hq)
  have hc : ((min (m % q) (q - m % q) : ℤ) : ℝ) ≤ |(m : ℝ) - q * round ((m : ℝ) / q)| := by
    exact_mod_cast this
  unfold distInt
  rw [div_le_iff₀ hq0]
  calc _ ≤ |(m : ℝ) - q * round ((m : ℝ) / q)| := hc
    _ = |(m : ℝ) / q - round ((m : ℝ) / q)| * q := by
        rw [← abs_of_pos hq0, ← abs_mul, abs_of_pos hq0]
        congr 1; field_simp
    _ = _ := by rfl


/-! ## (1): van der Corput with one differencing -/

/-- §1.4 (1): `|S|² ≤ M + 2Σ_{h=1}^{M−1} w_h` with `0 ≤ w_h ≤ M` and `w_h‖2γ₂h‖ ≤ 1/2`. -/
theorem quad_vdc (γ : ℕ → ℝ) (M : ℕ) :
    ∃ w : ℕ → ℝ, (∀ h, 0 ≤ w h) ∧ (∀ h, w h ≤ M) ∧
      (∀ h : ℕ, w h * distInt (h * (2 * γ 2)) ≤ 1 / 2) ∧
      ‖weyl 2 γ M‖ ^ 2 ≤ M + 2 * ∑ h ∈ Ico 1 M, w h := by
  set P : ℕ → ℝ := fun m => ∑ i ∈ range (2 + 1), γ i * (m : ℝ) ^ i with hPdef
  have hdiff := fun h : ℕ => differencing 1 γ (h : ℝ)
  choose Γ hΓtop hΓ using hdiff
  set Sh : ℕ → ℂ := fun h => weyl 1 (Γ h) (M - h) with hShdef
  have hShid : ∀ h, ∑ m ∈ range (M - h), ee (P (m + h) - P m) = Sh h := by
    intro h
    simp only [hShdef, hPdef, weyl]
    refine Finset.sum_congr rfl (fun m _ => ?_)
    congr 1
    rw [← hΓ h m]
    push_cast
    rfl
  have hvdc : ‖weyl 2 γ M‖ ^ 2 ≤ M + 2 * ∑ h ∈ Ico 1 M, ‖Sh h‖ := by
    have := van_der_corput P M
    simp only [hShid] at this
    exact this
  have hShle : ∀ h, ‖Sh h‖ ≤ ((M - h : ℕ) : ℝ) := by
    intro h
    simp only [hShdef, weyl]
    refine (norm_sum_le _ _).trans ?_
    simp [norm_ee]
  refine ⟨fun h => ‖Sh h‖, fun h => norm_nonneg _,
    fun h => (hShle h).trans (by exact_mod_cast Nat.sub_le M h), ?_, hvdc⟩
  intro h
  have hw : Sh h = ∑ m ∈ range (M - h), ee (Γ h 0 + Γ h 1 * m) := by
    simp only [hShdef, weyl]
    refine Finset.sum_congr rfl (fun m _ => ?_)
    congr 1
    simp [Finset.sum_range_succ]
  have hb := linear_sum_bound (Γ h 0) (Γ h 1) (M - h)
  rw [← hw, hΓtop h] at hb
  convert hb using 3
  push_cast
  ring

/-! ## (i): the residue classes `q ∤ h` -/

/-- (i), one `h`: if `qβ = z + ν`, `|ν| ≤ 1/(4M+1)`, `h < M` and `r = hz mod q ≠ 0`, then
`w‖hβ‖ ≤ 1/2` gives `w ≤ (2q/3)(1/r + 1/(q − r))`. -/
theorem off_point (β : ℝ) (q : ℕ) (hq : 1 ≤ q) (z : ℤ) (ν : ℝ) (hqβ : (q : ℝ) * β = z + ν)
    (M h : ℕ) (hν : |ν| ≤ 1 / (4 * M + 1)) (hh : h < M) (hr : ((h : ℤ) * z) % q ≠ 0)
    (w : ℝ) (hw : w * distInt (h * β) ≤ 1 / 2) :
    w ≤ 2 * q / 3 * (1 / ((((h : ℤ) * z % q : ℤ)) : ℝ) +
      1 / ((q : ℝ) - (((h : ℤ) * z % q : ℤ) : ℝ))) := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  have hqZ : (0 : ℤ) < q := by exact_mod_cast hq
  set m : ℤ := (h : ℤ) * z with hm
  set r : ℤ := m % q with hrdef
  have hr0 : 0 ≤ r := Int.emod_nonneg m hqZ.ne'
  have hrq : r < q := Int.emod_lt_of_pos m hqZ
  have hr1 : (1 : ℝ) ≤ r := by exact_mod_cast (show 1 ≤ r by omega)
  have hrq' : (1 : ℝ) ≤ (q : ℝ) - r := by
    have : r + 1 ≤ (q : ℤ) := by omega
    have : (r : ℝ) + 1 ≤ ((q : ℤ) : ℝ) := by exact_mod_cast this
    push_cast at this; linarith
  -- the split `hβ = m/q + hν/q`
  have hsplit : (h : ℝ) * β = (m : ℝ) / q + (h : ℝ) * ν / q := by
    rw [hm]; push_cast
    field_simp
    linear_combination (h : ℝ) * hqβ
  have hsmall : |(h : ℝ) * ν / q| ≤ 1 / (4 * q) := by
    rw [abs_div, abs_mul, abs_of_pos hq0, Nat.abs_cast, div_le_div_iff₀ hq0 (by positivity)]
    have hhM : (h : ℝ) + 1 ≤ M := by exact_mod_cast hh
    have hν0 := abs_nonneg ν
    rw [le_div_iff₀ (by positivity)] at hν
    have h4 : (h : ℝ) * |ν| * 4 ≤ 1 := by nlinarith [mul_le_mul_of_nonneg_right hhM hν0]
    nlinarith [mul_le_mul_of_nonneg_right h4 hq0.le]
  have hmin := min_emod_le_distInt m q hq
  rw [← hrdef] at hmin
  push_cast at hmin
  set mn : ℝ := min (r : ℝ) ((q : ℝ) - r) with hmn
  have hmn1 : 1 ≤ mn := le_min hr1 hrq'
  have hD := distInt_add_ge ((m : ℝ) / q) ((h : ℝ) * ν / q)
  rw [← hsplit] at hD
  have hD' : 3 / 4 * mn / q ≤ distInt (h * β) := by
    have : 1 / (4 * q) ≤ mn / (4 * q) := by gcongr
    have e1 : 3 / 4 * mn / q = mn / q - mn / (4 * q) := by field_simp; ring
    rw [e1]; linarith
  have hDpos : 0 < 3 / 4 * mn / q := by positivity
  have hw' : w ≤ 2 * q / 3 / mn := by
    have h1 : w * (3 / 4 * mn / q) ≤ 1 / 2 := by
      rcases le_or_gt w 0 with hw0 | hw0
      · nlinarith
      · exact (mul_le_mul_of_nonneg_left hD' hw0.le).trans hw
    rw [le_div_iff₀ (by linarith)]
    have : w * (3 / 4 * mn / q) * (4 / 3 * q) ≤ 1 / 2 * (4 / 3 * q) :=
      mul_le_mul_of_nonneg_right h1 (by positivity)
    have e : w * (3 / 4 * mn / q) * (4 / 3 * q) = w * mn := by field_simp
    rw [e] at this
    linarith
  refine hw'.trans ?_
  rw [div_eq_mul_one_div (2 * (q : ℝ) / 3)]
  gcongr
  rcases min_cases (r : ℝ) ((q : ℝ) - r) with ⟨he, _⟩ | ⟨he, _⟩
  · rw [hmn, he]; have : 0 ≤ 1 / ((q : ℝ) - r) := by positivity
    linarith
  · rw [hmn, he]; have : 0 ≤ 1 / (r : ℝ) := by positivity
    linarith

/-- One residue class of `hz mod q` meets `[1, M)` in at most `M/q + 1` points (`gcd(z, q) = 1`). -/
theorem fiber_card_le (q : ℕ) (hq : 1 ≤ q) (z : ℤ) (hz : Int.gcd z q = 1) (M : ℕ) (ρ : ℤ) :
    (((Ico 1 M).filter (fun h : ℕ => ((h : ℤ) * z) % q = ρ)).card : ℝ) ≤ M / q + 1 := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  have hcard : ((Ico 1 M).filter (fun h : ℕ => ((h : ℤ) * z) % q = ρ)).card ≤
      (range ((M - 1) / q + 1)).card := by
    refine Finset.card_le_card_of_injOn (fun h => h / q) ?_ ?_
    · intro h hh
      simp only [coe_filter, Finset.mem_Ico, Set.mem_ofPred_eq] at hh
      simp only [coe_range, Set.mem_Iio]
      have : h / q ≤ (M - 1) / q := Nat.div_le_div_right (by omega)
      omega
    · intro h1 hh1 h2 hh2 hdiv
      simp only [coe_filter, Finset.mem_Ico, Set.mem_ofPred_eq] at hh1 hh2
      simp only at hdiv
      have hmod : Int.ModEq q ((h1 : ℤ) * z) ((h2 : ℤ) * z) := by
        unfold Int.ModEq; rw [hh1.2, hh2.2]
      have hd := hmod.dvd
      rw [← sub_mul] at hd
      have hd' : (q : ℤ) ∣ (h2 : ℤ) - h1 :=
        Int.dvd_of_dvd_mul_left_of_gcd_one hd (by rw [Int.gcd_comm]; exact hz)
      have hm : h1 % q = h2 % q := Nat.modEq_iff_dvd.2 hd'
      calc h1 = q * (h1 / q) + h1 % q := (Nat.div_add_mod h1 q).symm
        _ = q * (h2 / q) + h2 % q := by rw [hdiv, hm]
        _ = h2 := Nat.div_add_mod h2 q
  rw [card_range] at hcard
  have h1 : ((((M - 1) / q + 1 : ℕ)) : ℝ) ≤ M / q + 1 := by
    push_cast
    have := Nat.cast_div_le (α := ℝ) (m := M - 1) (n := q)
    have h2 : ((M - 1 : ℕ) : ℝ) ≤ M := by exact_mod_cast Nat.sub_le M 1
    have : ((M - 1 : ℕ) : ℝ) / q ≤ M / q := by gcongr
    linarith
  exact (Nat.cast_le.2 hcard).trans h1

/-- `Σ_{ρ=1}^{q−1} 1/(q − ρ) = Σ_{ρ=1}^{q−1} 1/ρ`. -/
theorem sum_inv_reflect (q : ℕ) :
    ∑ ρ ∈ Ico 1 q, 1 / ((q : ℝ) - ρ) = ∑ ρ ∈ Ico 1 q, 1 / (ρ : ℝ) := by
  refine Finset.sum_nbij' (fun ρ => q - ρ) (fun ρ => q - ρ) ?_ ?_ ?_ ?_ ?_
  · intro ρ hρ; rw [Finset.mem_Ico] at hρ ⊢; omega
  · intro ρ hρ; rw [Finset.mem_Ico] at hρ ⊢; omega
  · intro ρ hρ; rw [Finset.mem_Ico] at hρ; omega
  · intro ρ hρ; rw [Finset.mem_Ico] at hρ; omega
  · intro ρ hρ
    rw [Finset.mem_Ico] at hρ
    rw [Nat.cast_sub hρ.2.le]

/-- `Σ_{ρ=1}^{q−1} 1/ρ ≤ 1 + ln (q − 1)`. -/
theorem sum_inv_Ico_le (q : ℕ) (hq : 1 ≤ q) :
    ∑ ρ ∈ Ico 1 q, 1 / (ρ : ℝ) ≤ 1 + Real.log ((q - 1 : ℕ) : ℝ) := by
  obtain ⟨n, rfl⟩ : ∃ n, q = n + 1 := ⟨q - 1, by omega⟩
  have h := harmonic_le_one_add_log n
  rw [harmonic_eq_sum_Icc] at h
  push_cast at h
  rw [Nat.add_sub_cancel, Finset.Ico_add_one_right_eq_Icc]
  simpa [one_div] using h

/-- (i): `Σ_{1 ≤ h < M, q ∤ h} w_h ≤ (20/3) M (1 + ln 4M)`. -/
theorem off_class_le (β : ℝ) (q : ℕ) (hq : 1 ≤ q) (z : ℤ) (hz : Int.gcd z q = 1) (ν : ℝ)
    (hqβ : (q : ℝ) * β = z + ν) (M : ℕ) (hM : 1 ≤ M) (hqM : q ≤ 4 * M)
    (hν : |ν| ≤ 1 / (4 * M + 1)) (w : ℕ → ℝ) (hw : ∀ h : ℕ, w h * distInt (h * β) ≤ 1 / 2) :
    ∑ h ∈ (Ico 1 M).filter (fun h => ¬ q ∣ h), w h ≤ 20 / 3 * M * (1 + Real.log (4 * M)) := by
  classical
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  have hqZ : (0 : ℤ) < q := by exact_mod_cast hq
  have hM0 : (0 : ℝ) < M := by exact_mod_cast hM
  set F := (Ico 1 M).filter (fun h => ¬ q ∣ h) with hF
  set R : ℕ → ℤ := fun h => ((h : ℤ) * z) % q with hR
  set ρ : ℕ → ℕ := fun h => (R h).toNat with hρ
  have hR0 : ∀ h, 0 ≤ R h := fun h => Int.emod_nonneg _ hqZ.ne'
  have hρR : ∀ h, ((ρ h : ℕ) : ℤ) = R h := fun h => Int.toNat_of_nonneg (hR0 h)
  have hρRr : ∀ h, ((ρ h : ℕ) : ℝ) = ((R h : ℤ) : ℝ) := fun h => by
    rw [← hρR h]; rfl
  have hRne : ∀ h ∈ F, R h ≠ 0 := by
    intro h hh h0
    rw [hF, Finset.mem_filter] at hh
    apply hh.2
    have : (q : ℤ) ∣ (h : ℤ) * z := Int.dvd_of_emod_eq_zero h0
    have := Int.dvd_of_dvd_mul_left_of_gcd_one this (by rw [Int.gcd_comm]; exact hz)
    exact_mod_cast this
  have hmaps : ∀ h ∈ F, ρ h ∈ Ico 1 q := by
    intro h hh
    have h1 := hRne h hh
    have h2 : R h < q := Int.emod_lt_of_pos ((h : ℤ) * z) hqZ
    have h3 := hρR h
    rw [Finset.mem_Ico]
    constructor <;> omega
  set g : ℕ → ℝ := fun r => 1 / (r : ℝ) + 1 / ((q : ℝ) - r) with hg
  set c : ℝ := 2 * q / 3 with hc
  have hg0 : ∀ r ∈ Ico 1 q, 0 ≤ g r := by
    intro r hr
    rw [Finset.mem_Ico] at hr
    have : (r : ℝ) < q := by exact_mod_cast hr.2
    have : 0 < (q : ℝ) - r := by linarith
    positivity
  -- Step 1: pointwise
  have step1 : ∑ h ∈ F, w h ≤ ∑ h ∈ F, c * g (ρ h) := by
    refine Finset.sum_le_sum (fun h hh => ?_)
    have hh' := hh
    rw [hF, Finset.mem_filter, Finset.mem_Ico] at hh'
    have := off_point β q hq z ν hqβ M h hν hh'.1.2 (hRne h hh) (w h) (hw h)
    simp only [hc, hg, hρRr]
    exact this
  -- Step 2: fibres
  have step2 : ∑ h ∈ F, c * g (ρ h) =
      ∑ r ∈ Ico 1 q, ((F.filter (fun h => ρ h = r)).card : ℝ) * (c * g r) := by
    rw [← Finset.sum_fiberwise_of_maps_to hmaps]
    refine Finset.sum_congr rfl (fun r _ => ?_)
    rw [Finset.sum_congr rfl (fun h hh => by rw [(Finset.mem_filter.1 hh).2]),
      Finset.sum_const, nsmul_eq_mul]
  have hfib : ∀ r, ((F.filter (fun h => ρ h = r)).card : ℝ) ≤ M / q + 1 := by
    intro r
    refine le_trans ?_ (fiber_card_le q hq z hz M (r : ℤ))
    refine Nat.cast_le.2 (Finset.card_le_card (fun h hh => ?_))
    rw [Finset.mem_filter] at hh ⊢
    rw [hF, Finset.mem_filter] at hh
    refine ⟨hh.1.1, ?_⟩
    rw [← hh.2]
    exact (hρR h).symm
  have step3 : ∑ r ∈ Ico 1 q, ((F.filter (fun h => ρ h = r)).card : ℝ) * (c * g r) ≤
      ∑ r ∈ Ico 1 q, (M / q + 1) * (c * g r) := by
    refine Finset.sum_le_sum (fun r hr => ?_)
    have : 0 ≤ c * g r := mul_nonneg (by positivity) (hg0 r hr)
    exact mul_le_mul_of_nonneg_right (hfib r) this
  have hsumg : ∑ r ∈ Ico 1 q, g r = 2 * ∑ r ∈ Ico 1 q, 1 / (r : ℝ) := by
    simp only [hg]
    rw [Finset.sum_add_distrib, sum_inv_reflect]; ring
  have hharm := sum_inv_Ico_le q hq
  have hlog : Real.log ((q - 1 : ℕ) : ℝ) ≤ Real.log (4 * M) := by
    rcases Nat.eq_zero_or_pos (q - 1) with h0 | h0
    · rw [h0]; simp only [Nat.cast_zero, Real.log_zero]
      exact Real.log_nonneg (by linarith [(by exact_mod_cast hM : (1 : ℝ) ≤ M)])
    · apply Real.log_le_log (by exact_mod_cast h0)
      have : ((q - 1 : ℕ) : ℝ) ≤ ((4 * M : ℕ) : ℝ) := by exact_mod_cast (by omega : q - 1 ≤ 4 * M)
      push_cast at this; exact this
  have hL0 : 0 ≤ 1 + Real.log (4 * M) := by
    have := Real.log_nonneg (show (1 : ℝ) ≤ 4 * M by
      linarith [(by exact_mod_cast hM : (1 : ℝ) ≤ M)])
    linarith
  have hqM' : (q : ℝ) ≤ 4 * M := by exact_mod_cast hqM
  calc ∑ h ∈ F, w h ≤ ∑ r ∈ Ico 1 q, (M / q + 1) * (c * g r) := by
        exact (step1.trans step2.le).trans step3
    _ = (M / q + 1) * c * (2 * ∑ r ∈ Ico 1 q, 1 / (r : ℝ)) := by
        rw [← hsumg, Finset.mul_sum]; refine Finset.sum_congr rfl (fun r _ => by ring)
    _ ≤ (M / q + 1) * c * (2 * (1 + Real.log (4 * M))) := by
        gcongr; linarith
    _ = 4 / 3 * (M + q) * (1 + Real.log (4 * M)) := by
        rw [hc]; field_simp; ring
    _ ≤ 4 / 3 * (5 * M) * (1 + Real.log (4 * M)) := by gcongr; linarith
    _ = 20 / 3 * M * (1 + Real.log (4 * M)) := by ring


/-! ## (iii): the class `q ∣ h` -/

/-- (iii), one `h = qj`: `w_{qj}·√j ≤ √(M/(2|ν|))`. -/
theorem on_point (β : ℝ) (q : ℕ) (z : ℤ) (ν : ℝ) (hqβ : (q : ℝ) * β = z + ν) (hν0 : ν ≠ 0)
    (M j : ℕ) (hj : 1 ≤ j) (hjM : j ≤ M) (hν : |ν| ≤ 1 / (4 * M + 1)) (w : ℝ) (hw0 : 0 ≤ w)
    (hwM : w ≤ M) (hw : w * distInt (((q * j : ℕ) : ℝ) * β) ≤ 1 / 2) :
    w ≤ Real.sqrt (M / (2 * |ν|)) * (1 / Real.sqrt j) := by
  have hνpos : 0 < |ν| := abs_pos.2 hν0
  have hj0 : (0 : ℝ) < j := by exact_mod_cast hj
  have hjM' : (j : ℝ) ≤ M := by exact_mod_cast hjM
  have hval : ((q * j : ℕ) : ℝ) * β = j * ν + ((j * z : ℤ) : ℝ) := by
    push_cast; linear_combination (j : ℝ) * hqβ
  have hsmall : |(j : ℝ) * ν| ≤ 1 / 2 := by
    rw [abs_mul, Nat.abs_cast]
    rw [le_div_iff₀ (by positivity)] at hν
    nlinarith [mul_le_mul_of_nonneg_right hjM' hνpos.le]
  have hD : (j : ℝ) * |ν| ≤ distInt (((q * j : ℕ) : ℝ) * β) := by
    rw [hval, distInt_add_int]
    have := abs_le_distInt _ hsmall
    rwa [abs_mul, Nat.abs_cast] at this
  have h1 : w * ((j : ℝ) * |ν|) ≤ 1 / 2 := (mul_le_mul_of_nonneg_left hD hw0).trans hw
  have hsq : (w * Real.sqrt j) ^ 2 ≤ M / (2 * |ν|) := by
    rw [mul_pow, Real.sq_sqrt hj0.le, le_div_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_right hwM (by positivity : (0 : ℝ) ≤ w * j * |ν|)]
  have hsj : 0 < Real.sqrt j := Real.sqrt_pos.2 hj0
  have : w * Real.sqrt j ≤ Real.sqrt (M / (2 * |ν|)) :=
    Real.le_sqrt_of_sq_le hsq
  rw [mul_one_div, le_div_iff₀ hsj]
  exact this

/-- (iii): with `S = Σ_{1 ≤ h < M, q ∣ h} w_h`: `S ≤ M²/q` and `S²|ν| ≤ 2M²/q`. -/
theorem on_class_le (β : ℝ) (q : ℕ) (hq : 1 ≤ q) (z : ℤ) (ν : ℝ) (hqβ : (q : ℝ) * β = z + ν)
    (M : ℕ) (hν : |ν| ≤ 1 / (4 * M + 1)) (w : ℕ → ℝ) (hw0 : ∀ h, 0 ≤ w h) (hwM : ∀ h, w h ≤ M)
    (hw : ∀ h : ℕ, w h * distInt (h * β) ≤ 1 / 2) :
    ∑ h ∈ (Ico 1 M).filter (fun h => q ∣ h), w h ≤ (M : ℝ) ^ 2 / q ∧
      (∑ h ∈ (Ico 1 M).filter (fun h => q ∣ h), w h) ^ 2 * |ν| ≤ 2 * (M : ℝ) ^ 2 / q := by
  classical
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  set J := (M - 1) / q with hJ
  have hJM : (J : ℝ) ≤ M / q := by
    have := Nat.cast_div_le (α := ℝ) (m := M - 1) (n := q)
    have h2 : ((M - 1 : ℕ) : ℝ) ≤ M := by exact_mod_cast Nat.sub_le M 1
    have : ((M - 1 : ℕ) : ℝ) / q ≤ M / q := by gcongr
    rw [hJ]; linarith
  have hJM' : J ≤ M := (Nat.div_le_self _ _).trans (Nat.sub_le _ _)
  set S := ∑ h ∈ (Ico 1 M).filter (fun h => q ∣ h), w h with hS
  have hsub : (Ico 1 M).filter (fun h => q ∣ h) ⊆ (Icc 1 J).image (fun j => q * j) := by
    intro h hh
    rw [Finset.mem_filter, Finset.mem_Ico] at hh
    obtain ⟨⟨h1, h2⟩, ⟨j, rfl⟩⟩ := hh
    refine Finset.mem_image.2 ⟨j, Finset.mem_Icc.2 ⟨?_, ?_⟩, rfl⟩
    · rcases Nat.eq_zero_or_pos j with h0 | h0
      · subst h0; omega
      · exact h0
    · rw [hJ, Nat.le_div_iff_mul_le hq]; rw [mul_comm]; omega
  have hinj : Set.InjOn (fun j => q * j) (Icc 1 J : Set ℕ) := by
    intro a _ b _ hab
    exact Nat.eq_of_mul_eq_mul_left hq hab
  have hSle : S ≤ ∑ j ∈ Icc 1 J, w (q * j) := by
    rw [← Finset.sum_image hinj]
    exact Finset.sum_le_sum_of_subset_of_nonneg hsub (fun h _ _ => hw0 h)
  have hS0 : 0 ≤ S := Finset.sum_nonneg (fun h _ => hw0 h)
  constructor
  · calc S ≤ ∑ j ∈ Icc 1 J, w (q * j) := hSle
      _ ≤ ∑ j ∈ Icc 1 J, (M : ℝ) := Finset.sum_le_sum (fun j _ => hwM _)
      _ = J * M := by rw [Finset.sum_const, Nat.card_Icc, nsmul_eq_mul]; simp
      _ ≤ M / q * M := by gcongr
      _ = (M : ℝ) ^ 2 / q := by ring
  · rcases eq_or_ne ν 0 with h0 | h0
    · rw [h0, abs_zero, mul_zero]; positivity
    have hνpos : 0 < |ν| := abs_pos.2 h0
    set A : ℝ := M / (2 * |ν|) with hA
    have hpt : ∀ j ∈ Icc 1 J, w (q * j) ≤ Real.sqrt A * (1 / Real.sqrt j) := by
      intro j hj
      rw [Finset.mem_Icc] at hj
      exact on_point β q z ν hqβ h0 M j hj.1 (hj.2.trans hJM') hν (w (q * j)) (hw0 _) (hwM _)
        (hw (q * j))
    have hS2 : S ≤ Real.sqrt A * (2 * Real.sqrt J) :=
      calc S ≤ ∑ j ∈ Icc 1 J, w (q * j) := hSle
        _ ≤ ∑ j ∈ Icc 1 J, Real.sqrt A * (1 / Real.sqrt j) := Finset.sum_le_sum hpt
        _ = Real.sqrt A * ∑ j ∈ Icc 1 J, 1 / Real.sqrt j := by rw [Finset.mul_sum]
        _ ≤ Real.sqrt A * (2 * Real.sqrt J) := by gcongr; exact sum_inv_sqrt_le J
    have hsq : S ^ 2 ≤ 4 * A * J := by
      have := pow_le_pow_left₀ hS0 hS2 2
      rw [mul_pow, mul_pow, Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)] at this
      linarith
    calc S ^ 2 * |ν| ≤ 4 * A * J * |ν| := by gcongr
      _ = 2 * M * J := by rw [hA]; field_simp; ring
      _ ≤ 2 * M * (M / q) := by gcongr
      _ = 2 * (M : ℝ) ^ 2 / q := by ring

/-! ## The main case and Theorem A′₂ -/

/-- §1.4, the quadratic main case, with the joint bound `Q·‖Qγ₂‖`. -/
theorem quad_main (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * M ≤ ‖weyl 2 γ M‖) (hX : 2 ^ 8 * δ⁻¹ ^ 3 ≤ (M : ℝ)) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 3 * δ⁻¹ ^ 2 ∧
      (Q : ℝ) * distInt (Q * γ 2) ≤ 2 ^ 6 * δ⁻¹ ^ 4 * ((M : ℝ)⁻¹) ^ 2 := by
  classical
  have hM0 : (0 : ℝ) < M := by exact_mod_cast hM
  obtain ⟨w, hw0, hwM, hw, hvdc⟩ := quad_vdc γ M
  set β : ℝ := 2 * γ 2 with hβ
  obtain ⟨q, z, hq1, hqN, hz, hqz⟩ := coprime_approx β (4 * M) (by omega)
  set ν : ℝ := q * β - z with hνdef
  have hqβ : (q : ℝ) * β = z + ν := by rw [hνdef]; ring
  have hν : |ν| ≤ 1 / (4 * M + 1) := by
    rw [hνdef]; push_cast at hqz; exact hqz
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq1
  -- split (1) by `q ∣ h`
  have hsplit := Finset.sum_filter_add_sum_filter_not (Ico 1 M) (fun h => q ∣ h) w
  set S := ∑ h ∈ (Ico 1 M).filter (fun h => q ∣ h), w h with hSdef
  have hoff := off_class_le β q hq1 z hz ν hqβ M hM hqN hν w hw
  have hR := claim_R4 M δ hδ hδ1 hX
  have hsq : (δ * M) ^ 2 ≤ ‖weyl 2 γ M‖ ^ 2 := pow_le_pow_left₀ (by positivity) hS 2
  rw [mul_pow] at hsq
  have hmain : δ ^ 2 * M ^ 2 / 4 ≤ S := by linarith
  obtain ⟨hon1, hon2⟩ := on_class_le β q hq1 z ν hqβ M hν w hw0 hwM hw
  rw [← hSdef] at hon1 hon2
  have hpos : 0 < δ ^ 2 * M ^ 2 / 4 := by positivity
  -- q ≤ 4δ⁻²
  have hq4 : (q : ℝ) * δ ^ 2 ≤ 4 := by
    have h1 : δ ^ 2 * M ^ 2 / 4 ≤ (M : ℝ) ^ 2 / q := hmain.trans hon1
    rw [le_div_iff₀ hq0] at h1
    nlinarith [sq_nonneg (M : ℝ), pow_pos hM0 2]
  -- q|ν| ≤ 32 δ⁻⁴ M⁻²
  have hq32 : (q : ℝ) * |ν| * (δ ^ 4 * M ^ 2) ≤ 32 := by
    have h1 : (δ ^ 2 * M ^ 2 / 4) ^ 2 * |ν| ≤ 2 * (M : ℝ) ^ 2 / q :=
      le_trans (by gcongr) hon2
    rw [le_div_iff₀ hq0] at h1
    have hM2 : (0 : ℝ) < M ^ 2 := by positivity
    have : ((q : ℝ) * |ν| * (δ ^ 4 * M ^ 2) - 32) * M ^ 2 ≤ 0 := by nlinarith
    nlinarith
  refine ⟨2 * q, by omega, ?_, ?_⟩
  · push_cast
    have hδ2 : (0 : ℝ) < δ ^ 2 := by positivity
    have : (q : ℝ) ≤ 4 * δ⁻¹ ^ 2 := by
      rw [inv_pow, ← div_eq_mul_inv, le_div_iff₀ hδ2]; exact hq4
    linarith
  · have hQγ : (((2 * q : ℕ) : ℝ)) * γ 2 = z + ν := by
      rw [← hqβ, hβ]; push_cast; ring
    have hd : distInt ((((2 * q : ℕ) : ℝ)) * γ 2) ≤ |ν| := by
      rw [hQγ]
      have := distInt_le ((z : ℝ) + ν) z
      simpa using this
    have hgoal : (q : ℝ) * |ν| ≤ 2 ^ 5 * δ⁻¹ ^ 4 * ((M : ℝ)⁻¹) ^ 2 := by
      have hden : 0 < δ ^ 4 * (M : ℝ) ^ 2 := by positivity
      rw [show (2 : ℝ) ^ 5 * δ⁻¹ ^ 4 * ((M : ℝ)⁻¹) ^ 2 = 32 / (δ ^ 4 * M ^ 2) by
        simp only [inv_pow]; field_simp; norm_num, le_div_iff₀ hden]
      exact hq32
    calc (((2 * q : ℕ) : ℝ)) * distInt ((((2 * q : ℕ) : ℝ)) * γ 2) ≤ ((2 * q : ℕ) : ℝ) * |ν| :=
          mul_le_mul_of_nonneg_left hd (by positivity)
      _ = 2 * ((q : ℝ) * |ν|) := by push_cast; ring
      _ ≤ 2 * (2 ^ 5 * δ⁻¹ ^ 4 * ((M : ℝ)⁻¹) ^ 2) := by gcongr
      _ = 2 ^ 6 * δ⁻¹ ^ 4 * ((M : ℝ)⁻¹) ^ 2 := by ring

/-- Theorem A′ for `d = 2`. -/
theorem invTop_two : InvTop 2 3 2 13 4 := by
  intro γ M hM δ hδ hδ1 hS
  have hD1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  have hM0 : (0 : ℝ) < M := by exact_mod_cast hM
  by_cases hX : 2 ^ 8 * δ⁻¹ ^ 3 ≤ (M : ℝ)
  · obtain ⟨Q, hQ1, hQ2, hQ3⟩ := quad_main γ M hM δ hδ hδ1 hS hX
    refine ⟨Q, hQ1, hQ2, ?_⟩
    have hQ1' : (1 : ℝ) ≤ Q := by exact_mod_cast hQ1
    have hd0 := distInt_nonneg ((Q : ℝ) * γ 2)
    calc distInt ((Q : ℝ) * γ 2) ≤ (Q : ℝ) * distInt (Q * γ 2) := by nlinarith
      _ ≤ 2 ^ 6 * δ⁻¹ ^ 4 * ((M : ℝ)⁻¹) ^ 2 := hQ3
      _ ≤ 2 ^ 13 * δ⁻¹ ^ 4 * ((M : ℝ)⁻¹) ^ 2 := by gcongr <;> norm_num
  · apply small_case 2 3 2 13 4 (γ 2) M hM δ hδ hδ1
    have h1 : (M : ℝ) < 2 ^ 8 * δ⁻¹ ^ 3 := not_le.1 hX
    calc (M : ℝ) ^ 2 ≤ (2 ^ 8 * δ⁻¹ ^ 3) ^ 2 := pow_le_pow_left₀ hM0.le h1.le 2
      _ = 2 ^ (3 + 13) * δ⁻¹ ^ (2 + 4) := by ring

end WeylLow
