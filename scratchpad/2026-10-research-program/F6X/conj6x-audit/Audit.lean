import F6X.Main
import F6X

/-! Auditor's file (not part of the package). Statement transcription, structural comparison with `F6A`,
implications, witnesses for non-vacuity, the closed facts of the certificates, the namespace scan, axioms. -/

open Lean Meta Elab Command

set_option pp.all false

/-! ## (1) Transcription -/

/-- my own transcription, with the bound as a parameter -/
def auditStmt (n : ℕ) : Prop := ∀ k : ℕ, n ≤ k → ¬ 4 ∣ k →
    F6A.root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k)

theorem audit_t29 : ∀ k : ℕ, 29 ≤ k → ¬ 4 ∣ k →
    F6A.root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k) :=
  F6X.conj6_constructive_29

theorem audit_t36 : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k →
    F6A.root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k) :=
  F6A.conj6_constructive

theorem audit_stmt29 : auditStmt 29 := F6X.conj6_constructive_29
theorem audit_stmt36 : auditStmt 36 := F6A.conj6_constructive

/-- the new statement implies the old one -/
theorem audit_imp : auditStmt 29 → auditStmt 36 := fun h k hk h4 => h k (by omega) h4

/-- the hypotheses of the theorem are exactly: `b = 2 ^ k` is a member of the repository's family `ℬ`, `k ≥ 29` -/
theorem audit_range (k : ℕ) : (29 ≤ k ∧ ¬ 4 ∣ k) ↔ (29 ≤ k ∧ 2 ^ k ∈ Niceness.powTwoFamily) := by
  constructor
  · rintro ⟨hk, h4⟩
    exact ⟨hk, k, by omega, h4, rfl⟩
  · rintro ⟨hk, j, -, hj4, hj⟩
    have : k = j := Nat.pow_right_injective (le_refl 2) hj
    subst this
    exact ⟨hk, hj4⟩

/-- the exponents the new theorem adds to `F6A.conj6_constructive` are exactly 29, 30, 31, 33, 34, 35 -/
theorem audit_new (k : ℕ) : (29 ≤ k ∧ ¬ 4 ∣ k ∧ ¬ 36 ≤ k) ↔ k ∈ ({29, 30, 31, 33, 34, 35} : Finset ℕ) := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    have : k < 36 := by omega
    interval_cases k <;> simp_all <;> omega
  · intro h
    simp only [Finset.mem_insert, Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> refine ⟨by norm_num, by omega, by norm_num⟩

/-- with nothing else, the theorem gives the root property on the family from `2 ^ 29` -/
theorem audit_family (b : ℕ) (hb : b ∈ Niceness.powTwoFamily) (hB : 2 ^ 29 ≤ b) :
    ∃ k, b = 2 ^ k ∧ F6A.root k ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (F6A.root k) := by
  obtain ⟨k, -, h4, rfl⟩ := hb
  have hk : 29 ≤ k := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 2)).1 hB
  exact ⟨k, rfl, F6X.conj6_constructive_29 k hk h4⟩

/-- and at each of the six new exponents, by name -/
theorem audit_six : ∀ k ∈ ({29, 30, 31, 33, 34, 35} : Finset ℕ),
    F6A.root k ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k) := by
  intro k hk
  obtain ⟨h1, h2, -⟩ := (audit_new k).2 hk
  exact F6X.conj6_constructive_29 k h1 h2

#eval show MetaM Unit from do
  let t29 := (← getConstInfo ``F6X.conj6_constructive_29).type
  let t36 := (← getConstInfo ``F6A.conj6_constructive).type
  let a29 := (← getConstInfo ``audit_t29).type
  let a36 := (← getConstInfo ``audit_t36).type
  IO.println s!"(1a) my transcription, bound 29, structurally == type of F6X.conj6_constructive_29: {a29 == t29}"
  IO.println s!"(1b) my transcription, bound 36, structurally == type of F6A.conj6_constructive:    {a36 == t36}"
  let r := t36.replace fun e => if e.rawNatLit? == some 36 then some (mkRawNatLit 29) else none
  IO.println s!"(1c) F6A's type with every literal 36 replaced by 29 == F6X's type (structural): {r == t29}"
  IO.println s!"(1d) literal 36 occurs in F6A's type: {(t36.find? (fun x => x.rawNatLit? == some 36)).isSome}; literal 29 occurs in F6A's type: {(t36.find? (fun x => x.rawNatLit? == some 29)).isSome}; literal 36 in F6X's type: {(t29.find? (fun x => x.rawNatLit? == some 36)).isSome}"
  IO.println s!"(1e) F6X type: {← ppExpr t29}"
  IO.println s!"(1f) F6A type: {← ppExpr t36}"

/-! ## (5) non-vacuity witnesses at k = 29 -/

theorem audit_w00 : ((0, 0) : ℕ × ℕ) ∈ F6X.IT00 29 := by
  simp only [F6X.IT00, F6X.rows00, F6A.rowsC, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
  decide +kernel

theorem audit_w23 : ((138488, 475) : ℕ × ℕ) ∈ F6X.IT23 29 := by
  simp only [F6X.IT23, F6X.rows23, F6A.rowsC, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
  decide +kernel

theorem audit_wT1 : ((0, 1) : ℕ × ℕ) ∈ F6A.IT1 29 := by
  simp only [F6A.IT1, F6A.IT1all, F6A.rowsC, Finset.mem_filter, Finset.mem_product, Finset.mem_range]
  decide +kernel

-- The lemmas applied at k = 29 (the hypotheses `Side 29`, `Big 29`, `0 ≤ bT1hi 29` are `side_29`, `big_29`,
-- `t1_29`; the membership hypotheses are witnessed by `audit_w00`, `audit_w23`, `audit_wT1` above).
-- (Stating `(0,0) ∈ IT00 29` as the expected type of a term makes the elaborator unfold the Finset and hit
-- maxRecDepth; tactic proofs of the same statements, as above, compile. An elaborator limit, not a package fact.)
#check F6X.injOn_T00 F6X.side_29 F6X.big_29 F6X.t1_29
#check F6X.injOn_T23 F6X.side_29 F6X.big_29
#check F6X.lowT1_le F6X.side_29 F6X.big_29
#check @F6X.ph_T00 29 F6X.side_29 F6X.big_29 F6X.t1_29
#check @F6X.ph_T23 29 F6X.side_29 F6X.big_29
#check @F6X.ph_Gset 29 F6X.side_29 F6X.big_29

/-! ## (2) the closed facts that the kernel evaluates in `cert_k`, and what they mention -/

/-- props `p` of every `of_decide_eq_true` / `decide` in the proof of `root` and of the auxiliary theorems
it uses that were declared in an `F6X` module -/
def auditDecides (root : Name) : MetaM (Array Expr) := do
  let env ← getEnv
  let isF6X (c : Name) : Bool := match env.getModuleIdxFor? c with
    | some i => (env.header.moduleNames[i.toNat]!).toString.startsWith "F6X"
    | none => true
  let seen ← IO.mkRef (∅ : NameSet)
  let out ← IO.mkRef (#[] : Array Expr)
  let todo ← IO.mkRef #[root]
  repeat
    let t ← todo.get
    if t.isEmpty then break
    let n := t.back!
    todo.set t.pop
    if (← seen.get).contains n then continue
    seen.modify (·.insert n)
    let some ci := env.find? n | continue
    let some v := ci.value? (allowOpaque := true) | continue
    v.forEach fun s => do
      if s.isAppOfArity ``of_decide_eq_true 3 then
        out.modify (·.push (s.getArg! 0))
      if s.isAppOfArity ``Decidable.decide 2 then
        out.modify (·.push (s.getArg! 0))
      if let .const c _ := s then
        if isF6X c && !(← seen.get).contains c then
          if let some (.thmInfo _) := env.find? c then todo.modify (·.push c)
  return (← out.get)

/-- constants reachable from `e` by unfolding definitions (the values the kernel can evaluate) -/
def auditReach (e : Expr) : MetaM NameSet := do
  let env ← getEnv
  let seen ← IO.mkRef (∅ : NameSet)
  let todo ← IO.mkRef (e.getUsedConstants)
  repeat
    let t ← todo.get
    if t.isEmpty then break
    let n := t.back!
    todo.set t.pop
    if (← seen.get).contains n then continue
    seen.modify (·.insert n)
    if let some (.defnInfo d) := env.find? n then
      todo.modify (· ++ d.value.getUsedConstants)
  return (← seen.get)

def auditFlag : List Name := [``F6A.cstar, ``F6A.root, ``Nat.choose, ``Nat.findGreatest, ``F6A.bet, ``F6A.TT]

#eval show MetaM Unit from do
  for k in [29, 30, 31, 33, 34, 35] do
    let nm := Name.mkStr `F6X s!"cert_{k}"
    let ps0 ← auditDecides nm
    let ps := ps0.foldl (fun a e => if a.contains e then a else a.push e) #[]
    let mut bad := 0
    let mut all : NameSet := ∅
    for p in ps do
      let r ← auditReach p
      for c in r.toList do
        all := all.insert c
      for f in auditFlag do
        if r.contains f || p.getUsedConstants.contains f then
          bad := bad + 1
          IO.println s!"   k={k} FLAG {f} in: {← ppExpr p}"
    IO.println s!"(2) cert_{k}: {ps0.size} decide occurrences, {ps.size} distinct closed facts evaluated; constants reachable by unfolding: {all.size}; facts mentioning or unfolding to cstar/root/choose/findGreatest/bet/TT: {bad}"
    if k == 29 then
      for p in ps do
        IO.println s!"     fact: {← ppExpr p}"

/-! ## namespace scan: every constant declared by an F6X module -/

#eval show MetaM Unit from do
  let env ← getEnv
  let mut n := 0
  let mut outside := #[]
  for (c, _) in env.constants.toList do
    if let some i := env.getModuleIdxFor? c then
      if (env.header.moduleNames[i.toNat]!).toString.startsWith "F6X" then
        n := n + 1
        if !(`F6X).isPrefixOf c then outside := outside.push c
  IO.println s!"constants declared by F6X.* modules: {n}; outside namespace F6X: {outside.size} {outside.toList.take 20}"

/-! ## statements -/

#check @F6X.conj6_constructive_29
#check @F6X.family_root_29
#check @F6X.of_cert
#check @F6X.theoremX
#check @F6X.count_X
#check @F6X.GsetX_sub
#check @F6X.GsetX_card
#check @F6X.ph_T00
#check @F6X.ph_T23
#check @F6X.ph_Gset
#check @F6X.injOn_T00
#check @F6X.injOn_T23
#check @F6X.lowT1_le
#check @F6X.disj_vals
#check @F6X.card_rowwise
#check @F6X.base00_eq
#check @F6X.base23_eq
#check @F6X.mem_IT00
#check @F6X.mem_IT23
#check @F6X.card_IT00
#check @F6X.card_IT23
#check @F6X.Gset_lower
#print F6X.Cert
#print F6A.Side
#print F6A.Big
#print F6A.HeadOK

/-! ## axioms -/

#print axioms F6X.conj6_constructive_29
#print axioms F6X.family_root_29
#print axioms F6X.side_29
#print axioms F6X.side_30
#print axioms F6X.side_31
#print axioms F6X.side_33
#print axioms F6X.side_34
#print axioms F6X.side_35
#print axioms F6X.cert_29
#print axioms F6X.cert_30
#print axioms F6X.cert_31
#print axioms F6X.cert_33
#print axioms F6X.cert_34
#print axioms F6X.cert_35
#print axioms F6X.of_cert
#print axioms F6X.count_X
#print axioms F6X.GsetX_card
#print axioms F6X.GsetX_sub
#print axioms F6X.ph_Gset
#print axioms F6A.conj6_constructive
#print axioms audit_t29
#print axioms audit_imp
#print axioms audit_range
#print axioms audit_new
#print axioms audit_family
#print axioms audit_six
#print axioms audit_w00
#print axioms audit_w23
#print axioms audit_wT1
