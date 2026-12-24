import re,sys
base='sketch/round10/'
out=['import F12S.Remaining11','import R10F3Final','','namespace F12S.R10.Aud','','open Real Finset F12S Lumen.Address','']
names=[]
for f in ['R10Layer.lean','R10Four.lean','R10Amend1.lean']:
    t=open(base+f).read()
    body=t[t.index('namespace F12S.R10')+len('namespace F12S.R10'):t.rindex('end F12S.R10')]
    body=re.sub(r'\nopen Real Finset F12S Lumen\.Address\n','\n',body)
    body=body.replace('theorem c12_32_R10 : Field32 :=\n  field32_of_ends (fun _ hP hP4 => ⟨even_ends hP hP4, odd_ends hP hP4⟩)','theorem c12_32_R10 : Field32 := by\n  sorry')
    names+=re.findall(r'^theorem (\S+)',body,re.M)
    out.append(body)
out.append('end F12S.R10.Aud\n')
out.append('open Lean Elab Command in\nrun_cmd liftTermElabM do\n  let env ← getEnv')
for n in names:
    out.append(f'  match env.find? `F12S.R10.Aud.{n}, env.find? `F12S.R10.{n} with\n  | some a, some b => if a.type == b.type then logInfo "SAME {n}" else logInfo "DIFF {n}"\n  | _, _ => logInfo "MISSING {n}"')
out.append('')
for n in names:
    out.append(f'#print axioms F12S.R10.{n}')
out.append('''
/-! the field, by the auditor -/
#check @F12S.R10.c12_32_R10
example (R : F12S.Remaining11) : F12S.R10.Field32 := R.c12_32
example : ∀ P, P.Prime → 4000000 ≤ P → F12S.NoTwoRun (4 * P + 1) := F12S.R10.c12_32_R10
open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Remaining11.c12_32).get!.type
  let d := (env.find? ``F12S.R10.Field32).get!.value!
  let c := (env.find? ``F12S.R10.c12_32_R10).get!.type
  logInfo m!"c12_32_R10 type is the constant Field32: {c == Lean.mkConst ``F12S.R10.Field32}"
  match f with
  | .forallE _ (.const ``F12S.Remaining11 []) body _ =>
    logInfo m!"field body closed: {!body.hasLooseBVars}; Expr-equal to Field32's value: {body == d}"
  | _ => throwError "unexpected field type"
''')
open('audit15-work/p2/AuditR10.lean','w').write('\n'.join(out))
print(len(names),names)
