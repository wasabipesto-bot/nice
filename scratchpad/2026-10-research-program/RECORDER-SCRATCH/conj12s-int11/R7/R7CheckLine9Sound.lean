import R7CheckLine9
import R6CheckLineSound
import R7Defs

/-!
# Round 7, leg 3: soundness of the line checker at a general scale (`R7CheckLine9Sound`), builder B

`line_okM_of_check Mv sq e hs h : Line4.OKM Mv (decode e)` from `checkLineM Mv sq e = true` and `SideOK` (which
stays at 16·10⁶ in `Line4.OKM`). A port of round 6's `L4.line_ok_of_check` (builder B) with `16000000` ↦ `Mv`
(`gen/port_line9.py`); every helper (`axS_sound`, `l1S_sound`, `sum_le_sumS`, `final_or`, the tails) is round 6's,
imported. Instances: `line_ok9_of_check` (M = 10⁹) and `checkLineM_16` (`checkLineM 16000000 = L4.checkLine`, so the
round-6 checker is the instance `Mv = 16·10⁶`).
-/

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option maxRecDepth 100000

namespace F12S.R7.C9

open Real Finset F12S F12S.R6 F12S.R6.Enc F12S.R6.L4 F12S.R7

theorem checkLineM_16 (sq : List ℕ) (e : Line69) : checkLineM 16000000 sq e = checkLine sq e := rfl

set_option maxHeartbeats 1000000 in
/-- **Soundness of the line checker at the scale `Mv`.** -/
theorem line_okM_of_check (Mv : ℕ) (sq : List ℕ) (e : Line69) (hs : SideOK e.g e.Q e.t (decode e).P)
    (h : checkLineM Mv sq e = true) : Line4.OKM Mv (decode e) := by
  have dpos := Dr_pos
  unfold checkLineM at h
  simp only [forceN_eq, Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq, Nat.beq_eq, eM, eS, eA] at h
  obtain ⟨⟨⟨⟨hwd, hhd⟩, hpd, hcd⟩, ⟨hfd, hhn⟩, hcn, hN, hr⟩,
    ⟨⟨hbS, hel⟩, hfM, hlen, hsq⟩, ⟨⟨hgl, hgk⟩, hcJ, hcI⟩, ⟨hS2, hb2⟩, hK, hfin⟩ := h
  rw [lenL_eq] at hlen hgl
  rw [eHiL_eq] at hcJ hcI
  rw [eLoL_eq] at hel hS2
  -- reals
  set Dr : ℝ := ((D : ℕ) : ℝ) with hDr
  set eh : ℝ := ((eHi e.g e.d e.Q e.t : ℕ) : ℝ) with heh
  have hwd' : (0 : ℝ) < e.wd := by exact_mod_cast hwd
  have hhd' : (0 : ℝ) < e.hd := by exact_mod_cast hhd
  have hpd' : (0 : ℝ) < e.pd := by exact_mod_cast hpd
  have hcd' : (0 : ℝ) < e.cd := by exact_mod_cast hcd
  have hfd' : (0 : ℝ) < e.fd := by exact_mod_cast hfd
  have hhn' : (0 : ℝ) < e.hn := by exact_mod_cast hhn
  have hcn' : (0 : ℝ) < e.cn := by exact_mod_cast hcn
  have hN' : (0 : ℝ) < e.N := by exact_mod_cast hN
  have hr' : (0 : ℝ) < e.r := by exact_mod_cast hr
  have hel' : (0 : ℝ) < (eLo e.d e.Q e.t : ℕ) := by exact_mod_cast hel
  have hMv : 0 < Mv := by
    rcases Nat.eq_zero_or_pos Mv with h0 | h0
    · rw [h0, Nat.mul_zero] at hfM; omega
    · exact h0
  have hMv' : (0 : ℝ) < (Mv : ℝ) := by exact_mod_cast hMv
  -- the side conditions give the signs
  have hs' := hs
  simp only [SideOK, decode] at hs'
  obtain ⟨hfM2, -, -, hh0, hhw, hc0, hcp, -, hpc1, -, -⟩ := hs'
  have hhR : (0 : ℝ) < (((e.hn : ℚ) / e.hd : ℚ) : ℝ) := by push_cast; positivity
  have hwR : (0 : ℝ) ≤ (((e.wn : ℚ) / e.wd : ℚ) : ℝ) := by push_cast; positivity
  have hpR : (0 : ℝ) ≤ (((e.pn : ℚ) / e.pd : ℚ) : ℝ) := by push_cast; positivity
  have hcR : (0 : ℝ) < (((e.cn : ℚ) / e.cd : ℚ) : ℝ) := by push_cast; positivity
  have hp1 : (((e.pn : ℚ) / e.pd : ℚ) : ℝ) ≤ 1 := by
    have : ((e.pn : ℚ) / e.pd) + (e.cn : ℚ) / e.cd < 1 := hpc1
    have hc0' : (0 : ℚ) < (e.cn : ℚ) / e.cd := hc0
    have : ((e.pn : ℚ) / e.pd) ≤ 1 := by linarith
    exact_mod_cast this
  -- s = S − b₀ and the subtracted constant
  have hb0S : e.b0 ≤ e.S := hbS.le
  have hsD : (((e.S - e.b0) * D : ℕ) : ℝ) = 2 * Dr ^ 2 *
      (((((e.S : ℚ) / ((D : ℕ) : ℚ) : ℚ) : ℝ) - (((e.b0 : ℚ) / ((D : ℕ) : ℚ) : ℚ) : ℝ)) / 2) := by
    rw [Nat.cast_mul, Nat.cast_sub hb0S]; push_cast; simp only [hDr]; field_simp; try ring
  -- square-root certificates of e r / M and e r N / M
  have hJ : Real.sqrt (eh * e.r / (Mv : ℝ)) ≤ (e.cJ : ℝ) / Dr := by
    rw [show (e.cJ : ℝ) / Dr = Real.sqrt (((e.cJ : ℝ) / Dr) ^ 2) by rw [Real.sqrt_sq (by positivity)]]
    apply Real.sqrt_le_sqrt
    rw [div_pow, div_le_div_iff₀ hMv' (by positivity)]
    have : ((eHi e.g e.d e.Q e.t * e.r * (D * D) : ℕ) : ℝ) ≤ ((e.cJ * e.cJ * Mv : ℕ) : ℝ) := by exact_mod_cast hcJ
    push_cast at this; nlinarith
  have hI : Real.sqrt (eh * e.r * e.N / (Mv : ℝ)) ≤ (e.cI : ℝ) / Dr := by
    rw [show (e.cI : ℝ) / Dr = Real.sqrt (((e.cI : ℝ) / Dr) ^ 2) by rw [Real.sqrt_sq (by positivity)]]
    apply Real.sqrt_le_sqrt
    rw [div_pow, div_le_div_iff₀ hMv' (by positivity)]
    have : ((eHi e.g e.d e.Q e.t * e.r * e.N * (D * D) : ℕ) : ℝ) ≤ ((e.cI * e.cI * Mv : ℕ) : ℝ) := by
      exact_mod_cast hcI
    push_cast at this; nlinarith
  simp only [finalQ, Bool.or_eq_true, decide_eq_true_eq] at hfin
  -- notation for the real parameters
  set wR : ℝ := (((e.wn : ℚ) / e.wd : ℚ) : ℝ) with hwRdef
  set hR : ℝ := (((e.hn : ℚ) / e.hd : ℚ) : ℝ) with hhRdef
  set pR : ℝ := (((e.pn : ℚ) / e.pd : ℚ) : ℝ) with hpRdef
  set cR : ℝ := (((e.cn : ℚ) / e.cd : ℚ) : ℝ) with hcRdef
  set SR : ℝ := (((e.S : ℚ) / ((D : ℕ) : ℚ) : ℚ) : ℝ) with hSRdef
  set bR : ℝ := (((e.b0 : ℚ) / ((D : ℕ) : ℚ) : ℚ) : ℝ) with hbRdef
  have hpi := inv_pi_sq_le
  have hpi0 := pi2_nonneg
  have hT : (((e.fn : ℚ) / e.fd : ℚ) : ℝ) * (Mv : ℝ) - 1 = ((e.fn * Mv - e.fd : ℕ) : ℝ) / e.fd := by
    rw [Nat.cast_sub hfM.le]; push_cast; field_simp
  have hTpos : (0 : ℝ) < ((e.fn * Mv - e.fd : ℕ) : ℝ) := by exact_mod_cast Nat.sub_pos_of_lt hfM
  have hSR : SR = (e.S : ℝ) / Dr := by simp only [hSRdef, hDr]; push_cast; ring
  have hbR : bR = (e.b0 : ℝ) / Dr := by simp only [hbRdef, hDr]; push_cast; ring
  have hSR0 : 0 ≤ SR := by rw [hSR]; positivity
  simp only [Line4.OKM, decode]
  refine ⟨hs, ?_, ?_, ?_, ?_⟩
  · -- √(M/e₋)/(fM − 1) ≤ S
    rw [hT, div_le_iff₀ (by positivity), ← hSRdef, hSR]
    rw [show (e.S : ℝ) / Dr * (((e.fn * Mv - e.fd : ℕ) : ℝ) / e.fd) =
      Real.sqrt (((e.S : ℝ) / Dr * (((e.fn * Mv - e.fd : ℕ) : ℝ) / e.fd)) ^ 2) by
        rw [Real.sqrt_sq (by positivity)]]
    apply Real.sqrt_le_sqrt
    rw [div_le_iff₀ hel']
    have h2 : ((Mv * (D * e.fd * (D * e.fd)) : ℕ) : ℝ) ≤
        ((eLo e.d e.Q e.t * (e.S * (e.fn * Mv - e.fd) * (e.S * (e.fn * Mv - e.fd))) : ℕ) : ℝ) := by
      exact_mod_cast hS2
    push_cast at h2
    rw [show ((e.S : ℝ) / Dr * (((e.fn * Mv - e.fd : ℕ) : ℝ) / e.fd)) ^ 2 * (eLo e.d e.Q e.t : ℝ) =
        ((eLo e.d e.Q e.t : ℝ) * ((e.S : ℝ) * ((e.fn * Mv - e.fd : ℕ) : ℝ)) ^ 2) / ((Dr * e.fd) ^ 2) by
      field_simp]
    rw [le_div_iff₀ (by positivity)]
    calc (Mv : ℝ) * (Dr * e.fd) ^ 2 = (Mv : ℝ) * (Dr * e.fd * (Dr * e.fd)) := by ring
      _ ≤ (eLo e.d e.Q e.t : ℝ) * ((e.S : ℝ) * ((e.fn * Mv - e.fd : ℕ) : ℝ) *
            ((e.S : ℝ) * ((e.fn * Mv - e.fd : ℕ) : ℝ))) := h2
      _ = _ := by ring
  · -- 1/(4√(fM − 1)) ≤ b₀
    rw [hT, ← hbRdef, hbR]
    have hX : 0 < ((e.fn * Mv - e.fd : ℕ) : ℝ) / e.fd := by positivity
    set u := Real.sqrt (((e.fn * Mv - e.fd : ℕ) : ℝ) / e.fd) with hu
    have hu0 : 0 < u := Real.sqrt_pos.mpr hX
    have hu2 : u ^ 2 = ((e.fn * Mv - e.fd : ℕ) : ℝ) / e.fd := Real.sq_sqrt hX.le
    have h2 : ((D * D * e.fd : ℕ) : ℝ) ≤ ((16 * (e.b0 * e.b0) * (e.fn * Mv - e.fd) : ℕ) : ℝ) := by
      exact_mod_cast hb2
    push_cast at h2
    rw [div_le_iff₀ (by positivity)]
    have hy : 16 * ((e.b0 : ℝ) / Dr) ^ 2 * u ^ 2 ≥ 1 := by
      rw [hu2, ge_iff_le, div_pow]
      rw [show 16 * ((e.b0 : ℝ) ^ 2 / Dr ^ 2) * (((e.fn * Mv - e.fd : ℕ) : ℝ) / e.fd) =
        (16 * ((e.b0 : ℝ) * e.b0) * ((e.fn * Mv - e.fd : ℕ) : ℝ)) / (Dr * Dr * e.fd) by field_simp; try ring]
      rw [le_div_iff₀ (by positivity)]; linarith
    have hy0 : 0 ≤ (e.b0 : ℝ) / Dr * (4 * u) := by positivity
    have hsq : ((e.b0 : ℝ) / Dr * (4 * u)) ^ 2 = 16 * ((e.b0 : ℝ) / Dr) ^ 2 * u ^ 2 := by ring
    rw [hsq.symm] at hy
    generalize (e.b0 : ℝ) / Dr * (4 * u) = y at hy hy0 ⊢
    by_contra hc
    have hc' : y < 1 := lt_of_not_ge hc
    have h3 : y * y < 1 * 1 := mul_lt_mul'' hc' hc' hy0 hy0
    rw [ge_iff_le, pow_two] at hy
    linarith
  · -- b₀ < S
    have hlt : (e.b0 : ℚ) < e.S := by exact_mod_cast hbS
    have hDq : (0 : ℚ) < ((D : ℕ) : ℚ) := by exact_mod_cast (show 0 < D by decide)
    exact div_lt_div_of_pos_right hlt hDq
  · -- the final comparison
    have hNr : (0 : ℝ) < ((e.N : ℕ) : ℝ) := hN'
    have hhR' : 0 < (((e.hn : ℚ) / e.hd : ℚ) : ℝ) := hhR
    have hcR' : 0 < (((e.cn : ℚ) / e.cd : ℚ) : ℝ) := hcR
    have hsJ := axS_sound e.wn e.wd e.hn e.hd e.cJ ((e.S - e.b0) * D) hwd hhn hhd
      (κ := eh * e.r / (Mv : ℝ)) (s2 := (SR - bR) / 2) (by positivity) hJ hsD sq 1 le_rfl hsq
    have hsI := axS_sound e.pn e.pd e.cn e.cd e.cI ((e.S - e.b0) * D) hpd hcn hcd
      (κ := eh * e.r * e.N / (Mv : ℝ)) (s2 := (SR - bR) / 2) (by positivity) hI hsD sq 1 le_rfl hsq
    have hsL := l1S_sound e.wn e.wd e.hn e.hd e.pn e.pd e.cn e.cd e.N e.r hwd hhn hhd hpd hcn hcd hN hr
      e.gk 1 le_rfl hgk
    rw [hlen, ← Icc_eq_Ico] at hsJ hsI
    rw [hgl, ← Icc_eq_Ico] at hsL
    have hUxS := sum_le_sumS e.wn e.wd e.hn e.hd hwd hhn hhd 4096
    have hVyS := sum_le_sumS e.pn e.pd e.cn e.cd hpd hcn hcd 4096
    generalize sumS (coefU e.wn e.wd e.hn e.hd) 4096 = sx at hUxS hfin
    generalize sumS (coefU e.pn e.pd e.cn e.cd) 4096 = sy at hVyS hfin
    generalize axS e.wn e.wd e.hn e.hd e.cJ ((e.S - e.b0) * D) 1 sq = ej at hsJ hfin
    generalize axS e.pn e.pd e.cn e.cd e.cI ((e.S - e.b0) * D) 1 sq = ei at hsI hfin
    generalize l1S e.wn e.wd e.hn e.hd e.pn e.pd e.cn e.cd e.N 1 e.gk = l1 at hsL hfin
    rw [lt_max_iff]
    refine final_or (SB := ((SBQ e : ℚ) : ℝ)) (UxB := ((UxBQ e sx : ℚ) : ℝ)) (VyB := ((VyBQ e sy : ℚ) : ℝ))
      (exJB := ((exJBQ e ej : ℚ) : ℝ)) (exIB := ((exIBQ e ei : ℚ) : ℝ)) (L1B := ((L1BQ e l1 : ℚ) : ℝ))
      (KN := (((e.K : ℚ) / (e.N : ℚ) : ℚ) : ℝ)) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
    · positivity
    · exact le_of_eq rfl
    · positivity
    · positivity
    · positivity
    · -- Ux
      have e1 : ((UxBQ e sx : ℚ) : ℝ) = 2 * ((sx : ℝ) / Dr ^ 2) + 2 * ((pi2 : ℚ) : ℝ) /
          ((((e.hn : ℚ) / e.hd : ℚ) : ℝ) * ((4096 : ℕ) : ℝ)) := by
        simp only [UxBQ, DQ, hQ, hDr]; push_cast; ring
      rw [e1]
      exact add_le_add (mul_le_mul_of_nonneg_left hUxS (by norm_num)) (tail2_le hhR' (by norm_num))
    · positivity
    · -- Vy
      have e1 : ((VyBQ e sy : ℚ) : ℝ) = 2 * ((sy : ℝ) / Dr ^ 2) + 2 * ((pi2 : ℚ) : ℝ) /
          ((((e.cn : ℚ) / e.cd : ℚ) : ℝ) * ((4096 : ℕ) : ℝ)) := by
        simp only [VyBQ, DQ, cQ, hDr]; push_cast; ring
      rw [e1]
      exact add_le_add (mul_le_mul_of_nonneg_left hVyS (by norm_num)) (tail2_le hcR' (by norm_num))
    · positivity
    · -- exJ
      have e1 : ((exJBQ e ej : ℚ) : ℝ) = 2 * ((ej : ℝ) / (2 * Dr ^ 4)) +
          4 * ((e.cJ : ℝ) / Dr) * ((pi2 : ℚ) : ℝ) / (64 * (((e.hn : ℚ) / e.hd : ℚ) : ℝ)) := by
        simp only [exJBQ, DQ, hQ, hDr]; push_cast; field_simp; try ring
      rw [e1]
      refine add_le_add (mul_le_mul_of_nonneg_left (le_trans (le_of_eq ?_) hsJ) (by norm_num))
        (tail4_le hhR' (Real.sqrt_nonneg _) hJ)
      apply Finset.sum_congr rfl; intro j _
      congr 3; rw [heh]; ring
    · positivity
    · -- exI
      have e1 : ((exIBQ e ei : ℚ) : ℝ) = 2 * ((ei : ℝ) / (2 * Dr ^ 4)) +
          4 * ((e.cI : ℝ) / Dr) * ((pi2 : ℚ) : ℝ) / (64 * (((e.cn : ℚ) / e.cd : ℚ) : ℝ)) := by
        simp only [exIBQ, DQ, cQ, hDr]; push_cast; field_simp; try ring
      rw [e1]
      refine add_le_add (mul_le_mul_of_nonneg_left (le_trans (le_of_eq ?_) hsI) (by norm_num))
        (tail4_le hcR' (Real.sqrt_nonneg _) hI)
      apply Finset.sum_congr rfl; intro j _
      congr 3; rw [heh]; ring
    · -- L1
      have e1 : ((L1BQ e l1 : ℚ) : ℝ) = (l1 : ℝ) / Dr ^ 5 +
          2 * (((pi2 : ℚ) : ℝ) * ((pi2 : ℚ) : ℝ)) / (3 * (((e.hn : ℚ) / e.hd : ℚ) : ℝ) *
            (((e.cn : ℚ) / e.cd : ℚ) : ℝ) * (((e.N : ℕ) : ℝ) * ((e.N : ℕ) : ℝ)) * 262144) := by
        simp only [L1BQ, DQ, hQ, cQ, hDr]; push_cast; ring
      rw [e1]
      exact add_le_add hsL (tailL1_le hhR' hcR' hNr)
    · -- lower2
      have hK' : ((e.N : ℕ) : ℝ) * ((((e.wn : ℚ) / e.wd : ℚ) : ℝ) + (((e.hn : ℚ) / e.hd : ℚ) : ℝ)) ≤ (e.K : ℝ) := by
        have h2 : ((e.N * (e.wn * e.hd + e.hn * e.wd) : ℕ) : ℝ) ≤ ((e.K * (e.wd * e.hd) : ℕ) : ℝ) := by
          exact_mod_cast hK
        push_cast at h2 ⊢
        rw [div_add_div _ _ hwd'.ne' hhd'.ne', mul_div_assoc', div_le_iff₀ (by positivity)]
        linarith
      have hc : (Nat.ceil (((e.N : ℕ) : ℝ) * ((((e.wn : ℚ) / e.wd : ℚ) : ℝ) + (((e.hn : ℚ) / e.hd : ℚ) : ℝ))) : ℝ)
          ≤ (e.K : ℝ) := by exact_mod_cast Nat.ceil_le.mpr hK'
      have hp1' : 0 ≤ 1 - (((e.pn : ℚ) / e.pd : ℚ) : ℝ) := by linarith
      have eK : (((e.K : ℚ) / (e.N : ℚ) : ℚ) : ℝ) = (e.K : ℝ) / ((e.N : ℕ) : ℝ) := by push_cast; ring
      rw [eK, mul_div_assoc']
      have := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hc hp1') hNr.le
      linarith
    · -- the rational comparison, cast
      rcases hfin with hq | hq
      · left
        have := (Rat.cast_lt (K := ℝ)).mpr hq
        simp only [LBQ, Rat.cast_add, Rat.cast_mul, Rat.cast_ofNat] at this
        exact this
      · right
        have := (Rat.cast_lt (K := ℝ)).mpr hq
        simp only [LBQ, Rat.cast_add, Rat.cast_mul, Rat.cast_sub, Rat.cast_one] at this
        exact this


/-- the instance `M = 10⁹` -/
theorem line_ok9_of_check (sq : List ℕ) (e : Line69) (hs : SideOK e.g e.Q e.t (decode e).P)
    (h : checkLine9 sq e = true) : Line4.OKM M9 (decode e) :=
  line_okM_of_check M9N sq e hs h

end F12S.R7.C9
