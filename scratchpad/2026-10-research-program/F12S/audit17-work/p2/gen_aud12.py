# generate AuditR12.lean: the 36 sketch theorems restated verbatim (sorry, namespace F12S.R12.Aud) and Expr checks
import re, os, sys
sk = sys.argv[1]
def raw_stmts(text):
    out = []
    for mt in re.finditer(r'^theorem\s+(\S+)', text, re.M):
        name = mt.group(1); i = mt.start(); j = mt.end(); lets = 0
        while j < len(text):
            if re.match(r'let[\s]', text[j:j+4]) and (text[j-1] in ' \n('): lets += 1
            if text.startswith(':=', j):
                if lets: lets -= 1
                else: break
            j += 1
        out.append((name, text[i:j].rstrip()))
    return out
names, body = [], []
for f in ('R12Layer.lean', 'R12Ends.lean', 'R12Final.lean'):
    for n, s in raw_stmts(open(os.path.join(sk, f)).read()):
        names.append(n); body.append(s + ' := by\n  sorry\n')
L = ['import F12S.Remaining11', 'import R12F7Field', 'import R12K1Count', 'import R12K5aScal', '',
     'namespace F12S.R12.Aud', '', 'open Real Finset F12S Lumen.Address F12S.R10', ''] + body + ['end F12S.R12.Aud', '']
cmp_names = [n for n in names if n != 'count2']
L += ['open Lean Meta in', 'def audStrip : Nat → Expr → Expr → MetaM Bool',
      '  | 0, _, _ => return false',
      '  | fuel+1, .forallE nm t b bi, .forallE nm2 t2 b2 bi2 => do',
      '      if nm2 == `hBq then',
      '        logInfo m!"COUNT2PRIME extra hypothesis {nm2} : {t2}"',
      '        return b2.lowerLooseBVars 1 1 == b',
      '      else if t == t2 && nm == nm2 && bi == bi2 then audStrip fuel b b2 else return false',
      '  | _, _, _ => return false', '']
L += ['open Lean Elab Command Meta in', 'run_cmd liftTermElabM do', '  let env ← getEnv']
L += ['  for n in [' + ', '.join('`' + n for n in cmp_names) + '] do',
      '    let a := (env.find? (`F12S.R12.Aud ++ n)).get!',
      '    let b := (env.find? (`F12S.R12 ++ n)).get!',
      '    logInfo m!"STMT {n}: alpha {a.type == b.type} strict {a.type.equal b.type} levels {a.levelParams == b.levelParams}"',
      '  -- the false frozen count2: k1_count2_false has the type ¬ (frozen count2)',
      '  let c := (env.find? `F12S.R12.Aud.count2).get!',
      '  let k := (env.find? `F12S.R12.k1_count2_false).get!',
      '  logInfo m!"K1NEG alpha {k.type == mkNot c.type} strict {k.type.equal (mkNot c.type)}"',
      '  -- count2\' = frozen count2 with one more hypothesis (hBq : 0 ≤ Bq) after h8',
      '  let p := (env.find? `F12S.R12.count2\').get!',
      '  logInfo m!"COUNT2PRIME equal-after-removing-hBq {← audStrip 200 c.type p.type}"',
      '  -- the field',
      '  let fld := (env.find? `F12S.Remaining11.c12_39).get!.type',
      '  let d := (env.find? `F12S.R12.Field39).get!.value!',
      '  let th := (env.find? `F12S.R12.c12_39_R12).get!.type',
      '  match fld with',
      '  | .forallE _ _ body _ => logInfo m!"FIELD closed {!body.hasLooseBVars} alpha {body == d} strict {body.equal d} thm_is_Field39 {th == .const `F12S.R12.Field39 []}"',
      '  | _ => logInfo m!"FIELD unexpected"',
      '']
L += ['example (R : F12S.Remaining11) : F12S.R12.Field39 := R.c12_39',
      'example : ∀ i, 58 ≤ i → F12S.NoTwoRun (9 * 2 ^ i + 1) := F12S.R12.c12_39_R12', '']
for n in cmp_names + ["count2'", 'k1_count2_false', 'k5a_scalars']:
    L.append('#print axioms F12S.R12.' + n)
open(sys.argv[2], 'w').write('\n'.join(L) + '\n')
print(len(names), 'restated;', len(cmp_names), 'compared')
