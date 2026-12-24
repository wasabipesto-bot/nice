# generate AuditR13.lean: every theorem of R13Layer and R13Final restated verbatim (sorry, namespace F12S.R13.Aud),
# compared at the level of kernel terms with the compiled F12S.R13.<name>; the field; axioms.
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
names, body = [], []
for f in ('R13Layer.lean', 'R13Final.lean'):
    for n, s in raw_stmts(open(os.path.join(sk, f)).read()):
        names.append(n); body.append(s + ' := by\n  sorry\n')
L = ['import F12S.Remaining11', 'import R13Check', '', 'namespace F12S.R13.Aud', '',
     'open Real Finset F12S Lumen.Address F12S.R10 F12S.R12', ''] + body + ['end F12S.R13.Aud', '']
L += ['open Lean Elab Command Meta in', 'run_cmd liftTermElabM do', '  let env ← getEnv',
      '  for n in [' + ', '.join('`' + n for n in names) + '] do',
      '    let a := (env.find? (`F12S.R13.Aud ++ n)).get!',
      '    let b := (env.find? (`F12S.R13 ++ n)).get!',
      '    logInfo m!"STMT {n}: alpha {a.type == b.type} strict {a.type.equal b.type} levels {a.levelParams == b.levelParams}"',
      '  let fld := (env.find? `F12S.Remaining11.c12_40).get!.type',
      '  let d := (env.find? `F12S.R13.Field40).get!.value!',
      '  let th := (env.find? `F12S.R13.c12_40_R13).get!.type',
      '  match fld with',
      '  | .forallE _ _ body _ => logInfo m!"FIELD closed {!body.hasLooseBVars} alpha {body == d} strict {body.equal d} thm_is_Field40 {th == .const `F12S.R13.Field40 []}"',
      '  | _ => logInfo m!"FIELD unexpected"', '',
      'example (R : F12S.Remaining11) : F12S.R13.Field40 := R.c12_40',
      'example : ∀ i, 21 ≤ i → i ≤ 57 → F12S.NoTwoRun (9 * 2 ^ i + 1) := F12S.R13.c12_40_R13', '']
for n in names: L.append('#print axioms F12S.R13.' + n)
open(sys.argv[2], 'w').write('\n'.join(L) + '\n')
print(len(names), 'restated:', ' '.join(names))
