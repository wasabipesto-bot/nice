import R6Check69SoundH

/-!
# Round 6, leg 10 (builder D): soundness of the row checker, part I: N5 (`Row.budget`)

From `n5OK`, the cost sums (part H), and three facts taken as hypotheses here: the tail conjunct (builder B),
`Σ_{D ∈ boxDirs} Bd D = 2·Σ B / D` and the prime-power bill (stated in `NOTES-D.md`).
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

theorem massU_pos (t : Tab69) (hhn : 0 < t.hn) : 0 < (massU t).2 :=
  qadd_pos (by norm_num [D]) (qmul_pos ipi2_pos (by simp only [eM]; positivity))

theorem axU_pos (sq : List ℕ) (t : Tab69) (r : Row69) (s : ℕ) (hhn : 0 < t.hn) : 0 < (axU sq t r s).2 := by
  unfold axU; rw [forceN_eq]
  exact qadd_pos (by simp only [eP]; norm_num [D])
    (qmul_pos (qmul_pos ipi2_pos (by simp only [eM]; positivity)) (by norm_num [D]))

theorem jointU_pos (pp : List (ℕ × ℕ × ℕ)) (r : Row69) : 0 < (jointU pp r).2 := by
  unfold jointU
  exact qadd_pos (qadd_pos (by norm_num [D]) (by simp only [eM]; norm_num [D])) (by simp only [eM]; norm_num [D])

theorem qvR_add {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) :
    ((qv (qadd a b) : ℚ) : ℝ) = ((qv a : ℚ) : ℝ) + ((qv b : ℚ) : ℝ) := by rw [qv_add ha hb]; push_cast; ring
theorem qvR_mul (a b : NQ) : ((qv (qmul a b) : ℚ) : ℝ) = ((qv a : ℚ) : ℝ) * ((qv b : ℚ) : ℝ) := by
  rw [qv_mul]; push_cast; ring
theorem qvR_sub {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) :
    ((qv (qsub a b) : ℚ) : ℝ) = max 0 (((qv a : ℚ) : ℝ) - ((qv b : ℚ) : ℝ)) := by
  rw [qv_sub ha hb]; push_cast; rfl
theorem qvR_pair (a b : ℕ) : ((qv (a, b) : ℚ) : ℝ) = (a : ℝ) / b := by unfold qv; push_cast; rfl

theorem qv_nonnegR (a : NQ) : 0 ≤ ((qv a : ℚ) : ℝ) := by have := qv_nonneg a; exact_mod_cast this

/-- N5 -/
theorem budget_sound (pp : List (ℕ × ℕ × ℕ)) (sq : List ℕ) (hsq : sqOK sq = true) (tx ty : Tab69) (r : Row69)
    (fx : TabFacts tx) (fy : TabFacts ty) (hm : tabsMatch tx ty r = true) (h12 : N12 pp r)
    (h5 : n5OK sq pp tx ty r = true)
    (htail : ∀ {Z : ℕ} {R : ℤ}, (decode pp r).Z₀ ≤ Z → IsCoprime R (Z : ℤ) →
      outEx (decode pp r).P ((decode pp r).Z₀ : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ))
    (hB : ∑ D ∈ boxDirs I₀, ((Row.Bd (decode pp r) D : ℚ) : ℝ) = 2 * ((sumB r.dirs : ℕ) : ℝ) / ((D : ℕ) : ℝ))
    (hbill : ∑ q ∈ (Finset.Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
        max 0 (((Row.Hq (decode pp r) q : ℚ) : ℝ) - ((decode pp r).θ : ℝ)) * Real.logb 2 (q.minFac : ℝ) ≤
      ((billAux r.th r.H pp : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256)) :
    (decode pp r).budget := by
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := h12.pos
  have hm' := hm
  unfold tabsMatch at hm'
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm'
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm'
  have Dp := Dr_pos
  refine ⟨((r.tailUb : ℚ) / Dq), rfl, fun hZ hR => htail hZ hR, ?_⟩
  unfold n5OK at h5
  simp only [forceN_eq, forceQ_eq, Bool.and_eq_true] at h5
  obtain ⟨-, h5⟩ := h5
  -- the pieces and their positivity
  have pw : 0 < (wq r).2 := hwd
  have pp' : 0 < (pq r).2 := hpd
  have pUx := massU_pos tx (by rw [hxh]; exact hhn)
  have pVy := massU_pos ty (by rw [hyh]; exact hcn)
  have pax := axU_pos sq tx r (sD r) (by rw [hxh]; exact hhn)
  have pay := axU_pos sq ty r (sD r) (by rw [hyh]; exact hcn)
  have pjt := jointU_pos pp r
  have pD : 0 < (r.S, D).2 := by norm_num [D]
  have pwp : 0 < (qmul (wq r) (pq r)).2 := qmul_pos pw pp'
  have pprod : 0 < (qmul (qadd (wq r) (massU tx)) (qadd (pq r) (massU ty))).2 :=
    qmul_pos (qadd_pos pw pUx) (qadd_pos pp' pVy)
  have pbase : 0 < (qmul (r.S, D) (qsub (qmul (qadd (wq r) (massU tx)) (qadd (pq r) (massU ty)))
      (qmul (wq r) (pq r)))).2 := qmul_pos pD (qsub_pos pprod pwp)
  have paxis : 0 < (qadd (qmul (pq r) (axU sq tx r (sD r))) (qmul (wq r) (axU sq ty r (sD r)))).2 :=
    qadd_pos (qmul_pos pp' pax) (qmul_pos pw pay)
  have ptm : 0 < (Nat.add r.tailUb r.mu, D).2 := by norm_num [D]
  have hle := (qle_iff (qadd_pos (qadd_pos (qadd_pos pbase paxis) pjt) ptm) pwp).1 h5
  have hleR : ((qv (qadd (qadd (qadd (qmul (r.S, D) (qsub (qmul (qadd (wq r) (massU tx)) (qadd (pq r) (massU ty)))
      (qmul (wq r) (pq r)))) (qadd (qmul (pq r) (axU sq tx r (sD r))) (qmul (wq r) (axU sq ty r (sD r)))))
      (jointU pp r)) (Nat.add r.tailUb r.mu, D)) : ℚ) : ℝ) ≤ ((qv (qmul (wq r) (pq r)) : ℚ) : ℝ) := by
    exact_mod_cast hle
  rw [qvR_add (qadd_pos (qadd_pos pbase paxis) pjt) ptm, qvR_add (qadd_pos pbase paxis) pjt,
    qvR_add pbase paxis, qvR_mul, qvR_sub pprod pwp, qvR_mul, qvR_add pw pUx, qvR_add pp' pVy, qvR_mul,
    qvR_add (qmul_pos pp' pax) (qmul_pos pw pay), qvR_mul, qvR_mul, qvR_pair, qvR_pair] at hleR
  -- the real values
  -- costs
  have hUx := massU_ge tx fx (by rw [hxh]; exact hhn) (by rw [hxhd]; exact hhd)
  have hVy := massU_ge ty fy (by rw [hyh]; exact hcn) (by rw [hyhd]; exact hcd)
  have hZ0 : (0 : ℝ) < (Z0N r : ℝ) := by exact_mod_cast (show 0 < Z0N r by have := h12.Z0big; omega)
  have hax := axU_ge sq hsq tx fx (by rw [hxh]; exact hhn) (by rw [hxhd]; exact hhd) r _ hZ0 h12.iZ (sD r)
  have hay := axU_ge sq hsq ty fy (by rw [hyh]; exact hcn) (by rw [hyhd]; exact hcd) r _ hZ0 h12.iZ (sD r)
  rw [hxw, hxwd, hxh, hxhd] at hUx hax
  rw [hyw, hywd, hyh, hyhd] at hVy hay
  have hsD : ((sD r : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 = (((decode pp r).S : ℚ) : ℝ) - (((decode pp r).b₀ : ℚ) : ℝ) := by
    rw [sD_eq r h12.b0S]
    show _ = ((((r.S : ℚ) / Dq : ℚ)) : ℝ) - ((((r.b0 : ℚ) / Dq : ℚ)) : ℝ)
    push_cast; ring
  rw [hsD] at hax hay
  have hZd : ((decode pp r).Z₀ : ℝ) = (Z0N r : ℝ) := by rw [← Z0N_eq]
  -- the joint
  have hjt : ∑ D ∈ boxDirs I₀, ((Row.Bd (decode pp r) D : ℚ) : ℝ) +
      (((decode pp r).θ : ℚ) : ℝ) * Real.logb 2 ((decode pp r).Z₀ : ℝ) +
      ∑ q ∈ (Finset.Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
        max 0 (((Row.Hq (decode pp r) q : ℚ) : ℝ) - ((decode pp r).θ : ℝ)) * Real.logb 2 (q.minFac : ℝ) ≤
      ((qv (jointU pp r) : ℚ) : ℝ) := by
    unfold jointU
    rw [qvR_add (qadd_pos (by norm_num [D]) (by simp only [eM]; norm_num [D])) (by simp only [eM]; norm_num [D]),
      qvR_add (by norm_num [D]) (by simp only [eM]; norm_num [D]), qvR_pair, qvR_pair, qvR_pair, hB, hZd]
    have hth : (((decode pp r).θ : ℚ) : ℝ) = (r.th : ℝ) / (D : ℕ) := cast_qD r.th
    rw [hth]
    have hl := h12.lZ
    have h1 : (r.th : ℝ) / (D : ℕ) * Real.logb 2 (Z0N r : ℝ) ≤ (r.th : ℝ) / (D : ℕ) * ((r.lZ : ℝ) / 256) :=
      mul_le_mul_of_nonneg_left hl (by positivity)
    simp only [eM]; push_cast
    have e1 : (r.th : ℝ) / (D : ℕ) * ((r.lZ : ℝ) / 256) = (r.th : ℝ) * r.lZ / ((D : ℕ) * 256) := by field_simp
    have e2 : 2 * ((sumB r.dirs : ℕ) : ℝ) / ((D : ℕ) : ℝ) = (2 * (sumB r.dirs : ℝ)) / (D : ℕ) := by ring
    rw [hth] at hbill
    linarith
  -- assemble
  have hcost : (decode pp r).costs ≤
      ((r.S : ℝ) / (D : ℕ)) * max 0 (((((decode pp r).P.w : ℚ) : ℝ) + ((qv (massU tx) : ℚ) : ℝ)) *
          ((((decode pp r).P.p : ℚ) : ℝ) + ((qv (massU ty) : ℚ) : ℝ)) -
          (((decode pp r).P.w : ℚ) : ℝ) * (((decode pp r).P.p : ℚ) : ℝ)) +
        ((((decode pp r).P.p : ℚ) : ℝ) * ((qv (axU sq tx r (sD r)) : ℚ) : ℝ) +
          (((decode pp r).P.w : ℚ) : ℝ) * ((qv (axU sq ty r (sD r)) : ℚ) : ℝ)) +
        ((qv (jointU pp r) : ℚ) : ℝ) := by
    unfold Row.costs
    simp only
    have hw0 : (0 : ℝ) ≤ (((decode pp r).P.w : ℚ) : ℝ) := by simp only [decode, decP]; push_cast; positivity
    have hp0 : (0 : ℝ) ≤ (((decode pp r).P.p : ℚ) : ℝ) := by simp only [decode, decP]; push_cast; positivity
    have hS : (((decode pp r).S : ℚ) : ℝ) = (r.S : ℝ) / (D : ℕ) := cast_qD r.S
    have hPw : (((decode pp r).P.w : ℚ) : ℝ) = (r.wn : ℝ) / r.wd := cast_q _ _
    have hPh : (((decode pp r).P.h : ℚ) : ℝ) = (r.hn : ℝ) / r.hd := cast_q _ _
    have hPp : (((decode pp r).P.p : ℚ) : ℝ) = (r.pn : ℝ) / r.pd := cast_q _ _
    have hPc : (((decode pp r).P.c : ℚ) : ℝ) = (r.cn : ℝ) / r.cd := cast_q _ _
    rw [hZd] at *
    rw [hS]
    rw [hS] at hax hay
    have hUx0 : 0 ≤ 2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef (((decode pp r).P.w : ℚ) : ℝ) (((decode pp r).P.h : ℚ) : ℝ) ((j : ℕ) : ℤ)| +
        2 / (π ^ 2 * (((decode pp r).P.h : ℚ) : ℝ) * ((4096 : ℕ) : ℝ)) := by
      rw [hPh]; have : (0 : ℝ) < (r.hn : ℝ) / r.hd := by
        have : (0 : ℝ) < r.hn := by exact_mod_cast hhn
        have : (0 : ℝ) < r.hd := by exact_mod_cast hhd
        positivity
      positivity
    have hVy0 : 0 ≤ 2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef (((decode pp r).P.p : ℚ) : ℝ) (((decode pp r).P.c : ℚ) : ℝ) ((j : ℕ) : ℤ)| +
        2 / (π ^ 2 * (((decode pp r).P.c : ℚ) : ℝ) * ((4096 : ℕ) : ℝ)) := by
      rw [hPc]; have : (0 : ℝ) < (r.cn : ℝ) / r.cd := by
        have : (0 : ℝ) < r.cn := by exact_mod_cast hcn
        have : (0 : ℝ) < r.cd := by exact_mod_cast hcd
        positivity
      positivity
    rw [hPw, hPh] at hUx0 ⊢; rw [hPp, hPc] at hVy0 ⊢
    rw [hPw] at hw0; rw [hPp] at hp0
    have hbase : (r.S : ℝ) / (D : ℕ) * (((r.wn : ℝ) / r.wd + (2 * ∑ j ∈ Icc (1 : ℕ) 4096,
          |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) ((j : ℕ) : ℤ)| + 2 / (π ^ 2 * ((r.hn : ℝ) / r.hd) * ((4096 : ℕ) : ℝ)))) *
          ((r.pn : ℝ) / r.pd + (2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((r.pn : ℝ) / r.pd) ((r.cn : ℝ) / r.cd) ((j : ℕ) : ℤ)| +
            2 / (π ^ 2 * ((r.cn : ℝ) / r.cd) * ((4096 : ℕ) : ℝ)))) - (r.wn : ℝ) / r.wd * ((r.pn : ℝ) / r.pd)) ≤
        (r.S : ℝ) / (D : ℕ) * max 0 (((r.wn : ℝ) / r.wd + ((qv (massU tx) : ℚ) : ℝ)) *
          ((r.pn : ℝ) / r.pd + ((qv (massU ty) : ℚ) : ℝ)) - (r.wn : ℝ) / r.wd * ((r.pn : ℝ) / r.pd)) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      refine le_trans ?_ (le_max_right _ _)
      have := mul_le_mul (add_le_add_left hUx ((r.wn : ℝ) / r.wd)) (add_le_add_left hVy ((r.pn : ℝ) / r.pd))
        (by linarith) (by linarith [qv_nonnegR (massU tx)])
      linarith
    have haxis : (r.pn : ℝ) / r.pd * (2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) ((j : ℕ) : ℤ)| *
            max 0 (Real.sqrt ((j : ℝ) / (Z0N r : ℝ)) - ((r.S : ℝ) / (D : ℕ) - (((decode pp r).b₀ : ℚ) : ℝ))) +
          4 / (π ^ 2 * ((r.hn : ℝ) / r.hd) * Real.sqrt ((4096 : ℕ) : ℝ)) / Real.sqrt (Z0N r : ℝ)) +
        (r.wn : ℝ) / r.wd * (2 * ∑ j ∈ Icc (1 : ℕ) 4096, |coef ((r.pn : ℝ) / r.pd) ((r.cn : ℝ) / r.cd) ((j : ℕ) : ℤ)| *
            max 0 (Real.sqrt ((j : ℝ) / (Z0N r : ℝ)) - ((r.S : ℝ) / (D : ℕ) - (((decode pp r).b₀ : ℚ) : ℝ))) +
          4 / (π ^ 2 * ((r.cn : ℝ) / r.cd) * Real.sqrt ((4096 : ℕ) : ℝ)) / Real.sqrt (Z0N r : ℝ)) ≤
        (r.pn : ℝ) / r.pd * ((qv (axU sq tx r (sD r)) : ℚ) : ℝ) + (r.wn : ℝ) / r.wd * ((qv (axU sq ty r (sD r)) : ℚ) : ℝ) := by
      gcongr
    linarith [hbase, haxis, hjt]
  have hPw' : (((decode pp r).P.w : ℚ) : ℝ) = (r.wn : ℝ) / r.wd := cast_q _ _
  have hPp' : (((decode pp r).P.p : ℚ) : ℝ) = (r.pn : ℝ) / r.pd := cast_q _ _
  have hmu : (((decode pp r).mu : ℚ) : ℝ) = (r.mu : ℝ) / (D : ℕ) := cast_qD r.mu
  rw [cast_qD, hmu, hPw', hPp']
  rw [hPw', hPp'] at hcost
  have e3 : (((Nat.add r.tailUb r.mu : ℕ)) : ℝ) / (D : ℕ) = (r.tailUb : ℝ) / (D : ℕ) + (r.mu : ℝ) / (D : ℕ) := by
    simp only [eA]; push_cast; ring
  simp only [wq, pq, qvR_pair] at hleR
  rw [e3] at hleR
  linarith

end F12S.R6.C69
