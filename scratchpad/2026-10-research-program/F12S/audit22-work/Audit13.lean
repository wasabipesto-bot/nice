import F12S.Remaining20

/-! Integration auditor's check file for round INT13 (stages `Remaining12` … `Remaining20`). Not part of the
package. Prints Expr-level comparisons; every line to read starts with "AUDIT". -/

open Lean Meta Elab Command

#check @F12S.conj12_of_remaining20
#check @F12S.conj12_of_remaining19
#check @F12S.conj12_of_remaining18
#check @F12S.R13.c12_40_R13
#check @F12S.R14.c12_41a_R14
#check @F12S.R14.c12_41b_R15
#check @F12S.R14.c12_41_R15
#check @F12S.R14.c12_41_of_halves
#print F12S.R13.Field40
#print F12S.R14.Field41
#print F12S.R14.Half41a
#print F12S.R14.Half41b
#check @F12S.conj12_of_remaining17
#check @F12S.conj12_of_remaining16
#check @F12S.R11.c12_34_R11
#check @F12S.R12.c12_39_R12
#check @F12S.remaining15_of_remaining16
#check @F12S.remaining16_of_remaining15
#check @F12S.R10.c12_32_R10
#check @F12S.R9.c12_62_M3
#check @F12S.R8.S.c12_55s_M3
#check @F12S.R7.c12_63i_M3
#check @F12S.R6.c12_69_M3
#check @F12S.conj12_of_remaining12_M3
#check @Niceness.conj12
#print Niceness.conj12

def auditStripLam : Expr → Nat → Expr × Nat
  | .lam _ _ b _, k => auditStripLam b (k + 1)
  | e, k => (e, k)

/-- the field name if `e` is the projection `R.f` of structure `src` applied to bound variable `r` -/
def auditProjOf (src : Name) (fs : Array Name) (r : Nat) (e : Expr) : Option Name :=
  match e with
  | .app (.const n _) (.bvar i) =>
      if i == r && n.getPrefix == src then some (Name.mkSimple n.getString!) else none
  | .proj s i (.bvar j) => if s == src && j == r then fs[i]? else none
  | _ => none

#eval show CommandElabM Unit from liftTermElabM do
  let env ← getEnv
  let modOf (n : Name) : String :=
    match env.getModuleIdxFor? n with
    | some i => toString (env.header.moduleNames[i.toNat]!)
    | none => "(this file)"
  let projBody (s f : Name) : MetaM Expr := do
    let ci ← getConstInfo (s ++ f)
    let b := ci.type.bindingBody!
    if b.hasLooseBVars then throwError "{s ++ f}: field type depends on self"
    return b
  let valOf (n : Name) : MetaM Expr := do
    return ((← getConstInfo n).value? (allowOpaque := true)).get!
  -- (1) the final theorem's type
  let ty := (← getConstInfo `F12S.conj12_of_remaining20).type
  logInfo m!"AUDIT module of Niceness.conj12: {modOf `Niceness.conj12}; module of F12S.Remaining20: {modOf `F12S.Remaining20}"
  logInfo m!"AUDIT type of conj12_of_remaining20 == (F12S.Remaining20 → Niceness.conj12): {ty == (← mkArrow (mkConst `F12S.Remaining20) (mkConst `Niceness.conj12))}; closed: {!ty.hasLooseBVars}; is a single ∀: {ty.isForall && !ty.bindingBody!.isForall}"
  -- (2) the fields of the stages
  let f11 := getStructureFields env `F12S.Remaining11
  let chain : List (Name × Name × Name) := [(`F12S.Remaining12, `F12S.Remaining11, `c12_69),
    (`F12S.Remaining13, `F12S.Remaining12, `c12_63i), (`F12S.Remaining14, `F12S.Remaining13, `c12_55s),
    (`F12S.Remaining15, `F12S.Remaining14, `c12_62), (`F12S.Remaining16, `F12S.Remaining15, `c12_32),
    (`F12S.Remaining17, `F12S.Remaining16, `c12_34), (`F12S.Remaining18, `F12S.Remaining17, `c12_39),
    (`F12S.Remaining19, `F12S.Remaining18, `c12_40), (`F12S.Remaining20, `F12S.Remaining19, `c12_41)]
  for (s, p, rm) in chain do
    let fs := getStructureFields env s
    let fp := getStructureFields env p
    let mut same : Nat := 0
    for f in fs do
      if (← projBody s f) == (← projBody `F12S.Remaining11 f) then same := same + 1
      else logInfo m!"AUDIT {s}.{f}: type DIFFERS from Remaining11's"
    logInfo m!"AUDIT {s}: {fs.size} fields; == fields of {p} minus {rm}, same order: {fs == fp.filter (· != rm)}; field types Expr-identical to Remaining11's: {same} of {fs.size}"
  let f16 := getStructureFields env `F12S.Remaining20
  let want : Array Name := #[`c12_1, `c12_9, `c12_44, `c12_15E, `c12_16, `c12_13, `c12_64, `c12_65o,
    `c12_67, `c12_68, `c12_35]
  logInfo m!"AUDIT Remaining20 fields ({f16.size}): {f16}; == the 11 named in the brief, in this order: {f16 == want}"
  let five : List Name := [`c12_69, `c12_63i, `c12_55s, `c12_62, `c12_32, `c12_34, `c12_39, `c12_40, `c12_41]
  logInfo m!"AUDIT Remaining11 ({f11.size} fields) minus the nine == Remaining20: {f11.filter (fun f => !five.contains f) == f16}"
  -- (3) the discharge theorems against the Remaining11 field types
  for (fd, fld) in [(`F12S.R6.Field69, `c12_69), (`F12S.R7.Field63, `c12_63i), (`F12S.R7.Field67, `c12_67),
      (`F12S.R7.Field68, `c12_68), (`F12S.R8.S.Field55s, `c12_55s), (`F12S.R9.Field62, `c12_62),
      (`F12S.R10.Field32, `c12_32), (`F12S.R11.Field34, `c12_34), (`F12S.R12.Field39, `c12_39), (`F12S.R13.Field40, `c12_40), (`F12S.R14.Field41, `c12_41)] do
    let ci ← getConstInfo fd
    logInfo m!"AUDIT {fd} (module {modOf fd}): type Prop: {ci.type == mkSort Level.zero}; value Expr-identical to Remaining11.{fld}: {(← valOf fd) == (← projBody `F12S.Remaining11 fld)}"
  for (th, ft) in [(`F12S.R6.c12_69_M3, mkConst `F12S.R6.Field69), (`F12S.R8.S.c12_55s_M3, mkConst `F12S.R8.S.Field55s),
      (`F12S.R9.c12_62_M3, mkConst `F12S.R9.Field62), (`F12S.R10.c12_32_R10, mkConst `F12S.R10.Field32),
      (`F12S.R11.c12_34_R11, mkConst `F12S.R11.Field34), (`F12S.R12.c12_39_R12, mkConst `F12S.R12.Field39),
      (`F12S.R13.c12_40_R13, mkConst `F12S.R13.Field40), (`F12S.R14.c12_41_R15, mkConst `F12S.R14.Field41),
      (`F12S.R14.c12_41a_R14, mkConst `F12S.R14.Half41a), (`F12S.R14.c12_41b_R15, mkConst `F12S.R14.Half41b),
      (`F12S.R14.c12_41_of_halves, ← mkArrow (mkConst `F12S.R14.Half41a) (← mkArrow (mkConst `F12S.R14.Half41b) (mkConst `F12S.R14.Field41))),
      (`F12S.R7.c12_63i_M3, ← mkArrow (mkConst `F12S.R7.Field67) (← mkArrow (mkConst `F12S.R7.Field68) (mkConst `F12S.R7.Field63)))] do
    logInfo m!"AUDIT {th} (module {modOf th}): type == {ft}: {(← getConstInfo th).type == ft}"
  logInfo m!"AUDIT negative controls (must be false): Remaining11.c12_39 == Remaining11.c12_41: {(← projBody `F12S.Remaining11 `c12_39) == (← projBody `F12S.Remaining11 `c12_41)}; R13.Field40 == Remaining11.c12_41: {(← valOf `F12S.R13.Field40) == (← projBody `F12S.Remaining11 `c12_41)}; R14.Field41 == Remaining11.c12_40: {(← valOf `F12S.R14.Field41) == (← projBody `F12S.Remaining11 `c12_40)}; R12.Field39 == Remaining11.c12_40: {(← valOf `F12S.R12.Field39) == (← projBody `F12S.Remaining11 `c12_40)}; R11.Field34 == Remaining11.c12_13: {(← valOf `F12S.R11.Field34) == (← projBody `F12S.Remaining11 `c12_13)}; R7.Field67 == Remaining11.c12_68: {(← valOf `F12S.R7.Field67) == (← projBody `F12S.Remaining11 `c12_68)}"
  -- (4) the maps: every argument a same-name projection, except the one discharged field
  let maps : List (Name × Name × Name × Option Name) := [
    (`F12S.remaining19_of_remaining20, `F12S.Remaining19, `F12S.Remaining20, some `c12_41),
    (`F12S.remaining18_of_remaining19, `F12S.Remaining18, `F12S.Remaining19, some `c12_40),
    (`F12S.remaining20_of_remaining19, `F12S.Remaining20, `F12S.Remaining19, none),
    (`F12S.remaining19_of_remaining18, `F12S.Remaining19, `F12S.Remaining18, none),
    (`F12S.remaining17_of_remaining18, `F12S.Remaining17, `F12S.Remaining18, some `c12_39),
    (`F12S.remaining16_of_remaining17, `F12S.Remaining16, `F12S.Remaining17, some `c12_34),
    (`F12S.remaining18_of_remaining17, `F12S.Remaining18, `F12S.Remaining17, none),
    (`F12S.remaining17_of_remaining16, `F12S.Remaining17, `F12S.Remaining16, none),
    (`F12S.remaining15_of_remaining16, `F12S.Remaining15, `F12S.Remaining16, some `c12_32),
    (`F12S.remaining14_of_remaining15, `F12S.Remaining14, `F12S.Remaining15, some `c12_62),
    (`F12S.remaining13_of_remaining14, `F12S.Remaining13, `F12S.Remaining14, some `c12_55s),
    (`F12S.remaining12_of_remaining13, `F12S.Remaining12, `F12S.Remaining13, some `c12_63i),
    (`F12S.remaining11_of_remaining12, `F12S.Remaining11, `F12S.Remaining12, some `c12_69),
    (`F12S.remaining16_of_remaining15, `F12S.Remaining16, `F12S.Remaining15, none),
    (`F12S.remaining15_of_remaining14, `F12S.Remaining15, `F12S.Remaining14, none),
    (`F12S.remaining14_of_remaining13, `F12S.Remaining14, `F12S.Remaining13, none),
    (`F12S.remaining13_of_remaining12, `F12S.Remaining13, `F12S.Remaining12, none),
    (`F12S.remaining12_of_remaining11, `F12S.Remaining12, `F12S.Remaining11, none)]
  for (mp, tgt, src, sp) in maps do
    let (b, k) := auditStripLam (← valOf mp) 0
    let ft := getStructureFields env tgt
    let fs := getStructureFields env src
    let args := b.getAppArgs
    let headOk := b.getAppFn.isConstOf (tgt ++ `mk) && args.size == ft.size
    let mut bad : Nat := 0
    let mut nproj : Nat := 0
    let mut special : String := "none"
    for (a, f) in args.toList.zip ft.toList do
      match auditProjOf src fs (k - 1) a with
      | some p => nproj := nproj + 1; if p != f then bad := bad + 1
      | none =>
        if sp == some f then
          let ok : Bool :=
            if f == `c12_41 then a.isConstOf `F12S.R14.c12_41_R15
            else if f == `c12_40 then a.isConstOf `F12S.R13.c12_40_R13
            else if f == `c12_39 then a.isConstOf `F12S.R12.c12_39_R12
            else if f == `c12_34 then a.isConstOf `F12S.R11.c12_34_R11
            else if f == `c12_32 then a.isConstOf `F12S.R10.c12_32_R10
            else if f == `c12_62 then a.isConstOf `F12S.R9.c12_62_M3
            else if f == `c12_55s then a.isConstOf `F12S.R8.S.c12_55s_M3
            else if f == `c12_63i then
              a.isAppOfArity `F12S.R7.c12_63i_M3 2 &&
                auditProjOf src fs (k - 1) a.getAppArgs[0]! == some `c12_67 &&
                auditProjOf src fs (k - 1) a.getAppArgs[1]! == some `c12_68
            else if f == `c12_69 then k == 2 && a == .bvar 0
            else false
          special := s!"{f} := {a} (expected form: {ok})"
          if !ok then bad := bad + 1
        else
          bad := bad + 1
          logInfo m!"AUDIT {mp}: field {f} := {a} is NOT a projection"
    logInfo m!"AUDIT {mp}: {k} binder(s); head {tgt}.mk with {args.size} args: {headOk}; same-name projections {nproj}; discharged: {special}; non-conforming: {bad}"
  -- (5) the conj12_of_* chain
  for n in [`F12S.conj12_of_remaining20, `F12S.conj12_of_remaining19, `F12S.conj12_of_remaining18, `F12S.conj12_of_remaining17, `F12S.conj12_of_remaining16, `F12S.conj12_of_remaining15, `F12S.conj12_of_remaining14,
      `F12S.conj12_of_remaining13, `F12S.conj12_of_remaining12_M3, `F12S.conj12_of_remaining12] do
    logInfo m!"AUDIT value of {n} : {← ppExpr (← getConstInfo n).type} :=\n  {← ppExpr (← valOf n)}"
  let (b, k) := auditStripLam (← valOf `F12S.conj12_of_remaining12_M3) 0
  logInfo m!"AUDIT conj12_of_remaining12_M3 = fun R => conj12_of_remaining12 R c12_69_M3: {k == 1 && b.isAppOfArity `F12S.conj12_of_remaining12 2 && b.getAppArgs[0]! == .bvar 0 && b.getAppArgs[1]!.isConstOf `F12S.R6.c12_69_M3}"
  for (n, prev, mp) in [(`F12S.conj12_of_remaining20, `F12S.conj12_of_remaining19, `F12S.remaining19_of_remaining20),
      (`F12S.conj12_of_remaining19, `F12S.conj12_of_remaining18, `F12S.remaining18_of_remaining19),
      (`F12S.conj12_of_remaining18, `F12S.conj12_of_remaining17, `F12S.remaining17_of_remaining18),
      (`F12S.conj12_of_remaining17, `F12S.conj12_of_remaining16, `F12S.remaining16_of_remaining17),
      (`F12S.conj12_of_remaining16, `F12S.conj12_of_remaining15, `F12S.remaining15_of_remaining16),
      (`F12S.conj12_of_remaining15, `F12S.conj12_of_remaining14, `F12S.remaining14_of_remaining15),
      (`F12S.conj12_of_remaining14, `F12S.conj12_of_remaining13, `F12S.remaining13_of_remaining14),
      (`F12S.conj12_of_remaining13, `F12S.conj12_of_remaining12_M3, `F12S.remaining12_of_remaining13)] do
    let (b, k) := auditStripLam (← valOf n) 0
    let ok := k == 1 && b.isAppOfArity prev 1 && b.getAppArgs[0]!.isAppOfArity mp 1 &&
      b.getAppArgs[0]!.getAppArgs[0]! == .bvar 0
    logInfo m!"AUDIT {n} = fun R => {prev} ({mp} R): {ok}"
  let (b, k) := auditStripLam (← valOf `F12S.conj12_of_remaining12) 0
  logInfo m!"AUDIT conj12_of_remaining12 = fun R h69 => conj12_of_remaining11 (remaining11_of_remaining12 R h69): {k == 2 && b.isAppOfArity `F12S.conj12_of_remaining11 1 && b.getAppArgs[0]!.isAppOfArity `F12S.remaining11_of_remaining12 2 && b.getAppArgs[0]!.getAppArgs == #[.bvar 1, .bvar 0]}"

#print axioms F12S.conj12_of_remaining20
#print axioms F12S.conj12_of_remaining19
#print axioms F12S.remaining19_of_remaining20
#print axioms F12S.remaining20_of_remaining19
#print axioms F12S.remaining18_of_remaining19
#print axioms F12S.remaining19_of_remaining18
#print axioms F12S.R13.c12_40_R13
#print axioms F12S.R14.c12_41a_R14
#print axioms F12S.R14.c12_41b_R15
#print axioms F12S.R14.c12_41_R15
#print axioms F12S.conj12_of_remaining18
#print axioms F12S.conj12_of_remaining17
#print axioms F12S.conj12_of_remaining16
#print axioms F12S.remaining17_of_remaining18
#print axioms F12S.remaining18_of_remaining17
#print axioms F12S.remaining16_of_remaining17
#print axioms F12S.remaining17_of_remaining16
#print axioms F12S.R11.c12_34_R11
#print axioms F12S.R12.c12_39_R12
#print axioms F12S.conj12_of_remaining15
#print axioms F12S.conj12_of_remaining14
#print axioms F12S.conj12_of_remaining13
#print axioms F12S.conj12_of_remaining12_M3
#print axioms F12S.conj12_of_remaining11
#print axioms F12S.remaining15_of_remaining16
#print axioms F12S.remaining16_of_remaining15
#print axioms F12S.remaining14_of_remaining15
#print axioms F12S.remaining15_of_remaining14
#print axioms F12S.remaining13_of_remaining14
#print axioms F12S.remaining14_of_remaining13
#print axioms F12S.remaining12_of_remaining13
#print axioms F12S.remaining13_of_remaining12
#print axioms F12S.remaining11_of_remaining12
#print axioms F12S.remaining12_of_remaining11
#print axioms F12S.R10.c12_32_R10
#print axioms F12S.R9.c12_62_M3
#print axioms F12S.R8.S.c12_55s_M3
#print axioms F12S.R7.c12_63i_M3
#print axioms F12S.R6.c12_69_M3
