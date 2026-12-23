import R8SCheckSoundB

/-!
# Round 8, leg S6: soundness of `check55`, part C (builder F): the decoded row, the root certificates, and
`rowErr_of_check : check55 sq tx ty r = true → (decode55 r).OK` (with the shared checks `sq55OK sq`, `tab55OK tx`,
`tab55OK ty`)

The rank tail `U·u·v + (V − U)·u·K` (`K = b₂ + 2b₀`) is bounded at the upper values with `U ≤ min(Vc, Wc)/D`; this
is sound because the checker verifies `K_up ≤ v_up` (so the coefficient of `U` is nonnegative).
-/

set_option linter.unusedVariables false

namespace F12S.R8.S.C55

open Real Finset F12S.R6.Enc

/-- the row of `R8SDefs` a checked row stands for -/
def decode55 (r : Row55c) : F12S.R8.S.Row55 where
  tag := r.tag
  Qp := r.Q
  f := (r.fn : ℚ) / r.fd
  w := (r.wn : ℚ) / r.wd
  h := (r.hn : ℚ) / r.hd
  p := (r.pn : ℚ) / r.pd
  c := (r.cn : ℚ) / r.cd
  lhs := (r.ln : ℚ) / r.ld

theorem castq (a b : ℕ) : (((a : ℚ) / b : ℚ) : ℝ) = (a : ℝ) / b := by push_cast; rfl

theorem M_eq : ((M : ℕ) : ℝ) = M55 := by unfold M M55; norm_num

/-! ## Root certificates -/

theorem rootHi (k : ℕ) (hk : 0 < k) (p q R : ℕ) (hq : 0 < q)
    (h : Nat.ble (Nat.mul p (Nat.pow D k)) (Nat.mul (Nat.pow R k) q) = true) :
    ((p : ℝ) / q) ^ ((1 : ℝ) / k) ≤ (R : ℝ) / (D : ℕ) := by
  have := rootHiOK_sound k p q R hk hq h
  rwa [one_div]

/-- the certificates give the four roots of `Err` (`d = d₋ = 7`) -/
structure Roots (r : Row55c) : Prop where
  A : ((7 : ℕ) * ((r.Q : ℕ) : ℝ) ^ 2 / M55) ^ ((1 : ℝ) / 4) ≤ vR (r.Ac, D)
  V : (((7 : ℕ) * ((r.Q : ℕ) : ℝ) ^ 2 / M55) ^ 2 * 80 ^ 3 / 4) ^ ((1 : ℝ) / 6) ≤ vR (r.Vc, D)
  W : (((7 : ℕ) * ((r.Q : ℕ) : ℝ) ^ 2 / M55) ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8) ≤ vR (r.Wc, D)
  s : √(M55 / ((7 : ℕ) : ℝ)) ≤ vR (r.sc, D)

theorem roots_sound (r : Row55c) (h : certOK r = true) : Roots r := by
  unfold certOK at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨hA, hV⟩, hW, hs⟩ := h
  have hM : (0 : ℝ) < M55 := by unfold M55; norm_num
  have Mp : 0 < M := by unfold M; norm_num
  refine ⟨?_, ?_, ?_, ?_⟩
  · have := rootHi 4 (by norm_num) _ _ _ Mp hA
    convert this using 2
    simp only [eM]; push_cast; rw [M_eq]; ring
    rfl
  · have := rootHi 6 (by norm_num) _ _ _ (by simp only [eM]; positivity) hV
    convert this using 2
    simp only [eM, eP]; push_cast; rw [M_eq]; field_simp; ring
    rfl
  · have := rootHi 8 (by norm_num) _ _ _ (by simp only [eM]; positivity) hW
    convert this using 2
    simp only [eM, eP]; push_cast; rw [M_eq]; field_simp; ring
    rfl
  · rw [Nat.ble_eq, eM, eM, eM, eM] at hs
    have Dp := Dr_pos
    unfold vR; dsimp only
    rw [le_div_iff₀ Dp, ← Real.sqrt_sq Dp.le, ← Real.sqrt_mul (by positivity)]
    rw [Real.sqrt_le_left (by positivity)]
    have k : ((M * (D * D) : ℕ) : ℝ) ≤ ((r.sc * r.sc * 7 : ℕ) : ℝ) := by exact_mod_cast hs
    push_cast at k; rw [M_eq] at k
    rw [div_mul_eq_mul_div, div_le_iff₀ (by norm_num)]
    push_cast
    nlinarith [k]

/-! ## Values of the leaves -/

theorem vR_one (n : ℕ) : vR (n, 1) = n := by unfold vR; simp

theorem vR_omp (pn pd : ℕ) (hpd : 0 < pd) (h : pn ≤ pd) : vR (Nat.sub pd pn, pd) = 1 - (pn : ℝ) / pd := by
  unfold vR; dsimp only; rw [eS, Nat.cast_sub h]
  have : (0 : ℝ) < pd := by exact_mod_cast hpd
  field_simp

theorem vR_fM (fn fd : ℕ) (hfd : 0 < fd) (h : fd < fn * M) :
    vR (fd, Nat.sub (Nat.mul fn M) fd) = 1 / ((fn : ℝ) / fd * M55 - 1) := by
  unfold vR; dsimp only; rw [eS, eM, Nat.cast_sub h.le]
  have : (0 : ℝ) < fd := by exact_mod_cast hfd
  have h' : (fd : ℝ) < fn * M := by exact_mod_cast h
  push_cast; rw [M_eq] at h' ⊢
  rw [div_mul_eq_mul_div, div_sub_one this.ne']
  rw [one_div_div]

theorem vR_min (a b : ℕ) : vR (Nat.min a b, D) = min (vR (a, D)) (vR (b, D)) := by
  unfold vR; dsimp only
  rw [show Nat.min a b = min a b from rfl, Nat.cast_min, min_div_div_right Dr_pos.le]

theorem vR_subD (a b : ℕ) (h : b ≤ a) : vR (Nat.sub a b, D) = vR (a, D) - vR (b, D) := by
  unfold vR; dsimp only; rw [eS, Nat.cast_sub h, sub_div]

/-- positivity of the denominators built by `qa`, `qm` -/
syntax "qpos" : tactic
macro_rules
  | `(tactic| qpos) => `(tactic| first
      | (dsimp only [ipi2]; (try simp only [eM, eS]); positivity)
      | (apply qa_pos <;> qpos)
      | (apply qm_pos <;> qpos)
      | assumption)

/-! ## The row -/

set_option maxHeartbeats 1000000 in
theorem rowErr_of_check (sq : List ℕ) (tx ty : Tab55) (r : Row55c) (hsq : sq55OK sq = true)
    (htx : tab55OK tx = true) (hty : tab55OK ty = true) (h : check55 sq tx ty r = true) :
    (decode55 r).OK := by
  unfold check55 at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨hside, hm⟩, hcert, hlen⟩, hz, herr⟩ := h
  have fx := tab_sound tx htx
  have fy := tab_sound ty hty
  have fs := sq_sound sq hsq
  have rt := roots_sound r hcert
  rw [Nat.beq_eq, lenL_eq] at hlen
  -- the side conditions
  unfold sideOK at hside
  simp only [Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq, eM, eA] at hside
  obtain ⟨⟨⟨hwd, hhd⟩, hpd, hcd, hfd, hld⟩, ⟨hhn, hhw⟩, ⟨hcn, hcp⟩, hwh, hpc, hfn, hfM⟩ := hside
  have hm' := hm
  unfold tabsMatch at hm'
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm'
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm'
  have hpp : r.pn ≤ r.pd := by
    have : r.pn * r.cd < r.pd * r.cd := by nlinarith
    exact (Nat.lt_of_mul_lt_mul_right this).le
  have hpdR : (0 : ℝ) < r.pd := by exact_mod_cast hpd
  have hwdR : (0 : ℝ) < r.wd := by exact_mod_cast hwd
  have hfdR : (0 : ℝ) < r.fd := by exact_mod_cast hfd
  have hfdM : r.fd < r.fn * M := by omega
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · show (0 : ℚ) < (r.hn : ℚ) / r.hd; positivity
  · show (r.hn : ℚ) / r.hd ≤ (r.wn : ℚ) / r.wd
    rw [div_le_div_iff₀ (by exact_mod_cast hhd) (by exact_mod_cast hwd)]; exact_mod_cast hhw
  · show (0 : ℚ) < (r.cn : ℚ) / r.cd; positivity
  · show (r.cn : ℚ) / r.cd ≤ (r.pn : ℚ) / r.pd
    rw [div_le_div_iff₀ (by exact_mod_cast hcd) (by exact_mod_cast hpd)]; exact_mod_cast hcp
  · show (r.wn : ℚ) / r.wd + (r.hn : ℚ) / r.hd < 1
    rw [div_add_div _ _ (by positivity) (by positivity), div_lt_one (by positivity)]
    have : r.wn * r.hd + r.wd * r.hn < r.wd * r.hd := by rw [Nat.mul_comm r.wd r.hn]; exact hwh
    exact_mod_cast this
  · show (r.pn : ℚ) / r.pd + (r.cn : ℚ) / r.cd < 1
    rw [div_add_div _ _ (by positivity) (by positivity), div_lt_one (by positivity)]
    have : r.pn * r.cd + r.pd * r.cn < r.pd * r.cd := by rw [Nat.mul_comm r.pd r.cn]; exact hpc
    exact_mod_cast this
  · show (0 : ℚ) < (r.fn : ℚ) / r.fd; positivity
  · show (2 : ℚ) < (r.fn : ℚ) / r.fd * 9000000000000
    rw [div_mul_eq_mul_div, lt_div_iff₀ (by exact_mod_cast hfd)]
    have : ((2 * r.fd : ℕ) : ℚ) < ((r.fn * M : ℕ) : ℚ) := by exact_mod_cast hfM
    push_cast at this; unfold M at this; push_cast at this; linarith
  -- the error bound
  intro u u1 v v1 C b0 b1 hu0 hu10 hv0 hv10 hC0 hb00 hb10 hu hu1 hv hv1 hC hb0 hb1
  -- the parameters as table parameters
  have ew : (((decode55 r).w : ℚ) : ℝ) = (tx.an : ℝ) / tx.ad := by
    show (((r.wn : ℚ) / r.wd : ℚ) : ℝ) = _; rw [castq, hxw, hxwd]
  have eh : (((decode55 r).h : ℚ) : ℝ) = (tx.hn : ℝ) / tx.hd := by
    show (((r.hn : ℚ) / r.hd : ℚ) : ℝ) = _; rw [castq, hxh, hxhd]
  have ep : (((decode55 r).p : ℚ) : ℝ) = (ty.an : ℝ) / ty.ad := by
    show (((r.pn : ℚ) / r.pd : ℚ) : ℝ) = _; rw [castq, hyw, hywd]
  have ec : (((decode55 r).c : ℚ) : ℝ) = (ty.hn : ℝ) / ty.hd := by
    show (((r.cn : ℚ) / r.cd : ℚ) : ℝ) = _; rw [castq, hyh, hyhd]
  have ef : (((decode55 r).f : ℚ) : ℝ) = (r.fn : ℝ) / r.fd := castq _ _
  have el : (((decode55 r).lhs : ℚ) : ℝ) = vR (r.ln, r.ld) := by
    show (((r.ln : ℚ) / r.ld : ℚ) : ℝ) = _; rw [castq]; rfl
  have eQ : (((decode55 r).Qp : ℕ) : ℝ) = (r.Q : ℝ) := rfl
  rw [ew, eh] at hu hu1
  rw [ep, ec] at hv hv1 hb0 hb1
  rw [ew, eh, ep, ec] at hC
  rw [ew, ep, ec, ef, el]
  unfold Err
  dsimp only
  rw [eQ]
  -- upper values of the series
  have uB := (hu.trans (uU_le tx fx))
  have u1B := (hu1.trans (u1U_le sq fs tx fx))
  have vB := (hv.trans (uU_le ty fy))
  have v1B := (hv1.trans (u1U_le sq fs ty fy))
  have CB := hC.trans (CU_le sq tx ty fx fy r hm (by rw [hlen]) hz hpd hpp)
  have b0B' := hb0.trans (b0U_le ty fy)
  have b1B' := hb1.trans (b1U_le sq fs ty fy)
  have b2B' := b2_le ty fy
  -- the checker's final inequality
  unfold errOK at herr
  simp only [fQ_eq, fN_eq] at herr
  simp only [Bool.and_eq_true] at herr
  obtain ⟨hK, hlt⟩ := herr
  have D0 : 0 < D := by norm_num [D]
  have hpi : 0 < ipi2.2 := by unfold ipi2; simp only [eM]; norm_num [piLoN]
  have pu := normU_pos tx fx
  have pu1 := normU1_pos sq tx fx
  have pv := normU_pos ty fy
  have pv1 := normU1_pos sq ty fy
  have hxhn := fx.hn
  have hyhn := fy.hn
  have pC : 0 < (cB sq tx ty r).2 := by unfold cB; qpos
  have pb0 : 0 < (b0B ty).2 := by unfold b0B; qpos
  have pb1 : 0 < (b1B sq ty).2 := by unfold b1B; qpos
  have pb2 : 0 < (b2B ty).2 := D0
  have pfm : 0 < Nat.sub (Nat.mul r.fn M) r.fd := by rw [eS, eM]; omega
  have pDD : 0 < Nat.mul D D := by rw [eM]; positivity
  have p1 : 0 < (1 : ℕ) := one_pos
  have pK : 0 < (qa (b2B ty) (qm (2, 1) (b0B ty))).2 := by qpos
  have hK' := qle_sound pK pv hK
  have hlt' := qlt_sound (by qpos) hld hlt
  simp (disch := qpos) only [vR_qa, vR_qm] at hK' hlt'
  rw [vR_one] at hK' hlt'
  rw [vR_omp r.pn r.pd hpd hpp, vR_fM r.fn r.fd hfd hfdM, vR_min, vR_subD _ _ (Nat.min_le_left _ _), vR_min]
    at hlt'
  have rA := rt.A
  have rV := rt.V
  have rW := rt.W
  have rs := rt.s
  clear rt
  -- names
  set A := ((7 : ℕ) * ((r.Q : ℕ) : ℝ) ^ 2 / M55) ^ ((1 : ℝ) / 4) with hA
  set V := (((7 : ℕ) * ((r.Q : ℕ) : ℝ) ^ 2 / M55) ^ 2 * 80 ^ 3 / 4) ^ ((1 : ℝ) / 6) with hV
  set W := (((7 : ℕ) * ((r.Q : ℕ) : ℝ) ^ 2 / M55) ^ 3 * 80 ^ 6 / 27) ^ ((1 : ℝ) / 8) with hW
  set s := √(M55 / ((7 : ℕ) : ℝ)) with hs
  set Ab := vR (r.Ac, D)
  set Vb := vR (r.Vc, D)
  set Wb := vR (r.Wc, D)
  set sb := vR (r.sc, D)
  set w : ℝ := (tx.an : ℝ) / tx.ad with hwdef
  set p : ℝ := (ty.an : ℝ) / ty.ad with hpdef
  set c : ℝ := (ty.hn : ℝ) / ty.hd with hcdef
  set f : ℝ := (r.fn : ℝ) / r.fd
  set UB := vR (normU tx)
  set U1B := vR (normU1 sq tx)
  set VB := vR (normU ty)
  set V1B := vR (normU1 sq ty)
  set CBv := vR (cB sq tx ty r)
  set B0 := vR (b0B ty)
  set B1 := vR (b1B sq ty)
  set B2 := vR (b2B ty)
  have hwp : vR (r.wn, r.wd) = w := by rw [hwdef, hxw, hxwd]; rfl
  have hpp' : (r.pn : ℝ) / r.pd = p := by rw [hpdef, hyw, hywd]
  rw [hwp, hpp'] at hlt'
  simp only [Nat.cast_ofNat] at hlt' hK'
  clear hlt hK hz hm hcert htx hty hsq
  -- signs
  have hM55 : (0 : ℝ) < M55 := by unfold M55; norm_num
  have hA0 : 0 ≤ A := by rw [hA]; apply Real.rpow_nonneg; positivity
  have hV0 : 0 ≤ V := by rw [hV]; apply Real.rpow_nonneg; positivity
  have hW0 : 0 ≤ W := by rw [hW]; apply Real.rpow_nonneg; positivity
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hw0 : 0 ≤ w := by rw [hwdef]; positivity
  have hc0 : 0 ≤ c := by rw [hcdef]; positivity
  have hp1 : 0 ≤ 1 - p := by
    have : (ty.an : ℝ) / ty.ad ≤ 1 := by
      rw [hyw, hywd, div_le_one hpdR]; exact_mod_cast hpp
    linarith
  have hfM1 : 0 < f * M55 - 1 := by
    have h' : ((r.fd : ℕ) : ℝ) < (r.fn : ℝ) * M55 := by
      have := (Nat.cast_lt (α := ℝ)).2 hfdM; push_cast at this; rwa [M_eq] at this
    have : f * M55 - 1 = ((r.fn : ℝ) * M55 - r.fd) / r.fd := by simp only [f]; field_simp
    rw [this]; apply div_pos _ hfdR; linarith
  have hB2 : 0 ≤ b2 p c := by
    unfold b2
    exact le_trans (xc_nonneg p c hc0 (0 + 1)) (Finset.le_sup' (fun l => xc p c (l + 1)) (by simp))
  have hUV : min V W ≤ V := min_le_left _ _
  -- term 1
  have t1 : A ^ 2 * (u1 * (1 - p) + v1 * w) ≤ Ab * Ab * (U1B * (1 - p) + V1B * w) := by
    have hx : u1 * (1 - p) + v1 * w ≤ U1B * (1 - p) + V1B * w := by gcongr
    have hA2 : A ^ 2 ≤ Ab * Ab := by rw [pow_two]; exact mul_le_mul rA rA hA0 (le_trans hA0 rA)
    exact mul_le_mul hA2 hx (by have := mul_nonneg hu10 hp1; have := mul_nonneg hv10 hw0; linarith)
      (mul_self_nonneg _)
  -- term 2
  have t2 : s * ((w + u) * (1 - p + v)) / (f * M55 - 1) ≤
      sb * (w + UB) * (1 - p + VB) * (1 / (f * M55 - 1)) := by
    rw [div_eq_mul_one_div]
    have e1 : 0 ≤ w + u := by linarith
    have e3 : 0 ≤ 1 - p + v := by linarith
    have sb0 : 0 ≤ sb := le_trans hs0 rs
    have h1 : s * ((w + u) * (1 - p + v)) ≤ sb * (w + UB) * (1 - p + VB) := by
      calc s * ((w + u) * (1 - p + v)) ≤ sb * ((w + UB) * (1 - p + VB)) :=
            mul_le_mul rs (mul_le_mul (by linarith) (by linarith) e3 (by linarith)) (mul_nonneg e1 e3) sb0
        _ = sb * (w + UB) * (1 - p + VB) := by ring
    exact mul_le_mul_of_nonneg_right h1 (le_of_lt (one_div_pos.2 hfM1))
  -- term 3
  have t3 : 2 * A * (C + 2 * (b0 * u1 + b1 * u)) ≤ 2 * Ab * (CBv + 2 * (B0 * U1B + B1 * UB)) := by
    have hin : C + 2 * (b0 * u1 + b1 * u) ≤ CBv + 2 * (B0 * U1B + B1 * UB) := by
      have := mul_le_mul b0B' u1B hu10 (vR_nonneg _)
      have := mul_le_mul b1B' uB hu0 (vR_nonneg _)
      linarith
    exact mul_le_mul (by linarith [rA]) hin (by positivity) (by have := vR_nonneg (r.Ac, D); positivity)
  -- term 4: the rank tail
  have t4 : min V W * u * v + (V - min V W) * u * (b2 p c + 2 * b0) ≤
      min Vb Wb * UB * VB + (Vb - min Vb Wb) * UB * (B2 + 2 * B0) := by
    have hKB : b2 p c + 2 * b0 ≤ B2 + 2 * B0 := by linarith
    have hK0 : 0 ≤ B2 + 2 * B0 := by have := vR_nonneg (b2B ty); have := vR_nonneg (b0B ty); linarith
    have hvK : B2 + 2 * B0 ≤ VB := by linarith
    have hU : min V W ≤ min Vb Wb := min_le_min rV rW
    have hU0 : 0 ≤ min V W := le_min hV0 hW0
    have s1 : min V W * u * v + (V - min V W) * u * (b2 p c + 2 * b0) ≤
        u * (min V W * (VB - (B2 + 2 * B0)) + V * (B2 + 2 * B0)) := by
      have a1 : min V W * u * v ≤ min V W * u * VB := by
        apply mul_le_mul_of_nonneg_left vB; positivity
      have a2 : (V - min V W) * u * (b2 p c + 2 * b0) ≤ (V - min V W) * u * (B2 + 2 * B0) := by
        apply mul_le_mul_of_nonneg_left hKB; exact mul_nonneg (sub_nonneg.2 hUV) hu0
      have e : min V W * u * VB + (V - min V W) * u * (B2 + 2 * B0) =
          u * (min V W * (VB - (B2 + 2 * B0)) + V * (B2 + 2 * B0)) := by ring
      linarith only [a1, a2, e]
    have s2 : min V W * (VB - (B2 + 2 * B0)) + V * (B2 + 2 * B0) ≤
        min Vb Wb * (VB - (B2 + 2 * B0)) + Vb * (B2 + 2 * B0) := by
      have := mul_le_mul_of_nonneg_right hU (sub_nonneg.2 hvK)
      have := mul_le_mul_of_nonneg_right rV hK0
      linarith
    have s3 : u * (min Vb Wb * (VB - (B2 + 2 * B0)) + Vb * (B2 + 2 * B0)) ≤
        UB * (min Vb Wb * (VB - (B2 + 2 * B0)) + Vb * (B2 + 2 * B0)) := by
      apply mul_le_mul_of_nonneg_right uB
      exact add_nonneg (mul_nonneg (le_trans hU0 hU) (sub_nonneg.2 hvK)) (mul_nonneg (le_trans hV0 rV) hK0)
    have s4 := mul_le_mul_of_nonneg_left s2 hu0
    have e2 : UB * (min Vb Wb * (VB - (B2 + 2 * B0)) + Vb * (B2 + 2 * B0)) =
        min Vb Wb * UB * VB + (Vb - min Vb Wb) * UB * (B2 + 2 * B0) := by ring
    linarith only [s1, s3, s4, e2]
  linarith only [t1, t2, t3, t4, hlt']

end F12S.R8.S.C55
