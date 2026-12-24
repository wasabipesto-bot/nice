import R9D3Data
import R8SCheckSoundA
import R9Defs

/-!
# Round 9, leg L10 (builder I): soundness of `checkProg62` (`R9D3Check`): a checked row is a `Prog62` with `OK`

`decode62` reads a row as the `Prog62` of `R9Defs`; `prog62_ok_of_check` turns the Boolean check (with the facts of
its two checked tables and of round 8's `sq55`) into `(decode62 r).OK`. Helpers carry the prefix `l10_`.
-/

namespace F12S.R9.P62

open Real Finset F12S.R6.Enc F12S.R8.S F12S.R8.S.C55

/-- a row as a `Prog62` -/
def decode62 (r : Prog62c) : F12S.R9.Prog62 where
  Q := r.Q
  w := (r.wn : ℚ) / r.wd
  h := (r.hn : ℚ) / r.hd
  p := (r.pn : ℚ) / r.pd
  c0 := (r.cn : ℚ) / r.cd
  ρ := (r.rn : ℚ) / r.rd

theorem l10_sqrt_le_of_sq {x y : ℝ} (hy : 0 ≤ y) (h : x ≤ y ^ 2) : √x ≤ y := by
  calc √x ≤ √(y ^ 2) := Real.sqrt_le_sqrt h
    _ = y := Real.sqrt_sq hy

theorem l10_le_sqrt_of_sq {x y : ℝ} (hy : 0 ≤ y) (h : y ^ 2 ≤ x) : y ≤ √x := by
  calc y = √(y ^ 2) := (Real.sqrt_sq hy).symm
    _ ≤ √x := Real.sqrt_le_sqrt h

theorem l10_vR_pair (a b : ℕ) : vR (a, b) = (a : ℝ) / b := rfl

theorem prog62_ok_of_check {sq : List ℕ} (fs : SqF sq) {tx ty : Tab55} (ftx : TabF tx) (fty : TabF ty)
    {r : Prog62c} (h : checkProg62 sq tx ty r = true) : (decode62 r).OK := by
  unfold checkProg62 at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨hs, ht⟩, ⟨hp, hc⟩, hcost⟩ := h
  unfold sideP at hs
  simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, eM, eA] at hs
  obtain ⟨⟨⟨hQ1, hQ8⟩, ⟨hwd, hhd⟩, hpd, hcd, hrd⟩, ⟨⟨hhn, hhw⟩, ⟨hcn, hcp⟩⟩, ⟨harc, hpc⟩, hrn, hfM⟩ := hs
  unfold tabsP at ht
  simp only [Bool.and_eq_true, Nat.beq_eq] at ht
  obtain ⟨⟨⟨tx1, tx2⟩, ⟨tx3, tx4⟩⟩, ⟨⟨ty1, ty2⟩, ⟨ty3, ty4⟩⟩⟩ := ht
  unfold certP at hc
  simp only [Nat.ble_eq, eM] at hc
  -- the reals
  have Mdef : ((M9 : ℕ) : ℝ) = 1000000000 := by unfold M9; norm_num
  have hwd' : (0 : ℝ) < r.wd := by exact_mod_cast hwd
  have hhd' : (0 : ℝ) < r.hd := by exact_mod_cast hhd
  have hpd' : (0 : ℝ) < r.pd := by exact_mod_cast hpd
  have hcd' : (0 : ℝ) < r.cd := by exact_mod_cast hcd
  have hrd' : (0 : ℝ) < r.rd := by exact_mod_cast hrd
  have hhn' : (0 : ℝ) < r.hn := by exact_mod_cast hhn
  have hcn' : (0 : ℝ) < r.cn := by exact_mod_cast hcn
  have hrn' : (0 : ℝ) < r.rn := by exact_mod_cast hrn
  have hQ' : (1 : ℝ) ≤ r.Q := by exact_mod_cast hQ1
  have hQ0 : (0 : ℝ) < r.Q := by linarith
  have hpc' : (r.pn : ℝ) * r.cd + r.cn * r.pd < r.pd * r.cd := by exact_mod_cast hpc
  have hcp' : (r.cn : ℝ) * r.pd ≤ r.pn * r.cd := by exact_mod_cast hcp
  have hhw' : (r.hn : ℝ) * r.wd ≤ r.wn * r.hd := by exact_mod_cast hhw
  have harc' : 10 * ((r.wn : ℝ) * r.hd + r.hn * r.wd) * 1000000000 + 50 * (r.wd * r.hd) <
      r.wd * r.hd * 1000000000 := by
    have := (Nat.cast_lt (α := ℝ)).mpr harc; push_cast at this; rw [Mdef] at this; linarith
  have hfM' : 2 * ((r.rd : ℝ) * r.Q) < r.rn * 1000000000 := by
    have := (Nat.cast_lt (α := ℝ)).mpr hfM; push_cast at this; rw [Mdef] at this; linarith
  have hpn0 : (0 : ℝ) ≤ r.pn := Nat.cast_nonneg _
  have hwn0 : (0 : ℝ) ≤ r.wn := Nat.cast_nonneg _
  -- p ≤ 1
  have hpn_le : r.pn ≤ r.pd := by
    by_contra hh; push_neg at hh
    have : (r.pd : ℝ) < r.pn := by exact_mod_cast hh
    nlinarith
  have hp1 : (r.pn : ℝ) / r.pd ≤ 1 := by rw [div_le_one hpd']; exact_mod_cast hpn_le
  -- the tables
  have hU := uU_le tx ftx
  have hU1 := u1U_le sq fs tx ftx
  have hV := uU_le ty fty
  have hV1 := u1U_le sq fs ty fty
  rw [tx1, tx2, tx3, tx4] at hU hU1
  rw [ty1, ty2, ty3, ty4] at hV hV1
  have pU := normU_pos tx ftx
  have pU1 := normU1_pos sq tx ftx
  have pV := normU_pos ty fty
  have pV1 := normU1_pos sq ty fty
  set Uu := vR (normU tx) with hUu
  set D1u := vR (normU1 sq tx) with hD1u
  set Vu := vR (normU ty) with hVu
  set Ku := vR (normU1 sq ty) with hKu
  have hUu0 : 0 ≤ Uu := vR_nonneg _
  have hD1u0 : 0 ≤ D1u := vR_nonneg _
  have hVu0 : 0 ≤ Vu := vR_nonneg _
  have hKu0 : 0 ≤ Ku := vR_nonneg _
  -- the plateau
  have hpl : (((r.pn : ℝ) / r.pd) - (r.cn : ℝ) / r.cd) >
      max 0 (1 - (1 / 10 - 2 * ((r.rn : ℝ) / r.rd) - 9 / 1000000000) * (8 * (r.Q : ℝ))) / (2 * (r.Q : ℝ)) +
        8 * (r.Q : ℝ) / (2 * 1000000000) + 8 * ((r.rn : ℝ) / r.rd) + 2 / 1000000000 := by
    unfold plateauP at hp
    have d1 : 0 < Nat.mul (Nat.mul (Nat.mul 10 r.rd) M9) (Nat.mul 2 r.Q) := by
      simp only [eM]; unfold M9; positivity
    have d2 : 0 < Nat.mul 2 M9 := by simp only [eM]; unfold M9; norm_num
    have hl := qlt_sound (qa_pos (qa_pos d1 d2) (qa_pos (qa_pos hrd (by unfold M9; norm_num)) hcd)) hpd hp
    rw [vR_qa (qa_pos d1 d2) (qa_pos (qa_pos hrd (by unfold M9; norm_num)) hcd), vR_qa d1 d2,
      vR_qa (qa_pos hrd (by unfold M9; norm_num)) hcd, vR_qa hrd (by unfold M9; norm_num)] at hl
    simp only [l10_vR_pair, eM, Nat.cast_mul, Nat.cast_ofNat, Mdef] at hl
    have hmax : ((Nat.sub (plA r) (plB r) : ℕ) : ℝ) / (10 * (r.rd : ℝ) * 1000000000 * (2 * r.Q)) =
        max 0 (1 - (1 / 10 - 2 * ((r.rn : ℝ) / r.rd) - 9 / 1000000000) * (8 * (r.Q : ℝ))) / (2 * (r.Q : ℝ)) := by
      have eAB : ((plA r : ℕ) : ℝ) - (plB r : ℕ) =
          10 * (r.rd : ℝ) * 1000000000 * (1 - (1 / 10 - 2 * ((r.rn : ℝ) / r.rd) - 9 / 1000000000) * (8 * (r.Q : ℝ))) := by
        unfold plA plB; simp only [eM, eA]; push_cast; rw [Mdef]; field_simp; ring
      have hden : (0 : ℝ) < 10 * (r.rd : ℝ) * 1000000000 := by positivity
      rcases Nat.lt_or_ge (plA r) (plB r) with hlt | hle
      · rw [eS, Nat.sub_eq_zero_of_le hlt.le, Nat.cast_zero, zero_div]
        have hneg : 1 - (1 / 10 - 2 * ((r.rn : ℝ) / r.rd) - 9 / 1000000000) * (8 * (r.Q : ℝ)) < 0 := by
          have : ((plA r : ℕ) : ℝ) - (plB r : ℕ) < 0 := by
            have := (Nat.cast_lt (α := ℝ)).mpr hlt; linarith
          rw [eAB] at this
          by_contra hnn; push_neg at hnn
          have := mul_nonneg hden.le hnn; linarith
        rw [max_eq_left hneg.le, zero_div]
      · rw [eS, Nat.cast_sub hle, eAB]
        have h0 : 0 ≤ 1 - (1 / 10 - 2 * ((r.rn : ℝ) / r.rd) - 9 / 1000000000) * (8 * (r.Q : ℝ)) := by
          have : (0 : ℝ) ≤ (plA r : ℕ) - (plB r : ℕ) := by
            have := (Nat.cast_le (α := ℝ)).mpr hle; linarith
          rw [eAB] at this
          by_contra hneg; push_neg at hneg
          have := mul_neg_of_pos_of_neg hden hneg; linarith
        rw [max_eq_right h0]
        field_simp
    rw [hmax] at hl
    rw [gt_iff_lt, lt_sub_iff_add_lt]
    exact lt_of_eq_of_lt (by ring) hl
  -- B₀ and the roots
  have hB0 : ∀ B0 : ℝ, B0 = (if r.Q = 1 then √8 else 8) → B0 ≤ vR (B0P r.Q) := by
    intro B0 hB
    unfold B0P
    by_cases hq : r.Q = 1
    · rw [if_pos hq] at hB
      rw [hB, show Nat.beq r.Q 1 = true from Nat.beq_eq.mpr hq]
      simp only [cond_true, l10_vR_pair]
      exact l10_sqrt_le_of_sq (by norm_num) (by norm_num)
    · rw [if_neg hq] at hB
      rw [hB, show Nat.beq r.Q 1 = false from Bool.eq_false_iff.mpr (fun h' => hq (Nat.beq_eq.mp h'))]
      simp only [cond_false, l10_vR_pair]; norm_num
  have hB0pos : 0 < (B0P r.Q).2 := by unfold B0P; cases Nat.beq r.Q 1 <;> simp
  have hrM : (1 : ℝ) / √1000000000 ≤ 1 / (rM : ℝ) := by
    apply one_div_le_one_div_of_le (by unfold rM; norm_num)
    exact l10_le_sqrt_of_sq (by unfold rM; norm_num) (by unfold rM; norm_num)
  have hsQ : √(1000000000 / (r.Q : ℝ)) ≤ r.sQ := by
    apply l10_sqrt_le_of_sq (Nat.cast_nonneg _)
    rw [div_le_iff₀ hQ0]
    have := (Nat.cast_le (α := ℝ)).mpr hc; push_cast at this; rw [Mdef] at this; linarith
  -- unfold the goal
  unfold F12S.R9.Prog62.OK
  simp only [decode62]
  push_cast
  refine ⟨hQ1, hQ8, by positivity, ?_, by positivity, ?_, ?_, ?_, by positivity, ?_, ?_, ?_⟩
  · rw [div_le_div_iff₀ (by exact_mod_cast hhd) (by exact_mod_cast hwd)]; exact_mod_cast hhw
  · rw [div_le_div_iff₀ (by exact_mod_cast hcd) (by exact_mod_cast hpd)]; exact_mod_cast hcp
  · rw [div_add_div _ _ hwd'.ne' hhd'.ne', div_lt_iff₀ (by positivity)]
    linarith
  · rw [div_add_div _ _ (by exact_mod_cast hpd.ne') (by exact_mod_cast hcd.ne'),
      div_lt_one (by exact_mod_cast Nat.mul_pos hpd hcd)]
    have : (r.pn : ℚ) * r.cd + r.cn * r.pd < r.pd * r.cd := by exact_mod_cast hpc
    linarith
  · rw [div_div, div_mul_eq_mul_div, lt_div_iff₀ (by positivity)]; linarith
  · exact hpl
  · intro u D1 v K hu0 hD10 hv0 hK0 hu hD1 hv hK
    have hu' : u ≤ Uu := hu.trans hU
    have hD1' : D1 ≤ D1u := hD1.trans hU1
    have hv' : v ≤ Vu := hv.trans hV
    have hK' : K ≤ Ku := hK.trans hV1
    have hE0 : 0 ≤ 1 - (r.pn : ℝ) / r.pd + v := by linarith
    have hE : 1 - (r.pn : ℝ) / r.pd + v ≤ 1 - (r.pn : ℝ) / r.pd + Vu := by linarith
    have hw0 : 0 ≤ (r.wn : ℝ) / r.wd := by positivity
    -- the check, as reals
    unfold costP at hcost
    simp only [fQ_eq] at hcost
    have dE : 0 < (qa (Nat.sub r.pd r.pn, r.pd) (normU ty)).2 := qa_pos hpd pV
    have dW : 0 < (qa (r.wn, r.wd) (normU tx)).2 := qa_pos hwd pU
    have dS : 0 < Nat.sub (Nat.mul r.rn M9) (Nat.mul r.rd r.Q) := by
      simp only [eM, eS]; omega
    have dF : 0 < (qm (qm (B0P r.Q) (1, rM)) (qa (qm (normU1 sq tx) (qa (Nat.sub r.pd r.pn, r.pd) (normU ty)))
        (qm (2, 1) (qm (qa (r.wn, r.wd) (normU tx)) (normU1 sq ty))))).2 :=
      qm_pos (qm_pos hB0pos (by unfold rM; norm_num)) (qa_pos (qm_pos pU1 dE) (qm_pos (by norm_num) (qm_pos dW pV1)))
    have dSe : 0 < (qm (qm (qm (r.sQ, 1) (qa (r.wn, r.wd) (normU tx))) (qa (Nat.sub r.pd r.pn, r.pd) (normU ty)))
        (Nat.mul r.rd r.Q, Nat.sub (Nat.mul r.rn M9) (Nat.mul r.rd r.Q))).2 :=
      qm_pos (qm_pos (qm_pos (by norm_num) dW) dE) dS
    have hl := qlt_sound (qa_pos (qa_pos dF dSe) (by simp only [eM]; omega)) hwd hcost
    rw [vR_qa (qa_pos dF dSe) (by simp only [eM]; omega), vR_qa dF dSe] at hl
    simp only [vR_qm, vR_qa (a := (Nat.sub r.pd r.pn, r.pd)) (b := normU ty) hpd pV,
      vR_qa (a := (r.wn, r.wd)) (b := normU tx) hwd pU,
      vR_qa (qm_pos pU1 dE) (qm_pos (a := (2, 1)) (by norm_num) (qm_pos dW pV1))] at hl
    rw [← hUu, ← hD1u, ← hVu, ← hKu] at hl
    have eomp : vR (Nat.sub r.pd r.pn, r.pd) = 1 - (r.pn : ℝ) / r.pd := by
      rw [l10_vR_pair, eS, Nat.cast_sub hpn_le]; field_simp
    have efm : vR (Nat.mul r.rd r.Q, Nat.sub (Nat.mul r.rn M9) (Nat.mul r.rd r.Q)) =
        1 / ((r.rn : ℝ) / r.rd / r.Q * 1000000000 - 1) := by
      rw [l10_vR_pair]
      try simp only [eM, eS]
      rw [Nat.cast_sub (by omega)]
      push_cast; rw [Mdef]
      have : (r.rn : ℝ) / r.rd / r.Q * 1000000000 - 1 = ((r.rn : ℝ) * 1000000000 - r.rd * r.Q) / (r.rd * r.Q) := by
        field_simp
      rw [this, one_div_div]
    rw [eomp, efm] at hl
    simp only [l10_vR_pair, Nat.cast_one, div_one, Nat.cast_ofNat, eM] at hl
    push_cast at hl
    have hfm1 : 0 < (r.rn : ℝ) / r.rd / r.Q * 1000000000 - 1 := by
      have : (r.rn : ℝ) / r.rd / r.Q * 1000000000 = (r.rn * 1000000000) / (r.rd * r.Q) := by field_simp
      rw [this, sub_pos, one_lt_div (by positivity)]; linarith
    set E := 1 - (r.pn : ℝ) / r.pd + v
    set Eu := 1 - (r.pn : ℝ) / r.pd + Vu
    set W := (r.wn : ℝ) / r.wd
    set fm := (r.rn : ℝ) / r.rd / r.Q * 1000000000 - 1
    have hEu0 : 0 ≤ Eu := hE0.trans hE
    -- first term
    have hX : D1 * E + 2 * (W + u) * K ≤ D1u * Eu + 2 * (W + Uu) * Ku := by
      have a1 : D1 * E ≤ D1u * Eu := mul_le_mul hD1' hE hE0 hD1u0
      have a2 : (W + u) * K ≤ (W + Uu) * Ku := mul_le_mul (by linarith) hK' hK0 (by linarith)
      linarith
    have hX0 : 0 ≤ D1 * E + 2 * (W + u) * K := by positivity
    have hB := hB0 (if r.Q = 1 then √8 else 8) rfl
    have hBnn : 0 ≤ (if r.Q = 1 then √8 else (8 : ℝ)) := by split_ifs <;> positivity
    have t1 : (if r.Q = 1 then √8 else (8 : ℝ)) * (D1 * E + 2 * (W + u) * K) / √1000000000 ≤
        vR (B0P r.Q) * (1 / (rM : ℝ)) * (D1u * Eu + 2 * (W + Uu) * Ku) := by
      rw [show (if r.Q = 1 then √8 else (8 : ℝ)) * (D1 * E + 2 * (W + u) * K) / √1000000000 =
          (if r.Q = 1 then √8 else (8 : ℝ)) * (1 / √1000000000) * (D1 * E + 2 * (W + u) * K) by ring]
      apply mul_le_mul (mul_le_mul hB hrM (by positivity) (vR_nonneg _)) hX hX0
      exact mul_nonneg (vR_nonneg _) (by unfold rM; positivity)
    -- second term
    have t2 : √(1000000000 / (r.Q : ℝ)) * (W + u) * E / fm ≤ (r.sQ : ℝ) * (W + Uu) * Eu * (1 / fm) := by
      rw [div_eq_mul_one_div]
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      apply mul_le_mul (mul_le_mul hsQ (by linarith) (by positivity) (Nat.cast_nonneg _)) hE hE0
      exact mul_nonneg (Nat.cast_nonneg _) (by linarith)
    have hp4 : ((r.pn : ℝ) / (4 * r.pd)) = (r.pn : ℝ) / r.pd / 4 := by field_simp
    rw [hp4] at hl
    rw [lt_sub_iff_add_lt]
    exact lt_of_le_of_lt (add_le_add (add_le_add t1 t2) le_rfl) (lt_of_eq_of_lt (by ring) hl)

/-- the eight tests of TL §4 as `Prog62` -/
def progs62 : List F12S.R9.Prog62 := progs62c.map (fun e => decode62 e.1)

end F12S.R9.P62
