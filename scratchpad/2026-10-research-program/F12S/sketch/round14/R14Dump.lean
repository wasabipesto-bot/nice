import R14F1Field

/-!
# Round 14: the types of the frozen statements, as structural hashes (`R14Dump`)

SKETCH FILE (`F12S/DESIGN-ROUND14.md` Part 3.5), not a leg. It prints one line per frozen statement of round 14:
the name, the structural hash of the elaborated type (`Lean.Expr.hash`: it depends on the term only, not on the
proof and not on the order of compilation) and the length of the type's `repr`. Compiled over the STUB modules
it gives the reference list `F12S/design14-work/types14.txt`; compiled again over the built modules it must give
the same lines. A line that differs means that a leg module elaborated its statement to another term than the
frozen one (reservation R1 of the round-13 audit: a `2 ^ i` elaborated with another power instance). Equal lines
are evidence, not the auditor's proof of term equality.

Part of a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  for n in [``F12S.R14.t41_ge, ``F12S.R14.cost14, ``F12S.R14.ubound_r14, ``F12S.R14.sub_r14,
      ``F12S.R14.claim14, ``F12S.R14.freq14, ``F12S.R14.theta14, ``F12S.R14.inv_odd14,
      ``F12S.R14.inv_even14, ``F12S.R14.refl_int41, ``F12S.R14.three_centres14, ``F12S.R14.two_centres14,
      ``F12S.R14.nec_even14, ``F12S.R14.end_rows41, ``F12S.R14.end_tested14, ``F12S.R14.ends_sound14,
      ``F12S.R14.ret_prod14, ``F12S.R14.chkCT_sound14, ``F12S.R14.chkT_sound14, ``F12S.R14.chkJ_sound14,
      ``F12S.R14.chkU_sound14, ``F12S.R14.fin_of_runs14, ``F12S.R14.fin14, ``F12S.R14.inv14,
      ``F12S.R14.nec14, ``F12S.R14.ends41, ``F12S.R14.c12_41a_R14] do
    match env.find? n with
    | some c => logInfo m!"TYPE {n} {c.type.hash} {(toString (repr c.type)).length}"
    | none => throwError "missing {n}"
