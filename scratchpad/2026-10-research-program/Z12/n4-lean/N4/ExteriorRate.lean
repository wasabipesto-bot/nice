import N4.HighRate

/-!
# N4, part 3: the exterior count at a relative accuracy that tends to 0

The outside package proves `Niceness.Audit.Low.exterior` and `exterior_bound`: the exterior count is
within `1/5` of the expected injections (modules `LowInit`, `LowSieve`, `LowExterior`,
`LowComplete`). Here the same chain is run with the parameter `etaR s` of `N4.ReadyRate` and the
high law `high_law_rate` of `N4.HighRate`: the result is `exterior_rate`, the same estimate at the
relative accuracy `1000000000000 * etaR s` (Lemmas LS, IND, DEC and Theorem N4 of
`Z12/N4-EXTERIOR.md`; the constants here are rounded up).

The proofs follow the package's `low_first`, `inventory_start`, `independent_bound`,
`decouple_relative` and `exterior` line by line. Nothing of the package is changed.
-/

noncomputable section
namespace N4
open Finset Niceness Niceness.Audit Niceness.Audit.Low Niceness.Audit.Completion Niceness.C3
  Niceness.Audit.Exterior

/-- The package's `low_first` with the accuracy `ε` of the high law as a variable. -/
theorem low_first_rate {b g T : ℕ} (hb : 0 < b) (heven : Even b) {t : Joint.Target b} {ε : ℝ}
    (h : HighLawR g T t ε) :
    |mixed (Joint.inventory b t) g T - normalized (Joint.inventory b t) T * (A b).card| ≤
      normalized (Joint.inventory b t) T * (ε * (A b).card) := by
  let ν := Joint.inventory b t
  let u := fun x => weight ν (lowWord b T x) / mass (size ν) b (2*T)
  let H := fun x => high (ν - counts b (lowWord b T x)) g
  have hn : normalized ν T = (∑ x ∈ range (b^T), u x)/(b:ℝ)^T := by
    unfold normalized mean u
    rw [← sum_div,div_right_comm]
  have hμ (x : ℕ) : |u x * H x - u x * (A b).card| ≤ u x * (ε * (A b).card) := by
    have hu : 0 ≤ u x := by unfold u weight mass; positivity
    rw [← mul_sub,abs_mul,abs_of_nonneg hu]
    by_cases hz : weight ν (lowWord b T x) = 0
    · simp [u,hz]
    have hw : ∀ i ∈ lowWord b T x, i < b := paired_valid hb _ _
    have hsize : size (ν - counts b (lowWord b T x)) = b - 2*T := by
      rw [size_sub hw (fits hz),show size ν = b from Joint.inventory_sum heven t,lowWord,pair_len]
    exact mul_le_mul_of_nonneg_left (h _ (tsub_le_self) (by omega)) hu
  rw [expose_low hb,hn,div_mul_eq_mul_div,div_mul_eq_mul_div,← sub_div,abs_div,
    abs_of_pos (by positivity : 0 < (b:ℝ)^T),sum_mul,sum_mul,← sum_sub_distrib]
  exact div_le_div_of_nonneg_right
    ((abs_sum_le_sum_abs _ _).trans (sum_le_sum (fun x _ => hμ x))) (by positivity)

/-- Lemma LS: the low start at a depth `T ≤ 1152` with error `30000000 * etaR s`
(the package's `inventory_start` has `1/100`). The depth is a variable: with the numeral 1152 in its
place the definitional unfolding of `mass b b (2*1152)` exceeds the recursion limit. -/
theorem inventory_start_rate {b s T : ℕ} (hs : 120000 ≤ s) (he : b = 2^s) (hT : T ≤ 1152)
    (t : Joint.Target b) :
    |normalized (Joint.inventory b t) T - 1| ≤ 30000000 * etaR s := by
  have hb : 0 < b := by rw [he]; positivity
  have heven : Even b := by rw [he]; exact even_two.pow_of_ne_zero (by omega)
  have hη := etaR_pos s
  have hbig : 2^130 ≤ b := large_base he hs
  have ht : 2*T ≤ b := by omega
  have hf := changed_card t
  have hc : startCost T (changed t).card ≤ 2664588 := by
    unfold startCost
    have h1 : T^2 ≤ 1152^2 := Nat.pow_le_pow_left hT 2
    have h2 : (2*T+3)*(changed t).card ≤ (2*1152+3)*4 := Nat.mul_le_mul (by omega) hf
    omega
  have hc' : (startCost T (changed t).card:ℝ) ≤ 2664588 := by exact_mod_cast hc
  have hq : 1/(2:ℝ)^(s/3) ≤ etaR s := inv_cube_root_le_etaR s
  have hm : |mean (Joint.inventory b t) T - 1| ≤ 7993764 * etaR s := by
    refine (mean_start (inventory_bound t) (unchanged t) (show 6 ≤ s by omega) he T).trans ?_
    rw [div_le_iff₀ (by positivity)]
    have h1 : (1:ℝ) ≤ etaR s * (2:ℝ)^(s/3) :=
      (div_le_iff₀ (by positivity : (0:ℝ) < (2:ℝ)^(s/3))).mp hq
    linarith only [hc',h1]
  have hmass := mass_one hb (2*T) ht
  have hm1 : mass b b (2*T) ≤ 1 := hmass.1
  have h2 := two_le_base_etaR he (by omega : 9 ≤ s)
  have h3 : 0 ≤ 1 - mass b b (2*T) := sub_nonneg.mpr hm1
  have h4 : (1 - mass b b (2*T)) * 2 ≤ (1 - mass b b (2*T)) * ((b:ℝ) * etaR s) :=
    mul_le_mul_of_nonneg_left h2 h3
  have h5 : (b:ℝ) * (1 - mass b b (2*T)) * etaR s ≤ 5308416 * etaR s := by
    refine mul_le_mul_of_nonneg_right (hmass.2.trans ?_) hη.le
    have h' : ((2*T:ℕ):ℝ) ≤ 2304 := by exact_mod_cast (show 2*T ≤ 2304 by omega)
    have h0 : (0:ℝ) ≤ ((2*T:ℕ):ℝ) := Nat.cast_nonneg _
    exact (pow_le_pow_left₀ h0 h' 2).trans (by norm_num)
  have hlow : 1 - mass b b (2*T) ≤ 2654208 * etaR s := by linarith only [h4,h5]
  have hsmall := etaR_small hs
  have hmhalf : 1/2 ≤ mass b b (2*T) := by
    have e : (2654208:ℝ) * (1/(2:ℝ)^40) ≤ 1/2 := by norm_num
    have e' : 2654208 * etaR s ≤ 2654208 * (1/(2:ℝ)^40) :=
      mul_le_mul_of_nonneg_left hsmall (by norm_num)
    linarith only [hlow,e,e']
  have hmpos : 0 < mass b b (2*T) := by linarith only [hmhalf]
  rw [normalized, size, Joint.inventory_sum heven, div_sub_one hmpos.ne', abs_div,
    abs_of_pos hmpos, div_le_iff₀ hmpos]
  have p2 : etaR s * (1/2) ≤ etaR s * mass b b (2*T) :=
    mul_le_mul_of_nonneg_left hmhalf hη.le
  rw [abs_le] at hm ⊢
  constructor <;> linarith only [hm.1,hm.2,hlow,hm1,p2,hη]

/-- Lemma IND: the independent exterior at relative accuracy `500000000000 * etaR s`
(the package's `independent_bound` has `1/10`). -/
theorem independent_bound_rate {b g s : ℕ} (hs : 120000 ≤ s) (he : b = 2^s)
    (hcut : 1152 ≤ g) (hr : 8*g ≤ b) {t : Joint.Target b}
    (h : HighLawR g 1152 t (200000000000 * etaR s)) :
    |mixed (Joint.inventory b t) g g - (A b).card| ≤ 500000000000 * etaR s * (A b).card := by
  let ν := Joint.inventory b t
  let a : ℝ := (A b).card
  have hbig : 2^130 ≤ b := large_base he hs
  have hb : 512 ≤ b := by omega
  have hbpos : (0:ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have heven : Even b := by rw [he]; exact even_two.pow_of_ne_zero (by omega)
  have hsize : size ν = b := Joint.inventory_sum heven t
  have ha : 0 ≤ a := Nat.cast_nonneg _
  have hη := etaR_pos s
  have hsmall := etaR_small hs
  have hl : |normalized ν 1152 - 1| ≤ 30000000 * etaR s :=
    inventory_start_rate hs he le_rfl t
  have hh : |high ν g - a| ≤ 200000000000 * etaR s * a := h ν le_rfl (by omega)
  have eH : 200000000000 * etaR s ≤ 1 := by
    have e : (200000000000:ℝ) * (1/(2:ℝ)^40) ≤ 1 := by norm_num
    have e' : 200000000000 * etaR s ≤ 200000000000 * (1/(2:ℝ)^40) :=
      mul_le_mul_of_nonneg_left hsmall (by norm_num)
    linarith only [e,e']
  have eHa : 200000000000 * etaR s * a ≤ 1 * a := mul_le_mul_of_nonneg_right eH ha
  have hh' : high ν g ≤ 2*a := by linarith only [(abs_le.mp hh).2,eHa]
  have hl' : normalized ν 1152 ≤ 2 := by linarith only [(abs_le.mp hl).2,eH,hη]
  have hb2 : 1/(b:ℝ)^2 ≤ etaR s / 2 := by
    have h2 := two_le_base_etaR he (by omega : 9 ≤ s)
    have hb1 : (1:ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
    have hsq : (b:ℝ) ≤ (b:ℝ)^2 := by
      have h' := mul_le_mul_of_nonneg_left hb1 hbpos.le
      rw [mul_one] at h'
      rwa [pow_two]
    have h1 : 1/(b:ℝ)^2 ≤ 1/(b:ℝ) := one_div_le_one_div_of_le hbpos hsq
    have h3 : 1/(b:ℝ) ≤ etaR s / 2 := by
      rw [div_le_iff₀ hbpos]; linarith only [h2]
    exact h1.trans h3
  have h2a : 0 ≤ 2*a := by linarith only [ha]
  have h₁ : |mixed ν g g - mixed ν g 1152| ≤ 2*a*(etaR s / 2) :=
    (high_first (inventory_bound t) hsize (show 8192 ≤ s by omega) he le_rfl hcut hr).trans
      (mul_le_mul hh' hb2 (by positivity) h2a)
  have hεa : 0 ≤ 200000000000 * etaR s * a :=
    mul_nonneg (mul_nonneg (by norm_num) hη.le) ha
  have h₂ : |mixed ν g 1152 - normalized ν 1152 * a| ≤ 2*(200000000000 * etaR s * a) :=
    (low_first_rate (by omega) heven h).trans (mul_le_mul_of_nonneg_right hl' hεa)
  have h₃ : |normalized ν 1152 * a - a| ≤ 30000000 * etaR s * a := by
    rw [← sub_one_mul,abs_mul,abs_of_nonneg ha]
    exact mul_le_mul_of_nonneg_right hl ha
  change |mixed ν g g - a| ≤ 500000000000 * etaR s * a
  have hηa : 0 ≤ etaR s * a := mul_nonneg hη.le ha
  exact (abs_sub_le _ (mixed ν g 1152) _).trans
    ((add_le_add h₁ ((abs_sub_le _ (normalized ν 1152 * a) _).trans
      (add_le_add h₂ h₃))).trans (by linarith only [hηa]))

/-- Lemma DEC: the independence error is at most the expected injections divided by `b`
(the package's `decouple_relative` has the divisor 100). -/
theorem decouple_rate {b : ℕ} {p : Joint.Params} (h₀ : 0 ≤ p.η) (h₁ : p.η ≤ 1/20)
    (hf : b ∈ powTwoFamily) (hb : 512 ≤ b) (t : Joint.Target b) :
    |(∑ n ∈ A b, Joint.assignments p b n t) -
      independent (Joint.inventory b t) (Joint.guard p b) (Joint.guard p b)| ≤
        Joint.expectedInjections b (Joint.exteriorSize p b) / b := by
  let g := Joint.guard p b
  have hd := decouple p (by omega : 2 ≤ b) (fun _ hn => Joint.has_room h₀ h₁ hf hn) t
  obtain ⟨hr,hl⟩ := guard_room h₀ h₁ hb
  have hsc : 4*b*b^(3*g)*b*2^(4*g) ≤ (A b).card := by
    apply le_trans _ (full_sieve hf hb)
    have hp : 2^(4*g) ≤ b^g := by
      rw [pow_mul]
      exact Nat.pow_le_pow_left (by omega) _
    calc
      _ ≤ 4*b*b^(3*g)*b*b^g := Nat.mul_le_mul_left _ hp
      _ = 4*b*b*b^(4*g) := by rw [show 4*g = 3*g+g by omega,pow_add]; ring
      _ ≤ b*b*b*b^(4*g) :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega)))
      _ = b^(3+4*g) := by rw [pow_add]; ring
      _ ≤ _ := Nat.pow_le_pow_right (by omega) (by unfold g; omega)
  have hs : 4*(b:ℝ)*b^(3*g)*b*2^(4*g) ≤ (A b).card := by exact_mod_cast hsc
  have hm := Exterior.mass_half (s := b) (n := 4*g) (by omega : 0 < b)
    (by unfold g; omega)
  have hbpos : (0:ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  refine hd.trans ((le_div_iff₀ hbpos).mpr ?_)
  change 4*(b:ℝ)*b^(3*g)*b ≤ (A b).card * Exterior.mass b b (4*g)
  apply le_trans _ (mul_le_mul_of_nonneg_right hs
    (show 0 ≤ Exterior.mass b b (4*g) by unfold Exterior.mass; positivity))
  rw [mul_assoc _ (2^(4*g):ℝ)]
  exact le_mul_of_one_le_right (by positivity) hm

/-- Theorem N4 (with rounded constants): for `b = 2^s` in the family, `s ≥ 120000`, `0 ≤ η ≤ 1/20`
and a guard of at least 3840 digits, the exterior count is within the relative error
`1000000000000 * etaR s` of the expected injections, for every target. -/
theorem exterior_rate {b : ℕ} {p : Joint.Params} (h₀ : 0 ≤ p.η) (h₁ : p.η ≤ 1/20)
    (hf : b ∈ powTwoFamily) {s : ℕ} (hs : 120000 ≤ s) (he : b = 2^s)
    (hcut : 3840 ≤ Joint.guard p b) (t : Joint.Target b) :
    |(∑ n ∈ A b, Joint.assignments p b n t) -
      Joint.expectedInjections b (Joint.exteriorSize p b)| ≤
      1000000000000 * etaR s * Joint.expectedInjections b (Joint.exteriorSize p b) := by
  let g := Joint.guard p b
  let ν := Joint.inventory b t
  have hbig : 2^130 ≤ b := large_base he hs
  have hb : 512 ≤ b := by omega
  have hbpos : (0:ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hg : 3840 ≤ g := hcut
  have hr : 8*g ≤ b := (guard_room h₀ h₁ hb).1
  have hl : 4*g+4 ≤ rootLen b-2 := (guard_room h₀ h₁ hb).2
  have heven : Even b := by rw [he]; exact even_two.pow_of_ne_zero (by omega)
  have hsize : size ν = b := Joint.inventory_sum heven t
  have hm : 0 < mass b b (4*g) := mass_pos (by omega) (by omega)
  have hi := independent_bound_rate hs he (show 1152 ≤ g by omega) hr
    (high_law_rate hf he hs hg (show 2*g ≤ rootLen b by omega) hr t)
  have heq : independent ν g g = mixed ν g g * mass b b (4*g) := by
    rw [mixed,hsize,show 2*g+2*g=4*g by omega,div_mul_cancel₀ _ hm.ne']
  have hr' : Joint.expectedInjections b (Joint.exteriorSize p b) =
      (A b).card * mass b b (4*g) := rfl
  have hpred : 0 ≤ Joint.expectedInjections b (Joint.exteriorSize p b) := by rw [hr']; positivity
  have hη := etaR_pos s
  have hdiff : |independent ν g g - Joint.expectedInjections b (Joint.exteriorSize p b)| ≤
      500000000000 * etaR s * Joint.expectedInjections b (Joint.exteriorSize p b) := by
    rw [heq,hr',← sub_mul,abs_mul,abs_of_pos hm]
    have h' := mul_le_mul_of_nonneg_right hi hm.le
    exact h'.trans_eq (by ring)
  have hdec := decouple_rate h₀ h₁ hf hb t
  have h2 := two_le_base_etaR he (by omega : 9 ≤ s)
  have hEb : Joint.expectedInjections b (Joint.exteriorSize p b) / b ≤
      etaR s * Joint.expectedInjections b (Joint.exteriorSize p b) := by
    rw [div_le_iff₀ hbpos]
    have h' : Joint.expectedInjections b (Joint.exteriorSize p b) * 2 ≤
        Joint.expectedInjections b (Joint.exteriorSize p b) * ((b:ℝ) * etaR s) :=
      mul_le_mul_of_nonneg_left h2 hpred
    linarith only [h',hpred]
  have hηE : 0 ≤ etaR s * Joint.expectedInjections b (Joint.exteriorSize p b) :=
    mul_nonneg hη.le hpred
  have htot := (abs_sub_le _ (independent ν g g) _).trans (add_le_add hdec hdiff)
  linarith only [htot,hEb,hηE]

end N4
#print axioms N4.exterior_rate
