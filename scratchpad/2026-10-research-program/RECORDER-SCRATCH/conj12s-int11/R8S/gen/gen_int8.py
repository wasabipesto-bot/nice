# gen_int8.py (builder F, round 8, leg F-INT8): writes src/R8SIntH.lean (scratch, compiles now) and
# pkg/F12S/Remaining14.lean (final draft) from builder D's R8SFinal.lean (the three stage-hypothesis types, copied)
# and the round-7 draft pkg/F12S/Remaining13.lean (the field blocks, copied). Run from F12S/: python3 -I r8-work/gen/gen_int8.py
d = open('r8-work/src/R8SFinal.lean').read()
i = d.index('    (hS6 : ∀ {rows'); j = d.index('    Field55s := by')
hyps = d[i:j]
def grab(name, nxt):
    a = hyps.index('(%s : ' % name) + len('(%s : ' % name)
    b = hyps.index('(%s : ' % nxt) if nxt else len(hyps)
    body = hyps[a:b].rstrip()
    if body.endswith(':'): body = body[:-1].rstrip()
    assert body.endswith(')'), body[-20:]
    return body[:-1]
s6, s7, s8 = grab('hS6', 'hS7'), grab('hS7', 'hS8'), grab('hS8', None)
e = open('r7-work/pkg/F12S/Remaining13.lean').read()
st = e.index('/-- the fields of `Remaining12` other than `c12_63i` (verbatim); 18 fields -/')
en = e.index('/-- every field of `Remaining12` is a bare projection of `Remaining13`')
struct13 = e[st:en]
k = struct13.index('  /-- C12.55, re-proof §5.3')
struct14 = struct13[:k].replace('structure Remaining13', 'structure Remaining14').replace(
  '/-- the fields of `Remaining12` other than `c12_63i` (verbatim); 18 fields -/',
  '/-- the fields of `Remaining13` other than `c12_55s` (verbatim); 17 fields -/') + '\n'
f17 = ['c12_1','c12_9','c12_44','c12_15E','c12_16','c12_32','c12_34','c12_13','c12_64','c12_65o','c12_67','c12_68',
       'c12_41','c12_35','c12_40','c12_62','c12_39']
assert all(('\n  %s :' % f) in struct14 for f in f17) and '\n  c12_55s :' not in struct14
f18 = f17 + ['c12_55s']
def proj(fs, extra):
    return ''.join('  %s := %s\n' % (f, extra if f == 'c12_55s' else 'R.' + f) for f in fs)
hypdefs = '''namespace F12S.R8.S

open F12S Niceness

/-- the type of the hypothesis `hS6` of `c12_55s_of_ledger` (`R8SFinal`, builder D): frozen `stage_pass2` -/
def IntS6 : Prop :=
  %s

/-- the type of `hS7`: primed `stage_cross'` (frozen + `1 ≤ u`, `1 ≤ v`) -/
def IntS7 : Prop :=
  %s

/-- the type of `hS8`: frozen `stage_pair` -/
def IntS8 : Prop :=
  %s

/-- the field `c12_55s` from the kernel-checked ledger `ledger55_holds` (builder F) and the three stage theorems,
still hypotheses -/
theorem c12_55s_H (hS6 : IntS6) (hS7 : IntS7) (hS8 : IntS8) : Field55s :=
  c12_55s_of_ledger C55.ledger55_holds hS6 hS7 hS8

end F12S.R8.S

''' % (s6.strip(), s7.strip(), s8.strip())
scratch = '''import R7IntH
import R8SFinal
import R8SLedgerRows

/-!
# R8SIntH (builder F, leg F-INT8): scratch compile of round 8's integration NOW

`Remaining14` = `Remaining13` minus `c12_55s` (17 fields, verbatim), on round 7's scratch `Remaining13` (`R7IntH`, on
builder D's scratch `Remaining12`, `R6IntH`). `c12_55s := F12S.R8.S.c12_55s_of_ledger C55.ledger55_holds hS6 hS7 hS8`:
the ledger is DISCHARGED (builder F's `ledger55_holds : Ledger55 rows55`, kernel-checked); the three stage theorems
are hypotheses (`IntS6`, `IntS7`, `IntS8` = the exact types of D's `hS6`, `hS7`, `hS8`, copied from `R8SFinal` by
`gen/gen_int8.py`). The outstanding round-6 facts of round 7 (`h69`, `rs`, `hrows_ok`, `hok`, `hrs`) stay
hypotheses as in `R7IntH`.
-/

''' + hypdefs + '''namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55

''' + struct14 + '''/-- `Remaining13` from `Remaining14` and the three stage theorems of round 8 -/
theorem remaining13_of_remaining14H (R : Remaining14) (hS6 : F12S.R8.S.IntS6) (hS7 : F12S.R8.S.IntS7)
    (hS8 : F12S.R8.S.IntS8) : Remaining13 where
''' + proj(f18, 'F12S.R8.S.c12_55s_H hS6 hS7 hS8') + '''
/-- every field of `Remaining14` is a projection of `Remaining13`: nothing is strengthened -/
theorem remaining14_of_remaining13 (R : Remaining13) : Remaining14 where
''' + proj(f17, '') + '''
/-- `Niceness.conj12` from the 17 hypotheses of `Remaining14`, the outstanding round-6 facts and round 8's stages -/
theorem conj12_of_remaining14H (R : Remaining14) (h69 : F12S.R6.Field69) (rs : List F12S.R6.C69.Row69)
    (hrows_ok : ∀ e ∈ F12S.R6.rowsOf69 F12S.R6.C69.pp69 rs, e.1.OK e.2)
    (hok : F12S.R6.C69.completeOK rs = true)
    (hrs : rs.map F12S.R6.LC.survData = F12S.R6.LC.survData69)
    (hS6 : F12S.R8.S.IntS6) (hS7 : F12S.R8.S.IntS7) (hS8 : F12S.R8.S.IntS8) : Niceness.conj12 :=
  conj12_of_remaining13H (remaining13_of_remaining14H R hS6 hS7 hS8) h69 rs hrows_ok hok hrs

end F12S

#print axioms F12S.conj12_of_remaining14H
#print axioms F12S.remaining14_of_remaining13
#print axioms F12S.R8.S.c12_55s_H
'''
open('r8-work/src/R8SIntH.lean', 'w').write(scratch)
final = '''import F12S.Remaining13
import R8SFinal
import R8SLedgerRows
import R8SPass
import R8SCrossStage
import R8SPair

/-!
# F12S.Remaining14: the theorem without the fields `c12_69`, `c12_63i` and `c12_55s` (DRAFT, builder F, leg F-INT8)

`Remaining14` holds 17 fields: the fields of `Remaining13` other than `c12_55s`, verbatim, in the same order.
`c12_55s` is replaced by its numeric ledger: `F12S.R8.S.c12_55s_of_ledger C55.ledger55_holds stage_pass2
stage_cross' stage_pair` (`R8S/R8SFinal.lean`; the seven rows of divisor-ranks §5.3 checked by the kernel in
`R8S/R8SLedgerRows.lean`). Built, not audited. The package remains a Lean check of the assembly of conjecture 12,
not a Lean proof of conjecture 12.

COMPILES ONLY when the stage theorems exist under these names without extra hypotheses: `stage_pass2` (leg S9,
builder A; it needs T2 (leg S8) and `test_sep'` without `hS3` (leg S3)), `stage_cross'` (leg S10, today
`stage_cross_H` with T1, S6), `stage_pair` (leg S11, today `stage_pair_H` with T1, S6). If a final name differs, only
the line `c12_55s := …` changes. Scratch form that compiles now: `R8SIntH` (`r8-work/src/`).
-/

namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55

''' + struct14 + '''/-- every field of `Remaining13` is a bare projection of `Remaining14`, except `c12_55s`, which is replaced by its
numeric ledger (kernel-checked) and round 8's Lean argument from the written text -/
theorem remaining13_of_remaining14 (R : Remaining14) : Remaining13 where
''' + proj(f18, "F12S.R8.S.c12_55s_of_ledger F12S.R8.S.C55.ledger55_holds F12S.R8.S.stage_pass2\n    F12S.R8.S.stage_cross' F12S.R8.S.stage_pair") + '''
/-- every field of `Remaining14` is a projection of `Remaining13`: nothing is strengthened -/
theorem remaining14_of_remaining13 (R : Remaining13) : Remaining14 where
''' + proj(f17, '') + '''
/-- `Niceness.conj12` from the 17 hypotheses of `Remaining14` alone -/
theorem conj12_of_remaining14 (R : Remaining14) : Niceness.conj12 :=
  conj12_of_remaining13 (remaining13_of_remaining14 R)

end F12S

#print axioms F12S.conj12_of_remaining14
#print axioms F12S.remaining14_of_remaining13
'''
import os
os.makedirs('r8-work/pkg/F12S', exist_ok=True)
open('r8-work/pkg/F12S/Remaining14.lean', 'w').write(final)
print('ok')
