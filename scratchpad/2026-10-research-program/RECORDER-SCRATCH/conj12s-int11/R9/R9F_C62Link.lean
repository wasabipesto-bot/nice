import R9F_C62
import Row62

/-!
# Round 9, leg L6: the link of the Mathlib-free checker to layer I's proved soundness (`R9F_C62Link`, builder K)

`l6_check62` is definitionally layer I's `LayerI.C62.check62` (the copy in `R9F_C62` is verbatim); with
`l6_checkF_eq` an accepted case of the factored checker is a `Case62` by layer I's `case62_of_check`. No kernel
evaluation in this file.
-/

namespace F12S.R9


theorem l6_cf_link : l6_cf = LayerI.cf := by
  funext i
  match i with
  | 0 => rfl | 1 => rfl | 2 => rfl | 3 => rfl | 4 => rfl | 5 => rfl | 6 => rfl | 7 => rfl | _ + 8 => rfl

theorem l6_sumTo_link : l6_sumTo = LayerI.sumTo := by
  funext f n acc
  induction n generalizing acc with
  | zero => rfl
  | succ n ih => simp only [l6_sumTo, LayerI.sumTo, ih]

theorem l6_nsqrtGo_link : l6_nsqrtGo = LayerI.nsqrtGo := by
  funext n f x
  induction f generalizing x with
  | zero => rfl
  | succ f ih => simp only [l6_nsqrtGo, LayerI.nsqrtGo, ih]

/-! Each link below unfolds the `l6_` side only, rewrites its constituents by the links before it, and closes by
one unfolding of layer I's definition (`rfl`). -/

theorem l6_LN_link : l6_LN = LayerI.LN := rfl
theorem l6_HN_link : l6_HN = LayerI.HN := rfl
theorem l6_PD_link : l6_PD = LayerI.PD := rfl
theorem l6_F17_link : l6_F17 = LayerI.F17 := rfl
theorem l6_M_link : l6_M = LayerI.C62.M := rfl
theorem l6_S_link : l6_S = LayerI.C62.S := rfl
theorem l6_S4_link : l6_S4 = LayerI.C62.S4 := by unfold l6_S4; rw [l6_S_link]; rfl
theorem l6_cdiv_link : l6_cdiv = LayerI.cdiv := rfl
theorem l6_Rr_link : l6_Rr = LayerI.C62.Rr := rfl
theorem l6_excB_link : l6_excB = LayerI.C62.excB := rfl
theorem l6_absP_link : l6_absP = LayerI.C62.absP := rfl
theorem l6_absQ_link : l6_absQ = LayerI.C62.absQ := rfl

theorem l6_tm_link : l6_tm = LayerI.tm := by
  funext X Q i; unfold l6_tm; rw [l6_cf_link]; rfl
theorem l6_sinPos_link : l6_sinPos = LayerI.sinPos := by
  funext A Q; unfold l6_sinPos; rw [l6_tm_link]; rfl
theorem l6_sinNeg_link : l6_sinNeg = LayerI.sinNeg := by
  funext B Q; unfold l6_sinNeg; rw [l6_tm_link]; rfl
theorem l6_sinU_link : l6_sinU = LayerI.sinU := by
  funext n q; unfold l6_sinU
  rw [l6_sinPos_link, l6_sinNeg_link, l6_PD_link, l6_HN_link, l6_LN_link, l6_F17_link]; rfl
theorem l6_nsqrt_link : l6_nsqrt = LayerI.nsqrt := by
  funext n; unfold l6_nsqrt; rw [l6_nsqrtGo_link]; rfl
theorem l6_sqrtLo_link : l6_sqrtLo = LayerI.sqrtLo := by
  funext n; unfold l6_sqrtLo; rw [l6_nsqrt_link]; rfl
theorem l6_sqrtUp_link : l6_sqrtUp = LayerI.sqrtUp := by
  funext n; unfold l6_sqrtUp; rw [l6_nsqrt_link]; rfl
theorem l6_hatQ_link : l6_hatQ = LayerI.hatQ := by
  funext p d; unfold l6_hatQ; rw [l6_sinU_link, l6_PD_link, l6_LN_link]; rfl
theorem l6_xQ_link : l6_xQ = LayerI.C62.xQ := by
  funext n; unfold l6_xQ; rw [l6_sinU_link, l6_PD_link, l6_LN_link]; rfl
theorem l6_wQ_link : l6_wQ = LayerI.C62.wQ := by
  funext k N; unfold l6_wQ; rw [l6_xQ_link]; rfl
theorem l6_qQ_link : l6_qQ = LayerI.C62.qQ := by
  funext L N r p d; unfold l6_qQ; rw [l6_excB_link, l6_M_link]; rfl
theorem l6_termN_link : l6_termN = LayerI.C62.termN := by
  funext L N r u k i; unfold l6_termN
  rw [l6_Rr_link, l6_absP_link, l6_absQ_link, l6_hatQ_link, l6_qQ_link, l6_sqrtLo_link, l6_S_link, l6_wQ_link,
    l6_cdiv_link, l6_M_link, l6_S4_link]; rfl
theorem l6_sumN_link : l6_sumN = LayerI.C62.sumN := by
  funext L N r u; unfold l6_sumN; rw [l6_sumTo_link, l6_termN_link, l6_Rr_link]; rfl
theorem l6_uN_link : l6_uN = LayerI.C62.uN := by
  unfold l6_uN; rw [l6_sumTo_link, l6_cdiv_link, l6_xQ_link, l6_S4_link, l6_PD_link, l6_LN_link]; rfl
theorem l6_D1N_link : l6_D1N = LayerI.C62.D1N := by
  unfold l6_D1N
  rw [l6_sumTo_link, l6_cdiv_link, l6_xQ_link, l6_sqrtUp_link, l6_S_link, l6_S4_link, l6_PD_link, l6_LN_link]; rfl
theorem l6_KsN_link : l6_KsN = LayerI.C62.KsN := by
  unfold l6_KsN; rw [l6_sumTo_link, l6_cdiv_link, l6_sqrtLo_link, l6_S_link, l6_S4_link]; rfl
theorem l6_KN_link : l6_KN = LayerI.C62.KN := by
  unfold l6_KN; rw [l6_cdiv_link, l6_KsN_link, l6_PD_link, l6_M_link, l6_S4_link, l6_LN_link]; rfl
theorem l6_sL_link : l6_sL = LayerI.C62.sL := by
  unfold l6_sL; rw [l6_sqrtLo_link, l6_M_link, l6_S_link]; rfl
theorem l6_sU_link : l6_sU = LayerI.C62.sU := by
  unfold l6_sU; rw [l6_sqrtUp_link, l6_M_link, l6_S_link]; rfl
theorem l6_CN_link : l6_CN = LayerI.C62.CN := by
  unfold l6_CN
  rw [l6_cdiv_link, l6_KN_link, l6_D1N_link, l6_uN_link, l6_sL_link, l6_sU_link, l6_M_link, l6_S_link,
    l6_S4_link]; rfl
theorem l6_DN_link : l6_DN = LayerI.C62.DN := by
  funext L N r; unfold l6_DN
  rw [l6_cdiv_link, l6_KN_link, l6_D1N_link, l6_uN_link, l6_sL_link, l6_sqrtUp_link, l6_M_link, l6_S_link,
    l6_S4_link]; rfl
/-- both sides unfolded (`^` is core's `Nat.pow` here and Mathlib's `Monoid.npow` in layer I; a `rfl` against the
folded `TN` evaluates `PD ^ 4` and runs out of recursion depth); `rw` closes the goal itself -/
theorem l6_TN_link : l6_TN = LayerI.C62.TN := by
  funext L N; unfold l6_TN LayerI.C62.TN
  rw [l6_cdiv_link, l6_uN_link, l6_PD_link, l6_LN_link, l6_M_link, l6_S4_link, l6_Rr_link]
theorem l6_check62_link (L N r u : Nat) : l6_check62 L N r u = LayerI.C62.check62 L N r u := by
  unfold l6_check62 l6_totalN
  rw [l6_CN_link, l6_DN_link, l6_TN_link, l6_sumN_link, l6_M_link, l6_S4_link]; rfl

theorem l6_case_of_okF {c : Nat × Nat × Nat × Nat} (h : l6_okF c = true) :
    LayerI.C62.Case62 c.1 c.2.1 c.2.2.1 c.2.2.2 ∧ 1 ≤ c.1 ∧ 1 ≤ c.2.1 ∧ 1 ≤ c.2.2.1 := by
  unfold l6_okF at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  rw [l6_checkF_eq, l6_check62_link] at h4
  exact ⟨LayerI.C62.case62_of_check h4 h1 h2 h3, h1, h2, h3⟩

/-- `Ledger62.cases_ok` from one Boolean check of the whole list -/
theorem l6_cases_ok_of {cs : List (Nat × Nat × Nat × Nat)} (h : l6_allF cs = true) :
    ∀ c ∈ cs, LayerI.C62.Case62 c.1 c.2.1 c.2.2.1 c.2.2.2 ∧ 1 ≤ c.1 ∧ 1 ≤ c.2.1 ∧ 1 ≤ c.2.2.1 := by
  intro c hc
  unfold l6_allF at h
  exact l6_case_of_okF (List.all_eq_true.mp h c hc)

end F12S.R9
