import Check26
/-! conj6k2-26 audit, Part 1 step 4 and the statement checks (auditor's file, not part of the package). -/
open Lean Elab Command

set_option pp.all false
set_option pp.fullNames true

#check @C6K2.witness_26
#check @C6K2.root_spec_26
#check @C6K2.witness_21
#check @C6K2.root_spec_21
#check @C6K2.fin_of_parts
#check @C6K2.finA
#check @C6K2.chain_sound
#check @C6K2.chain_sound'
#check @witness_21
#check @witness_26
#check @C6K2.L26.hfa
#check @C6K2.L26.hfs
#check @C6K2.L26.hfc
#check @C6K2.L21.hfa
#check @C6K2.L21.hfs
#check @C6K2.L21.hfc

#print C6K2.finA
#print C6K2.fin

#print axioms C6K2.witness_26
#print axioms C6K2.root_spec_26
#print axioms C6K2.witness_21
#print axioms C6K2.root_spec_21
#print axioms C6K2.fin_of_parts
#print axioms C6K2.finA
#print axioms C6K2.chain_sound
#print axioms C6K2.chain_sound'
#print axioms witness_21
#print axioms witness_26

-- every kernel-checked theorem of the k = 26 and the new k = 21 modules
#print axioms C6K2.L21.hp
#print axioms C6K2.L21.hw1
#print axioms C6K2.L21.hs1
#print axioms C6K2.L21.hfa
#print axioms C6K2.L21.hfs
#print axioms C6K2.L21.hfc
#print axioms C6K2.L26.hp
#print axioms C6K2.L26.hw1
#print axioms C6K2.L26.hw2
#print axioms C6K2.L26.hw3
#print axioms C6K2.L26.hw4
#print axioms C6K2.L26.hw5
#print axioms C6K2.L26.hw6
#print axioms C6K2.L26.hw7
#print axioms C6K2.L26.hw8
#print axioms C6K2.L26.hw9
#print axioms C6K2.L26.hs1
#print axioms C6K2.L26.hs2
#print axioms C6K2.L26.hs3
#print axioms C6K2.L26.hs4
#print axioms C6K2.L26.hs5
#print axioms C6K2.L26.hs6
#print axioms C6K2.L26.hs7
#print axioms C6K2.L26.hs8
#print axioms C6K2.L26.hs9
#print axioms C6K2.L26.hs10
#print axioms C6K2.L26.hs11
#print axioms C6K2.L26.hs12
#print axioms C6K2.L26.hs13
#print axioms C6K2.L26.hs14
#print axioms C6K2.L26.hs15
#print axioms C6K2.L26.hs16
#print axioms C6K2.L26.hs17
#print axioms C6K2.L26.hs18
#print axioms C6K2.L26.hs19
#print axioms C6K2.L26.hs20
#print axioms C6K2.L26.hs21
#print axioms C6K2.L26.hs22
#print axioms C6K2.L26.hs23
#print axioms C6K2.L26.hs24
#print axioms C6K2.L26.hs25
#print axioms C6K2.L26.hs26
#print axioms C6K2.L26.hfa
#print axioms C6K2.L26.hfs
#print axioms C6K2.L26.hfc

-- the statements retyped against the pinned names, closed by the package's theorems
example : ∃ n ∈ Niceness.I (2^26), 3 * 2^26 ≤ 4 * Niceness.distinctLetters (2^26) n := C6K2.witness_26
example : ∃ n ∈ Niceness.I (2^21), 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) n := C6K2.witness_21
example : C6K2.root26 ∈ Niceness.I (2^26) ∧ 3 * 2^26 ≤ 4 * Niceness.distinctLetters (2^26) C6K2.root26 :=
  C6K2.root_spec_26
example : (2^26 : ℕ) ∈ Niceness.powTwoFamily := ⟨26, by norm_num, by norm_num, rfl⟩
-- fin is the conjunction of the three parts for all inputs (definitional, no evaluation)
example (k l2 l3 n y : Nat) : C6K2.fin k l2 l3 n y
    = ((C6K2.finA k l2 l3 n && C6K2.sorted2 k (k+1) y) && decide (3 * 2^k ≤ 4 * C6K2.changes2 k (k+1) y)) := rfl
-- the root is the formula with the contributed row (definitional)
example : C6K2.root26 = C6K2.rowRoot 26 138 95145 49667 35860159681736 241817504427739 1501057828696815
    1501199831050923 11784940825355 := rfl

/-- Constants reachable from the type and value of `n` (transitively). -/
def reach (env : Environment) (start : Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[start]
  let mut fuel := 2000000
  while h : todo.size > 0 do
    if fuel = 0 then break
    fuel := fuel - 1
    let n := todo.back
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    match env.find? n with
    | some ci =>
      for c in ci.type.getUsedConstants do
        unless seen.contains c do todo := todo.push c
      if let some v := ci.value? (allowOpaque := true) then
        for c in v.getUsedConstants do
          unless seen.contains c do todo := todo.push c
    | none => pure ()
  return seen

elab "#reachC6K2 " n:ident : command => do
  let env ← getEnv
  let s := reach env n.getId
  let c6 := s.toList.filter fun m => (`C6K2).isPrefixOf m
  let ni := s.toList.filter fun m => (`Niceness).isPrefixOf m
  let lits := c6.filter fun m => (`C6K2.L26).isPrefixOf m
  logInfo m!"{n.getId}: {s.size} constants reachable; C6K2.*: {c6.length}; C6K2.L26.*: {lits.length}; C6K2.Gen.* reachable: {c6.any fun m => (`C6K2.Gen).isPrefixOf m}; fin_of_parts reachable: {s.contains `C6K2.fin_of_parts}; Niceness.*: {ni.toArray.qsort Name.lt}"

#reachC6K2 C6K2.witness_26
#reachC6K2 C6K2.witness_21
#reachC6K2 witness_26

/-- Constants in the TYPE of a declaration (not transitively). -/
elab "#typeConsts " n:ident : command => do
  let some ci := (← getEnv).find? n.getId | throwError "unknown"
  logInfo m!"{n.getId} type mentions: {ci.type.getUsedConstants}"

#typeConsts C6K2.witness_26
#typeConsts C6K2.root_spec_26
#typeConsts C6K2.fin_of_parts
#typeConsts C6K2.L26.hfa
#typeConsts C6K2.L26.hfs
#typeConsts C6K2.L26.hfc

/-- The pack literals occur only as arguments of `Nat.shiftRight` inside the stage lists `c<i>_L`. -/
elab "#packUses " : command => do
  let env ← getEnv
  let mut hits : Array String := #[]
  for (n, ci) in env.constants.toList do
    unless (`C6K2).isPrefixOf n do continue
    let uses (e : Expr) : Bool := e.getUsedConstants.any fun c => c.toString.startsWith "C6K2.L26.p_P" || c.toString.startsWith "C6K2.L21.p_P"
    let inVal := match ci.value? (allowOpaque := true) with | some v => uses v | none => false
    if uses ci.type || inVal then hits := hits.push s!"{n} (type: {uses ci.type}, value: {inVal})"
  logInfo m!"constants mentioning a pack literal (C6K2.L21.p_P*, C6K2.L26.p_P*): {hits.qsort (· < ·)}"

#packUses
