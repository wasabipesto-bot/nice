# generate AuditR15.lean: the 29 frozen statements of round 15 restated verbatim from the frozen sketch files
# (sorry, namespace F12S.R15.Aud), compared at the level of kernel terms with the compiled F12S.R15.<name>;
# the power instances (core instPowNat or not) of every statement; Field41/Half41b/top; axioms.
# Part of a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
import re, os, sys
P = sys.argv[1]   # program dir F12S
def raw_stmts(text):
    out = []
    for mt in re.finditer(r'^theorem\s+([A-Za-z_][^\s]*)', text, re.M):
        name = mt.group(1); i = mt.start(); j = text.index(':=', mt.end())
        out.append((name, text[i:j].rstrip()))
    return dict(out)
src = {}
for f in ['R15S1Seg','R15S2Seg','R15R2Half','R15C4Even','R15C4bGrid','R15C5Odd','R15N1aW','R15C6Seven','R15C7Pairs',
          'R15K3Mass','R15K4Sep','R15K5aSetup','R15K5End','R15V1Shape','R15V2Arc','R15V3Hit','R15W0Digits',
          'R15W1Three','R15W2MThree','R15F1Tested','R15F3Short','R15F4Int','R15F8Half']:
    src.update(raw_stmts(open(os.path.join(P, 'sketch/round15', f + '.lean')).read()))
src.update(raw_stmts(open(os.path.join(P, 'design15-work/runs/R15N1bTab.lean')).read()))
names = ['seg_x1_41','seg_x7_41','refl_half41','even_small41','grid_cert41','odd_rel41','w24_le','seven41','pairs41',
         'mass41','sep_noncube41','count_setup41','count_end41','cube_shape41','arc_all41','arc_hit41','cube3_digits41',
         'three_end41','mthree_end41','end_tested41','tab_complete41','f3_short','end_short41','interior41','cube_end41',
         'no_end_12_41','cube3_end41','no_end3_41','c12_41b_legs']
assert len(names) == 29
body = [src[n] + ' := by\n  sorry\n' for n in names]
L = ['import F12S.Remaining11', 'import R15Check', 'import R15F9Field', '',
     'namespace F12S.R15.Aud', '', 'open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14', ''] + body + [
     'def Field41t : Prop := ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)',
     'def Half41bt : Prop := ∀ i, 58 ≤ i → NoTwoRun (3 * 2 ^ i + 1)', '', 'end F12S.R15.Aud', '',
     'open Lean Elab Command Meta', '',
     'partial def audDiff15 (a b : Expr) : MetaM (Option (Expr × Expr)) := do',
     '  if a == b then return none',
     '  match a, b with',
     '  | .app f x, .app g y => do',
     '      match ← audDiff15 f g with',
     '      | some r => return some r',
     '      | none => audDiff15 x y',
     '  | .forallE _ t c _, .forallE _ u d _ => do',
     '      match ← audDiff15 t u with',
     '      | some r => return some r',
     '      | none => audDiff15 c d',
     '  | .lam _ t c _, .lam _ u d _ => do',
     '      match ← audDiff15 t u with',
     '      | some r => return some r',
     '      | none => audDiff15 c d',
     '  | _, _ => return some (a, b)', '',
     'partial def powGo15 (e : Expr) (acc : Array Expr) : Array Expr :=',
     '  let acc := if e.isAppOfArity ``HPow.hPow 6 then (if acc.contains (e.getArg! 3) then acc else acc.push (e.getArg! 3)) else acc',
     '  match e with',
     '  | .app f x => powGo15 x (powGo15 f acc)',
     '  | .forallE _ t b _ => powGo15 b (powGo15 t acc)',
     '  | .lam _ t b _ => powGo15 b (powGo15 t acc)',
     '  | .letE _ t v b _ => powGo15 b (powGo15 v (powGo15 t acc))',
     '  | .mdata _ b => powGo15 b acc',
     '  | .proj _ _ b => powGo15 b acc',
     '  | _ => acc', '',
     'run_cmd liftTermElabM do',
     '  let env ← getEnv',
     '  let mut nAlpha : Nat := 0',
     '  let mut nStrict : Nat := 0',
     '  let mut core : Array Name := #[]',
     '  for n in [' + ', '.join('`' + n for n in names) + '] do',
     '    let a := (env.find? (`F12S.R15.Aud ++ n)).get!',
     '    let b := (env.find? (`F12S.R15 ++ n)).get!',
     '    let de ← withTransparency .all <| isDefEq a.type b.type',
     '    if a.type == b.type then nAlpha := nAlpha + 1',
     '    if a.type.equal b.type then nStrict := nStrict + 1',
     '    let d ← audDiff15 a.type b.type',
     '    let dm := match d with | some (x, y) => m!"first difference: frozen {x} | compiled {y}" | none => m!"no structural difference"',
     '    let insts := powGo15 b.type #[]',
     '    let cs := insts.foldl (fun acc i => acc ++ i.getUsedConstants) #[]',
     '    if cs.contains ``instPowNat then core := core.push n',
     '    logInfo m!"STMT {n}: alpha {a.type == b.type} strict {a.type.equal b.type} levels {a.levelParams == b.levelParams} defeq {de}; {dm}; pow instances {insts.size} instPowNat {cs.contains ``instPowNat} consts {cs.toList.eraseDups}"',
     '  logInfo m!"STATEMENTS 29: alpha {nAlpha} strict {nStrict}; with core instPowNat: {core}"',
     '  let fld := (env.find? `F12S.Remaining11.c12_41).get!.type',
     '  let d := (env.find? `F12S.R14.Field41).get!.value!',
     '  let dt := (env.find? `F12S.R15.Aud.Field41t).get!.value!',
     '  match fld with',
     '  | .forallE _ _ body _ => logInfo m!"FIELD R11 closed {!body.hasLooseBVars} vs Field41 alpha {body == d} strict {body.equal d}; Field41 vs frozen text alpha {d == dt} strict {d.equal dt}"',
     '  | _ => logInfo m!"FIELD unexpected"',
     '  let hb := (env.find? `F12S.R14.Half41b).get!.value!',
     '  let hbt := (env.find? `F12S.R15.Aud.Half41bt).get!.value!',
     '  logInfo m!"HALF Half41b vs frozen text alpha {hb == hbt} strict {hb.equal hbt}"',
     '  let t2 := (env.find? `F12S.R14.c12_41_R15).get!.type',
     '  let t3 := (env.find? `F12S.R14.c12_41b_R15).get!.type',
     '  let t1 := (env.find? `F12S.R14.c12_41a_R14).get!.type',
     '  logInfo m!"TOP c12_41a_R14 : Half41a {t1 == .const `F12S.R14.Half41a []}; c12_41_R15 : Field41 {t2 == .const `F12S.R14.Field41 []}; c12_41b_R15 : Half41b {t3 == .const `F12S.R14.Half41b []}"', '',
     'example (R : F12S.Remaining11) : F12S.R14.Field41 := R.c12_41',
     'example : ∀ i, 23 ≤ i → F12S.NoTwoRun (3 * 2 ^ i + 1) := F12S.R14.c12_41_R15',
     'example : ∀ i, 58 ≤ i → F12S.NoTwoRun (3 * 2 ^ i + 1) := F12S.R14.c12_41b_R15', '']
for n in names:
    L.append('#print axioms F12S.R15.' + n)
for n in ['c12_41a_R14', 'c12_41_of_halves', 'c12_41b_R15', 'c12_41_R15']:
    L.append('#print axioms F12S.R14.' + n)
open(sys.argv[2], 'w').write('\n'.join(L) + '\n')
print(len(names), 'restated')
