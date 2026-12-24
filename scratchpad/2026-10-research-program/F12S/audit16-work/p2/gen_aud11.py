"""Auditor's own generator of AuditR11.lean: every theorem of the sketch files R11Layer and R11Eight restated
verbatim (header text up to its ':=') in namespace F12S.R11.Aud with a sorry body; then a run_cmd comparing each
compiled F12S.R11.<name> with its restatement (alpha-equivalence `==` and strict `Expr.equal`, which also
compares binder names and binder info), the axioms of each, and the field."""
import re, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from stmtend import stmt_end
R = os.path.expanduser('~/projects/nice/scratchpad/2026-10-research-program/F12S/')
out = ['import F12S.Remaining11', 'import R11F2Final', 'import Lean', '', 'namespace F12S.R11.Aud', '',
       'open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness', '']
names = []
for f in ('R11Layer.lean', 'R11Eight.lean'):
    t = open(R + 'sketch/round11/' + f).read()
    assert 'open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness' in t
    for m in re.finditer(r'(?m)^theorem (\S+)', t):
        n = m.group(1); j = stmt_end(t, m.start())
        names.append(n)
        out.append(t[m.start():j].rstrip() + ' := by\n  sorry\n')
out.append('end F12S.R11.Aud\n')
out.append('open Lean Elab Command in\nrun_cmd liftTermElabM do\n  let env ← getEnv')
for n in names:
    out.append(f'  match env.find? `F12S.R11.Aud.{n}, env.find? `F12S.R11.{n} with\n'
               f'  | some a, some b => logInfo m!"{n}: alpha-equal {{a.type == b.type}}, strictly equal {{a.type.equal b.type}}, levels {{a.levelParams == b.levelParams}}"\n'
               f'  | _, _ => logInfo "MISSING {n}"')
out.append('')
for n in names + ['l8_majorant', 'l23_row22']:
    out.append(f'#print axioms F12S.R11.{n}')
out.append('''
/-! the field, by the auditor -/
example (R : F12S.Remaining11) : F12S.R11.Field34 := R.c12_34
example : ∀ P, P.Prime → 2000000 ≤ P → F12S.NoTwoRun (8 * P + 1) := F12S.R11.c12_34_R11
open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Remaining11.c12_34).get!.type
  let d := (env.find? ``F12S.R11.Field34).get!.value!
  let c := (env.find? ``F12S.R11.c12_34_R11).get!.type
  logInfo m!"c12_34_R11 type is the constant Field34: {c == Lean.mkConst ``F12S.R11.Field34}"
  match f with
  | .forallE _ (.const ``F12S.Remaining11 []) body _ =>
    logInfo m!"field body closed: {!body.hasLooseBVars}; alpha-equal to Field34's value: {body == d}; strictly equal: {body.equal d}"
  | _ => throwError "unexpected field type"
''')
open(R + 'audit16-work/p2/AuditR11.lean', 'w').write('\n'.join(out))
print(len(names), names)
