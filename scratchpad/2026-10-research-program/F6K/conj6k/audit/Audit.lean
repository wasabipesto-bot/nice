import Check
import C6K.Witness

/-! Auditor's file (not part of the package). Prints the main statements with full names, their axioms, the
pinned definitions they mention, and the C6K constants each final theorem depends on. -/

set_option pp.all false
set_option pp.fullNames true

#check @C6K.witness_17
#check @C6K.witness_18
#check @C6K.witness_19
#check @C6K.ok2_sound
#check @C6K.ok17
#check @C6K.ok18
#check @C6K.ok19
#check @witness_17
#check @witness_18
#check @witness_19

#print axioms C6K.witness_17
#print axioms C6K.witness_18
#print axioms C6K.witness_19
#print axioms C6K.ok2_sound
#print axioms C6K.ok17
#print axioms C6K.ok18
#print axioms C6K.ok19
#print axioms witness_17
#print axioms witness_18
#print axioms witness_19

-- the statements retyped by the auditor against the pinned names, closed by the package's theorems
example : ∃ n ∈ Niceness.I (2^17), 3 * 2^17 ≤ 4 * Niceness.distinctLetters (2^17) n := C6K.witness_17
example : ∃ n ∈ Niceness.I (2^18), 3 * 2^18 ≤ 4 * Niceness.distinctLetters (2^18) n := C6K.witness_18
example : ∃ n ∈ Niceness.I (2^19), 3 * 2^19 ≤ 4 * Niceness.distinctLetters (2^19) n := C6K.witness_19
example (k l2 l3 n : ℕ) (hk : 1 ≤ k) (h : C6K.ok2 k l2 l3 n = true) :
    n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n := C6K.ok2_sound k l2 l3 n hk h

-- the three bases are in the pinned family
example : 2^17 ∈ Niceness.powTwoFamily := ⟨17, by norm_num, by norm_num, rfl⟩
example : 2^18 ∈ Niceness.powTwoFamily := ⟨18, by norm_num, by norm_num, rfl⟩
example : 2^19 ∈ Niceness.powTwoFamily := ⟨19, by norm_num, by norm_num, rfl⟩

-- the pinned definitions
#print Niceness.I
#print Niceness.lengthRoots
#print Niceness.rootBound
#print Niceness.len
#print Niceness.distinctLetters
#print Niceness.word
#print Niceness.powTwoFamily
-- the package's own (unused) `word`, a different constant
#check @C6K.word
#check @C6K.word2
#check @C6K.word2_fields

open Lean Meta in
/-- constants in the TYPE of each main theorem, and the C6K constants reachable from its VALUE -/
def auditConsts : MetaM Unit := do
  let env ← getEnv
  for n in [``C6K.witness_17, ``C6K.witness_18, ``C6K.witness_19, ``C6K.ok2_sound, ``witness_17] do
    let ci ← getConstInfo n
    IO.println s!"TYPE {n}: {ci.type.getUsedConstants.toList}"
    -- closure restricted to names under C6K (and the root-level Check theorems)
    let mut seen : NameSet := {}
    let mut todo : List Name := [n]
    while !todo.isEmpty do
      let c := todo.head!
      todo := todo.tail!
      if seen.contains c then continue
      seen := seen.insert c
      match env.find? c with
      | none => pure ()
      | some info =>
        let vals : Array Expr := match info with
          | .thmInfo t => #[t.value] | .defnInfo d => #[d.value] | .opaqueInfo o => #[o.value] | _ => #[]
        let used := info.type.getUsedConstants ++ (vals.foldl (fun acc v => acc ++ v.getUsedConstants) #[])
        for u in used do
          if (`C6K).isPrefixOf u && !seen.contains u then todo := u :: todo
    let l := seen.toList.filter (fun c => (`C6K).isPrefixOf c) |>.map toString |>.toArray.qsort (· < ·)
    IO.println s!"C6K-CLOSURE {n} ({l.size}): {l.toList}"
    IO.println s!"  contains C6K.word: {seen.contains ``C6K.word}, C6K.lower: {seen.contains ``C6K.lower}, C6K.ok: {seen.contains ``C6K.ok}, C6K.Regression.*: {l.any (·.startsWith "C6K.Regression")}"

#eval auditConsts
