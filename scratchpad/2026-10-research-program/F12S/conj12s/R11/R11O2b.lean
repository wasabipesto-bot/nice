import R11O2a

/-!
# Round 11, leg L14, part b (`R11O2b`): the separation and the square averages `V(jP)` in case I, `m = 8P`

Text: EB §1.2. "For `|i| ≤ J` and active `j` the centred residue `ν` of `(i − jP)s` modulo `m` has `|ν| > V₁`.
Otherwise `q²ν³ ≡ i³τ² (mod P)` and `q²V₁³ + J³t² < 2,000,000` by each row, giving equality in `ℤ`. Then
`ν ≡ i (mod 8)` [...]. But `s ≡ 1 mod 8` forces `ν ≡ i − jP (mod 8)`, a contradiction." (`l14_mod8`, `l14_sep`,
`l14_sep_DT`.) Then the sine-squared weight: `|V(jP)| ≤ 1.13·D + tails` (`l14_V_far`, round 10's unscaled mass
`o2_unscaled` 1.13 for `|i| ≤ J`, and `|c(u)| ≤ .18/|u|³` for `|u| ≥ 3` on the tails, `l14_c_cube3`).
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness WeylTop

/-! ## 1. `q²ν³ = i³τ²` with `q`, `τ` odd and `|i| ≤ 7` forces `ν ≡ i (mod 8)` -/

lemma l14_tab : ∀ a b c d : Fin 8,
    (((c : ℕ) : ℤ) ^ 2 * ((a : ℕ) : ℤ) ^ 3 - ((b : ℕ) : ℤ) ^ 3 * ((d : ℕ) : ℤ) ^ 2) % 8 = 0 →
    ((b : ℕ) : ℤ) % 2 = 1 → ((c : ℕ) : ℤ) % 2 = 1 → ((d : ℕ) : ℤ) % 2 = 1 →
    (((a : ℕ) : ℤ) - ((b : ℕ) : ℤ)) % 8 = 0 := by
  decide +kernel

lemma l14_odd8 (i ν q τ : ℤ) (hi : i % 2 = 1) (hq : q % 2 = 1) (hτ : τ % 2 = 1)
    (h : q ^ 2 * ν ^ 3 = i ^ 3 * τ ^ 2) : (ν - i) % 8 = 0 := by
  have e : (q % 8) ^ 2 * (ν % 8) ^ 3 - (i % 8) ^ 3 * (τ % 8) ^ 2 ≡ q ^ 2 * ν ^ 3 - i ^ 3 * τ ^ 2 [ZMOD 8] :=
    (((Int.mod_modEq q 8).pow 2).mul ((Int.mod_modEq ν 8).pow 3)).sub
      (((Int.mod_modEq i 8).pow 3).mul ((Int.mod_modEq τ 8).pow 2))
  rw [h, sub_self] at e
  have hmod : ((q % 8) ^ 2 * (ν % 8) ^ 3 - (i % 8) ^ 3 * (τ % 8) ^ 2) % 8 = 0 := by
    unfold Int.ModEq at e; simpa using e
  have b0 : ∀ z : ℤ, 0 ≤ z % 8 := fun z => Int.emod_nonneg _ (by norm_num)
  have b1 : ∀ z : ℤ, z % 8 < 8 := fun z => Int.emod_lt_of_pos _ (by norm_num)
  have ht := l14_tab ⟨(ν % 8).toNat, by have := b0 ν; have := b1 ν; omega⟩
    ⟨(i % 8).toNat, by have := b0 i; have := b1 i; omega⟩ ⟨(q % 8).toNat, by have := b0 q; have := b1 q; omega⟩
    ⟨(τ % 8).toNat, by have := b0 τ; have := b1 τ; omega⟩
  simp only [Fin.val_mk] at ht
  rw [Int.toNat_of_nonneg (b0 ν), Int.toNat_of_nonneg (b0 i), Int.toNat_of_nonneg (b0 q),
    Int.toNat_of_nonneg (b0 τ)] at ht
  have := ht hmod (by omega) (by omega) (by omega)
  omega

lemma l14_halve (i ν q τ : ℤ) (hq : q % 2 = 1) (hie : i % 2 = 0) (h : q ^ 2 * ν ^ 3 = i ^ 3 * τ ^ 2) :
    ν % 2 = 0 ∧ q ^ 2 * (ν / 2) ^ 3 = (i / 2) ^ 3 * τ ^ 2 := by
  have hνe : ν % 2 = 0 := by
    by_contra hno
    have h1 : Even (i ^ 3 * τ ^ 2) :=
      (Int.even_pow.mpr ⟨Int.even_iff.mpr hie, by norm_num⟩).mul_right _
    have h2 : Odd (q ^ 2 * ν ^ 3) :=
      (Odd.pow (Int.odd_iff.mpr hq)).mul (Odd.pow (Int.odd_iff.mpr (by omega)))
    rw [h] at h2
    exact (Int.not_even_iff_odd.mpr h2) h1
  refine ⟨hνe, ?_⟩
  obtain ⟨ν', hν'⟩ : ∃ ν', ν = 2 * ν' := ⟨ν / 2, by omega⟩
  obtain ⟨i', hi'⟩ : ∃ i', i = 2 * i' := ⟨i / 2, by omega⟩
  have e1 : ν / 2 = ν' := by omega
  have e2 : i / 2 = i' := by omega
  rw [e1, e2]
  rw [hν', hi'] at h
  have : (8 : ℤ) * (q ^ 2 * ν' ^ 3) = 8 * (i' ^ 3 * τ ^ 2) := by linear_combination h
  exact mul_left_cancel₀ (by norm_num) this

lemma l14_mod8 (i ν q τ : ℤ) (hi : |i| ≤ 7) (hq : q % 2 = 1) (hτ : τ % 2 = 1)
    (h : q ^ 2 * ν ^ 3 = i ^ 3 * τ ^ 2) : (ν - i) % 8 = 0 := by
  obtain ⟨hl, hu⟩ := abs_le.mp hi
  by_cases hi0 : i = 0
  · subst hi0
    have hq0 : q ≠ 0 := by omega
    have h' : q ^ 2 * ν ^ 3 = 0 := by rw [h]; ring
    have hν : ν ^ 3 = 0 := (mul_eq_zero.mp h').resolve_left (pow_ne_zero 2 hq0)
    have := (pow_eq_zero_iff (n := 3) (by norm_num)).mp hν
    subst this; norm_num
  rcases Int.emod_two_eq_zero_or_one i with he | ho
  · obtain ⟨hνe, h1⟩ := l14_halve i ν q τ hq he h
    rcases Int.emod_two_eq_zero_or_one (i / 2) with he1 | ho1
    · obtain ⟨hνe1, h2⟩ := l14_halve (i / 2) (ν / 2) q τ hq he1 h1
      have ho2 : (i / 2 / 2) % 2 = 1 := by omega
      have := l14_odd8 (i / 2 / 2) (ν / 2 / 2) q τ ho2 hq hτ h2
      omega
    · have := l14_odd8 (i / 2) (ν / 2) q τ ho1 hq hτ h1
      omega
  · exact l14_odd8 i ν q τ ho hq hτ h

/-! ## 2. The separation -/

/-- EB §1.2: no `ν ≡ (i − jP)x² (mod 8P)` is small -/
lemma l14_sep {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hod : ¬ Even x) {q : ℕ} {A τ : ℤ}
    (hq : Odd q) (hτ : Odd τ) (J tm : ℕ) (hJ : J ≤ 7) (hτm : |τ| ≤ tm)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) (j : ℤ) (hj1 : 1 ≤ j) (hj15 : j ≤ 15) (hj8 : j ≠ 8)
    (i : ℤ) (hi : |i| ≤ J) (ν : ℤ) (hν : ν ≡ (i - j * P) * (x : ℤ) ^ 2 [ZMOD (8 * P)])
    (hsmall : (q : ℤ) ^ 2 * |ν| ^ 3 + (J : ℤ) ^ 3 * (tm : ℤ) ^ 2 < P) : False := by
  have hνP : ν ≡ i * (x : ℤ) ^ 2 [ZMOD P] :=
    (Int.ModEq.of_mul_left 8 hν).trans (Int.modEq_iff_dvd.mpr ⟨j * (x : ℤ) ^ 2, by ring⟩)
  have h3 : (q : ℤ) * (x : ℤ) ^ 3 ≡ τ [ZMOD P] := by
    rw [hrel]; exact Int.modEq_iff_dvd.mpr ⟨-4 * A, by ring⟩
  have key : (q : ℤ) ^ 2 * ν ^ 3 ≡ i ^ 3 * τ ^ 2 [ZMOD P] := by
    have h1 : (q : ℤ) ^ 2 * ν ^ 3 ≡ (q : ℤ) ^ 2 * (i * (x : ℤ) ^ 2) ^ 3 [ZMOD P] := (hνP.pow 3).mul_left _
    rw [show (q : ℤ) ^ 2 * (i * (x : ℤ) ^ 2) ^ 3 = i ^ 3 * ((q : ℤ) * (x : ℤ) ^ 3) ^ 2 by ring] at h1
    exact h1.trans ((h3.pow 2).mul_left _)
  have heq : (q : ℤ) ^ 2 * ν ^ 3 = i ^ 3 * τ ^ 2 := by
    have hd := Int.modEq_iff_dvd.mp key
    have hi3 : |i| ^ 3 ≤ (J : ℤ) ^ 3 := pow_le_pow_left₀ (abs_nonneg i) hi 3
    have hτ2 : |τ| ^ 2 ≤ (tm : ℤ) ^ 2 := pow_le_pow_left₀ (abs_nonneg τ) hτm 2
    have hb : |i ^ 3 * τ ^ 2 - (q : ℤ) ^ 2 * ν ^ 3| < P := by
      calc |i ^ 3 * τ ^ 2 - (q : ℤ) ^ 2 * ν ^ 3| ≤ |i ^ 3 * τ ^ 2| + |(q : ℤ) ^ 2 * ν ^ 3| := abs_sub _ _
        _ = |i| ^ 3 * |τ| ^ 2 + (q : ℤ) ^ 2 * |ν| ^ 3 := by
            rw [abs_mul, abs_mul, abs_pow, abs_pow, abs_pow, abs_pow, abs_of_nonneg (by positivity : (0 : ℤ) ≤ q)]
        _ ≤ (J : ℤ) ^ 3 * (tm : ℤ) ^ 2 + (q : ℤ) ^ 2 * |ν| ^ 3 := by
            have := mul_le_mul hi3 hτ2 (by positivity) (by positivity)
            linarith
        _ < P := by linarith
    have := Int.eq_zero_of_abs_lt_dvd hd hb
    linarith
  have hqo : (q : ℤ) % 2 = 1 := by
    obtain ⟨k, hk⟩ := hq
    have : (q : ℤ) = 2 * k + 1 := by rw [hk]; push_cast; ring
    omega
  have hτo : τ % 2 = 1 := Int.odd_iff.mp hτ
  have hi7 : |i| ≤ 7 := hi.trans (by exact_mod_cast hJ)
  have h8 := l14_mod8 i ν q τ hi7 hqo hτo heq
  have hxo : (x : ℤ) % 2 = 1 := by
    have : Odd x := Nat.not_even_iff_odd.mp hod
    exact_mod_cast Nat.odd_iff.mp this
  have hx8 : (x : ℤ) ^ 2 ≡ 1 [ZMOD 8] := by
    obtain ⟨k, hk⟩ : ∃ k, (x : ℤ) = 2 * k + 1 := ⟨(x : ℤ) / 2, by omega⟩
    obtain ⟨u, hu⟩ := Int.even_mul_succ_self k
    rw [hk]
    exact Int.modEq_iff_dvd.mpr ⟨-u, by linear_combination (-4 : ℤ) * hu⟩
  have hν8 : ν ≡ i - j * P [ZMOD 8] := by
    have := (Int.ModEq.of_mul_right P hν).trans ((Int.ModEq.refl (i - j * P)).mul hx8)
    rwa [mul_one] at this
  have hPo : (P : ℤ) % 2 = 1 := by
    have : P % 2 = 1 := Nat.odd_iff.mp (hP.odd_of_ne_two (by omega))
    exact_mod_cast this
  unfold Int.ModEq at hν8
  interval_cases j <;> omega

lemma l14_Dnum {P T : ℕ} (hP2 : 2000000 ≤ P) (hTb : 10 * (8 * P + 1) ≤ 267 * T) (B : ℝ) (hB1 : 1 ≤ B)
    (hB : B ≤ 100) :
    1 / ((T : ℝ) * Real.sin (π * (B / ((8 * P : ℕ) : ℝ)))) ^ 2 ≤ 7234 / 100 / B ^ 2 := by
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hm : ((8 * P : ℕ) : ℝ) = 8 * P := by push_cast; ring
  have hTm : (10 : ℝ) * (8 * P) ≤ 267 * T := by
    have : ((10 * (8 * P + 1) : ℕ) : ℝ) ≤ ((267 * T : ℕ) : ℝ) := by exact_mod_cast hTb
    push_cast at this; linarith
  rw [hm]
  set x := π * (B / (8 * P)) with hx
  have hp1 := Real.pi_gt_d4
  have hp2 := Real.pi_le_four
  have hx0 : 0 < x := by positivity
  have hx1 : x ≤ 1 / 40000 := by
    rw [hx, mul_div_assoc', div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have hsx : x * (1 - 1 / 1000000000) ≤ Real.sin x := by
    have := Real.sin_ge_sub_cube hx0.le
    nlinarith [mul_le_mul hx1 hx1 hx0.le (by norm_num)]
  have hTx : 31415 / 10000 * B * (10 / 267) ≤ (T : ℝ) * x := by
    have e : (T : ℝ) * x = π * B * (T / (8 * P)) := by rw [hx]; field_simp
    rw [e]
    have hTm' : (10 : ℝ) / 267 ≤ T / (8 * P) := by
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

/-- the separated frequencies: `D_T((jP − i)s/m) ≤ 72.34/B²` for `|i| ≤ J` -/
lemma l14_sep_DT {P x T q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hod : ¬ Even x)
    (hq : Odd q) (hτ : Odd τ) (J tm : ℕ) (hJ : J ≤ 7) (hτm : |τ| ≤ tm)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) (hT : 1 ≤ T) (hTb : 10 * (8 * P + 1) ≤ 267 * T)
    (B : ℕ) (hB1 : 1 ≤ B) (hB : B ≤ 100) (hBq : (q : ℤ) ^ 2 * ((B : ℤ) - 1) ^ 3 + (J : ℤ) ^ 3 * (tm : ℤ) ^ 2 < P)
    (n : ℤ) (hn1 : 1 ≤ n) (hn15 : n ≤ 15) (hn8 : n ≠ 8) (i : ℤ) (hi : |i| ≤ J) :
    DT T ((((n * (P : ℤ) : ℤ) : ℝ) - i) * ((x ^ 2 % (8 * P) : ℕ) : ℝ) / ((8 * P : ℕ) : ℝ)) ≤
      7234 / 100 / (B : ℝ) ^ 2 := by
  have hsx0 : (((x ^ 2 % (8 * P) : ℕ) : ℤ)) ≡ (x : ℤ) ^ 2 [ZMOD ((8 * P : ℕ) : ℤ)] := by
    push_cast; exact Int.mod_modEq _ _
  set sN : ℕ := x ^ 2 % (8 * P) with hsN
  set m : ℤ := ((8 * P : ℕ) : ℤ) with hmdef
  have hm : m = 8 * P := by rw [hmdef]; push_cast; ring
  have hm0 : 0 < m := by rw [hm]; omega
  set s : ℤ := (sN : ℤ) with hsdef
  have hsx : s ≡ (x : ℤ) ^ 2 [ZMOD m] := hsx0
  set y : ℤ := (n * P - i) * s with hy
  have hfar : ∀ N : ℤ, (B : ℝ) ≤ |((y - N * m : ℤ) : ℝ)| := by
    intro N
    by_contra hc
    push_neg at hc
    have hc' : |y - N * m| < B := by exact_mod_cast hc
    set ν := -(y - N * m) with hν
    have hνmod : ν ≡ (i - n * P) * (x : ℤ) ^ 2 [ZMOD (8 * P)] := by
      have h1 : ν ≡ (i - n * P) * s [ZMOD m] := Int.modEq_iff_dvd.mpr ⟨-N, by rw [hν, hy]; ring⟩
      have h2 := h1.trans ((Int.ModEq.refl (i - n * P)).mul hsx)
      rwa [hm] at h2
    have hνB : |ν| ≤ (B : ℤ) - 1 := by rw [hν, abs_neg]; omega
    apply l14_sep hP hP2 hod hq hτ J tm hJ hτm hrel n hn1 hn15 hn8 i hi ν hνmod
    have h3 : |ν| ^ 3 ≤ ((B : ℤ) - 1) ^ 3 := pow_le_pow_left₀ (abs_nonneg ν) hνB 3
    have hq0 : (0 : ℤ) ≤ (q : ℤ) ^ 2 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h3 hq0]
  have hd := o2_round_dist y m hm0 B hfar
  have e : (((n * (P : ℤ) : ℤ) : ℝ) - i) * ((x ^ 2 % (8 * P) : ℕ) : ℝ) / ((8 * P : ℕ) : ℝ) = (y : ℝ) / m := by
    rw [hy, hsdef, hmdef]; push_cast; ring
  rw [e]
  have hmR : ((m : ℤ) : ℝ) = ((8 * P : ℕ) : ℝ) := by rw [hmdef]; push_cast; ring
  have hPR : (2000000 : ℝ) ≤ P := by exact_mod_cast hP2
  have hBR : (B : ℝ) ≤ 100 := by exact_mod_cast hB
  have hB1R : (1 : ℝ) ≤ B := by exact_mod_cast hB1
  rw [hmR] at hd ⊢
  have hδ1 : (B : ℝ) / ((8 * P : ℕ) : ℝ) ≤ 1 / 2 := by
    rw [div_le_iff₀ (by positivity)]; push_cast; linarith
  refine (o2_DT_far T hT _ _ (by positivity) hδ1 hd).trans ?_
  exact l14_Dnum hP2 hTb (B : ℝ) hB1R hBR

/-! ## 3. The tails of `c = cSin2` and `V(jP)` -/

lemma l14_c_cube3 (u : ℝ) (hu : 3 ≤ |u|) : ‖cSin2 u‖ ≤ 18 / 100 / |u| ^ 3 := by
  have h0 : u ≠ 0 := by intro e; rw [e, abs_zero] at hu; norm_num at hu
  have hsq : u ^ 2 = |u| ^ 2 := (sq_abs u).symm
  have h1 : u ≠ 1 := by intro e; rw [e, abs_one] at hu; norm_num at hu
  have h2 : u ≠ -1 := by intro e; rw [e, abs_neg, abs_one] at hu; norm_num at hu
  rw [o2_c_norm u h0 h1 h2]
  have ha : 0 < |u| := by linarith
  have hv : |1 - u ^ 2| = |u| ^ 2 - 1 := by
    rw [abs_of_neg (by nlinarith), hsq]; ring
  rw [hv, div_le_div_iff₀ (by have : 0 < |u| ^ 2 - 1 := by nlinarith
                              positivity) (by positivity)]
  have hs : |Real.sin (π * u)| ≤ 1 := Real.abs_sin_le_one _
  have hp := Real.pi_gt_d2
  have hp' := Real.pi_lt_d2
  have ha2 : 9 ≤ |u| ^ 2 := by nlinarith
  have hpi : 1304 / 10000 ≤ 36 / 100 * π - 1 := by linarith
  have hm := mul_le_mul hpi ha2 (by norm_num) (by linarith)
  have h1 : 36 / 100 * π ≤ (36 / 100 * π - 1) * |u| ^ 2 := by linarith
  have key : |u| ^ 3 ≤ 18 / 100 * (2 * π * |u| * (|u| ^ 2 - 1)) := by
    nlinarith [mul_nonneg ha.le (sub_nonneg.mpr h1)]
  calc |Real.sin (π * u)| * |u| ^ 3 ≤ 1 * |u| ^ 3 := by gcongr
    _ ≤ _ := by linarith

/-- the tail: `Σ_{u ≥ u₀} |c(λ(u − t))| ≤ .19/(2(W − 1)W)` when `u₀ − t ≥ W ≥ 3.1` (round 10's `o2_tail`, `W ≥ 4`) -/
lemma l14_tail (lam t : ℝ) (hl0 : 999 / 1000 ≤ lam) (hl1 : lam ≤ 1) (u₀ : ℤ) (W : ℝ) (hW : 31 / 10 ≤ W)
    (hw : W ≤ u₀ - t) (s : Finset ℤ) (hs : ∀ u ∈ s, u₀ ≤ u) :
    ∑ u ∈ s, ‖cSin2 (lam * ((u : ℝ) - t))‖ ≤ 19 / 100 / (2 * (W - 1) * W) := by
  obtain ⟨M, hM⟩ := o2_cover (fun u : ℤ => ‖cSin2 (lam * ((u : ℝ) - t))‖) (fun _ => norm_nonneg _) s u₀ hs
  refine hM.trans ?_
  set w₀ : ℝ := u₀ - t with hw₀
  have hterm : ∀ n : ℕ, ‖cSin2 (lam * (((u₀ + n : ℤ) : ℝ) - t))‖ ≤
      19 / 100 * (1 / ((w₀ + n - 1) * (w₀ + n) * (w₀ + n + 1))) := by
    intro n
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have hw4 : 31 / 10 ≤ w₀ + n := by linarith
    have he : lam * (((u₀ + n : ℤ) : ℝ) - t) = lam * (w₀ + n) := by rw [hw₀]; push_cast; ring
    rw [he]
    have hpos : 0 < lam * (w₀ + n) := by
      have : 0 < w₀ + n := by linarith
      have : 0 < lam := by linarith
      positivity
    have habs : |lam * (w₀ + n)| = lam * (w₀ + n) := abs_of_pos hpos
    have hc := l14_c_cube3 (lam * (w₀ + n)) (by
      rw [habs]
      have h3 : (999 / 1000) * (31 / 10) ≤ lam * (w₀ + n) :=
        mul_le_mul hl0 hw4 (by norm_num) (by linarith)
      linarith)
    rw [habs] at hc
    refine hc.trans ?_
    set w := w₀ + n
    have hl3 : (99 / 100 : ℝ) ≤ lam ^ 3 := by
      have := pow_le_pow_left₀ (by norm_num) hl0 3
      norm_num at this; linarith
    have hD : 0 < (w - 1) * w * (w + 1) := by
      have : 0 < w - 1 := by linarith
      positivity
    have hDw : (w - 1) * w * (w + 1) ≤ w ^ 3 := by nlinarith
    have h3 : 0 < w ^ 3 := by positivity
    calc 18 / 100 / (lam * w) ^ 3 = 18 / 100 / (lam ^ 3 * w ^ 3) := by ring
      _ ≤ 18 / 100 / (99 / 100 * w ^ 3) :=
          div_le_div_of_nonneg_left (by norm_num) (by positivity) (mul_le_mul_of_nonneg_right hl3 h3.le)
      _ ≤ 19 / 100 / w ^ 3 := by
          rw [div_le_div_iff₀ (by positivity) h3]; nlinarith
      _ ≤ 19 / 100 * (1 / ((w - 1) * w * (w + 1))) := by
          rw [mul_one_div]; exact div_le_div_of_nonneg_left (by norm_num) hD hDw
  calc ∑ n ∈ range M, ‖cSin2 (lam * (((u₀ + n : ℤ) : ℝ) - t))‖
      ≤ ∑ n ∈ range M, 19 / 100 * (1 / ((w₀ + n - 1) * (w₀ + n) * (w₀ + n + 1))) :=
        sum_le_sum (fun n _ => hterm n)
    _ = 19 / 100 * ∑ n ∈ range M, 1 / ((w₀ + n - 1) * (w₀ + n) * (w₀ + n + 1)) := by rw [mul_sum]
    _ ≤ 19 / 100 * (1 / (2 * (w₀ - 1) * w₀)) := by
        gcongr; exact o2_tele w₀ (by linarith) M
    _ ≤ 19 / 100 / (2 * (W - 1) * W) := by
        rw [mul_one_div]
        apply div_le_div_of_nonneg_left (by norm_num) (by nlinarith)
        nlinarith

lemma l14_tail_neg (lam t : ℝ) (hl0 : 999 / 1000 ≤ lam) (hl1 : lam ≤ 1) (u₁ : ℤ) (W : ℝ) (hW : 31 / 10 ≤ W)
    (hw : W ≤ t - u₁) (s : Finset ℤ) (hs : ∀ u ∈ s, u ≤ u₁) :
    ∑ u ∈ s, ‖cSin2 (lam * ((u : ℝ) - t))‖ ≤ 19 / 100 / (2 * (W - 1) * W) := by
  have e : ∑ u ∈ s, ‖cSin2 (lam * ((u : ℝ) - t))‖ =
      ∑ j ∈ s.image (fun u => -u), ‖cSin2 (lam * ((j : ℝ) - (-t)))‖ := by
    rw [Finset.sum_image (fun a _ b _ h => neg_injective h)]
    refine sum_congr rfl (fun u _ => ?_)
    rw [show lam * (((-u : ℤ) : ℝ) - -t) = -(lam * ((u : ℝ) - t)) by push_cast; ring, o2_c_neg]
  rw [e]
  refine l14_tail lam (-t) hl0 hl1 (-u₁) W hW (by push_cast; linarith) _ (fun j hj => ?_)
  rw [Finset.mem_image] at hj
  obtain ⟨u, hu, rfl⟩ := hj
  have := hs u hu
  omega

/-- the tail constant of `l14_V_far` -/
noncomputable def l14_tl (J : ℕ) : ℝ :=
  19 / 100 / (2 * ((J : ℝ) + 1 - 15 / 8 - 1) * ((J : ℝ) + 1 - 15 / 8)) +
    19 / 100 / (2 * ((J : ℝ) + 1 - 1) * ((J : ℝ) + 1))

/-- X4 with the separation: `|V(h)| ≤ 1.13·D + tails(J)` for `0 ≤ h/b ≤ 15/8`, `4 ≤ J ≤ 6` -/
lemma l14_V_far {m x : ℕ} (hm : 16000000 ≤ m) {ε A₀ ℓ : ℤ} {s : ℕ}
    (hprog : ∀ a : ℤ, Lumen.Address.square m x ε a ≡ A₀ + (ℓ + a * (s : ℤ)) % (m : ℤ) [ZMOD ((m : ℤ) + 1)])
    {T : ℕ} (hT : 1 ≤ T) (a₀ h : ℤ) (hy0 : 0 ≤ (h : ℝ) / ((m : ℝ) + 1)) (hy1 : (h : ℝ) / ((m : ℝ) + 1) ≤ 15 / 8)
    (J : ℕ) (hJ4 : 4 ≤ J) (hJ6 : J ≤ 6)
    (Dm : ℝ) (hDm0 : 0 ≤ Dm) (hD : ∀ i : ℤ, |i| ≤ J → DT T (((h : ℝ) - i) * s / m) ≤ Dm) :
    ‖Vsq m x ε (Finset.Icc (a₀ - T + 1) (a₀ + T - 1))
      (fun a => wT T (a - a₀) * Real.sin (π * ((((ℓ + a * (s : ℤ)) % (m : ℤ) : ℤ) : ℝ) / m)) ^ 2) h‖ ≤
      113 / 100 * Dm + l14_tl J := by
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
  have hJR4 : (4 : ℝ) ≤ J := by exact_mod_cast hJ4
  have hJR6 : (J : ℝ) ≤ 6 := by exact_mod_cast hJ6
  have ht0 : 0 ≤ l14_tl J := by
    unfold l14_tl
    have a1 : 0 < 2 * ((J : ℝ) + 1 - 15 / 8 - 1) * ((J : ℝ) + 1 - 15 / 8) := by nlinarith
    have a2 : 0 < 2 * ((J : ℝ) + 1 - 1) * ((J : ℝ) + 1) := by nlinarith
    exact add_nonneg (div_nonneg (by norm_num) a1.le) (div_nonneg (by norm_num) a2.le)
  refine tsum_le_of_sum_le' (add_nonneg (by positivity) ht0) (fun F => ?_)
  have e1 : ∑ i ∈ F.filter (fun i : ℤ => |i| ≤ (J : ℤ)), g i + ∑ i ∈ F.filter (fun i : ℤ => ¬ |i| ≤ (J : ℤ)), g i = ∑ i ∈ F, g i :=
    sum_filter_add_sum_filter_not _ _ _
  have e2 : ∑ i ∈ (F.filter (fun i : ℤ => ¬ |i| ≤ (J : ℤ))).filter (fun i : ℤ => (J : ℤ) + 1 ≤ i), g i +
      ∑ i ∈ (F.filter (fun i : ℤ => ¬ |i| ≤ (J : ℤ))).filter (fun i : ℤ => ¬ (J : ℤ) + 1 ≤ i), g i =
      ∑ i ∈ F.filter (fun i : ℤ => ¬ |i| ≤ (J : ℤ)), g i := sum_filter_add_sum_filter_not _ _ _
  have hM : ∑ i ∈ F.filter (fun i : ℤ => |i| ≤ (J : ℤ)), g i ≤ 113 / 100 * Dm := by
    calc ∑ i ∈ F.filter (fun i : ℤ => |i| ≤ (J : ℤ)), g i
        ≤ ∑ i ∈ F.filter (fun i : ℤ => |i| ≤ (J : ℤ)), ‖cSin2 ((i : ℝ) - y)‖ * Dm := by
          refine sum_le_sum (fun i hi => ?_)
          exact mul_le_mul_of_nonneg_left (hD i (mem_filter.mp hi).2) (norm_nonneg _)
      _ = Dm * ∑ i ∈ F.filter (fun i : ℤ => |i| ≤ (J : ℤ)), ‖cSin2 ((i : ℝ) - y)‖ := by
          rw [mul_sum]; exact sum_congr rfl (fun i _ => mul_comm _ _)
      _ ≤ Dm * (113 / 100) := mul_le_mul_of_nonneg_left (o2_unscaled y _) hDm0
      _ = _ := by ring
  have hR : ∑ i ∈ (F.filter (fun i : ℤ => ¬ |i| ≤ (J : ℤ))).filter (fun i : ℤ => (J : ℤ) + 1 ≤ i), g i ≤
      19 / 100 / (2 * ((J : ℝ) + 1 - 15 / 8 - 1) * ((J : ℝ) + 1 - 15 / 8)) := by
    refine (sum_le_sum (fun i _ => hD1 i)).trans ?_
    have h := l14_tail 1 y (by norm_num) le_rfl ((J : ℤ) + 1) ((J : ℝ) + 1 - 15 / 8) (by linarith)
      (by push_cast; linarith)
      ((F.filter (fun i : ℤ => ¬ |i| ≤ (J : ℤ))).filter (fun i : ℤ => (J : ℤ) + 1 ≤ i)) (fun u hu => (mem_filter.mp hu).2)
    simpa only [one_mul] using h
  have hL : ∑ i ∈ (F.filter (fun i : ℤ => ¬ |i| ≤ (J : ℤ))).filter (fun i : ℤ => ¬ (J : ℤ) + 1 ≤ i), g i ≤
      19 / 100 / (2 * ((J : ℝ) + 1 - 1) * ((J : ℝ) + 1)) := by
    refine (sum_le_sum (fun i _ => hD1 i)).trans ?_
    have h := l14_tail_neg 1 y (by norm_num) le_rfl (-((J : ℤ) + 1)) ((J : ℝ) + 1) (by linarith)
      (by push_cast; linarith)
      ((F.filter (fun i : ℤ => ¬ |i| ≤ (J : ℤ))).filter (fun i : ℤ => ¬ (J : ℤ) + 1 ≤ i)) (fun u hu => by
        simp only [mem_filter] at hu
        have := hu.1.2
        rw [abs_le] at this
        omega)
    simpa only [one_mul] using h
  unfold l14_tl
  linarith

end F12S.R11
