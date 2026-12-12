import Conj5
import KNice5.Feasible

/-! Auditor's file (audit of conj5).  Run: `lake env lean audit/Audit.lean` in the audit checkout. -/

open Lean Elab Command

-- 1. the type of the final theorem
set_option pp.all false in
#check @Conj5.conj5_holds
example : Niceness.conj5 := Conj5.conj5_holds
#print Niceness.conj5
#print Niceness.KNice
#print Niceness.KFeasible
#print Niceness.word
#print Niceness.len
#print KNice5.cnt
#check @Conj5.theoremA
#check @Conj5.theoremC
#print Conj5.KK
#check @Conj5.KK_def
#print Conj5.RootOk

-- where each constant is declared
elab "#module_of " ids:ident* : command => do
  let env ← getEnv
  for id in ids do
    let n := id.getId
    match env.getModuleIdxFor? n with
    | some i => logInfo m!"{n} : declared in module {env.header.moduleNames[i.toNat]!}"
    | none => logInfo m!"{n} : declared in the current file"
#module_of Niceness.conj5 Niceness.KNice Niceness.KFeasible Niceness.word Niceness.len Niceness.dig
  Nat.digits Nat.ModEq List.count KNice5.cnt Conj5.conj5_holds Conj5.theoremA Conj5.theoremC Conj5.KK

-- every constant in the namespace `Niceness` and the module it comes from; flag any not from NicenessConjectures.*
elab "#niceness_consts" : command => do
  let env ← getEnv
  let mut out : Array String := #[]
  for (n, _) in env.constants.toList do
    if (`Niceness).isPrefixOf n then
      let m := match env.getModuleIdxFor? n with
        | some i => env.header.moduleNames[i.toNat]!
        | none => `current
      if !((`NicenessConjectures).isPrefixOf m) then
        out := out.push s!"{n} in {m}"
  logInfo m!"Niceness.* constants declared outside NicenessConjectures.*: {out.qsort (· < ·)}"
#niceness_consts

-- every axiom in the whole environment, with its module
elab "#all_axioms" : command => do
  let env ← getEnv
  let mut out : Array String := #[]
  for (n, ci) in env.constants.toList do
    if let .axiomInfo _ := ci then
      let m := match env.getModuleIdxFor? n with
        | some i => env.header.moduleNames[i.toNat]!
        | none => `current
      out := out.push s!"{n} ({m})"
  logInfo m!"{out.size} axioms in the environment: {out.qsort (· < ·)}"
#all_axioms

-- package modules: unsafe / partial / opaque declarations, and the union of axioms reached by walking bodies
-- (own walk, does NOT use the precomputed per-olean axiom table)
partial def walk (env : Environment) (c : Name) : StateM (NameSet × NameSet) Unit := do
  let (seen, axs) ← get
  if seen.contains c then return
  set (seen.insert c, axs)
  let go (e : Expr) : StateM (NameSet × NameSet) Unit := e.getUsedConstants.forM (walk env)
  match env.find? c with
  | some (.axiomInfo v) => modify (fun (s, a) => (s, a.insert c)); go v.type
  | some (.defnInfo v) => go v.type; go v.value
  | some (.thmInfo v) => go v.type; go v.value
  | some (.opaqueInfo v) => go v.type; go v.value
  | some (.ctorInfo v) => go v.type
  | some (.recInfo v) => go v.type
  | some (.inductInfo v) => go v.type; v.ctors.forM (walk env)
  | _ => pure ()

elab "#package_scan" : command => do
  let env := (← getEnv).setExporting false
  let isPkg (m : Name) : Bool :=
    (`Conj5).isPrefixOf m || (`KNice5).isPrefixOf m || (`NicenessConjectures).isPrefixOf m
  let mut roots : Array Name := #[]
  let mut flagged : Array String := #[]
  let mut nConj5 : Nat := 0
  for (n, ci) in env.constants.toList do
    let some i := env.getModuleIdxFor? n | continue
    let m := env.header.moduleNames[i.toNat]!
    if isPkg m then
      roots := roots.push n
      if (`Conj5).isPrefixOf m then nConj5 := nConj5 + 1
      match ci with
      | .defnInfo v => if v.safety != .safe then flagged := flagged.push s!"{v.safety == .unsafe}-unsafe/partial def {n} ({m})"
      | .opaqueInfo v => flagged := flagged.push s!"opaque {n} ({m}) unsafe={v.isUnsafe}"
      | .axiomInfo _ => flagged := flagged.push s!"AXIOM {n} ({m})"
      | _ => pure ()
      if (Lean.Compiler.getImplementedBy? env n).isSome then flagged := flagged.push s!"implemented_by {n}"
      if isExtern env n then flagged := flagged.push s!"extern {n}"
  let ((), (_, axs)) := (roots.forM (walk env)).run ({}, {})
  logInfo m!"package constants scanned: {roots.size} (of which in Conj5.*: {nConj5}); flagged: {flagged.qsort (· < ·)}"
  logInfo m!"union of axioms reached from every package constant (own walk): {axs.toList.toArray.qsort Name.lt}"
#package_scan

-- 3. axioms of the final theorems (also listed per module below)
#print axioms Conj5.conj5_holds
#print axioms Conj5.theoremA
#print axioms Conj5.theoremC

-- own walk for the final theorem alone
elab "#walk_axioms " id:ident : command => do
  let env := (← getEnv).setExporting false
  let ((), (_, axs)) := (walk env id.getId).run ({}, {})
  logInfo m!"own walk, {id.getId}: {axs.toList.toArray.qsort Name.lt}"
#walk_axioms Conj5.conj5_holds

-- 4. vacuity: feasible pairs exist for infinitely many k in every base b ≥ 4096,
-- and the theorem then yields k-nice numbers with k ≥ 1 (non-empty words)
theorem audit_feasible (b j : ℕ) (hb : 4096 ≤ b) : Niceness.KFeasible b (10 * j) := by
  rw [KNice5.feasible_iff_six (by omega)]
  have e : 10 * j * b = 5 * (2 * j * b) := by ring
  constructor <;> omega

theorem audit_infinitely_many (b : ℕ) (hb : 4096 ≤ b) :
    ∀ K, ∃ k ≥ K, 1 ≤ k ∧ ∃ n, Niceness.KNice b k n := by
  intro K
  obtain ⟨b₀, hb₀⟩ := Conj5.conj5_holds
  -- use the package's own witness b₀ = 4096 through theoremA to avoid depending on b₀
  obtain ⟨K', hK'⟩ := Conj5.theoremA b hb
  refine ⟨10 * (K + K' + 1), by omega, by omega, hK' _ (by omega) (audit_feasible b _ hb)⟩

-- infeasible pairs genuinely exist (the hypothesis is not trivially true): b = 4096 ≡ 1 (mod 5), k ≡ 1 (mod 5)
theorem audit_infeasible : ¬ Niceness.KFeasible 4096 1 := by
  rw [KNice5.feasible_iff_six (by norm_num)]; omega

-- a k-nice number has a word of length exactly k*b (all letters are digits < b), so n ≠ 0 for k ≥ 1
theorem audit_nonzero {b k n : ℕ} (hk : 1 ≤ k) (hb : 2 ≤ b) (h : Niceness.KNice b k n) : n ≠ 0 := by
  rintro rfl
  have := h 0 (by omega)
  simp [Niceness.word] at this
  omega

#print axioms audit_infinitely_many
#print axioms audit_infeasible
#print axioms audit_nonzero
#print axioms Conj5.negLe_iff
#print axioms Conj5.negLt_iff
#print axioms Conj5.digit_gap
#print axioms Conj5.digit_win
#print axioms Conj5.len_U
#print axioms Conj5.count_formula
#print axioms Conj5.sum_perVec
#print axioms Conj5.count_move
#print axioms Conj5.count_move_zero
#print axioms Conj5.count_recoef
#print axioms Conj5.dd_pos
#print axioms Conj5.dd_coprime
#print axioms Conj5.twoP_mul_ups
#print axioms Conj5.p_dvd_dd
#print axioms Conj5.pow_PP_mod
#print axioms Conj5.pow_PP_mod_dvd
#print axioms Conj5.perVec_scale
#print axioms Conj5.perVec_const
#print axioms Conj5.perVec_zero
#print axioms Conj5.dvec_mem
#print axioms Conj5.lam_decomp
#print axioms Conj5.L0_props
#print axioms Conj5.hh_props
#print axioms Conj5.rC_lt
#print axioms Conj5.winVec_int
#print axioms Conj5.collision
#print axioms Conj5.Kal_lt_Ksep
#print axioms Conj5.Kset_card
#print axioms Conj5.zero_mem_Kset
#print axioms Conj5.Kset_disjoint
#print axioms Conj5.mul_b_mem_Kset
#print axioms Conj5.lift_average
#print axioms Conj5.orbit_identity
#print axioms Conj5.omg_nonneg
#print axioms Conj5.sum_omg
#print axioms Conj5.uk_close
#print axioms Conj5.uk_symm
#print axioms Conj5.uu_close
#print axioms Conj5.uu_symm
#print axioms Conj5.sum_uu
#print axioms Conj5.evalB_monomial
#print axioms Conj5.mpos_add
#print axioms Conj5.zdeg_add
#print axioms Conj5.ldeg_add
#print axioms Conj5.support_npoly_pow
#print axioms Conj5.coeff_npoly_pow_int
#print axioms Conj5.coeff_npoly_pow_macro
#print axioms Conj5.evalB_npoly
#print axioms Conj5.t0_sums_sep
#print axioms Conj5.t0_shape
#print axioms Conj5.chamber_sep
#print axioms Conj5.chamber_order
#print axioms Conj5.Sid_sum
#print axioms Conj5.Fid_t0
#print axioms Conj5.jac_lower
#print axioms Conj5.Sid_lip
#print axioms Conj5.iota_pos
#print axioms Conj5.ic_of_large
#print axioms Conj5.macroOf_bounds
#print axioms Conj5.cst_macroOf
#print axioms Conj5.upF_sq
#print axioms Conj5.upF_cu
#print axioms Conj5.sgnTop_sq
#print axioms Conj5.coeff_sq_sign
#print axioms Conj5.upF_lift
#print axioms Conj5.strings_exist
#print axioms Conj5.strOf_spec
#print axioms Conj5.Amarg_prob
#print axioms Conj5.code_decode
#print axioms Conj5.code_le
#print axioms Conj5.pattern_sep
#print axioms Conj5.designed_gap
#print axioms Conj5.pattern_near_code
#print axioms Conj5.pattern_lower
#print axioms Conj5.pattern_le_top
#print axioms Conj5.topSite_mem
#print axioms Conj5.siteList_ok
#print axioms Conj5.len_nR
#print axioms Conj5.nR_mod
#print axioms Conj5.negLe_clusterTop
#print axioms Conj5.Fcnt_ns
#print axioms Conj5.Fcnt_sum
#print axioms Conj5.count_affine
#print axioms Conj5.Fcnt_affine
#print axioms Conj5.moved_site_ok
#print axioms Conj5.switch_one
#print axioms Conj5.switch_many
#print axioms Conj5.Fcnt_cols
#print axioms Conj5.Gam_prob
#print axioms Conj5.Gam_sq
#print axioms Conj5.Gam_cu
#print axioms Conj5.F_close
#print axioms Conj5.exists_small_of_sum_sq
#print axioms Conj5.sum_sq_indep
#print axioms Conj5.liftOf_lt
#print axioms Conj5.liftOf_diff
#print axioms Conj5.lifts_exist
#print axioms Conj5.lifts_prime
#print axioms Conj5.slope_of_box
#print axioms Conj5.sys_lower
#print axioms Conj5.solve_round
#print axioms Conj5.theoremC
#print axioms Conj5.theoremA
#print axioms Conj5.conj5_holds
