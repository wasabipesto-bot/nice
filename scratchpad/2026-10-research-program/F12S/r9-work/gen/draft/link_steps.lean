theorem l6_tm_link : l6_tm = LayerI.tm := by
  funext X Q i; simp only [l6_tm, LayerI.tm, l6_cf_link]
theorem l6_sinU_link : l6_sinU = LayerI.sinU := by
  funext n q; simp only [l6_sinU, LayerI.sinU, l6_sinPos, LayerI.sinPos, l6_sinNeg, LayerI.sinNeg, l6_tm_link]; rfl
theorem l6_nsqrt_link : l6_nsqrt = LayerI.nsqrt := by
  funext n; simp only [l6_nsqrt, LayerI.nsqrt, l6_nsqrtGo_link]
theorem l6_sqrtLo_link : l6_sqrtLo = LayerI.sqrtLo := by
  funext n; simp only [l6_sqrtLo, LayerI.sqrtLo, l6_nsqrt_link]
theorem l6_sqrtUp_link : l6_sqrtUp = LayerI.sqrtUp := by
  funext n; simp only [l6_sqrtUp, LayerI.sqrtUp, l6_nsqrt_link]
theorem l6_hatQ_link : l6_hatQ = LayerI.hatQ := by
  funext p d; simp only [l6_hatQ, LayerI.hatQ, l6_sinU_link]; rfl
theorem l6_xQ_link : l6_xQ = LayerI.C62.xQ := by
  funext n; simp only [l6_xQ, LayerI.C62.xQ, l6_sinU_link]; rfl
theorem l6_wQ_link : l6_wQ = LayerI.C62.wQ := by
  funext k N; simp only [l6_wQ, LayerI.C62.wQ, l6_xQ_link]
theorem l6_qQ_link : l6_qQ = LayerI.C62.qQ := rfl
theorem l6_termN_link : l6_termN = LayerI.C62.termN := by
  funext L N r u k i; simp only [l6_termN, LayerI.C62.termN, l6_hatQ_link, l6_qQ_link, l6_sqrtLo_link, l6_wQ_link]; rfl
theorem l6_sumN_link : l6_sumN = LayerI.C62.sumN := by
  funext L N r u; simp only [l6_sumN, LayerI.C62.sumN, l6_sumTo_link, l6_termN_link]; rfl
theorem l6_check62_link (L N r u : Nat) : l6_check62 L N r u = LayerI.C62.check62 L N r u := by
  simp only [l6_check62, LayerI.C62.check62, l6_totalN, LayerI.C62.totalN, l6_CN, LayerI.C62.CN,
    l6_DN, LayerI.C62.DN, l6_TN, LayerI.C62.TN, l6_sumN_link,
    l6_uN, LayerI.C62.uN, l6_D1N, LayerI.C62.D1N, l6_KN, LayerI.C62.KN, l6_KsN, LayerI.C62.KsN,
    l6_sL, LayerI.C62.sL, l6_sU, LayerI.C62.sU, l6_sumTo_link, l6_xQ_link, l6_sqrtLo_link, l6_sqrtUp_link]
  rfl
