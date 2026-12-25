# generate AuditR14.lean: the 23 frozen statements of round 14 restated verbatim from the stubs (sorry, namespace
# F12S.R14.Aud), compared at the level of kernel terms with the compiled F12S.R14.<name>; the power instances of
# every statement and of every S0 lemma; the field and the top; axioms. Not a Lean proof of conjecture 12.
import re, os, sys
sk = sys.argv[1]
def raw_stmts(text):
    out = []
    for mt in re.finditer(r'^theorem\s+([A-Za-z_][^\s]*)', text, re.M):
        name = mt.group(1); i = mt.start(); j = mt.end(); lets = 0
        while j < len(text):
            if re.match(r'let\s', text[j:j+4]) and text[j-1] in ' \n(': lets += 1
            if text.startswith(':=', j):
                if lets: lets -= 1
                else: break
            j += 1
        out.append((name, text[i:j].rstrip()))
    return out
stubs = ['R14A0T', 'R14A1U', 'R14A1Red', 'R14A2Cost', 'R14A4Claim', 'R14A5Freq', 'R14A6Theta', 'R14A6Odd',
         'R14A7Even', 'R14R1Int', 'R14R2Three', 'R14R3Two', 'R14N1Rows', 'R14N2Nec', 'R14S2Ends', 'R14S3Chk',
         'R14S4Loops', 'R14S5Fin', 'R14Fin']
names, body = [], []
for f in stubs:
    for n, s in raw_stmts(open(os.path.join(sk, f + '.lean')).read()):
        names.append(n); body.append(s + ' := by\n  sorry\n')
s0 = ['s0_E14', "s0_E14'", 's0_exc14', 's0_sqOK_nil', 's0_sqOK_cons', 's0_endsOK14', 's0_lifts14_zero',
      's0_lifts14_succ', 's0_chkCT14', 's0_chkT14_zero', 's0_chkT14_succ', 's0_chkJ14_zero', 's0_chkJ14_succ',
      's0_chkU14_zero', 's0_chkU14_succ']
cons = ['inv14', 'nec14', 'ends41', 'c12_41a_R14', 'len41', 'm_big14']
def q(n): return '`F12S.R14.' + n if "'" not in n else '(Name.mkStr `F12S.R14 "' + n + '")'
L = ['import F12S.Remaining11', 'import R14Check', 'import R15F9Field', '',
     'namespace F12S.R14.Aud', '', 'open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13', ''] + body + [
     '/-- the frozen texts of the top (`R14Defs.lean`), restated -/',
     'def Field41t : Prop := ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)',
     'def Half41at : Prop := ∀ i, 23 ≤ i → i ≤ 57 → NoTwoRun (3 * 2 ^ i + 1)',
     'def Half41bt : Prop := ∀ i, 58 ≤ i → NoTwoRun (3 * 2 ^ i + 1)', '', 'end F12S.R14.Aud', '']
L += ['open Lean Elab Command Meta', '',
      'partial def audDiff14 (a b : Expr) : MetaM (Option (Expr × Expr)) := do',
      '  if a == b then return none',
      '  match a, b with',
      '  | .app f x, .app g y => do',
      '      match ← audDiff14 f g with',
      '      | some r => return some r',
      '      | none => audDiff14 x y',
      '  | .forallE _ t c _, .forallE _ u d _ => do',
      '      match ← audDiff14 t u with',
      '      | some r => return some r',
      '      | none => audDiff14 c d',
      '  | .lam _ t c _, .lam _ u d _ => do',
      '      match ← audDiff14 t u with',
      '      | some r => return some r',
      '      | none => audDiff14 c d',
      '  | _, _ => return some (a, b)', '',
      '/-- every instance argument of `HPow.hPow` in an expression -/',
      'partial def powGo (e : Expr) (acc : Array Expr) : Array Expr :=',
      '  let acc := if e.isAppOfArity ``HPow.hPow 6 then (if acc.contains (e.getArg! 3) then acc else acc.push (e.getArg! 3)) else acc',
      '  match e with',
      '  | .app f x => powGo x (powGo f acc)',
      '  | .forallE _ t b _ => powGo b (powGo t acc)',
      '  | .lam _ t b _ => powGo b (powGo t acc)',
      '  | .letE _ t v b _ => powGo b (powGo v (powGo t acc))',
      '  | .mdata _ b => powGo b acc',
      '  | .proj _ _ b => powGo b acc',
      '  | _ => acc', '',
      'def powInsts (e : Expr) : Array Expr := powGo e #[]', '',
      'run_cmd liftTermElabM do',
      '  let env ← getEnv',
      '  let mut nAlpha : Nat := 0',
      '  let mut nStrict : Nat := 0',
      '  for n in [' + ', '.join('`' + n for n in names) + '] do',
      '    let a := (env.find? (`F12S.R14.Aud ++ n)).get!',
      '    let b := (env.find? (`F12S.R14 ++ n)).get!',
      '    let de ← withTransparency .all <| isDefEq a.type b.type',
      '    if a.type == b.type then nAlpha := nAlpha + 1',
      '    if a.type.equal b.type then nStrict := nStrict + 1',
      '    let d ← audDiff14 a.type b.type',
      '    let dm := match d with | some (x, y) => m!"first difference: frozen {x} | compiled {y}" | none => m!"no structural difference"',
      '    logInfo m!"STMT {n}: alpha {a.type == b.type} strict {a.type.equal b.type} levels {a.levelParams == b.levelParams} defeq {de}; {dm}; pow instances {powInsts b.type}"',
      '  logInfo m!"STATEMENTS ' + str(len(names)) + ': alpha {nAlpha} strict {nStrict}"',
      '  for n in [' + ', '.join(q(n) for n in s0 + cons) + '] do',
      '    let b := (env.find? n).get!',
      '    logInfo m!"POW {n}: {powInsts b.type}"',
      '  let fld := (env.find? `F12S.Remaining11.c12_41).get!.type',
      '  let d := (env.find? `F12S.R14.Field41).get!.value!',
      '  let dt := (env.find? `F12S.R14.Aud.Field41t).get!.value!',
      '  match fld with',
      '  | .forallE _ _ body _ => logInfo m!"FIELD R11 closed {!body.hasLooseBVars} vs Field41 alpha {body == d} strict {body.equal d}; Field41 vs frozen text alpha {d == dt} strict {d.equal dt}"',
      '  | _ => logInfo m!"FIELD unexpected"',
      '  for (n, t) in [(`F12S.R14.Half41a, `F12S.R14.Aud.Half41at), (`F12S.R14.Half41b, `F12S.R14.Aud.Half41bt)] do',
      '    let a := (env.find? n).get!.value!',
      '    let b := (env.find? t).get!.value!',
      '    logInfo m!"HALF {n}: vs frozen text alpha {a == b} strict {a.equal b}"',
      '  let t1 := (env.find? `F12S.R14.c12_41a_R14).get!.type',
      '  let t2 := (env.find? `F12S.R14.c12_41_R15).get!.type',
      '  let t3 := (env.find? `F12S.R14.c12_41b_R15).get!.type',
      '  logInfo m!"TOP c12_41a_R14 : Half41a {t1 == .const `F12S.R14.Half41a []}; c12_41_R15 : Field41 {t2 == .const `F12S.R14.Field41 []}; c12_41b_R15 : Half41b {t3 == .const `F12S.R14.Half41b []}"', '',
      'example (R : F12S.Remaining11) : F12S.R14.Field41 := R.c12_41',
      'example : ∀ i, 23 ≤ i → F12S.NoTwoRun (3 * 2 ^ i + 1) := F12S.R14.c12_41_R15',
      'example : ∀ i, 23 ≤ i → i ≤ 57 → F12S.NoTwoRun (3 * 2 ^ i + 1) := F12S.R14.c12_41a_R14', '']
for n in names + ['c12_41a_R14', 'c12_41_R15', 'c12_41_of_halves', 'c12_41b_R15']:
    L.append('#print axioms F12S.R14.' + n)
open(sys.argv[2], 'w').write('\n'.join(L) + '\n')
print(len(names), 'restated:', ' '.join(names))
