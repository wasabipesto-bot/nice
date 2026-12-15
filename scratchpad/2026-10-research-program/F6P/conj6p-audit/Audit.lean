import F6P
import F6P.Probe

/-! F6P auditor's file (not part of the package). Statements, axioms, transcriptions, converse, reuse. -/

set_option pp.fullNames true
set_option pp.all false

/-! ## 1. The two main theorems, printed in full -/
#check @F6P.conj6constructive_of_small
#check @F6P.conj6constructive_of_small29
#print Niceness.conj6constructive
#print Niceness.powTwoFamily
#print Niceness.RAM.RunsWithin
#print Niceness.I

/-! ## 2. My own transcriptions of both statements (written from the brief, names in full) -/

/-- the hypothesis, my transcription, with the cut-off `K` -/
def AuditHyp (K : ℕ) : Prop :=
  ∀ k : ℕ, 3 ≤ k → k < K → ¬ 4 ∣ k →
    ∃ n : ℕ, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n

theorem audit_small : AuditHyp 36 → Niceness.conj6constructive := F6P.conj6constructive_of_small
theorem audit_small29 : AuditHyp 29 → Niceness.conj6constructive := F6P.conj6constructive_of_small29

/-- the same, the hypothesis written out (no auxiliary definition) -/
theorem audit_small' :
    (∀ k : ℕ, 3 ≤ k → k < 36 → ¬ 4 ∣ k →
      ∃ n : ℕ, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n) →
    Niceness.conj6constructive := F6P.conj6constructive_of_small
theorem audit_small29' :
    (∀ k : ℕ, 3 ≤ k → k < 29 → ¬ 4 ∣ k →
      ∃ n : ℕ, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n) →
    Niceness.conj6constructive := F6P.conj6constructive_of_small29

-- structural comparison: the package's types against my transcriptions, as kernel `Expr`s
open Lean Meta in
#eval show MetaM Unit from do
  for (a, b) in [(``F6P.conj6constructive_of_small, ``audit_small'),
                 (``F6P.conj6constructive_of_small29, ``audit_small29')] do
    let ta := (← getConstInfo a).type
    let tb := (← getConstInfo b).type
    let tconcl ← forallTelescope ta fun _ body => pure body
    logInfo m!"{a}: type == my transcription (Expr equality, binder names ignored): {ta.eqv tb || ta == tb}; \
      defeq: {← isDefEq ta tb}; conclusion is the constant Niceness.conj6constructive: \
      {tconcl.isConstOf ``Niceness.conj6constructive}"

/-! ## 3. The conclusion is the pinned sentence, token for token -/
example : Niceness.conj6constructive ↔
    ∃ p : Niceness.RAM.Program, ∃ C k : ℕ, ∀ b ∈ Niceness.powTwoFamily,
      Niceness.RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (t.mem 0)) := Iff.rfl

/-! ## 4. The converse: the hypothesis is implied by the pinned statement (so it is necessary) -/
theorem audit_converse : Niceness.conj6constructive →
    ∀ k, 3 ≤ k → k < 36 → ¬ 4 ∣ k →
      ∃ n, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n := by
  rintro ⟨p, C, e, hp⟩ k h3 _ h4
  obtain ⟨t, c, _, hpost, _⟩ := hp (2 ^ k) ⟨k, h3, h4, rfl⟩
  exact ⟨t.mem 0, hpost⟩

theorem audit_iff36 : Niceness.conj6constructive ↔ AuditHyp 36 :=
  ⟨audit_converse, audit_small⟩

theorem audit_iff29 : Niceness.conj6constructive ↔ AuditHyp 29 :=
  ⟨fun h k h3 h29 h4 => audit_converse h k h3 (by omega) h4, audit_small29⟩

/-! ## 5. What is reused from F6R / F6A / F6X, with the statements as they are in the audited packages -/
#check @F6R.main_run
#check @F6R.reaches_prog
#check @F6R.reaches_ops
#check @F6R.runsTo_of_reaches
#check @F6R.step_end
#check @F6R.step_jz
#check @F6R.step_jmp
#check @F6R.step_op
#check @F6R.execOps_frame
#check @F6R.compileFrom_length
#check @F6R.Reaches.trans
#check @F6R.Reaches.single
#check @F6R.K0_eq
#check @F6R.segs
#check @F6A.conj6_constructive
#check @F6X.conj6_constructive_29

/-! ## 6. Axioms -/
#print axioms F6P.conj6constructive_of_small
#print axioms F6P.conj6constructive_of_small29
#print axioms F6P.progP_large
#print axioms F6P.progP_small
#print axioms F6P.disp_miss
#print axioms F6P.disp_hit
#print axioms F6P.storedRoot_spec
#print axioms F6P.bits_le_of_mem_I
#print axioms F6P.probe_post
#print axioms F6P.progP
#print axioms F6P.keys
#print axioms F6P.storedRoot
#print axioms F6R.main_run
#print axioms F6A.conj6_constructive
#print axioms F6X.conj6_constructive_29
#print axioms audit_converse
#print axioms audit_iff36
#print axioms audit_iff29

/-! ## 7. The program's shape, for a stand-in table (stored root of k := 1000 + k) -/
def auditShow : Niceness.RAM.Instr → String
  | .const d v => s!"const {d} {v}"
  | .add d x y => s!"add {d} {x} {y}"
  | .sub d x y => s!"sub {d} {x} {y}"
  | .mul d x y => s!"mul {d} {x} {y}"
  | .div d x y => s!"div {d} {x} {y}"
  | .mod d x y => s!"mod {d} {x} {y}"
  | .load d a => s!"load {d} {a}"
  | .store a s => s!"store {a} {s}"
  | .jz x t => s!"jz {x} {t}"
  | .jmp t => s!"jmp {t}"
  | .halt => "halt"

#eval F6P.keys
#eval (F6P.progP (fun k => 1000 + k)).length
#eval F6R.progLen F6R.segs
#eval IO.println (String.intercalate "\n" ((F6P.progP (fun k => 1000 + k)).map auditShow) ++ "\nEND")

/-! ## 8. Constants declared by the F6P modules outside `F6P.*` (shadowing check) -/
open Lean in
#eval show CoreM Unit from do
  let env ← getEnv
  let mut n := 0
  let mut foreign : Array Name := #[]
  for (c, _) in env.constants.map₁.toList do
    if let some idx := env.getModuleIdxFor? c then
      let mod := env.header.moduleNames[idx.toNat]!
      if (`F6P).isPrefixOf mod then
        n := n + 1
        let s := c.toString
        unless s.startsWith "F6P." || s.startsWith "_private.F6P." do
          foreign := foreign.push c
  IO.println s!"constants declared by F6P modules: {n}; outside F6P.*: {foreign.toList}"
